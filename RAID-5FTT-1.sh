# Créer une politique RAID-5 FTT=1
$storagePolicy = New-SpbmStoragePolicy -Name "vSAN-RAID5-FTT1" `
    -AnyOfRuleSets (
        New-SpbmRuleSet -AllOfRules (
            New-SpbmRule -Capability "VSAN.hostFailuresToTolerate" -Value 1
            New-SpbmRule -Capability "VSAN.replicaPreference" -Value "RAID-5/6 (Erasure Coding) - Capacity"
            New-SpbmRule -Capability "VSAN.stripeWidth" -Value 1
            New-SpbmRule -Capability "VSAN.proportionalCapacity" -Value 0
        )
    )

# Appliquer à une VM
$vm = Get-VM "vm-fileserver"
Set-VM -VM $vm -StoragePolicy $storagePolicy -Confirm:$false

# Appliquer à un VMDK spécifique
Get-HardDisk -VM $vm | ForEach-Object {
    Set-HardDisk -HardDisk $_ -StoragePolicy $storagePolicy -Confirm:$false
}
