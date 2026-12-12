{{/*
Annotations of a shared resource: Argo CD never deletes nor prunes it, so removing the
entry or the whole app keeps the data. Annotations set on the entry override these.
*/}}
{{- define "longhorn.sharedAnnotations" -}}
{{- $defaults := dict "argocd.argoproj.io/sync-options" "Delete=false,Prune=false" -}}
{{- toYaml (merge (deepCopy (. | default dict)) $defaults) -}}
{{- end }}
