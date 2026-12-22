{{/*
========
Cycloid
========
*/}}

{{/*
Expand the name of the chart.
*/}}
{{- define "cycloid.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "cycloid.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "cycloid.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "cycloid.labels" -}}
helm.sh/chart: {{ include "cycloid.chart" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Create a default fully qualified mysql name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "cycloid.mysql.fullname" -}}
{{- if .Values.mysql.fullnameOverride }}
{{- .Values.mysql.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.mysql.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Return the MySQL Hostname
*/}}
{{- define "cycloid.mysqlHost" -}}
{{- if .Values.mysql.enabled }}
    {{- if eq .Values.mysql.architecture "replication" }}
        {{- printf "%s-primary" (include "cycloid.mysql.fullname" .) | trunc 63 | trimSuffix "-" -}}
    {{- else -}}
        {{- printf "%s" (include "cycloid.mysql.fullname" .) -}}
    {{- end -}}
{{- else -}}
    {{- printf "%s" .Values.externalMysql.host -}}
{{- end -}}
{{- end -}}

{{/*
Return the MySQL Port
*/}}
{{- define "cycloid.mysqlPort" -}}
{{- if .Values.mysql.enabled }}
    {{- printf "3306" -}}
{{- else -}}
    {{- printf "%d" (.Values.externalMysql.port | int ) -}}
{{- end -}}
{{- end -}}

{{/*
Return the MySQL Database
*/}}
{{- define "cycloid.mysqlDatabase" -}}
{{- if .Values.mysql.enabled }}
    {{- printf "%s" .Values.mysql.auth.database -}}
{{- else -}}
    {{- printf "%s" .Values.externalMysql.database -}}
{{- end -}}
{{- end -}}

{{/*
Return the MySQL User
*/}}
{{- define "cycloid.mysqlUser" -}}
{{- if .Values.mysql.enabled }}
    {{- printf "%s" .Values.mysql.auth.username -}}
{{- else -}}
    {{- printf "%s" .Values.externalMysql.user -}}
{{- end -}}
{{- end -}}

{{/*
Return the MySQL Secret Name
*/}}
{{- define "cycloid.mysqlSecretName" -}}
{{- if .Values.mysql.enabled }}
    {{- if .Values.mysql.auth.existingSecret -}}
        {{- printf "%s" .Values.mysql.auth.existingSecret -}}
    {{- else -}}
        {{- printf "%s" (include "cycloid.mysql.fullname" .) -}}
    {{- end -}}
{{- else if .Values.externalMysql.existingSecret -}}
    {{- printf "%s" .Values.externalMysql.existingSecret -}}
{{- else -}}
    {{- printf "%s-externalmysql" (include "cycloid.fullname" .) -}}
{{- end -}}
{{- end -}}

{{/*
Create a default fully qualified redis name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "cycloid.redis.fullname" -}}
{{- if .Values.redis.fullnameOverride }}
{{- .Values.redis.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.redis.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Return the Redis Hostname
*/}}
{{- define "cycloid.redisHost" -}}
{{- if .Values.redis.enabled }}
    {{- $releaseNamespace := .Release.Namespace }}
    {{- $clusterDomain := "cluster.local" }}
    {{- printf "%s-master.%s.svc.%s" (include "cycloid.redis.fullname" .) $releaseNamespace $clusterDomain -}}
{{- else -}}
    {{- printf "%s" .Values.externalRedis.host -}}
{{- end -}}
{{- end -}}

{{/*
Return the Redis Port
*/}}
{{- define "cycloid.redisPort" -}}
{{- if .Values.redis.enabled }}
    {{- printf "6379" -}}
{{- else -}}
    {{- printf "%d" (.Values.externalRedis.port | int ) -}}
{{- end -}}
{{- end -}}

{{/*
Return the Redis Database
*/}}
{{- define "cycloid.redisDatabase" -}}
{{- if .Values.redis.enabled }}
    {{- printf "0" -}}
{{- else -}}
    {{- printf "%s" .Values.externalRedis.database -}}
{{- end -}}
{{- end -}}

{{/*
Return the Redis Secret Name
*/}}
{{- define "cycloid.redisSecretName" -}}
{{- if .Values.redis.enabled }}
    {{- if .Values.redis.auth.existingSecret -}}
        {{- printf "%s" .Values.redis.auth.existingSecret -}}
    {{- else -}}
        {{- printf "%s" (include "cycloid.redis.fullname" .) -}}
    {{- end -}}
{{- else if .Values.externalRedis.existingSecret -}}
    {{- printf "%s" .Values.externalRedis.existingSecret -}}
{{- else -}}
    {{- printf "%s-externalredis" (include "cycloid.fullname" .) -}}
{{- end -}}
{{- end -}}

{{/*
Return "true" when the external Redis is reached through Sentinel
(externalRedis.sentinel.nodes is non-empty), empty otherwise.
*/}}
{{- define "cycloid.redisSentinelMode" -}}
{{- if and (not .Values.redis.enabled) .Values.externalRedis.enabled .Values.externalRedis.sentinel.nodes -}}
true
{{- end -}}
{{- end -}}

{{/*
Return the Redis schema (standalone mode only; Sentinel is always TLS).
rediss:// when redis.tls.enabled OR externalRedis.tls.enabled. redis.tls.enabled
defaults to true, so a plaintext external Redis also needs
redis.tls.enabled=false. Kept as is: existing external installs rely on it.
*/}}
{{- define "cycloid.redisSchema" -}}
{{- if or .Values.redis.tls.enabled .Values.externalRedis.tls.enabled -}}
  rediss
{{- else -}}
  redis
{{- end -}}
{{- end -}}


{{/*
Return the Redis username and password for authentication
  - bundled Redis: password only, when redis.auth.enabled.
  - external Redis (redis.auth.* is ignored):
      - externalRedis.auth.enabled: <username>:<password> (Redis ACL user)
      - otherwise, when a password is configured (externalRedis.password,
        externalRedis.auth.password or externalRedis.existingSecret):
        password only
      - otherwise: no credentials
*/}}
{{- define "cycloid.redisUserAuth" -}}
  {{- if .Values.redis.enabled -}}
    {{- if .Values.redis.auth.enabled -}}
      :$(REDIS_PASSWORD)@
    {{- end -}}
  {{- else if .Values.externalRedis.auth.enabled -}}
      {{ .Values.externalRedis.auth.username }}:$(REDIS_PASSWORD)@
  {{- else if or .Values.externalRedis.password .Values.externalRedis.auth.password .Values.externalRedis.existingSecret -}}
      :$(REDIS_PASSWORD)@
  {{- end -}}
{{- end -}}

{{/*
Return the name of the Secret the chart creates for an inline
externalRedis.tls.caCert.
*/}}
{{- define "cycloid.externalRedisCASecretName" -}}
{{- printf "%s-externalredis-ca" (include "cycloid.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Return the name of the Secret holding the client certificate presented to an external
Redis requiring one (mutual TLS), empty when there is none.
*/}}
{{- define "cycloid.redisClientCertSecretName" -}}
{{- if and (not .Values.redis.enabled) .Values.externalRedis.tls.clientCertificateSecretName -}}
{{- if and (not (include "cycloid.redisSentinelMode" .)) (ne (include "cycloid.redisSchema" . | trim) "rediss") -}}
{{- fail "externalRedis.tls.clientCertificateSecretName requires externalRedis.tls.enabled=true: a client certificate can only be presented over TLS" -}}
{{- end -}}
{{- .Values.externalRedis.tls.clientCertificateSecretName -}}
{{- end -}}
{{- end -}}

{{/*
Volume of the client certificate presented to Redis, as a list item.
*/}}
{{- define "cycloid.redisClientCertVolume" -}}
{{- with (include "cycloid.redisClientCertSecretName" .) }}
- name: redis-client-cert
  secret:
    secretName: {{ . | quote }}
{{- end }}
{{- end -}}

{{/*
Mount of the client certificate presented to Redis, as a list item. No subPath: a
Secret mounted with one is never refreshed by kubelet.
*/}}
{{- define "cycloid.redisClientCertMount" -}}
{{- if (include "cycloid.redisClientCertSecretName" .) }}
- name: redis-client-cert
  mountPath: /etc/cycloid/redis-client-cert
  readOnly: true
{{- end }}
{{- end -}}

{{/*
Render the Redis TLS environment variables of one workload.
Single source of truth for every workload that talks to Redis (backend,
task-manager, cronjobs, plugin-manager, plugin-registry).

Takes a dict:
  ctx:    the root context
  prefix: "" for the backend binaries, "PLUGIN_MANAGER_" / "PLUGIN_REGISTRY_"
          for the plugin services

CA certificate (<prefix>REDIS_CA_CERT), first match wins:
  1. REDIS_CA_CERT declared in backend.extraSecretEnvVars. The backend
     workloads already get it from there, so it is not repeated for them;
     the plugin services get the same Secret under their own variable name.
  2. externalRedis.tls.existingSecret / externalRedis.tls.caCert (external Redis)
  3. the bundled Redis CA, cycloid-redis-crt (bundled Redis)

Skip verification (<prefix>REDIS_INSECURE_SKIP_TLS): REDIS_INSECURE_SKIP_TLS in
backend.extraEnvVars, else externalRedis.tls.insecureSkipVerify. Same
de-duplication rule as the CA for the backend workloads.

Client certificate (<prefix>REDIS_CLIENT_CERT_FILE / _KEY_FILE): the files of
externalRedis.tls.clientCertificateSecretName (external Redis). A workload connecting
to Redis also needs cycloid.redisClientCertVolume and cycloid.redisClientCertMount.
*/}}
{{- define "cycloid.redisTLSEnv" -}}
{{- $ctx := .ctx -}}
{{- $prefix := .prefix | default "" -}}
{{- $isBackend := eq $prefix "" -}}
{{- $userCA := dict -}}
{{- range $ctx.Values.backend.extraSecretEnvVars -}}
  {{- if eq .envName "REDIS_CA_CERT" -}}
    {{- $userCA = . -}}
  {{- end -}}
{{- end -}}
{{- $caName := "" -}}
{{- $caKey := "" -}}
{{- if $userCA -}}
  {{- if not $isBackend -}}
    {{- $caName = $userCA.secretName -}}
    {{- $caKey = $userCA.secretKey -}}
  {{- end -}}
{{- else if not $ctx.Values.redis.enabled -}}
  {{- if $ctx.Values.externalRedis.tls.existingSecret -}}
    {{- $caName = $ctx.Values.externalRedis.tls.existingSecret -}}
    {{- $caKey = $ctx.Values.externalRedis.tls.existingSecretKey | default "ca.crt" -}}
  {{- else if $ctx.Values.externalRedis.tls.caCert -}}
    {{- $caName = include "cycloid.externalRedisCASecretName" $ctx -}}
    {{- $caKey = "ca.crt" -}}
  {{- end -}}
{{- else -}}
  {{- $caName = "cycloid-redis-crt" -}}
  {{- $caKey = "ca.crt" -}}
{{- end -}}
{{- if $caName }}
- name: {{ printf "%sREDIS_CA_CERT" $prefix | quote }}
  valueFrom:
    secretKeyRef:
      name: {{ $caName }}
      key: {{ $caKey }}
{{- end }}
{{- $extraEnv := $ctx.Values.backend.extraEnvVars | default dict -}}
{{- $insecure := "" -}}
{{- if hasKey $extraEnv "REDIS_INSECURE_SKIP_TLS" -}}
  {{- if not $isBackend -}}
    {{- $insecure = printf "%v" (get $extraEnv "REDIS_INSECURE_SKIP_TLS") -}}
  {{- end -}}
{{- else if and (not $ctx.Values.redis.enabled) $ctx.Values.externalRedis.tls.insecureSkipVerify -}}
  {{- $insecure = "true" -}}
{{- end -}}
{{- if $insecure }}
- name: {{ printf "%sREDIS_INSECURE_SKIP_TLS" $prefix | quote }}
  value: {{ $insecure | quote }}
{{- end }}
{{- if (include "cycloid.redisClientCertSecretName" $ctx) }}
- name: {{ printf "%sREDIS_CLIENT_CERT_FILE" $prefix | quote }}
  value: "/etc/cycloid/redis-client-cert/tls.crt"
- name: {{ printf "%sREDIS_CLIENT_KEY_FILE" $prefix | quote }}
  value: "/etc/cycloid/redis-client-cert/tls.key"
{{- end }}
{{- end -}}

{{/*
Render the Redis environment variables of one workload: connection,
credentials, URI and TLS. See cycloid.redisTLSEnv for the dict it takes; it
also accepts "db" to override the database (plugin-registry instances).

REDIS_HOST / REDIS_PORT are only rendered in standalone mode, where the URI
references them; in Sentinel mode the URI carries the Sentinel addresses.
*/}}
{{- define "cycloid.redisEnv" -}}
{{- $ctx := .ctx -}}
{{- $prefix := .prefix | default "" -}}
{{- if not (include "cycloid.redisSentinelMode" $ctx) }}
- name: "REDIS_HOST"
  value: {{ include "cycloid.redisHost" $ctx | quote }}
- name: "REDIS_PORT"
  value: {{ include "cycloid.redisPort" $ctx | quote }}
{{- end }}
- name: "REDIS_DB"
  value: {{ .db | default (include "cycloid.redisDatabase" $ctx) | quote }}
- name: "REDIS_PASSWORD"
  valueFrom:
    secretKeyRef:
      name: {{ include "cycloid.redisSecretName" $ctx }}
      key: redis-password
      optional: true
- name: {{ printf "%sREDIS_URI" $prefix | quote }}
  value: {{ include "cycloid.redisUri" $ctx | quote }}
{{- include "cycloid.redisTLSEnv" . }}
{{- end -}}

{{/*
Return the comma-separated list of Redis Sentinel addresses (host:port,...),
built from externalRedis.sentinel.nodes (a list of {host, port} objects).
Port defaults to 26379 when a node omits it.
*/}}
{{- define "cycloid.redisSentinelAddrs" -}}
{{- $addrs := list -}}
{{- range .Values.externalRedis.sentinel.nodes -}}
  {{- $port := .port | default 26379 -}}
  {{- $addrs = append $addrs (printf "%s:%v" .host $port) -}}
{{- end -}}
{{- join "," $addrs -}}
{{- end -}}

{{/*
Return the Redis URI

Two forms are generated:
  - Sentinel (externalRedis.sentinel.nodes is non-empty):
      redis-sentinel://[auth@]host1:port,host2:port,...?master=<masterSet>
    The backend parses this via asynq into a RedisFailoverClientOpt.
    Sentinel is TLS-only: the backend always connects to it over TLS, whatever
    externalRedis.tls.enabled says. The CA (cycloid.redisTLSEnv) only decides
    what the server certificate is verified against (custom CA, or the system
    trust store when none is given).
  - Standalone (default): rediss?://[auth@]$(REDIS_HOST):$(REDIS_PORT)/$(REDIS_DB)
*/}}
{{- define "cycloid.redisUri" -}}
{{- $redisAuth := include "cycloid.redisUserAuth" . -}}
{{- if include "cycloid.redisSentinelMode" . -}}
        {{- $addrs := include "cycloid.redisSentinelAddrs" . -}}
        {{- $master := .Values.externalRedis.sentinel.masterSet | default "mymaster" -}}
        {{- printf "redis-sentinel://%s%s?master=%s" $redisAuth $addrs $master -}}
{{- else if or .Values.redis.enabled .Values.externalRedis.enabled -}}
        {{- $redisSchema := include "cycloid.redisSchema" . -}}
        {{- printf "%s://%s$(REDIS_HOST):$(REDIS_PORT)/$(REDIS_DB)" $redisSchema $redisAuth -}}
{{- end -}}
{{- end -}}

{{/*
Return the Elasticsearch URL
*/}}
{{- define "cycloid.elasticsearchURL" -}}
    {{- printf "%s://%s:%d" .Values.externalElasticsearch.scheme .Values.externalElasticsearch.host (.Values.externalElasticsearch.port | int) -}}
{{- end -}}

{{/*
Return the Elasticsearch User
*/}}
{{- define "cycloid.elasticsearchUser" -}}
    {{- printf "%s" .Values.externalElasticsearch.username -}}
{{- end -}}

{{/*
Return the Elasticsearch Secret Name
*/}}
{{- define "cycloid.elasticsearchSecretName" -}}
{{- if .Values.externalElasticsearch.existingSecret -}}
    {{- printf "%s" .Values.externalElasticsearch.existingSecret -}}
{{- else -}}
    {{- printf "%s-externalelasticsearch" (include "cycloid.fullname" .) -}}
{{- end -}}
{{- end -}}

{{/*
Return the Elasticsearch Secret Key
*/}}
{{- define "cycloid.elasticsearchSecretKey" -}}
{{- if .Values.externalElasticsearch.existingSecret -}}
    {{- printf "%s" (.Values.externalElasticsearch.existingSecretKey | default "elasticsearch-password") -}}
{{- else -}}
    {{- printf "elasticsearch-password" -}}
{{- end -}}
{{- end -}}

{{/*
Inject extra environment vars in the format key:value, if populated
*/}}
{{- define "cycloid.extraEnvVars" -}}
{{- if .extraEnvVars -}}
{{- range $key, $value := .extraEnvVars }}
- name: {{ printf "%s" $key | replace "." "_" | upper | quote }}
  value: {{ $value | quote }}
{{- end }}
{{- end -}}
{{- end -}}

{{/*
Inject extra environment populated by secrets, if populated
*/}}
{{- define "cycloid.extraSecretEnvVars" -}}
{{- if .extraSecretEnvVars -}}
{{- range .extraSecretEnvVars }}
- name: {{ .envName }}
  valueFrom:
   secretKeyRef:
     name: {{ .secretName }}
     key: {{ .secretKey }}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Inject extra environment populated by configmaps, if populated
*/}}
{{- define "cycloid.extraConfigMapEnvVars" -}}
{{- if .extraConfigMapEnvVars -}}
{{- range .extraConfigMapEnvVars }}
- name: {{ .envName }}
  valueFrom:
   configMapKeyRef:
     name: {{ .configMapName }}
     key: {{ .configMapKey }}
{{- end -}}
{{- end -}}
{{- end -}}


{{/*
========
Backend
========
*/}}

{{/*
Expand the name of the chart.
*/}}
{{- define "backend.name" -}}
{{- default .Chart.Name .Values.backend.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "backend.fullname" -}}
{{- if .Values.backend.fullnameOverride }}
{{- .Values.backend.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.backend.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "backend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "backend.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "backendTaskManager.selectorLabels" -}}
app.kubernetes.io/name: {{ printf "%s-task-manager" (include "backend.name" .) }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "backend.serviceAccountName" -}}
{{- if .Values.backend.serviceAccount.create }}
{{- default (include "backend.fullname" .) .Values.backend.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.backend.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Set's the affinity for pod placement
*/}}
{{- define "backend.affinity" -}}
  {{- if .Values.backend.affinity }}
      affinity:
        {{ $tp := typeOf .Values.backend.affinity }}
        {{- if eq $tp "string" }}
          {{- tpl .Values.backend.affinity . | nindent 8 | trim }}
        {{- else }}
          {{- toYaml .Values.backend.affinity | nindent 8 }}
        {{- end }}
  {{ end }}
{{- end -}}

