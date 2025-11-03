pipeline {
    agent any

    environment {
        DEPLOY_USER = "ubuntu"
        DEPLOY_SERVER = "YOUR_TARGET_SERVER_IP"
        DEPLOY_PATH = "/home/ubuntu/app"
        SSH_CRED = "ssh-key-id"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/<your-username>/jenkins-demo-app.git'
            }
        }

        stage('Build') {
            steps {
                sh 'npm install'
            }
        }

        stage('Deploy') {
            steps {
                sshagent (credentials: [env.SSH_CRED]) {
                    sh '''
                        echo "Deploying to target server..."
                        ssh -o StrictHostKeyChecking=no ${DEPLOY_USER}@${DEPLOY_SERVER} "mkdir -p ${DEPLOY_PATH}/new && rm -rf ${DEPLOY_PATH}/new/*"
                        scp -o StrictHostKeyChecking=no -r * ${DEPLOY_USER}@${DEPLOY_SERVER}:${DEPLOY_PATH}/new/
                        ssh -o StrictHostKeyChecking=no ${DEPLOY_USER}@${DEPLOY_SERVER} "
                            cd ${DEPLOY_PATH} &&
                            rm -rf old &&
                            mv current old || true &&
                            mv new current &&
                            cd current &&
                            chmod +x restart.sh &&
                            ./restart.sh
                        "
                    '''
                }
            }
        }
    }

    post {
        success {
            echo "✅ Deployment successful!"
        }
        failure {
            echo "❌ Deployment failed!"
        }
    }
}
