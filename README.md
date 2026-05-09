# Supervisd

Supervisd is a small container image that runs Bento and the OpenTelemetry Collector together under Supervisor. It keeps both services running, restarts them automatically if they fail, and sends logs to stdout and stderr for easy container-native observability.