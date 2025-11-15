{{- define "service-a.name" -}}
{{- default .Chart.Name .Values.nameOverride -}}
{{- end -}}
{{- define "service-a.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "service-a.name" .) -}}
{{- end -}}