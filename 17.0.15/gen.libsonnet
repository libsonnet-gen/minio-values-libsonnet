{
  auth: {
    // Use existing secret for credentials details (`auth.rootUser` and `auth.rootPassword` will be ignored and picked up from this secret).
    //
    // Default: `""`
    withExistingSecret(existingSecret): { auth+: { existingSecret: existingSecret } },
    // Force root credentials (user and password) to be reconfigured every time they change in the secrets
    //
    // Default: `false`
    withForceNewKeys(forceNewKeys): { auth+: { forceNewKeys: forceNewKeys } },
    // Force users to specify required passwords
    //
    // Default: `false`
    withForcePassword(forcePassword): { auth+: { forcePassword: forcePassword } },
    // Password for MinIO&reg; root user
    //
    // Default: `""`
    withRootPassword(rootPassword): { auth+: { rootPassword: rootPassword } },
    // Key where the MINIO_ROOT_USER password is being stored inside the existing secret `auth.existingSecret`
    //
    // Default: `""`
    withRootPasswordSecretKey(rootPasswordSecretKey): { auth+: { rootPasswordSecretKey: rootPasswordSecretKey } },
    // MinIO&reg; root username
    //
    // Default: `"admin"`
    withRootUser(rootUser): { auth+: { rootUser: rootUser } },
    // Key where the MINIO_ROOT_USER username is being stored inside the existing secret `auth.existingSecret`
    //
    // Default: `""`
    withRootUserSecretKey(rootUserSecretKey): { auth+: { rootUserSecretKey: rootUserSecretKey } },
    // Mount credentials as a files instead of using an environment variable
    //
    // Default: `true`
    withUsePasswordFiles(usePasswordFiles): { auth+: { usePasswordFiles: usePasswordFiles } },
    // Uses a secret to mount the credential files.
    //
    // Default: `true`
    withUseSecret(useSecret): { auth+: { useSecret: useSecret } },
  },
  autoscaling: {
    vpa: {
      // Transforms each element using the function f.
      mapControlledResources(f): { autoscaling+: { vpa+: { controlledResources: std.map(f, super.controlledResources) } } },
      updatePolicy: {
        // Autoscaling update policy
        //
        // Default: `"Auto"`
        withUpdateMode(updateMode): { autoscaling+: { vpa+: { updatePolicy+: { updateMode: updateMode } } } },
      },
      // Annotations for VPA resource
      withAnnotations(annotations): { autoscaling+: { vpa+: { annotations: annotations } } },
      // Annotations for VPA resource
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { autoscaling+: { vpa+: { annotations+: annotations } } },
      // VPA List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
      withControlledResources(controlledResources): { autoscaling+: { vpa+: { controlledResources: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } } },
      // VPA List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
      //
      // **Note:** This function appends passed data to existing values
      withControlledResourcesMixin(controlledResources): { autoscaling+: { vpa+: { controlledResources+: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } } },
      // Enable VPA for MinIO&reg; pods
      //
      // Default: `false`
      withEnabled(enabled): { autoscaling+: { vpa+: { enabled: enabled } } },
      // VPA Max allowed resources for the pod
      withMaxAllowed(maxAllowed): { autoscaling+: { vpa+: { maxAllowed: maxAllowed } } },
      // VPA Max allowed resources for the pod
      //
      // **Note:** This function merges passed data with existing values
      withMaxAllowedMixin(maxAllowed): { autoscaling+: { vpa+: { maxAllowed+: maxAllowed } } },
      // VPA Min allowed resources for the pod
      withMinAllowed(minAllowed): { autoscaling+: { vpa+: { minAllowed: minAllowed } } },
      // VPA Min allowed resources for the pod
      //
      // **Note:** This function merges passed data with existing values
      withMinAllowedMixin(minAllowed): { autoscaling+: { vpa+: { minAllowed+: minAllowed } } },
      withUpdatePolicy(updatePolicy): { autoscaling+: { vpa+: { updatePolicy: updatePolicy } } },
      // **Note:** This function merges passed data with existing values
      withUpdatePolicyMixin(updatePolicy): { autoscaling+: { vpa+: { updatePolicy+: updatePolicy } } },
    },
    withVpa(vpa): { autoscaling+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { autoscaling+: { vpa+: vpa } },
  },
  clientImage: {
    // MinIO&reg; Client image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { clientImage+: { digest: digest } },
    // [default: REGISTRY_NAME] MinIO&reg; Client image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { clientImage+: { registry: registry } },
    // [default: REPOSITORY_NAME/minio-client] MinIO&reg; Client image repository
    //
    // Default: `"bitnami/minio-client"`
    withRepository(repository): { clientImage+: { repository: repository } },
    // Default: `"2025.7.16-debian-12-r0"`
    withTag(tag): { clientImage+: { tag: tag } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  console: {
    autoscaling: {
      hpa: {
        // Enable HPA for MinIO&reg; Console pods
        //
        // Default: `false`
        withEnabled(enabled): { console+: { autoscaling+: { hpa+: { enabled: enabled } } } },
        // Maximum number of replicas
        //
        // Default: `""`
        withMaxReplicas(maxReplicas): { console+: { autoscaling+: { hpa+: { maxReplicas: maxReplicas } } } },
        // Minimum number of replicas
        //
        // Default: `""`
        withMinReplicas(minReplicas): { console+: { autoscaling+: { hpa+: { minReplicas: minReplicas } } } },
        // Target CPU utilization percentage
        //
        // Default: `""`
        withTargetCPU(targetCPU): { console+: { autoscaling+: { hpa+: { targetCPU: targetCPU } } } },
        // Target Memory utilization percentage
        //
        // Default: `""`
        withTargetMemory(targetMemory): { console+: { autoscaling+: { hpa+: { targetMemory: targetMemory } } } },
      },
      vpa: {
        // Transforms each element using the function f.
        mapControlledResources(f): { console+: { autoscaling+: { vpa+: { controlledResources: std.map(f, super.controlledResources) } } } },
        updatePolicy: {
          // Autoscaling update policy
          //
          // Default: `"Auto"`
          withUpdateMode(updateMode): { console+: { autoscaling+: { vpa+: { updatePolicy+: { updateMode: updateMode } } } } },
        },
        // Annotations for VPA resource
        withAnnotations(annotations): { console+: { autoscaling+: { vpa+: { annotations: annotations } } } },
        // Annotations for VPA resource
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { console+: { autoscaling+: { vpa+: { annotations+: annotations } } } },
        // VPA List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
        withControlledResources(controlledResources): { console+: { autoscaling+: { vpa+: { controlledResources: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } } } },
        // VPA List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
        //
        // **Note:** This function appends passed data to existing values
        withControlledResourcesMixin(controlledResources): { console+: { autoscaling+: { vpa+: { controlledResources+: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } } } },
        // Enable VPA for MinIO&reg; Console pods
        //
        // Default: `false`
        withEnabled(enabled): { console+: { autoscaling+: { vpa+: { enabled: enabled } } } },
        // VPA Max allowed resources for the pod
        withMaxAllowed(maxAllowed): { console+: { autoscaling+: { vpa+: { maxAllowed: maxAllowed } } } },
        // VPA Max allowed resources for the pod
        //
        // **Note:** This function merges passed data with existing values
        withMaxAllowedMixin(maxAllowed): { console+: { autoscaling+: { vpa+: { maxAllowed+: maxAllowed } } } },
        // VPA Min allowed resources for the pod
        withMinAllowed(minAllowed): { console+: { autoscaling+: { vpa+: { minAllowed: minAllowed } } } },
        // VPA Min allowed resources for the pod
        //
        // **Note:** This function merges passed data with existing values
        withMinAllowedMixin(minAllowed): { console+: { autoscaling+: { vpa+: { minAllowed+: minAllowed } } } },
        withUpdatePolicy(updatePolicy): { console+: { autoscaling+: { vpa+: { updatePolicy: updatePolicy } } } },
        // **Note:** This function merges passed data with existing values
        withUpdatePolicyMixin(updatePolicy): { console+: { autoscaling+: { vpa+: { updatePolicy+: updatePolicy } } } },
      },
      withHpa(hpa): { console+: { autoscaling+: { hpa: hpa } } },
      // **Note:** This function merges passed data with existing values
      withHpaMixin(hpa): { console+: { autoscaling+: { hpa+: hpa } } },
      withVpa(vpa): { console+: { autoscaling+: { vpa: vpa } } },
      // **Note:** This function merges passed data with existing values
      withVpaMixin(vpa): { console+: { autoscaling+: { vpa+: vpa } } },
    },
    containerPorts: {
      // MinIO&reg; Console HTTP container port
      //
      // Default: `9090`
      withHttp(http): { console+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { console+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped in MinIO&reg; Console container
        withDrop(drop): { console+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped in MinIO&reg; Console container
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { console+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set seccomp profile in MinIO&reg; Console container
        //
        // Default: `"RuntimeDefault"`
        withType(type): { console+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set allowPrivilegeEscalation in MinIO&reg; Console container' Security Context
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { console+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { console+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { console+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled MinIO&reg; Console container' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { console+: { containerSecurityContext+: { enabled: enabled } } },
      // Set privileged in MinIO&reg; Console container' Security Context
      //
      // Default: `false`
      withPrivileged(privileged): { console+: { containerSecurityContext+: { privileged: privileged } } },
      // Set readOnlyRootFilesystem in MinIO&reg; Console container' Security Context
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { console+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set runAsGroup in MinIO&reg; Console container' Security Context
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { console+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set runAsNonRoot in MinIO&reg; Console container' Security Context
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { console+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set runAsUser in MinIO&reg; Console container' Security Context
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { console+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in MinIO&reg; Console container
      withSeLinuxOptions(seLinuxOptions): { console+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in MinIO&reg; Console container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { console+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { console+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { console+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { console+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // MinIO&reg; Console image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag image tag (immutable tags are recommended)
      //
      // Default: `""`
      withDigest(digest): { console+: { image+: { digest: digest } } },
      // MinIO&reg; Console image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { console+: { image+: { pullPolicy: pullPolicy } } },
      // MinIO&reg; Console image pull secrets
      withPullSecrets(pullSecrets): { console+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // MinIO&reg; Console image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { console+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] MinIO&reg; Console image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { console+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/minio-object-browser] MinIO&reg; Console image repository
      //
      // Default: `"bitnami/minio-object-browser"`
      withRepository(repository): { console+: { image+: { repository: repository } } },
      // Default: `"2.0.2-debian-12-r1"`
      withTag(tag): { console+: { image+: { tag: tag } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { console+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraPaths(f): { console+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { console+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { console+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { console+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate auto-generation, place here your cert-manager annotations.
      withAnnotations(annotations): { console+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate auto-generation, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { console+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { console+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource for MinIO&reg; Console
      //
      // Default: `false`
      withEnabled(enabled): { console+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { console+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { console+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Any additional paths that may need to be added to the ingress under the main host
      withExtraPaths(extraPaths): { console+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Any additional paths that may need to be added to the ingress under the main host
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { console+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { console+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { console+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { console+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { console+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Default host for the ingress resource
      //
      // Default: `"minio.local"`
      withHostname(hostname): { console+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { console+: { ingress+: { ingressClassName: ingressClassName } } },
      // The Path to MinIO&reg; Console. You may need to set this to '/*' in order to use this with ALB ingress controllers.
      //
      // Default: `"/"`
      withPath(path): { console+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { console+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { console+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { console+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { console+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { console+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on MinIO&reg; Console containers
      //
      // Default: `true`
      withEnabled(enabled): { console+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { console+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { console+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { console+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { console+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { console+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { console+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { console+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraContainerPorts(f): { console+: { extraContainerPorts: std.map(f, super.extraContainerPorts) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { console+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { console+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { console+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { console+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { console+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { console+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { console+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { console+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { console+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { console+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Allow access from pods with client label set to "true". Ignored if `console.networkPolicy.allowExternal` is true.
      //
      // Default: `true`
      withAddExternalClientAccess(addExternalClientAccess): { console+: { networkPolicy+: { addExternalClientAccess: addExternalClientAccess } } },
      // Don't require server label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { console+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { console+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Enable creation of NetworkPolicy for MinIO&reg; Console
      //
      // Default: `true`
      withEnabled(enabled): { console+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { console+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { console+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { console+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { console+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces. Ignored if `console.networkPolicy.allowExternal` is true.
      withIngressNSMatchLabels(ingressNSMatchLabels): { console+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces. Ignored if `console.networkPolicy.allowExternal` is true.
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { console+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces. Ignored if `console.networkPolicy.allowExternal` is true.
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { console+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces. Ignored if `console.networkPolicy.allowExternal` is true.
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { console+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
      // [object] Labels to match to allow traffic from other pods. Ignored if `console.networkPolicy.allowExternal` is true.
      withIngressPodMatchLabels(ingressPodMatchLabels): { console+: { networkPolicy+: { ingressPodMatchLabels: ingressPodMatchLabels } } },
      // [object] Labels to match to allow traffic from other pods. Ignored if `console.networkPolicy.allowExternal` is true.
      //
      // **Note:** This function merges passed data with existing values
      withIngressPodMatchLabelsMixin(ingressPodMatchLabels): { console+: { networkPolicy+: { ingressPodMatchLabels+: ingressPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { console+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Node label key to match. Ignored if `console.affinity` is set
      //
      // Default: `""`
      withKey(key): { console+: { nodeAffinityPreset+: { key: key } } },
      // Node affinity preset type. Ignored if `console.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { console+: { nodeAffinityPreset+: { type: type } } },
      // Node label values to match. Ignored if `console.affinity` is set
      withValues(values): { console+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Node label values to match. Ignored if `console.affinity` is set
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { console+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation
      //
      // Default: `true`
      withCreate(create): { console+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `console.pdb.minAvailable` and `console.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { console+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { console+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { console+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { console+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable MinIO&reg; Console pods' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { console+: { podSecurityContext+: { enabled: enabled } } },
      // Set fsGroup in MinIO&reg; Console pods' Security Context
      //
      // Default: `1001`
      withFsGroup(fsGroup): { console+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy for MinIO&reg; Console pods
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { console+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups for MinIO&reg; Console pods
      withSupplementalGroups(supplementalGroups): { console+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups for MinIO&reg; Console pods
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { console+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface for MinIO&reg; Console pods
      withSysctls(sysctls): { console+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface for MinIO&reg; Console pods
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { console+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on MinIO&reg; Console containers
      //
      // Default: `true`
      withEnabled(enabled): { console+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { console+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { console+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { console+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { console+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { console+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { console+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { console+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the MinIO&reg; Console HTTP nodePort value
        //
        // Default: `""`
        withHttp(http): { console+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // MinIO&reg; Console HTTP service port
        //
        // Default: `9090`
        withHttp(http): { console+: { service+: { ports+: { http: http } } } },
      },
      // Annotations for MinIO&reg; Console service
      withAnnotations(annotations): { console+: { service+: { annotations: annotations } } },
      // Annotations for MinIO&reg; Console service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { console+: { service+: { annotations+: annotations } } },
      // Service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { console+: { service+: { clusterIP: clusterIP } } },
      // Enable client source IP preservation
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { console+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the service (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { console+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the service (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { console+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // loadBalancerIP if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { console+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Addresses that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { console+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Addresses that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { console+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { console+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { console+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { console+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { console+: { service+: { ports+: ports } } },
      // MinIO&reg; Console service type
      //
      // Default: `"ClusterIP"`
      withType(type): { console+: { service+: { type: type } } },
    },
    startupProbe: {
      // Enable startupProbe on MinIO&reg; Console containers
      //
      // Default: `false`
      withEnabled(enabled): { console+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `60`
      withFailureThreshold(failureThreshold): { console+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `0`
      withInitialDelaySeconds(initialDelaySeconds): { console+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { console+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { console+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { console+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // MinIO&reg; Console deployment strategy type
      //
      // Default: `"RollingUpdate"`
      withType(type): { console+: { updateStrategy+: { type: type } } },
    },
    // Affinity for MinIO&reg; Console pods assignment
    withAffinity(affinity): { console+: { affinity: affinity } },
    // Affinity for MinIO&reg; Console pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { console+: { affinity+: affinity } },
    // Override default MinIO&reg; Console container args (useful when using custom images)
    withArgs(args): { console+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default MinIO&reg; Console container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { console+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in MinIO&reg; Console pods
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { console+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { console+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { console+: { autoscaling+: autoscaling } },
    // Override default MinIO&reg; Console container command (useful when using custom images)
    withCommand(command): { console+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default MinIO&reg; Console container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { console+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerPorts(containerPorts): { console+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { console+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { console+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { console+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { console+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { console+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { console+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { console+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { console+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { console+: { customStartupProbe+: customStartupProbe } },
    // Annotations for MinIO&reg; Console deployment
    withDeploymentAnnotations(deploymentAnnotations): { console+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations for MinIO&reg; Console deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { console+: { deploymentAnnotations+: deploymentAnnotations } },
    // Enable MinIO&reg; Console
    //
    // Default: `true`
    withEnabled(enabled): { console+: { enabled: enabled } },
    // Optionally specify extra list of additional ports for MinIO&reg; Console containers
    withExtraContainerPorts(extraContainerPorts): { console+: { extraContainerPorts: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] } },
    // Optionally specify extra list of additional ports for MinIO&reg; Console containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainerPortsMixin(extraContainerPorts): { console+: { extraContainerPorts+: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] } },
    // Array with extra environment variables to add to MinIO&reg; Console containers
    withExtraEnvVars(extraEnvVars): { console+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for MinIO&reg; Console containers
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { console+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Array with extra environment variables to add to MinIO&reg; Console containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { console+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for MinIO&reg; Console containers
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { console+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Optionally specify extra list of additional volumeMounts for the MinIO&reg; Console containers
    withExtraVolumeMounts(extraVolumeMounts): { console+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the MinIO&reg; Console containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { console+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the MinIO&reg; Console pods
    withExtraVolumes(extraVolumes): { console+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the MinIO&reg; Console pods
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { console+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // MinIO&reg; Console pods host aliases
    withHostAliases(hostAliases): { console+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // MinIO&reg; Console pods host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { console+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withImage(image): { console+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { console+: { image+: image } },
    withIngress(ingress): { console+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { console+: { ingress+: ingress } },
    // Add additional init containers to the MinIO&reg; Console pods
    withInitContainers(initContainers): { console+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the MinIO&reg; Console pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { console+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for MinIO&reg; Console containers to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { console+: { lifecycleHooks: lifecycleHooks } },
    // for MinIO&reg; Console containers to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { console+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { console+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { console+: { livenessProbe+: livenessProbe } },
    withNetworkPolicy(networkPolicy): { console+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { console+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { console+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { console+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for MinIO&reg; Console pods assignment
    withNodeSelector(nodeSelector): { console+: { nodeSelector: nodeSelector } },
    // Node labels for MinIO&reg; Console pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { console+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { console+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { console+: { pdb+: pdb } },
    // Pod affinity preset. Ignored if `console.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { console+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for MinIO&reg; Console pods
    withPodAnnotations(podAnnotations): { console+: { podAnnotations: podAnnotations } },
    // Annotations for MinIO&reg; Console pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { console+: { podAnnotations+: podAnnotations } },
    // Pod anti-affinity preset. Ignored if `console.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { console+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for MinIO&reg; Console pods
    withPodLabels(podLabels): { console+: { podLabels: podLabels } },
    // Extra labels for MinIO&reg; Console pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { console+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { console+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { console+: { podSecurityContext+: podSecurityContext } },
    // MinIO&reg; Console pods' priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { console+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { console+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { console+: { readinessProbe+: readinessProbe } },
    // Number of MinIO&reg; Console replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { console+: { replicaCount: replicaCount } },
    // Set MinIO&reg; Console container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { console+: { resources: resources } },
    // Set MinIO&reg; Console container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { console+: { resources+: resources } },
    // Set MinIO&reg; Console container resources according to one common preset (allowed values: none, nano, small, medium, large, xlarge, 2xlarge). This is ignored if console.resources is set (console.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { console+: { resourcesPreset: resourcesPreset } },
    // Name of the k8s scheduler (other than default) for MinIO&reg; Console pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { console+: { schedulerName: schedulerName } },
    withService(service): { console+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { console+: { service+: service } },
    // Add additional sidecar containers to the MinIO&reg; Console pods
    withSidecars(sidecars): { console+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers to the MinIO&reg; Console pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { console+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { console+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { console+: { startupProbe+: startupProbe } },
    // Seconds MinIO&reg; Console pods need to terminate gracefully
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { console+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for MinIO&reg; Console pods assignment
    withTolerations(tolerations): { console+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for MinIO&reg; Console pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { console+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for MinIO&reg; Console pod assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { console+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for MinIO&reg; Console pod assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { console+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { console+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { console+: { updateStrategy+: updateStrategy } },
  },
  containerPorts: {
    // MinIO&reg; container port to open for MinIO&reg; API
    //
    // Default: `9000`
    withApi(api): { containerPorts+: { api: api } },
  },
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      // List of capabilities to be dropped
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // List of capabilities to be dropped
      //
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Set container's Security Context seccomp profile
      //
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Set container's Security Context allowPrivilegeEscalation
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Enabled containers' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
    // Set container's Security Context privileged
    //
    // Default: `false`
    withPrivileged(privileged): { containerSecurityContext+: { privileged: privileged } },
    // Set container's Security Context readOnlyRootFilesystem
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Set containers' Security Context runAsGroup
    //
    // Default: `1001`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Set container's Security Context runAsNonRoot
    //
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Set containers' Security Context runAsUser
    //
    // Default: `1001`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    // [object,nullable] Set SELinux options in container
    withSeLinuxOptions(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } },
    // [object,nullable] Set SELinux options in container
    //
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  defaultInitContainers: {
    volumePermissions: {
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // List of capabilities to be added in "volume-permissions" init-containers
          withAdd(add): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // List of capabilities to be added in "volume-permissions" init-containers
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // List of capabilities to be dropped in "volume-permissions" init-containers
          withDrop(drop): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // List of capabilities to be dropped in "volume-permissions" init-containers
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Set seccomp profile in "volume-permissions" init-containers
          //
          // Default: `"RuntimeDefault"`
          withType(type): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Set allowPrivilegeEscalation in "volume-permissions" init-containers' Security Context
        //
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Enabled "volume-permissions" init-containers' Security Context
        //
        // Default: `true`
        withEnabled(enabled): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { enabled: enabled } } } },
        // Set privileged in "volume-permissions" init-containers' Security Context
        //
        // Default: `false`
        withPrivileged(privileged): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { privileged: privileged } } } },
        // Set runAsUser in "volume-permissions" init-containers' Security Context
        //
        // Default: `0`
        withRunAsUser(runAsUser): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        // [object,nullable] Set SELinux options in "volume-permissions" init-containers
        withSeLinuxOptions(seLinuxOptions): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // [object,nullable] Set SELinux options in "volume-permissions" init-containers
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        withSeccompProfile(seccompProfile): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      image: {
        // Transforms each element using the function f.
        mapPullSecrets(f): { defaultInitContainers+: { volumePermissions+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } } },
        // "volume-permissions" init-containers' image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
        //
        // Default: `""`
        withDigest(digest): { defaultInitContainers+: { volumePermissions+: { image+: { digest: digest } } } },
        // "volume-permissions" init-containers' image pull policy
        //
        // Default: `"IfNotPresent"`
        withPullPolicy(pullPolicy): { defaultInitContainers+: { volumePermissions+: { image+: { pullPolicy: pullPolicy } } } },
        // "volume-permissions" init-containers' image pull secrets
        withPullSecrets(pullSecrets): { defaultInitContainers+: { volumePermissions+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } } },
        // "volume-permissions" init-containers' image pull secrets
        //
        // **Note:** This function appends passed data to existing values
        withPullSecretsMixin(pullSecrets): { defaultInitContainers+: { volumePermissions+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } } },
        // [default: REGISTRY_NAME] "volume-permissions" init-containers' image registry
        //
        // Default: `"docker.io"`
        withRegistry(registry): { defaultInitContainers+: { volumePermissions+: { image+: { registry: registry } } } },
        // [default: REPOSITORY_NAME/os-shell] "volume-permissions" init-containers' image repository
        //
        // Default: `"bitnami/os-shell"`
        withRepository(repository): { defaultInitContainers+: { volumePermissions+: { image+: { repository: repository } } } },
        // Default: `"12-debian-12-r49"`
        withTag(tag): { defaultInitContainers+: { volumePermissions+: { image+: { tag: tag } } } },
      },
      withContainerSecurityContext(containerSecurityContext): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { defaultInitContainers+: { volumePermissions+: { containerSecurityContext+: containerSecurityContext } } },
      // Enable init container that changes the owner and group of the persistent volume
      //
      // Default: `false`
      withEnabled(enabled): { defaultInitContainers+: { volumePermissions+: { enabled: enabled } } },
      withImage(image): { defaultInitContainers+: { volumePermissions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { defaultInitContainers+: { volumePermissions+: { image+: image } } },
      // Set MinIO&reg; "volume-permissions" init container requests and limits for different resources like CPU or memory (essential for production workloads)
      withResources(resources): { defaultInitContainers+: { volumePermissions+: { resources: resources } } },
      // Set MinIO&reg; "volume-permissions" init container requests and limits for different resources like CPU or memory (essential for production workloads)
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { defaultInitContainers+: { volumePermissions+: { resources+: resources } } },
      // Set MinIO&reg; "volume-permissions" init container resources according to one common preset (allowed values: none, nano, small, medium, large, xlarge, 2xlarge). This is ignored if defaultInitContainers.volumePermissions.resources is set (defaultInitContainers.volumePermissions.resources is recommended for production).
      //
      // Default: `"nano"`
      withResourcesPreset(resourcesPreset): { defaultInitContainers+: { volumePermissions+: { resourcesPreset: resourcesPreset } } },
    },
    withVolumePermissions(volumePermissions): { defaultInitContainers+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { defaultInitContainers+: { volumePermissions+: volumePermissions } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Specify if debug logs should be enabled
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // MinIO&reg; image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] MinIO&reg; image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/minio] MinIO&reg; image repository
    //
    // Default: `"bitnami/minio"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"2025.7.18-debian-12-r0"`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { ingress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { ingress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { ingress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { ingress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { ingress+: { secrets: std.map(f, super.secrets) } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Force Ingress API version (automatically detected if not set)
    //
    // Default: `""`
    withApiVersion(apiVersion): { ingress+: { apiVersion: apiVersion } },
    // Enable ingress controller resource for MinIO API
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // The list of additional hostnames to be covered with this ingress record.
    withExtraHosts(extraHosts): { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // The list of additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // Any additional paths that may need to be added to the ingress under the main host
    withExtraPaths(extraPaths): { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Any additional paths that may need to be added to the ingress under the main host
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Additional rules to be covered with this ingress record
    withExtraRules(extraRules): { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // Additional rules to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    withExtraTls(extraTls): { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Default host for the ingress resource
    //
    // Default: `"minio.local"`
    withHostname(hostname): { ingress+: { hostname: hostname } },
    // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // The Path to MinIO&reg;. You may need to set this to '/*' in order to use this with ALB ingress controllers.
    //
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    withSecrets(secrets): { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { ingress+: { selfSigned: selfSigned } },
    // Enable TLS configuration for the hostname defined at `ingress.hostname` parameter
    //
    // Default: `false`
    withTls(tls): { ingress+: { tls: tls } },
  },
  livenessProbe: {
    // Enable livenessProbe
    //
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    // Failure threshold for livenessProbe
    //
    // Default: `5`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for livenessProbe
    //
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for livenessProbe
    //
    // Default: `5`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for livenessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for livenessProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapApiVersions(f): { apiVersions: std.map(f, super.apiVersions) },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapExtraEnvVars(f): { extraEnvVars: std.map(f, super.extraEnvVars) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapSidecars(f): { sidecars: std.map(f, super.sidecars) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  metrics: {
    prometheusRule: {
      // Transforms each element using the function f.
      mapRules(f): { metrics+: { prometheusRule+: { rules: std.map(f, super.rules) } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      // Create a Prometheus Operator PrometheusRule (also requires `metrics.enabled` to be `true` and `metrics.prometheusRule.rules`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // Namespace for the PrometheusRule Resource (defaults to the Release Namespace)
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Prometheus Rule definitions
      withRules(rules): { metrics+: { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Prometheus Rule definitions
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { metrics+: { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapPaths(f): { metrics+: { serviceMonitor+: { paths: std.map(f, super.paths) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // ApiVersion for the serviceMonitor Resource (defaults to "monitoring.coreos.com/v1")
      //
      // Default: `""`
      withApiVersion(apiVersion): { metrics+: { serviceMonitor+: { apiVersion: apiVersion } } },
      // If the operator is installed in your cluster, set to true to create a Service Monitor Entry
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // Specify honorLabels parameter to add the scrape endpoint
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } },
      // Interval at which metrics should be scraped
      //
      // Default: `"30s"`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in Prometheus
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // Extra labels for the ServiceMonitor
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Extra labels for the ServiceMonitor
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace which Prometheus is running in
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // HTTP paths to scrape for metrics
      withPaths(paths): { metrics+: { serviceMonitor+: { paths: if std.isArray(v=paths) then paths else [paths] } } },
      // HTTP paths to scrape for metrics
      //
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { metrics+: { serviceMonitor+: { paths+: if std.isArray(v=paths) then paths else [paths] } } },
      // Metrics relabelings to add to the scrape endpoint, applied before scraping
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Metrics relabelings to add to the scrape endpoint, applied before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Specify the timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Prometheus instance selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // Prometheus instance selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
      // Additional TLS configuration for metrics endpoint with "https" scheme
      withTlsConfig(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // Additional TLS configuration for metrics endpoint with "https" scheme
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    // Enable the export of Prometheus metrics
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // Authentication mode for Prometheus (`jwt` or `public`)
    //
    // Default: `"public"`
    withPrometheusAuthType(prometheusAuthType): { metrics+: { prometheusAuthType: prometheusAuthType } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    // Allow access from pods with client label set to "true". Ignored if `networkPolicy.allowExternal` is true.
    //
    // Default: `true`
    withAddExternalClientAccess(addExternalClientAccess): { networkPolicy+: { addExternalClientAccess: addExternalClientAccess } },
    // Don't require server label for connections
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Enable creation of NetworkPolicy for MinIO&reg;
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [object] Labels to match to allow traffic from other namespaces. Ignored if `networkPolicy.allowExternal` is true.
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // [object] Labels to match to allow traffic from other namespaces. Ignored if `networkPolicy.allowExternal` is true.
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces. Ignored if `networkPolicy.allowExternal` is true.
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces. Ignored if `networkPolicy.allowExternal` is true.
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
    // [object] Labels to match to allow traffic from other pods. Ignored if `networkPolicy.allowExternal` is true.
    withIngressPodMatchLabels(ingressPodMatchLabels): { networkPolicy+: { ingressPodMatchLabels: ingressPodMatchLabels } },
    // [object] Labels to match to allow traffic from other pods. Ignored if `networkPolicy.allowExternal` is true.
    //
    // **Note:** This function merges passed data with existing values
    withIngressPodMatchLabelsMixin(ingressPodMatchLabels): { networkPolicy+: { ingressPodMatchLabels+: ingressPodMatchLabels } },
  },
  nodeAffinityPreset: {
    // Transforms each element using the function f.
    mapValues(f): { nodeAffinityPreset+: { values: std.map(f, super.values) } },
    // Node label key to match. Ignored if `affinity` is set.
    //
    // Default: `""`
    withKey(key): { nodeAffinityPreset+: { key: key } },
    // Node affinity preset type. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withType(type): { nodeAffinityPreset+: { type: type } },
    // Node label values to match. Ignored if `affinity` is set.
    withValues(values): { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } },
    // Node label values to match. Ignored if `affinity` is set.
    //
    // **Note:** This function appends passed data to existing values
    withValuesMixin(values): { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } },
  },
  pdb: {
    // Enable/disable a Pod Disruption Budget creation
    //
    // Default: `true`
    withCreate(create): { pdb+: { create: create } },
    // Maximum number/percentage of pods that may be made unavailable after the eviction
    //
    // Default: `""`
    withMaxUnavailable(maxUnavailable): { pdb+: { maxUnavailable: maxUnavailable } },
    // Minimum number/percentage of pods that must still be available after the eviction
    //
    // Default: `""`
    withMinAvailable(minAvailable): { pdb+: { minAvailable: minAvailable } },
  },
  persistence: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistence+: { accessModes: std.map(f, super.accessModes) } },
    // PVC Access Modes for MinIO&reg; data volume
    withAccessModes(accessModes): { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // PVC Access Modes for MinIO&reg; data volume
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Annotations for the PVC
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // Annotations for the PVC
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Custom PVC data source
    withDataSource(dataSource): { persistence+: { dataSource: dataSource } },
    // Custom PVC data source
    //
    // **Note:** This function merges passed data with existing values
    withDataSourceMixin(dataSource): { persistence+: { dataSource+: dataSource } },
    // Enable MinIO&reg; data persistence using PVC. If false, use emptyDir
    //
    // Default: `true`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // Name of an existing PVC to use (only in `standalone` mode)
    //
    // Default: `""`
    withExistingClaim(existingClaim): { persistence+: { existingClaim: existingClaim } },
    // Data volume mount path
    //
    // Default: `"/bitnami/minio/data"`
    withMountPath(mountPath): { persistence+: { mountPath: mountPath } },
    // Selector to match an existing Persistent Volume for MinIO&reg; data PVC
    withSelector(selector): { persistence+: { selector: selector } },
    // Selector to match an existing Persistent Volume for MinIO&reg; data PVC
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { persistence+: { selector+: selector } },
    // PVC Storage Request for MinIO&reg; data volume
    //
    // Default: `"8Gi"`
    withSize(size): { persistence+: { size: size } },
    // PVC Storage Class for MinIO&reg; data volume
    //
    // Default: `""`
    withStorageClass(storageClass): { persistence+: { storageClass: storageClass } },
  },
  podSecurityContext: {
    // Transforms each element using the function f.
    mapSupplementalGroups(f): { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } },
    // Transforms each element using the function f.
    mapSysctls(f): { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } },
    // Enable pod Security Context
    //
    // Default: `true`
    withEnabled(enabled): { podSecurityContext+: { enabled: enabled } },
    // Group ID for the container
    //
    // Default: `1001`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    // When K8s should preform chown on attached volumes
    //
    // Default: `"OnRootMismatch"`
    withFsGroupChangePolicy(fsGroupChangePolicy): { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } },
    // Set filesystem extra groups
    withSupplementalGroups(supplementalGroups): { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set filesystem extra groups
    //
    // **Note:** This function appends passed data to existing values
    withSupplementalGroupsMixin(supplementalGroups): { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set kernel settings using the sysctl interface
    withSysctls(sysctls): { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
    // Set kernel settings using the sysctl interface
    //
    // **Note:** This function appends passed data to existing values
    withSysctlsMixin(sysctls): { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
  },
  provisioning: {
    cleanupAfterFinished: {
      // Enables Cleanup for Finished Jobs
      //
      // Default: `false`
      withEnabled(enabled): { provisioning+: { cleanupAfterFinished+: { enabled: enabled } } },
      // Sets the value of ttlSecondsAfterFinished
      //
      // Default: `600`
      withSeconds(seconds): { provisioning+: { cleanupAfterFinished+: { seconds: seconds } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { provisioning+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { provisioning+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { provisioning+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { provisioning+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { provisioning+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { provisioning+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { provisioning+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { provisioning+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { provisioning+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { provisioning+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { provisioning+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { provisioning+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { provisioning+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { provisioning+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { provisioning+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { provisioning+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { provisioning+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { provisioning+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapBuckets(f): { provisioning+: { buckets: std.map(f, super.buckets) } },
    // Transforms each element using the function f.
    mapCommand(f): { provisioning+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapConfig(f): { provisioning+: { config: std.map(f, super.config) } },
    // Transforms each element using the function f.
    mapExtraCommands(f): { provisioning+: { extraCommands: std.map(f, super.extraCommands) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { provisioning+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { provisioning+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapGroups(f): { provisioning+: { groups: std.map(f, super.groups) } },
    // Transforms each element using the function f.
    mapPolicies(f): { provisioning+: { policies: std.map(f, super.policies) } },
    // Transforms each element using the function f.
    mapUsers(f): { provisioning+: { users: std.map(f, super.users) } },
    // Transforms each element using the function f.
    mapUsersExistingSecrets(f): { provisioning+: { usersExistingSecrets: std.map(f, super.usersExistingSecrets) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { provisioning+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { provisioning+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { provisioning+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Enable creation of NetworkPolicy resources
      //
      // Default: `true`
      withEnabled(enabled): { provisioning+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { provisioning+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { provisioning+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { provisioning+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { provisioning+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { provisioning+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { provisioning+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable pod Security Context
      //
      // Default: `true`
      withEnabled(enabled): { provisioning+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the container
      //
      // Default: `1001`
      withFsGroup(fsGroup): { provisioning+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { provisioning+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { provisioning+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { provisioning+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { provisioning+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { provisioning+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    // Default provisioning container args (useful when using custom images). Use array form
    withArgs(args): { provisioning+: { args: if std.isArray(v=args) then args else [args] } },
    // Default provisioning container args (useful when using custom images). Use array form
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { provisioning+: { args+: if std.isArray(v=args) then args else [args] } },
    // MinIO&reg; buckets, versioning, lifecycle, quota and tags provisioning
    withBuckets(buckets): { provisioning+: { buckets: if std.isArray(v=buckets) then buckets else [buckets] } },
    // MinIO&reg; buckets, versioning, lifecycle, quota and tags provisioning
    //
    // **Note:** This function appends passed data to existing values
    withBucketsMixin(buckets): { provisioning+: { buckets+: if std.isArray(v=buckets) then buckets else [buckets] } },
    withCleanupAfterFinished(cleanupAfterFinished): { provisioning+: { cleanupAfterFinished: cleanupAfterFinished } },
    // **Note:** This function merges passed data with existing values
    withCleanupAfterFinishedMixin(cleanupAfterFinished): { provisioning+: { cleanupAfterFinished+: cleanupAfterFinished } },
    // Default provisioning container command (useful when using custom images). Use array form
    withCommand(command): { provisioning+: { command: if std.isArray(v=command) then command else [command] } },
    // Default provisioning container command (useful when using custom images). Use array form
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { provisioning+: { command+: if std.isArray(v=command) then command else [command] } },
    // MinIO&reg; config provisioning
    withConfig(config): { provisioning+: { config: if std.isArray(v=config) then config else [config] } },
    // MinIO&reg; config provisioning
    //
    // **Note:** This function appends passed data to existing values
    withConfigMixin(config): { provisioning+: { config+: if std.isArray(v=config) then config else [config] } },
    withContainerSecurityContext(containerSecurityContext): { provisioning+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { provisioning+: { containerSecurityContext+: containerSecurityContext } },
    // Enable MinIO&reg; provisioning Job
    //
    // Default: `false`
    withEnabled(enabled): { provisioning+: { enabled: enabled } },
    // Optionally specify extra list of additional commands for MinIO&reg; provisioning pod
    withExtraCommands(extraCommands): { provisioning+: { extraCommands: if std.isArray(v=extraCommands) then extraCommands else [extraCommands] } },
    // Optionally specify extra list of additional commands for MinIO&reg; provisioning pod
    //
    // **Note:** This function appends passed data to existing values
    withExtraCommandsMixin(extraCommands): { provisioning+: { extraCommands+: if std.isArray(v=extraCommands) then extraCommands else [extraCommands] } },
    // Optionally specify extra list of additional volumeMounts for MinIO&reg; provisioning container
    withExtraVolumeMounts(extraVolumeMounts): { provisioning+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for MinIO&reg; provisioning container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { provisioning+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for MinIO&reg; provisioning pod
    withExtraVolumes(extraVolumes): { provisioning+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for MinIO&reg; provisioning pod
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { provisioning+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // MinIO&reg; groups provisioning
    withGroups(groups): { provisioning+: { groups: if std.isArray(v=groups) then groups else [groups] } },
    // MinIO&reg; groups provisioning
    //
    // **Note:** This function appends passed data to existing values
    withGroupsMixin(groups): { provisioning+: { groups+: if std.isArray(v=groups) then groups else [groups] } },
    withNetworkPolicy(networkPolicy): { provisioning+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { provisioning+: { networkPolicy+: networkPolicy } },
    // Node labels for pod assignment. Evaluated as a template.
    withNodeSelector(nodeSelector): { provisioning+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Evaluated as a template.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { provisioning+: { nodeSelector+: nodeSelector } },
    // Provisioning Pod annotations.
    withPodAnnotations(podAnnotations): { provisioning+: { podAnnotations: podAnnotations } },
    // Provisioning Pod annotations.
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { provisioning+: { podAnnotations+: podAnnotations } },
    // Extra labels for provisioning pods
    withPodLabels(podLabels): { provisioning+: { podLabels: podLabels } },
    // Extra labels for provisioning pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { provisioning+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { provisioning+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { provisioning+: { podSecurityContext+: podSecurityContext } },
    // MinIO&reg; policies provisioning
    withPolicies(policies): { provisioning+: { policies: if std.isArray(v=policies) then policies else [policies] } },
    // MinIO&reg; policies provisioning
    //
    // **Note:** This function appends passed data to existing values
    withPoliciesMixin(policies): { provisioning+: { policies+: if std.isArray(v=policies) then policies else [policies] } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { provisioning+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { provisioning+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if provisioning.resources is set (provisioning.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { provisioning+: { resourcesPreset: resourcesPreset } },
    // Name of the k8s scheduler (other than default) for MinIO&reg; provisioning
    //
    // Default: `""`
    withSchedulerName(schedulerName): { provisioning+: { schedulerName: schedulerName } },
    // Sleep time before checking Minio availability
    //
    // Default: `5`
    withSleepTime(sleepTime): { provisioning+: { sleepTime: sleepTime } },
    // MinIO&reg; users provisioning. Can be used in addition to provisioning.usersExistingSecrets.
    withUsers(users): { provisioning+: { users: if std.isArray(v=users) then users else [users] } },
    // Array if existing secrets containing MinIO&reg; users to be provisioned. Can be used in addition to provisioning.users.
    withUsersExistingSecrets(usersExistingSecrets): { provisioning+: { usersExistingSecrets: if std.isArray(v=usersExistingSecrets) then usersExistingSecrets else [usersExistingSecrets] } },
    // Array if existing secrets containing MinIO&reg; users to be provisioned. Can be used in addition to provisioning.users.
    //
    // **Note:** This function appends passed data to existing values
    withUsersExistingSecretsMixin(usersExistingSecrets): { provisioning+: { usersExistingSecrets+: if std.isArray(v=usersExistingSecrets) then usersExistingSecrets else [usersExistingSecrets] } },
    // MinIO&reg; users provisioning. Can be used in addition to provisioning.usersExistingSecrets.
    //
    // **Note:** This function appends passed data to existing values
    withUsersMixin(users): { provisioning+: { users+: if std.isArray(v=users) then users else [users] } },
  },
  readinessProbe: {
    // Enable readinessProbe
    //
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    // Failure threshold for readinessProbe
    //
    // Default: `5`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for readinessProbe
    //
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for readinessProbe
    //
    // Default: `5`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for readinessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for readinessProbe
    //
    // Default: `1`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  service: {
    headless: {
      // Annotations for the headless service
      withAnnotations(annotations): { service+: { headless+: { annotations: annotations } } },
      // Annotations for the headless service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { headless+: { annotations+: annotations } } },
    },
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    nodePorts: {
      // Specify the MinIO&reg API nodePort value for the LoadBalancer and NodePort service types
      //
      // Default: `""`
      withApi(api): { service+: { nodePorts+: { api: api } } },
    },
    ports: {
      // MinIO&reg; API service port
      //
      // Default: `9000`
      withApi(api): { service+: { ports+: { api: api } } },
    },
    // Annotations for MinIO&reg; service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Annotations for MinIO&reg; service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Service Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Enable client source IP preservation
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra ports to expose in the service (normally used with the `sidecar` value)
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra ports to expose in the service (normally used with the `sidecar` value)
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withHeadless(headless): { service+: { headless: headless } },
    // **Note:** This function merges passed data with existing values
    withHeadlessMixin(headless): { service+: { headless+: headless } },
    // loadBalancerIP if service type is `LoadBalancer` (optional, cloud specific)
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Addresses that are allowed when service is LoadBalancer
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Addresses that are allowed when service is LoadBalancer
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    withPorts(ports): { service+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // MinIO&reg; service type
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Custom annotations for MinIO&reg; ServiceAccount
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Custom annotations for MinIO&reg; ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Enable/disable auto mounting of the service account token
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable the creation of a ServiceAccount for MinIO&reg; pods
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Name of the created ServiceAccount
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  startupProbe: {
    // Enable startupProbe
    //
    // Default: `false`
    withEnabled(enabled): { startupProbe+: { enabled: enabled } },
    // Failure threshold for startupProbe
    //
    // Default: `60`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for startupProbe
    //
    // Default: `0`
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for startupProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for startupProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for startupProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  statefulset: {
    // Number of drives attached to every node (only for MinIO&reg; distributed mode)
    //
    // Default: `1`
    withDrivesPerNode(drivesPerNode): { statefulset+: { drivesPerNode: drivesPerNode } },
    // StatefulSet controller supports relax its ordering guarantees while preserving its uniqueness and identity guarantees. There are two valid pod management policies: OrderedReady and Parallel
    //
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { statefulset+: { podManagementPolicy: podManagementPolicy } },
    // Number of pods per zone (only for MinIO&reg; distributed mode). Should be even and `>= 4`
    //
    // Default: `4`
    withReplicaCount(replicaCount): { statefulset+: { replicaCount: replicaCount } },
    // Number of zones (only for MinIO&reg; distributed mode)
    //
    // Default: `1`
    withZones(zones): { statefulset+: { zones: zones } },
  },
  tls: {
    autoGenerated: {
      certManager: {
        // Duration for the certificates (only for `cert-manager` engine)
        //
        // Default: `"2160h"`
        withDuration(duration): { tls+: { autoGenerated+: { certManager+: { duration: duration } } } },
        // The name of an existing Issuer to use for generating the certificates (only for `cert-manager` engine)
        //
        // Default: `""`
        withExistingIssuer(existingIssuer): { tls+: { autoGenerated+: { certManager+: { existingIssuer: existingIssuer } } } },
        // Existing Issuer kind, defaults to Issuer (only for `cert-manager` engine)
        //
        // Default: `""`
        withExistingIssuerKind(existingIssuerKind): { tls+: { autoGenerated+: { certManager+: { existingIssuerKind: existingIssuerKind } } } },
        // Key algorithm for the certificates (only for `cert-manager` engine)
        //
        // Default: `"RSA"`
        withKeyAlgorithm(keyAlgorithm): { tls+: { autoGenerated+: { certManager+: { keyAlgorithm: keyAlgorithm } } } },
        // Key size for the certificates (only for `cert-manager` engine)
        //
        // Default: `2048`
        withKeySize(keySize): { tls+: { autoGenerated+: { certManager+: { keySize: keySize } } } },
        // Renewal period for the certificates (only for `cert-manager` engine)
        //
        // Default: `"360h"`
        withRenewBefore(renewBefore): { tls+: { autoGenerated+: { certManager+: { renewBefore: renewBefore } } } },
      },
      withCertManager(certManager): { tls+: { autoGenerated+: { certManager: certManager } } },
      // **Note:** This function merges passed data with existing values
      withCertManagerMixin(certManager): { tls+: { autoGenerated+: { certManager+: certManager } } },
      // Enable automatic generation of TLS certificates
      //
      // Default: `true`
      withEnabled(enabled): { tls+: { autoGenerated+: { enabled: enabled } } },
      // Mechanism to generate the certificates (allowed values: helm, cert-manager)
      //
      // Default: `"helm"`
      withEngine(engine): { tls+: { autoGenerated+: { engine: engine } } },
    },
    server: {
      // TLS certificate for MinIO&reg; servers. Ignored if `tls.server.existingSecret` is set
      //
      // Default: `""`
      withCert(cert): { tls+: { server+: { cert: cert } } },
      // The name of an existing Secret containing the TLS certificates for MinIO&reg; servers
      //
      // Default: `""`
      withExistingSecret(existingSecret): { tls+: { server+: { existingSecret: existingSecret } } },
      // TLS key for MinIO&reg; servers. Ignored if `tls.server.existingSecret` is set
      //
      // Default: `""`
      withKey(key): { tls+: { server+: { key: key } } },
    },
    withAutoGenerated(autoGenerated): { tls+: { autoGenerated: autoGenerated } },
    // **Note:** This function merges passed data with existing values
    withAutoGeneratedMixin(autoGenerated): { tls+: { autoGenerated+: autoGenerated } },
    // CA certificate for TLS. Ignored if `tls.existingCASecret` is set
    //
    // Default: `""`
    withCa(ca): { tls+: { ca: ca } },
    // Enable TLS configuration for MinIO&reg;
    //
    // Default: `false`
    withEnabled(enabled): { tls+: { enabled: enabled } },
    // The name of an existing Secret containing the CA certificate for TLS
    //
    // Default: `""`
    withExistingCASecret(existingCASecret): { tls+: { existingCASecret: existingCASecret } },
    withServer(server): { tls+: { server: server } },
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { tls+: { server+: server } },
  },
  updateStrategy: {
    // MinIO&reg; deployment/statefulset update strategy type
    //
    // Default: `"RollingUpdate"`
    withType(type): { updateStrategy+: { type: type } },
  },
  // Affinity for pod assignment. Evaluated as a template.
  withAffinity(affinity): { affinity: affinity },
  // Affinity for pod assignment. Evaluated as a template.
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Override Kubernetes API versions reported by .Capabilities
  withApiVersions(apiVersions): { apiVersions: if std.isArray(v=apiVersions) then apiVersions else [apiVersions] },
  // Override Kubernetes API versions reported by .Capabilities
  //
  // **Note:** This function appends passed data to existing values
  withApiVersionsMixin(apiVersions): { apiVersions+: if std.isArray(v=apiVersions) then apiVersions else [apiVersions] },
  // Default container args (useful when using custom images). Use array form
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Default container args (useful when using custom images). Use array form
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withAuth(auth): { auth: auth },
  // **Note:** This function merges passed data with existing values
  withAuthMixin(auth): { auth+: auth },
  // Mount Service Account token in pod
  //
  // Default: `false`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withClientImage(clientImage): { clientImage: clientImage },
  // **Note:** This function merges passed data with existing values
  withClientImageMixin(clientImage): { clientImage+: clientImage },
  // Default Kubernetes cluster domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Default container command (useful when using custom images). Use array form
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // Default container command (useful when using custom images). Use array form
  //
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed objects
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed objects
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withConsole(console): { console: console },
  // **Note:** This function merges passed data with existing values
  withConsoleMixin(console): { console+: console },
  withContainerPorts(containerPorts): { containerPorts: containerPorts },
  // **Note:** This function merges passed data with existing values
  withContainerPortsMixin(containerPorts): { containerPorts+: containerPorts },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Override default liveness probe
  withCustomLivenessProbe(customLivenessProbe): { customLivenessProbe: customLivenessProbe },
  // Override default liveness probe
  //
  // **Note:** This function merges passed data with existing values
  withCustomLivenessProbeMixin(customLivenessProbe): { customLivenessProbe+: customLivenessProbe },
  // Override default readiness probe
  withCustomReadinessProbe(customReadinessProbe): { customReadinessProbe: customReadinessProbe },
  // Override default readiness probe
  //
  // **Note:** This function merges passed data with existing values
  withCustomReadinessProbeMixin(customReadinessProbe): { customReadinessProbe+: customReadinessProbe },
  // Override default startup probe
  withCustomStartupProbe(customStartupProbe): { customStartupProbe: customStartupProbe },
  // Override default startup probe
  //
  // **Note:** This function merges passed data with existing values
  withCustomStartupProbeMixin(customStartupProbe): { customStartupProbe+: customStartupProbe },
  // Comma, semi-colon or space separated list of buckets to create at initialization (only in standalone mode)
  //
  // Default: `""`
  withDefaultBuckets(defaultBuckets): { defaultBuckets: defaultBuckets },
  withDefaultInitContainers(defaultInitContainers): { defaultInitContainers: defaultInitContainers },
  // **Note:** This function merges passed data with existing values
  withDefaultInitContainersMixin(defaultInitContainers): { defaultInitContainers+: defaultInitContainers },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Extra environment variables to be set on MinIO&reg; container
  withExtraEnvVars(extraEnvVars): { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // ConfigMap with extra environment variables
  //
  // Default: `""`
  withExtraEnvVarsCM(extraEnvVarsCM): { extraEnvVarsCM: extraEnvVarsCM },
  // Extra environment variables to be set on MinIO&reg; container
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvVarsMixin(extraEnvVars): { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // Secret with extra environment variables
  //
  // Default: `""`
  withExtraEnvVarsSecret(extraEnvVarsSecret): { extraEnvVarsSecret: extraEnvVarsSecret },
  // Optionally specify extra list of additional volumeMounts for MinIO&reg; container(s)
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Optionally specify extra list of additional volumeMounts for MinIO&reg; container(s)
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Optionally specify extra list of additional volumes for MinIO&reg; pods
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Optionally specify extra list of additional volumes for MinIO&reg; pods
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // String to fully override common.names.fullname template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // MinIO&reg; pod host aliases
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // MinIO&reg; pod host aliases
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Add additional init containers to the MinIO&reg; pods
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Add additional init containers to the MinIO&reg; pods
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Force target Kubernetes version (using Helm capabilities if not set)
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  // for the MinIO&reg container(s) to automate configuration before or after startup
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  // for the MinIO&reg container(s) to automate configuration before or after startup
  //
  // **Note:** This function merges passed data with existing values
  withLifecycleHooksMixin(lifecycleHooks): { lifecycleHooks+: lifecycleHooks },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // MinIO&reg; server mode (`standalone` or `distributed`)
  //
  // Default: `"standalone"`
  withMode(mode): { mode: mode },
  // String to partially override common.names.fullname template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // String to fully override common.names.namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeAffinityPreset(nodeAffinityPreset): { nodeAffinityPreset: nodeAffinityPreset },
  // **Note:** This function merges passed data with existing values
  withNodeAffinityPresetMixin(nodeAffinityPreset): { nodeAffinityPreset+: nodeAffinityPreset },
  // Node labels for pod assignment. Evaluated as a template.
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment. Evaluated as a template.
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPdb(pdb): { pdb: pdb },
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  // Pod affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `""`
  withPodAffinityPreset(podAffinityPreset): { podAffinityPreset: podAffinityPreset },
  // Annotations for MinIO&reg; pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations for MinIO&reg; pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod anti-affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `"soft"`
  withPodAntiAffinityPreset(podAntiAffinityPreset): { podAntiAffinityPreset: podAntiAffinityPreset },
  // Extra labels for MinIO&reg; pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Extra labels for MinIO&reg; pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // MinIO&reg; pods' priorityClassName
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withProvisioning(provisioning): { provisioning: provisioning },
  // **Note:** This function merges passed data with existing values
  withProvisioningMixin(provisioning): { provisioning+: provisioning },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  withResources(resources): { resources: resources },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if resources is set (resources is recommended for production).
  //
  // Default: `"micro"`
  withResourcesPreset(resourcesPreset): { resourcesPreset: resourcesPreset },
  // Name of the runtime class to be used by MinIO&reg; pods'
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Specifies the schedulerName, if it's nil uses kube-scheduler
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Add additional sidecar containers to the MinIO&reg; pods
  withSidecars(sidecars): { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // Add additional sidecar containers to the MinIO&reg; pods
  //
  // **Note:** This function appends passed data to existing values
  withSidecarsMixin(sidecars): { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  withStatefulset(statefulset): { statefulset: statefulset },
  // **Note:** This function merges passed data with existing values
  withStatefulsetMixin(statefulset): { statefulset+: statefulset },
  // In seconds, time the given to the MinIO pod needs to terminate gracefully
  //
  // Default: `""`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  // Tolerations for pod assignment. Evaluated as a template.
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment. Evaluated as a template.
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints for MinIO&reg; pods assignment spread across your cluster among failure-domains
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology Spread Constraints for MinIO&reg; pods assignment spread across your cluster among failure-domains
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
}
