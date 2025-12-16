# 🧱 Terraform Repository

### Overview
AWS 기반 인프라를 모듈 단위로 분리하여 관리하기 위한 Terraform 레포지토리입니다. <br>
각 모듈은 루트 모듈에서 실행 가능합니다.

### 아키텍처
(업로드예정)

### ⚒️ 레포지토리 구조
```text
  terraform-ccw-aws/
  ├── terraform-efs-aws/             # AWS EFS 스토리지
  ├── terraform-rds-aws/             # AWS RDS (MariaDB)
  ├── terraform-s3-aws/              # S3 Bucket 및 VPC Endpoint
  ├── terraform-security-aws/        # CloudFront + ACM + WAF + Route53 설정
  ├── main.tf                        # 루트 모듈 (각 Terraform 모듈 호출)
  ├── provider.tf                    # AWS Provider 설정
  ├── variables.tf                   # 루트 모듈 variable 정의
  └── output.tf                      # 루트 모듈 Output 정의

  terraform-openshift-aws
  ├── vpc.tf                         # AWS VPC 네트워크
  ├── main.tf                        # 루트 모듈(ROSA 프로비저닝)
  └── variables.tf                   # 루트 모듈 variable 정의
```