{{/*
Sets the toleration for pod placement
*/}}
{{- define "backend.tolerations" -}}
  {{- if .Values.backend.tolerations }}
      tolerations:
      {{- $tp := typeOf .Values.backend.tolerations }}
      {{- if eq $tp "string" }}
        {{ tpl .Values.backend.tolerations . | nindent 8 | trim }}
      {{- else }}
        {{- toYaml .Values.backend.tolerations | nindent 8 }}
      {{- end }}
  {{- end }}
{{- end -}}

{{/*
Set's the node selector for pod placement
*/}}
{{- define "backend.nodeselector" -}}
  {{- if .Values.backend.nodeSelector }}
      nodeSelector:
      {{- $tp := typeOf .Values.backend.nodeSelector }}
      {{- if eq $tp "string" }}
        {{ tpl .Values.backend.nodeSelector . | nindent 8 | trim }}
      {{- else }}
        {{- toYaml .Values.backend.nodeSelector | nindent 8 }}
      {{- end }}
  {{- end }}
{{- end -}}

{{/*
Iterates over any
extra volumes the user may have specified.
*/}}
{{- define "backend.volumes" -}}
      volumes:
        - name: git-clone-dir
          emptyDir: {}
      {{- if .Values.backend.volumes }}
        {{- toYaml .Values.backend.volumes | nindent 8 }}
      {{- end }}
      {{- if and .Values.extraCaCertificates.enabled .Values.extraCaCertificates.certs }}
        - name: extra-ca-certificates
          configMap:
            name: {{ printf "%s-extra-ca" (include "cycloid.name" .) | trunc 63 | trimSuffix "-" }}
      {{- end }}
      {{- if .Values.backend.outboundClientCertificates }}
        {{- /* The mapping comes from the pod's own annotation: each pod keeps the one it
        was created with, in step with the Secrets it mounts, until it is replaced */}}
        - name: outbound-client-certificates
          downwardAPI:
            items:
              - path: certificates.yaml
                fieldRef:
                  fieldPath: {{ printf "metadata.annotations['%s']" (include "backend.outboundClientCertificates.annotation" .) }}
        {{- range $i, $secretName := (include "backend.outboundClientCertificates.secretNames" . | fromJsonArray) }}
        - name: outbound-client-cert-{{ $i }}
          secret:
            secretName: {{ $secretName | quote }}
        {{- end }}
      {{- end }}
      {{- with (include "cycloid.redisClientCertVolume" .) }}
        {{- . | trim | nindent 8 }}
      {{- end }}
{{- end -}}

