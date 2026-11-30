function Format-XmlForest {
    param (
        [Parameter(Mandatory)]
        [string]$InputPath,

        [Parameter()]
        [string]$OutputPath,

        [string]$IndentChars = "  "
    )

    # Resolve full paths (essential because .NET ignores PowerShell's current directory)
    $resolvedInput = (Resolve-Path $InputPath).Path

    # 1. Configure Reader to accept multiple root nodes (a "fragment" / forest)
    $readerSettings = [System.Xml.XmlReaderSettings]::new()
    $readerSettings.ConformanceLevel = [System.Xml.ConformanceLevel]::Fragment
    $readerSettings.IgnoreWhitespace = $true  # Strips messy existing indentation

    # 2. Configure Writer to pretty-print
    $writerSettings = [System.Xml.XmlWriterSettings]::new()
    $writerSettings.ConformanceLevel = [System.Xml.ConformanceLevel]::Fragment
    $writerSettings.Indent = $true
    $writerSettings.IndentChars = $IndentChars
    $writerSettings.OmitXmlDeclaration = $true

    $stringWriter = [System.IO.StringWriter]::new()

    try {
        $reader = [System.Xml.XmlReader]::Create($resolvedInput, $readerSettings)
        $writer = [System.Xml.XmlWriter]::Create($stringWriter, $writerSettings)

        # Stream each node from reader to writer
        while ($reader.Read()) {
            $writer.WriteNode($reader, $true)
        }
        $writer.Flush()
    }
    finally {
        if ($reader) { $reader.Dispose() }
        if ($writer) { $writer.Dispose() }
    }

    $formattedXml = $stringWriter.ToString()

    if ($OutputPath) {
        Set-Content -Path $OutputPath -Value $formattedXml -Encoding UTF8
    }
    else {
        return $formattedXml
    }
}
