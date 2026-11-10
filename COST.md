\# Project 4 – AWS Cost Management



\## Objective

Keep AWS infrastructure costs controlled throughout Project 4.



\## AWS Region

\- Primary region: us-east-1



\## Budget

\- Monthly budget target: $10 USD

\- Budget alerts: 50%, 80%, 100%



\## Cost-sensitive AWS resources



| Resource | Cost consideration |

|---|---|

| EC2 | Instance running hours |

| EKS | Cluster hourly charges |

| NAT Gateway | Hourly and data processing charges |

| Application Load Balancer | Hourly and usage charges |

| EBS | Provisioned storage |

| Elastic IP | Charges may apply depending on usage |

| Route 53 | Hosted zones and queries |

| CloudWatch | Logs, metrics and alarms |

| S3 | Storage and requests |



\## Cost safety rules



1\. Never create AWS infrastructure without reviewing Terraform plan.

2\. Avoid NAT Gateways unless explicitly required.

3\. Avoid unnecessary EKS clusters.

4\. Stop or delete resources after testing.

5\. Check EC2, EKS, load balancers, EBS and networking resources regularly.

6\. Verify AWS Billing and Cost Explorer.

7\. Remember that deleting an EKS cluster does not automatically delete every related resource.



\## Cleanup checklist



\- \[ ] Delete test EC2 instances.

\- \[ ] Delete unnecessary EKS clusters and node groups.

\- \[ ] Delete unused load balancers.

\- \[ ] Check NAT Gateways.

\- \[ ] Check unattached EBS volumes.

\- \[ ] Check Elastic IP addresses.

\- \[ ] Check S3 buckets and other persistent resources.

\- \[ ] Verify no unexpected resources remain.



\## Important



AWS Budgets alerts are notifications, not automatic spending limits.



Always verify actual AWS usage and billing.

