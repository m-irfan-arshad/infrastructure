$timestamp = Get-Date -Format "yyyy_MM_dd_HHmmss"
$transcriptFilePath = "$PWD\Logs\transcript_$timestamp.txt"

# Start the transcript to record console output
Start-Transcript -Path $transcriptFilePath -Force

try {
    $ErrorActionPreference = "Stop"  # Treat errors as terminating errors
    $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
    echo "$Stamp The script is running ---"

    #Get today's Date
    $Today = Get-Date

    #calc date from last week
    #$WeekAgo = $Today.AddDays(-7).ToString("yyyy\\MM")
    $WeekAgo = $Today.AddMinutes(-1).ToString("yyyy\\MM")

    # Define source and destination paths
    $rootSourcePath = "E:\nyu-hl7-messages\hl7\prod\"
    $rootDestinationPath = "Z:\hl7\prod2\"

    # Get all subfolders in the source path
    $channels = Get-ChildItem $rootSourcePath -Directory
    echo "$Stamp Channels found: $channels"

    foreach ($channel in $channels) {

        $sourcePath = Join-Path $rootSourcePath -ChildPath "$channel\$WeekAgo"
        $destinationPath = Join-Path $rootDestinationPath -ChildPath "$channel\$WeekAgo"
        $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
        echo "$Stamp Source: $sourcePath"
        echo "$Stamp Destination: $destinationPath"

        # Check if the destination path exists, and create the folder if it doesn't
        if (-not (Test-Path $destinationPath)) {
            $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
            echo "$Stamp Destination path does not exist. Creating..."
            New-Item -ItemType Directory -Path $destinationPath | Out-Null
        }

        # Get all subfolders in the source path that were last written to over a week ago
        #$foldersToMove = Get-ChildItem $sourcePath -Directory | Where-Object {$_.LastWriteTime -lt (Get-Date).AddDays(-7)}
        $foldersToMove = Get-ChildItem $sourcePath -Directory | Where-Object {$_.LastWriteTime -lt (Get-Date).AddMinutes(-1)}
        $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
        echo "$Stamp Days to move: $foldersToMove"

        # For each folder that needs to be moved, create a zip file with its contents, and delete the original folder
        foreach ($folder in $foldersToMove) {
            try {
                # Construct the name and path of the zip file for this folder
                $zipFileName = "{0}.zip" -f $folder.Name
                $zipFilePath = Join-Path $sourcePath $zipFileName
            
                # Create a zip file containing all the contents of the current folder
                $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
                echo "$Stamp Compressing to: $zipFilePath"
                Compress-Archive -Path $folder.FullName -DestinationPath $zipFilePath -Force
                
                # Check if the zipping process was successful
                if ($? -eq "True") {
                    # Move the zip file to the destination path
                    $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
                    echo "$Stamp Moving to: $destinationPath"
                    Move-Item $zipFilePath -Destination $destinationPath -Force
                
                    # Delete the original folder (and all its contents) to free up space
                    $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
                    echo "$Stamp Deleting original folder: $folder.FullName"
                    Remove-Item $folder.FullName -Recurse -Force
                }
                else {
                    $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
                    echo "$Stamp Zip file creation failed. Source Folder not deleted. Details: $zipError"
                }
            }
            catch {
                $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
                Write-Host "$Stamp An error occurred while processing folder: $folder.FullName. Details:"
                Write-Error $_
            }
        }

    }

    $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
    echo "$Stamp The script has finished running"
}
catch {
    $Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
    Write-Host "$Stamp An error occurred in the script. Details:"
    Write-Error $_
}

# Stop the transcript
Stop-Transcript

# Run this line to execute code and append the output to an existing log file
#.\test2.ps1
