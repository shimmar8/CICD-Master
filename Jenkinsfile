pipeline {

  agent any

  stages {

    stage('Checkout') {

      steps {

        git 'https://github.com/shimmar8/CICD-Master.git'

      }

    }

    stage('Init') {

      steps {

        sh 'terraform init'

      }

    }

    stage('Plan') {

      steps {

        sh 'terraform plan'

      }

    }

    stage('Approval') {

      steps {

        input 'Approve Production Deployment?'

      }

    }

    stage('Apply') {

      steps {

        sh 'terraform apply -auto-approve'

      }

    }

  }

}
 