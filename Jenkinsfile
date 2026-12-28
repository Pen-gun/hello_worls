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
    }

    post {
        success { echo 'Pipeline passed.' }
        failure { echo 'Pipeline failed. Check the stage that turned red.' }
    }
}