{{/*
Set's which additional volumes should be mounted to the container.
*/}}
{{- define "backend.mounts" -}}
          volumeMounts:
            - name: git-clone-dir
              mountPath: /tmp/yd-git-clones
          {{- if .Values.backend.volumeMounts }}
          {{- toYaml .Values.backend.volumeMounts | nindent 12 }}
          {{- end }}
          {{- if and .Values.extraCaCertificates.enabled .Values.extraCaCertificates.certs }}
            - name: extra-ca-certificates
              mountPath: /usr/local/share/ca-certificates
              readOnly: true
          {{- end }}
{{- end -}}

{{/*
Mounts of the outbound client certificates, added after backend.mounts in the
containers calling the values_ref hosts only (not in the migrations).
*/}}
{{- define "backend.outboundClientCertificates.mounts" -}}
{{- if .Values.backend.outboundClientCertificates }}
            - name: outbound-client-certificates
              mountPath: /etc/cycloid/outbound-client-certificates
              readOnly: true
            {{- /* No subPath: a Secret mounted with one is never refreshed by kubelet */}}
            {{- range $i, $secretName := (include "backend.outboundClientCertificates.secretNames" . | fromJsonArray) }}
            - name: outbound-client-cert-{{ $i }}
              mountPath: /etc/cycloid/outbound-client-certs/{{ $secretName }}
              readOnly: true
            {{- end }}
{{- end }}
{{- end -}}

