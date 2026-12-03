{{- define "common.netpol.loadBalancer" -}}
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: {{ .svcName }}-load-balancer-netpol-ingress
  namespace: {{ .Values.namespace }}
spec:
  podSelector:
    matchLabels:
      exposedByLoadBalancer: "true"
  policyTypes:
    - Ingress
  ingress:
    # Traffic to a node IP is forwarded by kube-proxy directly to the pod and
    # masqueraded on the way, so its source is a node address, not the client or
    # a ServiceLB pod. The exposed ports are therefore open to any source.
    - from:
        - ipBlock:
            cidr: 0.0.0.0/0
      ports:
        {{- range $protocol, $port := .ports }}
        - protocol: {{ $protocol }}
          port: {{ $port }}
        {{- end }}
{{- end -}}
