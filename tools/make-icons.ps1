param([string]$OutDir)
Add-Type -AssemblyName System.Drawing

# App-icoon "Vinkje in kalender" (ontwerp 1 uit design/iconen.html).
# Coordinaten op een raster van 100x100, geschaald naar de gevraagde grootte.

function New-RoundRect([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $p.AddArc($x, $y, $d, $d, 180, 90)
  $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
  $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $p.CloseFigure()
  return $p
}

function New-Icon([int]$size, [string]$path) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'
  $g.ScaleTransform([float]($size / 100.0), [float]($size / 100.0))

  $green = [System.Drawing.Color]::FromArgb(63, 138, 104)
  $white = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
  $soft  = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(225, 240, 232))

  # Volle achtergrond (ook goed als 'maskable' icoon: alles valt binnen de veilige zone)
  $g.Clear($green)

  # Kalenderblad met lichtgroene bovenrand
  $g.FillPath($white, (New-RoundRect 22 26 56 52 10))
  $g.FillPath($soft, (New-RoundRect 22 26 56 14 7))
  $g.FillRectangle($soft, [float]22, [float]33, [float]56, [float]7)

  # Ringetjes
  $g.FillPath($white, (New-RoundRect 33 19 6 14 3))
  $g.FillPath($white, (New-RoundRect 61 19 6 14 3))

  # Vinkje
  $pen = New-Object System.Drawing.Pen $green, 7
  $pen.StartCap = 'Round'; $pen.EndCap = 'Round'; $pen.LineJoin = 'Round'
  $pts = [System.Drawing.PointF[]]@(
    (New-Object System.Drawing.PointF 37, 58),
    (New-Object System.Drawing.PointF 46, 67),
    (New-Object System.Drawing.PointF 64, 48))
  $g.DrawLines($pen, $pts)

  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
  $pen.Dispose(); $g.Dispose(); $bmp.Dispose()
}

New-Icon 192 (Join-Path $OutDir 'icon-192.png')
New-Icon 512 (Join-Path $OutDir 'icon-512.png')
