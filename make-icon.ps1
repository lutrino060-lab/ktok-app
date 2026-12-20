# Genera icon.png 1024x1024 para la app ktok-app (sin dependencias externas)
Add-Type -AssemblyName System.Drawing

$size = 1024
$bmp = New-Object System.Drawing.Bitmap $size, $size
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias

# Fondo oscuro
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(16, 16, 20))), 0, 0, $size, $size)

# Cuadrado blanco redondeado
function New-RoundedPath([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    $p.AddArc($x, $y, $d, $d, 180, 90)
    $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $p.CloseFigure()
    return $p
}

$badge = New-RoundedPath 132 132 760 760 170
$g.FillPath((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)), $badge)

# Nota musical rosa
$pink = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(254, 44, 85))
$font = New-Object System.Drawing.Font("Segoe UI Symbol", 380, [System.Drawing.FontStyle]::Bold)
$fmt = New-Object System.Drawing.StringFormat
$fmt.Alignment = [System.Drawing.StringAlignment]::Center
$fmt.LineAlignment = [System.Drawing.StringAlignment]::Center
$g.DrawString([string][char]0x266A, $font, $pink, (New-Object System.Drawing.RectangleF 132, 120, 760, 700), $fmt)

# Cursor de terminal cian
$cyan = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(37, 244, 238))
$cursor = New-RoundedPath 362 760 300 44 22
$g.FillPath($cyan, $cursor)

# Guardar
$out = Join-Path $PSScriptRoot "icon.png"
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
Write-Output "OK: $out"
