#!/bin/bash

##################################
#
# Author: Aravindharaj s
# date:28 Aug 2026
#
# version:v1
#
# This script will report the aws resource usage
#
##################################

set -x

# AWS EC2
# AWS S3
# AWS Lambda
# AWS IAM Users

# list s3 buckets

echo "print all s3 buckets"

aws s3 ls

#list EC2 instances

echo "print all ec3 instances"

aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

# list lambda

echo "print all lambda functions"

aws lambda list-functions

#list IAM users

echo "print list of Iam users"