{{/*
Pod annotation holding the file mapping hosts to the outbound client certificates.
*/}}
{{- define "backend.outboundClientCertificates.annotation" -}}
cycloid.io/outbound-client-certificates
{{- end -}}

{{/*
Names of the Secrets of the outbound client certificates, each once, as a JSON list.
*/}}
{{- define "backend.outboundClientCertificates.secretNames" -}}
{{- $names := list -}}
{{- range $i, $entry := .Values.backend.outboundClientCertificates -}}
{{- $names = append $names (required (printf "backend.outboundClientCertificates[%d].secretName is required" $i) $entry.secretName | toString) -}}
{{- end -}}
{{- $names | uniq | toJson -}}
{{- end -}}

{{/*
Content of the file given to the backend with OUTBOUND_CLIENT_CERTIFICATES_FILE.
*/}}
{{- define "backend.outboundClientCertificates.file" -}}
{{- range $i, $entry := .Values.backend.outboundClientCertificates }}
{{- $secretName := required (printf "backend.outboundClientCertificates[%d].secretName is required" $i) $entry.secretName | toString }}
- name: {{ printf "%s-%d" $secretName $i | quote }}
  hosts:
  {{- range (required (printf "backend.outboundClientCertificates[%d].hosts is required" $i) $entry.hosts) }}
    - {{ . | quote }}
  {{- end }}
  scopes:
  {{- range ($entry.scopes | default (list "forms_values_ref")) }}
    - {{ . | quote }}
  {{- end }}
  cert_file: {{ printf "/etc/cycloid/outbound-client-certs/%s/tls.crt" $secretName | quote }}
  key_file: {{ printf "/etc/cycloid/outbound-client-certs/%s/tls.key" $secretName | quote }}
{{- end }}
{{- end -}}

