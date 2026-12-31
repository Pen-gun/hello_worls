pipeline {
    agent any

    tools {
        nodejs 'nodejs26'
    }

    parameters {
        string(name: 'APP_VERSION', defaultValue: 'v1.0.0', description: 'Application version')
    }

    environment {
        CI = 'true'
        PNPM = 'npx --yes pnpm@11.9.0'
    }

    stages {
        stage('Install Dependencies') {
            steps {
                sh '$PNPM install --frozen-lockfile'
            }
        }

        stage('Test') {
            steps {
                sh '$PNPM test'
            }
        }

        stage('SonarQube Analysis') {
            environment {
                SCANNER_HOME = tool 'SonarScanner'
            }
            steps {
                withSonarQubeEnv('SonarQube') {
                    sh '"$SCANNER_HOME/bin/sonar-scanner" -Dsonar.projectVersion="$APP_VERSION"'
                }
            }
        }

        stage('Quality Gate') {
            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true
                }
            }
        }
        stage('Build & Push Image') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds',
                        usernameVariable: 'DH_USER', passwordVariable: 'DH_TOKEN')]) {
                    sh '''
                        IMAGE="$DH_USER/hello-worls"
                        echo "$DH_TOKEN" | docker login -u "$DH_USER" --password-stdin
                        docker build -t "$IMAGE:$APP_VERSION" -t "$IMAGE:latest" .
                        docker push "$IMAGE:$APP_VERSION"
                        docker push "$IMAGE:latest"
                    '''
                }
            }
            post {
                always { sh 'docker logout' }
            }
        }
    }

    post {
        success { echo 'Pipeline passed.' }
        failure { echo 'Pipeline failed. Check the stage that turned red.' }
    }
}