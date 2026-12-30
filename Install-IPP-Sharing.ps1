# Script to install the IPP sharing service and launch it automatically upon boot.

# MODIFY THESE PATHS AND NAMES
$svc_bin_dir = 'C:\services\ipp-sharing'
$svc_log_path = 'C:\ProgramData\ipp-sharing\service.log'
$svc_config_path = 'C:\ProgramData\ipp-sharing\config.yaml'
$svc_name = 'IPP-Sharing'

# This usually does not need modification.
$nssm_cmd = 'nssm.exe'

# Generate a self-signed certificate for IPPS
#TODO

# Install NSSM
winget install -e --id=NSSM.NSSM --silent --accept-package-agreements --accept-source-agreements

# Install the service via NSSM
# and set its parameters
& $nssm_cmd install $svc_name "$svc_bin_dir\ipp-sharing.exe" -c config.yaml
& $nssm_cmd set $svc_name AppDirectory $svc_bin_dir
& $nssm_cmd set $svc_name Start SERVICE_AUTO_START
& $nssm_cmd set $svc_name ObjectName NetworkService
& $nssm_cmd set $svc_name AppThrottle 2000
& $nssm_cmd set $svc_name AppStdout $svc_log_path
& $nssm_cmd set $svc_name AppStderr $svc_log_path
