data "aws_iam_role" "github_actions" {
  name = "proj4-github-actions-role"
}

data "aws_ecr_repository" "app" {
  name = "proj4"
}

resource "aws_iam_role_policy" "github_ecr_push" {
  name = "github-actions-ecr-push"
  role = data.aws_iam_role.github_actions.name

  policy = jsonencode({
    Version = "2012-10-17"
   
    Statement = [
      {
        Sid = "ECRAuthentication"
        Effect = "Allow"

        Action = [
          "ecr:GetAuthorizationToken"
        ]

        Resource = "*"
       },
       {
         Sid = "ECRPush"
         Effect = "Allow"
     
         Action = [
           "ecr:BatchCheckLayerAvailability",
           "ecr:InitiateLayerUpload",
           "ecr:UploadLayerPart",
           "ecr:CompleteLayerUpload",
           "ecr:PutImage"
         ]

         Resource = data.aws_ecr_repository.app.arn	 
      }
    ]
  })
}







