output "vpc_id" {
  value = aws_vpc.main.id
}

output "api_server_public_ip" {
  value = aws_instance.api_server.public_ip
}

output "python_worker_private_ip" {
  value = aws_instance.python_worker.private_ip
}

output "ts_worker_private_ip" {
  value = aws_instance.ts_worker.private_ip
}

output "iii_engine_private_ip" {
  value = aws_instance.iii_engine.private_ip
}