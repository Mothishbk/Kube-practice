apiVersion: apps/v1
kind: Deployment
metadata:
  name: incident-app
  namespace: incident
spec:
  replicas: 1
  selector:
    matchLabels:
      app: incident-app
  template:
    metadata:
      labels:
        app: incident-app
    spec:
      containers:
      - name: app
        image: localhost:5000/incident-app:stable
        imagePullPolicy: Always
        ports:
        - containerPort: 3000
