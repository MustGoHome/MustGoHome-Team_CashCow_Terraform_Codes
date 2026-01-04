# 🧱 Terraform Repository

### Overview
AWS 기반 인프라를 모듈 단위로 분리하여 관리하기 위한 Terraform 레포지토리입니다. <br>
각 모듈은 루트 모듈에서 실행 가능합니다.

### 아키텍처
(업로드예정)

### ⚒️ 레포지토리 구조
```text
  terraform-infrastructure/
  ├── terraform-vpc-aws/             # VPC 네트워크 기본 구성
  ├── terraform-efs-aws/             # EFS 공유 스토리지
  ├── terraform-nlb-aws/             # Network Load Balancer
  ├── terraform-rds-aws/             # RDS (MariaDB)
  ├── terraform-s3-aws/              # S3 및 VPC Endpoint
  ├── terraform-security-aws/        # CloudFront + ACM + WAF
  ├── terraform-route53-aws/         # Route53 DNS 관리
  ├── terraform-ssm-aws/             # SSM 기반 EC2 접근
  │
  ├── main.tf                        # 루트 모듈 (각 Terraform 모듈 호출)
  ├── provider.tf                   # AWS Provider 설정
  └── output.tf                     # 루트 모듈 Output 정의
```
