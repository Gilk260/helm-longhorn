# longhorn

![Version: 0.3.0](https://img.shields.io/badge/Version-0.3.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square)

Longhorn distributed storage plus a Traefik IngressRoute for its UI

**Homepage:** <https://github.com/Gilk260/helm-longhorn>

## Usage

Consumed from git by tag (no Helm repository). Argo CD source:

```yaml
repoURL: https://github.com/Gilk260/helm-longhorn
path: .
targetRevision: v0.3.0
```

Longhorn values go under `longhorn:`.

## Bumping Longhorn

Change the dependency version in `Chart.yaml`, run `helm dependency update .`, commit `Chart.lock`,
bump the chart `version`, and tag `v<version>` after merge. Read the Longhorn upgrade notes first:
Longhorn only supports upgrading one minor version at a time.

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| Gilk | <Gilk260@gmail.com> |  |

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://charts.longhorn.io | longhorn | 1.7.3 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| extraStorageClasses | list | `[]` | Extra Longhorn StorageClasses, next to the default `longhorn` class of the dependency. Keys: `name`, `parameters` (Longhorn StorageClass parameters, `numberOfReplicas` required), `reclaimPolicy` (Delete), `volumeBindingMode` (Immediate), `allowVolumeExpansion` (true). Example: `[{name: longhorn-hdd, parameters: {numberOfReplicas: 1, diskSelector: hdd}}]` |
| ingress.enabled | bool | `false` | Create a Traefik IngressRoute for the Longhorn UI. |
| ingress.host | string | `""` | Hostname of the Longhorn UI (required when enabled). |
| ingress.servicePort | int | `80` | Port of the longhorn-frontend Service. |
| longhorn | object | `{}` | Values passed to the longhorn dependency. See the upstream chart. |
| namespaces | object | `{}` | Namespaces for shared volumes, keyed by name. Keys: `labels`, `annotations`. Argo CD never deletes nor prunes them (`argocd.argoproj.io/sync-options: Delete=false,Prune=false`, overridable through `annotations`). Example: `{media: {}}` |
| sharedVolumes | object | `{}` | Volumes shared between apps, keyed by claim name: apps mount them by `claimName`. Keys: `namespace` (required), `size` (required), `storageClassName` (cluster default when unset), `accessModes` ([ReadWriteOnce]), `labels`, `annotations`. Argo CD never deletes nor prunes them, as for `namespaces`. A null entry renders nothing. Example: `{media-data: {namespace: media, storageClassName: longhorn-hdd, size: 500Gi}}` |

## License

Apache License 2.0. See [LICENSE](LICENSE).
