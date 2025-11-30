pipeline {
    agent any
    
    environment {
        COMPOSE_PROJECT_NAME = 'pattaya-hotel-booking'
        DOCKER_BUILDKIT = '1'
    }
    
    stages {
        stage('Checkout') {
            steps {
                echo '📥 Checking out code from repository...'
                checkout scm
                sh 'echo "Current branch: ${GIT_BRANCH}"'
                sh 'echo "Commit: ${GIT_COMMIT}"'
            }
        }
        
        stage('Environment Setup') {
            steps {
                echo '🔧 Setting up environment...'
                script {
                    // Check if .env exists, if not copy from .env.example
                    sh '''
                        if [ ! -f .env ]; then
                            echo "Creating .env from .env.example"
                            cp .env.example .env
                            # Update with actual values if needed
                            sed -i 's/your_secure_password_here/rootpassword123/g' .env
                        fi
                        cat .env
                    '''
                }
            }
        }
        
        stage('Build') {
            steps {
                echo '🏗️ Building Docker images...'
                script {
                    try {
                        sh 'docker-compose build --no-cache'
                    } catch (Exception e) {
                        echo "Build failed: ${e.message}"
                        throw e
                    }
                }
            }
        }
        
        stage('Stop Old Containers') {
            steps {
                echo '🛑 Stopping old containers...'
                script {
                    sh '''
                        docker-compose down || true
                        docker system prune -f || true
                    '''
                }
            }
        }
        
        stage('Deploy') {
            steps {
                echo '🚀 Deploying application...'
                script {
                    try {
                        sh '''
                            # Start all services
                            docker-compose up -d
                            
                            # Wait for services to be healthy
                            echo "Waiting for services to be healthy..."
                            sleep 10
                        '''
                    } catch (Exception e) {
                        echo "Deploy failed: ${e.message}"
                        sh 'docker-compose logs'
                        throw e
                    }
                }
            }
        }
        
        stage('Health Check') {
            steps {
                echo '🏥 Running health checks...'
                script {
                    try {
                        sh '''
                            # Check if containers are running
                            echo "Checking container status..."
                            docker-compose ps
                            
                            # Wait for database to be ready
                            echo "Waiting for database..."
                            for i in {1..30}; do
                                if docker-compose exec -T database mysqladmin ping -h localhost -u root -prootpassword123 --silent; then
                                    echo "Database is ready!"
                                    break
                                fi
                                echo "Waiting for database... ($i/30)"
                                sleep 2
                            done
                            
                            # Wait for backend to be ready
                            echo "Waiting for backend API..."
                            for i in {1..30}; do
                                if curl -f http://localhost:3000/health; then
                                    echo "Backend API is ready!"
                                    break
                                fi
                                echo "Waiting for backend API... ($i/30)"
                                sleep 2
                            done
                            
                            # Wait for frontend to be ready
                            echo "Waiting for frontend..."
                            for i in {1..20}; do
                                if curl -f http://localhost/; then
                                    echo "Frontend is ready!"
                                    break
                                fi
                                echo "Waiting for frontend... ($i/20)"
                                sleep 2
                            done
                            
                            # Final health check
                            echo "Running final health checks..."
                            
                            # Check Database
                            docker-compose exec -T database mysqladmin ping -h localhost -u root -prootpassword123 --silent
                            if [ $? -eq 0 ]; then
                                echo "✅ Database health check passed"
                            else
                                echo "❌ Database health check failed"
                                exit 1
                            fi
                            
                            # Check Backend API
                            BACKEND_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3001/health)
                            if [ "$BACKEND_STATUS" -eq 200 ]; then
                                echo "✅ Backend API health check passed (HTTP $BACKEND_STATUS)"
                            else
                                echo "❌ Backend API health check failed (HTTP $BACKEND_STATUS)"
                                exit 1
                            fi
                            
                            # Check Frontend
                            FRONTEND_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3000/)
                            if [ "$FRONTEND_STATUS" -eq 200 ]; then
                                echo "✅ Frontend health check passed (HTTP $FRONTEND_STATUS)"
                            else
                                echo "❌ Frontend health check failed (HTTP $FRONTEND_STATUS)"
                                exit 1
                            fi
                            
                            echo "🎉 All health checks passed!"
                        '''
                    } catch (Exception e) {
                        echo "Health check failed: ${e.message}"
                        sh 'docker-compose logs'
                        throw e
                    }
                }
            }
        }
        
        stage('Verify Deployment') {
            steps {
                echo '✅ Verifying deployment...'
                script {
                    sh '''
                        echo "=== Container Status ==="
                        docker-compose ps
                        
                        echo ""
                        echo "=== API Response ==="
                        curl -s http://localhost:3001/health | jq '.' || curl -s http://localhost:3001/health
                        
                        echo ""
                        echo "=== Hotels API ==="
                        curl -s http://localhost:3001/api/hotels | jq '.data | length' || echo "Could not fetch hotels"
                        
                        echo ""
                        echo "=== Statistics ==="
                        curl -s http://localhost:3001/api/stats | jq '.' || curl -s http://localhost:3001/api/stats
                    '''
                }
            }
        }
    }
    
    post {
        success {
            echo '✅ Pipeline completed successfully!'
            echo '🌐 Application is running at:'
            echo '   - Frontend: http://localhost:3000'
            echo '   - Backend API: http://localhost:3001'
            echo '   - Database: localhost:3306'
        }
        failure {
            echo '❌ Pipeline failed!'
            script {
                sh 'docker-compose logs --tail=50'
            }
        }
        always {
            echo '🧹 Cleaning up...'
            script {
                sh 'docker system prune -f || true'
            }
        }
    }
}