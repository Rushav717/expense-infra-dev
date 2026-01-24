#!/bin/bash

dnf install ansible -y
ansible-pull -i localhost, -U https://github.com/Rushav717/expense-ansible-roles-tf.git main.yaml -e COMPONENT=frontend -e environment=$1