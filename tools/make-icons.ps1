param([string]$OutDir)
Add-Type -AssemblyName System.Drawing

function New-Icon([int]$size, [string]$path) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'
  $s = $size / 512.0

  # Volle achtergrond (ook goed als 'maskable' icoon)
  $g.Clear([System.Drawing.Color]::FromArgb(63, 138, 104))

  $white = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
  $soft  = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(205, 230, 216))
  $accent = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(63, 138, 104))

  # Kalenderblad
  $g.FillRectangle($white, [float](136*$s), [float](150*$s), [float](240*$s), [float](220*$s))
  # Bovenrand
  $g.FillRectangle($soft, [float](136*$s), [float](150*$s), [float](240*$s), [float](50*$s))
  # Ringetjes
  $g.FillRectangle($white, [float](186*$s), [float](126*$s), [float](20*$s), [float](48*$s))
  $g.FillRectangle($white, [float](306*$s), [float](126*$s), [float](20*$s), [float](48*$s))

  # Regels (taken) met vinkje-blokjes
  $rows = @(232, 280, 328)
  foreach ($y in $rows) {
    $yy = [float]($y * $s)
    $g.FillRectangle($accent, [float](164*$s), $yy, [float](24*$s), [float](24*$s))
    $g.FillRectangle($soft, [float](204*$s), [float]($yy + 6*$s), [float](144*$s), [float](12*$s))
  }

  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose()
}

New-Icon 192 (Join-Path $OutDir 'icon-192.png')
New-Icon 512 (Join-Path $OutDir 'icon-512.png')