{{/*
Return the Backend Secret Name
*/}}
{{- define "backend.backendSecretName" -}}
{{- if .Values.backend.existingSecret -}}
    {{- printf "%s" .Values.backend.existingSecret -}}
{{- else -}}
    {{- printf "%s" (include "backend.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{/*
Iterates over any
extra volumes the user may have specified.
*/}}
{{- define "backend.cronjob.volumes" -}}
  {{- $redisCert := include "cycloid.redisClientCertVolume" . -}}
  {{- if or .Values.backend.volumes $redisCert }}
          volumes:
    {{- if .Values.backend.volumes }}
            {{- toYaml .Values.backend.volumes | nindent 12 }}
    {{- end }}
    {{- if $redisCert }}
            {{- $redisCert | trim | nindent 12 }}
    {{- end }}
  {{- end }}
{{- end -}}

{{/*
Set's which additional volumes should be mounted to the container.
*/}}
{{- define "backend.cronjob.mounts" -}}
  {{- $redisCert := include "cycloid.redisClientCertMount" . -}}
  {{- if or .Values.backend.volumeMounts $redisCert }}
              volumeMounts:
    {{- if .Values.backend.volumeMounts }}
                {{- toYaml .Values.backend.volumeMounts | nindent 16 }}
    {{- end }}
    {{- if $redisCert }}
                {{- $redisCert | trim | nindent 16 }}
    {{- end }}
  {{- end }}
{{- end -}}


{{/*
========
Frontend
========
*/}}

{{/*
Expand the name of the chart.
*/}}
{{- define "frontend.name" -}}
{{- default .Chart.Name .Values.frontend.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "frontend.fullname" -}}
{{- if .Values.frontend.fullnameOverride }}
{{- .Values.frontend.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.frontend.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "frontend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "frontend.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "frontend.serviceAccountName" -}}
{{- if .Values.frontend.serviceAccount.create }}
{{- default (include "frontend.fullname" .) .Values.frontend.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.frontend.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Set's the affinity for pod placement
*/}}
{{- define "frontend.affinity" -}}
  {{- if .Values.frontend.affinity }}
      affinity:
        {{ $tp := typeOf .Values.frontend.affinity }}
        {{- if eq $tp "string" }}
          {{- tpl .Values.frontend.affinity . | nindent 8 | trim }}
        {{- else }}
          {{- toYaml .Values.frontend.affinity | nindent 8 }}
        {{- end }}
  {{ end }}
{{- end -}}

{{/*
Sets the toleration for pod placement
*/}}
{{- define "frontend.tolerations" -}}
  {{- if .Values.frontend.tolerations }}
      tolerations:
      {{- $tp := typeOf .Values.frontend.tolerations }}
      {{- if eq $tp "string" }}
        {{ tpl .Values.frontend.tolerations . | nindent 8 | trim }}
      {{- else }}
        {{- toYaml .Values.frontend.tolerations | nindent 8 }}
      {{- end }}
  {{- end }}
{{- end -}}

{{/*
Set's the node selector for pod placement
*/}}
{{- define "frontend.nodeselector" -}}
  {{- if .Values.frontend.nodeSelector }}
      nodeSelector:
      {{- $tp := typeOf .Values.frontend.nodeSelector }}
      {{- if eq $tp "string" }}
        {{ tpl .Values.frontend.nodeSelector . | nindent 8 | trim }}
      {{- else }}
        {{- toYaml .Values.frontend.nodeSelector | nindent 8 }}
      {{- end }}
  {{- end }}
{{- end -}}

{{/*
Inject extra environment vars in the format key:value, if populated
*/}}
{{- define "frontend.extraEnvVars" -}}
{{- if .extraEnvVars -}}
{{- range $key, $value := .extraEnvVars }}
- name: {{ printf "%s" $key | replace "." "_" | upper | quote }}
  value: {{ $value | quote }}
{{- end }}
{{- end -}}
{{- end -}}

{{/*
Inject extra environment populated by secrets, if populated
*/}}
{{- define "frontend.extraSecretEnvVars" -}}
{{- if .extraSecretEnvVars -}}
{{- range .extraSecretEnvVars }}
- name: {{ .envName }}
  valueFrom:
   secretKeyRef:
     name: {{ .secretName }}
     key: {{ .secretKey }}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Inject extra environment populated by configmaps, if populated
*/}}
{{- define "frontend.extraConfigMapEnvVars" -}}
{{- if .extraConfigMapEnvVars -}}
{{- range .extraConfigMapEnvVars }}
- name: {{ .envName }}
  valueFrom:
   configMapKeyRef:
     name: {{ .configMapName }}
     key: {{ .configMapKey }}
{{- end -}}
{{- end -}}
{{- end -}}


