# Yeoriggun Backend

Spring Boot 기반의 Yeoriggun 백엔드 API 서버입니다.

## 🚀 기술 스택

- **Java**: 21
- **Spring Boot**: 3.2.0
- **Build Tool**: Gradle
- **Database**: MySQL 8.0+
- **API Documentation**: Swagger UI

## 📋 요구사항

- Java 21 이상
- MySQL 8.0 이상
- Gradle 8.0 이상

## 🛠️ 설치 및 실행

### 1. 프로젝트 클론
```bash
git clone [repository-url]
cd yeoriggun-backend
```

### 2. 데이터베이스 설정
MySQL에서 `yeoriggun` 데이터베이스를 생성합니다:
```sql
CREATE DATABASE yeoriggun CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. application.properties 설정
`src/main/resources/application.properties`에서 데이터베이스 연결 정보를 수정합니다:
```properties
spring.datasource.username=your_username
spring.datasource.password=your_password
```

### 4. 애플리케이션 실행
```bash
./gradlew bootRun
```

## 🌐 API 문서

애플리케이션 실행 후 다음 URL에서 Swagger UI를 확인할 수 있습니다:
- http://localhost:8888/swagger-ui/index.html

## 📁 프로젝트 구조

```
src/
├── main/
│   ├── java/
│   │   └── com/yeoriggun/backend/
│   │       └── YeoriggunBackendApplication.java
│   └── resources/
│       └── application.properties
└── test/
    └── java/
        └── com/yeoriggun/backend/
```

## 🔧 주요 설정

- **서버 포트**: 8888
- **데이터베이스**: MySQL (localhost:3306)
- **JPA**: Hibernate with auto-update
- **API 문서**: SpringDoc OpenAPI

## 📝 개발 가이드

1. 새로운 API 엔드포인트 추가 시 Controller 클래스에 작성
2. 데이터 모델은 Entity 클래스로 정의
3. 비즈니스 로직은 Service 클래스에 구현
4. 데이터 접근은 Repository 인터페이스 사용

## 🚨 주의사항

- `application.properties` 파일에는 민감한 정보가 포함되어 있으므로 Git에 커밋하지 마세요
- 실제 운영 환경에서는 환경 변수나 별도 설정 파일을 사용하세요
