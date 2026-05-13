apiVersion: v1
kind: Service
metadata:
  name: incident-app-svc
  namespace: incident
spec:
  selector:
    app: incident-app
  ports:
    - name: http
      port: 3000
      targetPort: 3000