{{/*
========
Plugins
========
*/}}

{{/*
Return the Plugins Docker Registry fullname
*/}}
{{- define "plugins.dockerRegistry.fullname" -}}
{{- printf "%s-docker-registry" (include "cycloid.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Return the Plugins Registry fullname
*/}}
{{- define "plugins.pluginRegistry.fullname" -}}
{{- printf "%s-plugin-registry" (include "cycloid.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Return the Plugins Manager fullname
*/}}
{{- define "plugins.pluginManager.fullname" -}}
{{- printf "%s-plugin-manager" (include "cycloid.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Return the Plugins Docker Registry Secret name
*/}}
{{- define "plugins.dockerRegistry.secretName" -}}
{{- if .Values.plugins.dockerRegistry.existingSecret -}}
    {{- printf "%s" .Values.plugins.dockerRegistry.existingSecret -}}
{{- else -}}
    {{- printf "%s-docker-registry" (include "cycloid.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end }}

{{/*
Return the Plugins Docker Registry Pull Secret name
*/}}
{{- define "plugins.dockerRegistry.pullSecretName" -}}
{{- if .Values.plugins.dockerRegistry.existingPullSecret -}}
    {{- printf "%s" .Values.plugins.dockerRegistry.existingPullSecret -}}
{{- else -}}
    {{- printf "%s-docker-registry-pull" (include "cycloid.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end }}

{{/*
Return the Plugins Secret name (kept for backward compatibility)
*/}}
{{- define "plugins.secretName" -}}
{{- include "plugins.dockerRegistry.secretName" . }}
{{- end }}

{{/*
Return the AI Secret Name
*/}}
{{- define "ai.secretName" -}}
{{- if .Values.ai.existingSecret -}}
    {{- printf "%s" .Values.ai.existingSecret -}}
{{- else -}}
    {{- printf "%s-ai" (include "cycloid.fullname" .) -}}
{{- end -}}
{{- end -}}


{{/*
Docker Registry selector labels
*/}}
{{- define "plugins.dockerRegistry.selectorLabels" -}}
app.kubernetes.io/name: {{ include "plugins.dockerRegistry.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Plugin Registry selector labels
*/}}
{{- define "plugins.pluginRegistry.selectorLabels" -}}
app.kubernetes.io/name: {{ include "plugins.pluginRegistry.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Plugin Manager selector labels
*/}}
{{- define "plugins.pluginManager.selectorLabels" -}}
app.kubernetes.io/name: {{ include "plugins.pluginManager.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}


{{/*
Return the REGISTRY_URI for the bundled docker-registry.
When the ingress is enabled (k8s runtime), use the ingress host.
Otherwise, use the internal service name (CRI runtime).
*/}}
{{- define "plugins.dockerRegistry.registryURI" -}}
{{- if and .Values.plugins.dockerRegistry.ingress.enabled (eq .Values.plugins.deploymentRuntime "k8s") -}}
{{- (index .Values.plugins.dockerRegistry.ingress.hosts 0).host -}}
{{- else -}}
{{- printf "%s:5000" (include "plugins.dockerRegistry.fullname" .) -}}
{{- end -}}
{{- end }}

{{/*
Gateway API HTTPRoute for one component, alongside (or instead of) its Ingress.
Params (dict):
  root           the chart root context ($)
  cfg            the component's httpRoute values
  name           HTTPRoute name
  service, port  backend Service and port
  selectorLabels the component's selector labels (rendered YAML string)
  ingressHosts   the component's ingress.hosts, used when cfg.hostnames is empty
Every rule sends its matches to the component Service, except a rule with a
RequestRedirect filter (Gateway API refuses backendRefs there). With no rules,
one PathPrefix "/" rule is rendered, with cfg.timeouts when set.
*/}}
{{- define "cycloid.httpRoute" -}}
{{- $cfg := .cfg -}}
{{- if not $cfg.parentRefs -}}
{{- fail (printf "%s: httpRoute.parentRefs is required when httpRoute.enabled is true" .name) -}}
{{- end -}}
{{- $labels := mustMergeOverwrite (include "cycloid.labels" .root | fromYaml) (.selectorLabels | fromYaml) (.root.Values.commonLabels | default dict) ($cfg.labels | default dict) -}}
{{- $annotations := mustMergeOverwrite dict (.root.Values.commonAnnotations | default dict) ($cfg.annotations | default dict) -}}
{{- $hostnames := $cfg.hostnames -}}
{{- if not $hostnames -}}
{{- $hostnames = list -}}
{{- range .ingressHosts }}{{- $hostnames = append $hostnames .host }}{{- end -}}
{{- end -}}
{{- $rules := $cfg.rules -}}
{{- if not $rules -}}
{{- $rule := dict "matches" (list (dict "path" (dict "type" "PathPrefix" "value" "/"))) -}}
{{- with $cfg.timeouts }}{{- $_ := set $rule "timeouts" . }}{{- end -}}
{{- $rules = list $rule -}}
{{- end -}}
apiVersion: {{ $cfg.apiVersion | default "gateway.networking.k8s.io/v1" }}
kind: HTTPRoute
metadata:
  name: {{ .name }}
  namespace: {{ .root.Release.Namespace }}
  labels:
    {{- toYaml $labels | nindent 4 }}
  {{- with $annotations }}
  annotations:
    {{- toYaml . | nindent 4 }}
  {{- end }}
spec:
  parentRefs:
    {{- toYaml $cfg.parentRefs | nindent 4 }}
  {{- with $hostnames }}
  hostnames:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  rules:
    {{- range $rules }}
    - {{- with .name }}
      name: {{ . }}
      {{- end }}
      {{- with .matches }}
      matches:
        {{- toYaml . | nindent 8 }}
      {{- end }}
      {{- with .filters }}
      filters:
        {{- toYaml . | nindent 8 }}
      {{- end }}
      {{- with .timeouts }}
      timeouts:
        {{- toYaml . | nindent 8 }}
      {{- end }}
      {{- $redirect := false }}
      {{- range .filters }}{{- if eq (.type | default "") "RequestRedirect" }}{{- $redirect = true }}{{- end }}{{- end }}
      {{- if not $redirect }}
      backendRefs:
        - name: {{ $.service }}
          port: {{ $.port }}
      {{- end }}
    {{- end }}
{{- end -}}
