# =====================================================================
#  RamsoLight Launcher  -  Biblioteca e Central de Plugins (grandMA2)
#  Criado por Osmar Tavares (@osmar.t.neto)
# =====================================================================
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms, System.IO.Compression, System.IO.Compression.FileSystem

$Root         = $PSScriptRoot
$AppVersion   = '0.3'
$Author       = 'Osmar Tavares'
$Insta        = '@osmar.t.neto'
$GithubRepo   = 'OsmarT27/RamsoLauncher'
$TermsVersion = '1'
$AppData      = Join-Path $env:APPDATA 'RamsoLauncher'
$SettingsFile = Join-Path $AppData 'settings.json'
$Ma2Base      = Join-Path $env:ProgramData 'MA Lighting Technologies\grandma'
$NS = 'xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"'

# ---------------------------------------------------------------------
#  TEMA / JANELA PRINCIPAL (XAML)
# ---------------------------------------------------------------------
$MainXaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="RamsoLight Launcher" Width="1040" Height="780" MinWidth="900" MinHeight="640"
        WindowStartupLocation="CenterScreen" Background="#121212" Foreground="#E8E8E8"
        FontFamily="Segoe UI" FontSize="14" UseLayoutRounding="True" SnapsToDevicePixels="True">
  <Window.Resources>

    <Style TargetType="ScrollBar">
      <Setter Property="Width" Value="10"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="ScrollBar">
            <Grid Background="Transparent">
              <Track x:Name="PART_Track" IsDirectionReversed="True">
                <Track.DecreaseRepeatButton>
                  <RepeatButton Command="ScrollBar.PageUpCommand" Opacity="0" Focusable="False"/>
                </Track.DecreaseRepeatButton>
                <Track.Thumb>
                  <Thumb>
                    <Thumb.Template>
                      <ControlTemplate TargetType="Thumb">
                        <Border CornerRadius="4" Background="#4A4A4A" Margin="2,0,2,0"/>
                      </ControlTemplate>
                    </Thumb.Template>
                  </Thumb>
                </Track.Thumb>
                <Track.IncreaseRepeatButton>
                  <RepeatButton Command="ScrollBar.PageDownCommand" Opacity="0" Focusable="False"/>
                </Track.IncreaseRepeatButton>
              </Track>
            </Grid>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Card" TargetType="Border">
      <Setter Property="Background" Value="#1B1B1B"/>
      <Setter Property="BorderBrush" Value="#2A2A2A"/>
      <Setter Property="BorderThickness" Value="1"/>
      <Setter Property="CornerRadius" Value="6"/>
      <Setter Property="Padding" Value="18,14"/>
      <Setter Property="Margin" Value="0,0,0,8"/>
    </Style>
    <Style x:Key="CardTitle" TargetType="TextBlock">
      <Setter Property="FontSize" Value="15"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Foreground" Value="#EDEDED"/>
      <Setter Property="TextWrapping" Value="Wrap"/>
    </Style>
    <Style x:Key="CardDesc" TargetType="TextBlock">
      <Setter Property="FontSize" Value="12"/>
      <Setter Property="Foreground" Value="#8A8A8A"/>
      <Setter Property="TextWrapping" Value="Wrap"/>
      <Setter Property="Margin" Value="0,3,0,0"/>
    </Style>
    <Style x:Key="Heading" TargetType="TextBlock">
      <Setter Property="FontFamily" Value="Bahnschrift SemiBold Condensed, Segoe UI"/>
      <Setter Property="FontSize" Value="15"/>
      <Setter Property="Foreground" Value="#9A9A9A"/>
      <Setter Property="Margin" Value="4,18,0,10"/>
    </Style>

    <Style x:Key="Switch" TargetType="CheckBox">
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="CheckBox">
            <StackPanel Orientation="Horizontal" Background="Transparent">
              <TextBlock x:Name="Lbl" Text="Desligado" Foreground="#8A8A8A" FontSize="14" VerticalAlignment="Center" Margin="0,0,12,0"/>
              <Border x:Name="Track" Width="48" Height="26" CornerRadius="13" Background="#3A3A3A">
                <Ellipse x:Name="Thumb" Width="20" Height="20" Fill="White" HorizontalAlignment="Left" Margin="3,0,0,0"/>
              </Border>
            </StackPanel>
            <ControlTemplate.Triggers>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Track" Property="Background" Value="#C8102E"/>
                <Setter TargetName="Thumb" Property="HorizontalAlignment" Value="Right"/>
                <Setter TargetName="Thumb" Property="Margin" Value="0,0,3,0"/>
                <Setter TargetName="Lbl" Property="Text" Value="Ligado"/>
                <Setter TargetName="Lbl" Property="Foreground" Value="#E8E8E8"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="SwitchBare" TargetType="CheckBox">
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="CheckBox">
            <Border x:Name="Track" Width="48" Height="26" CornerRadius="13" Background="#3A3A3A">
              <Ellipse x:Name="Thumb" Width="20" Height="20" Fill="White" HorizontalAlignment="Left" Margin="3,0,0,0"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Track" Property="Background" Value="#C8102E"/>
                <Setter TargetName="Thumb" Property="HorizontalAlignment" Value="Right"/>
                <Setter TargetName="Thumb" Property="Margin" Value="0,0,3,0"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Pill" TargetType="RadioButton">
      <Setter Property="Foreground" Value="#CFCFCF"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Margin" Value="0,0,6,0"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="RadioButton">
            <Border x:Name="Bd" Background="#2A2A2A" BorderBrush="#3A3A3A" BorderThickness="1" CornerRadius="5" Padding="16,8">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" TextElement.Foreground="{TemplateBinding Foreground}"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
              </Trigger>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#C8102E"/>
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
                <Setter Property="Foreground" Value="White"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="NavItem" TargetType="RadioButton">
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Margin" Value="0,0,0,6"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="RadioButton">
            <Border x:Name="Bd" Background="Transparent" BorderBrush="Transparent" BorderThickness="1" CornerRadius="5" Padding="14,12">
              <ContentPresenter/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#1D1D1D"/>
              </Trigger>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#241519"/>
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="SelectRow" TargetType="RadioButton">
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Margin" Value="0,0,0,6"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="RadioButton">
            <Border x:Name="Bd" Background="#1B1B1B" BorderBrush="#2A2A2A" BorderThickness="1" CornerRadius="5" Padding="16,13">
              <ContentPresenter/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#222222"/>
              </Trigger>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#241519"/>
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Primary" TargetType="Button">
      <Setter Property="Foreground" Value="White"/>
      <Setter Property="FontSize" Value="17"/>
      <Setter Property="FontWeight" Value="Bold"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Padding" Value="24,10"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="Bd" Background="#C8102E" CornerRadius="5" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#E0173A"/>
              </Trigger>
              <Trigger Property="IsPressed" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#A50D26"/>
              </Trigger>
              <Trigger Property="IsEnabled" Value="False">
                <Setter TargetName="Bd" Property="Background" Value="#3A2226"/>
                <Setter Property="Foreground" Value="#7A6A6D"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Ghost" TargetType="Button">
      <Setter Property="Foreground" Value="#E8E8E8"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Padding" Value="16,8"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="Bd" Background="#2A2A2A" BorderBrush="#3A3A3A" BorderThickness="1" CornerRadius="5" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
              </Trigger>
              <Trigger Property="IsPressed" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#353535"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Danger" TargetType="Button">
      <Setter Property="Foreground" Value="#FF8A8E"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Padding" Value="16,8"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="Bd" Background="#2A1619" BorderBrush="#6E222B" BorderThickness="1" CornerRadius="5" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#3D1B20"/>
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
                <Setter Property="Foreground" Value="White"/>
              </Trigger>
              <Trigger Property="IsPressed" Value="True">
                <Setter TargetName="Bd" Property="Background" Value="#521F26"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Input" TargetType="TextBox">
      <Setter Property="Background" Value="#111111"/>
      <Setter Property="Foreground" Value="#EDEDED"/>
      <Setter Property="CaretBrush" Value="#EDEDED"/>
      <Setter Property="Padding" Value="10,7"/>
      <Setter Property="FontSize" Value="14"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="TextBox">
            <Border x:Name="Bd" Background="{TemplateBinding Background}" BorderBrush="#3A3A3A" BorderThickness="1" CornerRadius="5" Padding="{TemplateBinding Padding}">
              <ScrollViewer x:Name="PART_ContentHost"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsKeyboardFocused" Value="True">
                <Setter TargetName="Bd" Property="BorderBrush" Value="#C8102E"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

  </Window.Resources>

  <Grid>
    <Grid>
      <Grid.RowDefinitions>
        <RowDefinition Height="Auto"/>
        <RowDefinition Height="*"/>
        <RowDefinition Height="Auto"/>
      </Grid.RowDefinitions>

      <!-- CABECALHO -->
      <Border Grid.Row="0" Background="#121212" BorderBrush="#C8102E" BorderThickness="0,0,0,1" Padding="28,20,28,16">
        <Grid>
          <StackPanel VerticalAlignment="Center">
            <TextBlock Text="RAMSOLIGHT" FontFamily="Bahnschrift SemiBold Condensed, Segoe UI" FontSize="34" FontWeight="Bold" Foreground="White"/>
            <TextBlock x:Name="Subtitle" FontSize="12" FontWeight="SemiBold" Foreground="#9A9A9A" Margin="2,2,0,0"/>
          </StackPanel>
          <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center">
            <Button x:Name="BtnUpdate" Style="{StaticResource Ghost}" Content="Procurar atualizações" Margin="0,0,12,0" Padding="14,6"/>
            <Border CornerRadius="16" Background="#1B1B1B" BorderBrush="#2E2E2E" BorderThickness="1" Padding="14,6" VerticalAlignment="Center">
              <StackPanel Orientation="Horizontal">
                <Ellipse x:Name="PillDot" Width="9" Height="9" Fill="#E5B800" Margin="0,0,8,0" VerticalAlignment="Center"/>
                <TextBlock x:Name="PillText" Foreground="#CFCFCF" FontSize="13"/>
              </StackPanel>
            </Border>
          </StackPanel>
        </Grid>
      </Border>

      <!-- MENU + PAGINAS -->
      <Grid Grid.Row="1">
        <Grid.ColumnDefinitions>
          <ColumnDefinition Width="250"/>
          <ColumnDefinition Width="*"/>
        </Grid.ColumnDefinitions>
        <Border Background="#161616" BorderBrush="#242424" BorderThickness="0,0,1,0" Padding="12,16">
          <StackPanel x:Name="NavPanel"/>
        </Border>
        <ScrollViewer x:Name="PageScroll" Grid.Column="1" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
          <StackPanel x:Name="PageHost" Margin="26,10,26,22"/>
        </ScrollViewer>
      </Grid>

      <!-- RODAPE -->
      <Border Grid.Row="2" Background="#141414" BorderBrush="#242424" BorderThickness="0,1,0,0" Padding="24,16">
        <Grid>
          <StackPanel Orientation="Horizontal" HorizontalAlignment="Left" VerticalAlignment="Center">
            <CheckBox x:Name="SwClose" Style="{StaticResource SwitchBare}" VerticalAlignment="Center"/>
            <TextBlock Text="Fechar o launcher ao concluir a instalação" Foreground="#CFCFCF" Margin="12,0,0,0" VerticalAlignment="Center"/>
          </StackPanel>
          <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center">
            <Border BorderBrush="#3A3A3A" BorderThickness="1" CornerRadius="4" Padding="10,5" Margin="0,0,14,0" VerticalAlignment="Center">
              <TextBlock Text="Enter" Foreground="#8A8A8A" FontSize="12"/>
            </Border>
            <Button x:Name="BtnInstall" Style="{StaticResource Primary}" Width="220" Height="50" Content="▶  INSTALAR"/>
          </StackPanel>
        </Grid>
      </Border>
    </Grid>

    <!-- JANELA DE AVISO / TERMOS -->
    <Grid x:Name="Overlay" Visibility="Collapsed" Background="#E6000000">
      <Border Width="660" MaxHeight="620" VerticalAlignment="Center" HorizontalAlignment="Center"
              Background="#1B1B1B" BorderBrush="#C8102E" BorderThickness="1" CornerRadius="8" Padding="28,24">
        <Grid>
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
          </Grid.RowDefinitions>
          <TextBlock x:Name="OvTitle" FontFamily="Bahnschrift SemiBold Condensed, Segoe UI" FontSize="24" Foreground="White" Margin="0,0,0,12" TextWrapping="Wrap"/>
          <ScrollViewer Grid.Row="1" MaxHeight="420" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
            <TextBlock x:Name="OvBody" TextWrapping="Wrap" Foreground="#D0D0D0" FontSize="13" LineHeight="20" Margin="0,0,12,0"/>
          </ScrollViewer>
          <StackPanel Grid.Row="2" Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,20,0,0">
            <Button x:Name="OvBtn2" Style="{StaticResource Ghost}" Visibility="Collapsed" Margin="0,0,10,0" Padding="22,11"/>
            <Button x:Name="OvBtn1" Style="{StaticResource Primary}" FontSize="14" Padding="28,11"/>
          </StackPanel>
        </Grid>
      </Border>
    </Grid>
  </Grid>
</Window>
'@

# ---------------------------------------------------------------------
#  UTILITARIOS
# ---------------------------------------------------------------------
function Show-Error($err) {
    try {
        New-Item -ItemType Directory -Force -Path $AppData | Out-Null
        Add-Content -Path (Join-Path $AppData 'erro.log') -Value ("[{0}] {1}`r`n{2}`r`n" -f (Get-Date), $err, $err.ScriptStackTrace)
    } catch {}
    [void][System.Windows.MessageBox]::Show("Ocorreu um erro:`n`n$($err.Exception.Message)", 'RamsoLight Launcher', 'OK', 'Error')
}

function Esc([string]$s) { [System.Security.SecurityElement]::Escape($s) }
function New-El([string]$xaml) { [System.Windows.Markup.XamlReader]::Parse($xaml) }
function Get-Brush([string]$hex) { (New-Object System.Windows.Media.BrushConverter).ConvertFromString($hex) }

function ConvertTo-SafeVersion([string]$v) {
    $clean = ($v -replace '^[vV]', '').Trim()
    $parts = $clean -split '\.'
    if ($parts.Count -eq 1 -and $parts[0] -match '^\d+$') { $clean = "$clean.0" }
    try { return [version]$clean } catch { return [version]'0.0' }
}

# ---------------------------------------------------------------------
#  PLUGINS, CONFIGURACOES INDIVIDUAIS E ESTADO
# ---------------------------------------------------------------------
function Find-ZipEntry($zip, [string]$fileName) {
    $norm = $fileName.Replace('\', '/').TrimStart('/').ToLowerInvariant()
    foreach ($e in $zip.Entries) {
        if ([string]::IsNullOrEmpty($e.Name)) { continue }
        $eFull = $e.FullName.Replace('\', '/').TrimStart('/').ToLowerInvariant()
        if ($eFull -eq $norm) { return $e }
    }
    foreach ($e in $zip.Entries) {
        if ([string]::IsNullOrEmpty($e.Name)) { continue }
        if ($e.Name.ToLowerInvariant() -eq $norm) { return $e }
    }
    return $null
}

function Read-ZipText([string]$zipPath, [string]$fileName) {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
    try {
        $entry = Find-ZipEntry $zip $fileName
        if (-not $entry) { return $null }
        $stream = $entry.Open()
        try {
            $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::UTF8, $true)
            try { return $reader.ReadToEnd() }
            finally { $reader.Dispose() }
        } finally { $stream.Dispose() }
    } finally { $zip.Dispose() }
}

function Test-ZipEntry([string]$zipPath, [string]$fileName) {
    if (-not (Test-Path $zipPath)) { return $false }
    $zip = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
    try { return ($null -ne (Find-ZipEntry $zip $fileName)) }
    finally { $zip.Dispose() }
}

function Copy-ZipEntryToFile([string]$zipPath, [string]$fileName, [string]$destPath) {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
    try {
        $entry = Find-ZipEntry $zip $fileName
        if (-not $entry) { throw "Arquivo '$fileName' não encontrado dentro do pacote." }
        $src = $entry.Open()
        try {
            $dst = [System.IO.File]::Create($destPath)
            try { $src.CopyTo($dst) }
            finally { $dst.Dispose() }
        } finally { $src.Dispose() }
    } finally { $zip.Dispose() }
}

function Test-PluginFile($plugin, [string]$relName) {
    if (-not $plugin -or -not $relName) { return $false }
    if ($plugin.IsPackage) {
        return (Test-ZipEntry $plugin.PackagePath $relName)
    }
    return (Test-Path (Join-Path $plugin.Dir $relName))
}

function Read-PluginText($plugin, [string]$relName) {
    if ($plugin.IsPackage) {
        $txt = Read-ZipText $plugin.PackagePath $relName
        if ($null -eq $txt) { throw "Arquivo '$relName' não encontrado dentro de $($plugin.SourceLabel)." }
        return $txt
    }
    return [System.IO.File]::ReadAllText((Join-Path $plugin.Dir $relName))
}

function Copy-PluginFile($plugin, [string]$relName, [string]$destPath) {
    if ($plugin.IsPackage) {
        Copy-ZipEntryToFile $plugin.PackagePath $relName $destPath
    } else {
        Copy-Item -Path (Join-Path $plugin.Dir $relName) -Destination $destPath -Force
    }
}

function Get-Plugins {
    $list = @()
    $seenIds = @{}
    $dir = Join-Path $Root 'plugins'
    if (-not (Test-Path $dir)) { return $list }

    # 1) Pastas soltas (prioridade durante desenvolvimento)
    foreach ($d in (Get-ChildItem -Path $dir -Directory | Sort-Object Name)) {
        $mf = Join-Path $d.FullName 'plugin.json'
        if (Test-Path $mf) {
            try {
                $m = Get-Content -Raw -Encoding UTF8 -Path $mf | ConvertFrom-Json
                if ($m -and $m.id -and -not $seenIds.ContainsKey($m.id)) {
                    $m | Add-Member -NotePropertyName Dir -NotePropertyValue $d.FullName -Force
                    $m | Add-Member -NotePropertyName PackagePath -NotePropertyValue $null -Force
                    $m | Add-Member -NotePropertyName IsPackage -NotePropertyValue $false -Force
                    $m | Add-Member -NotePropertyName SourceLabel -NotePropertyValue 'PASTA' -Force
                    $seenIds[$m.id] = $true
                    $list += $m
                }
            } catch {}
        }
    }

    # 2) Pacotes fechados (.rlp e .zip) lidos direto da memoria
    $pkgs = @(Get-ChildItem -Path $dir -File | Where-Object { $_.Extension -in '.rlp', '.zip' } | Sort-Object Name)
    foreach ($f in $pkgs) {
        try {
            $raw = Read-ZipText $f.FullName 'plugin.json'
            if ($raw) {
                $m = $raw | ConvertFrom-Json
                if ($m -and $m.id -and -not $seenIds.ContainsKey($m.id)) {
                    $extLabel = $f.Extension.ToUpper()
                    $m | Add-Member -NotePropertyName Dir -NotePropertyValue $null -Force
                    $m | Add-Member -NotePropertyName PackagePath -NotePropertyValue $f.FullName -Force
                    $m | Add-Member -NotePropertyName IsPackage -NotePropertyValue $true -Force
                    $m | Add-Member -NotePropertyName SourceLabel -NotePropertyValue $extLabel -Force
                    $seenIds[$m.id] = $true
                    $list += $m
                }
            }
        } catch {}
    }

    return @($list | Sort-Object name)
}

function Invoke-ImportPlugin {
    $dlg = New-Object System.Windows.Forms.OpenFileDialog
    $dlg.Title = 'Importar pacote de plugin (.rlp ou .zip)'
    $dlg.Filter = 'Pacotes de Plugin (*.rlp;*.zip)|*.rlp;*.zip'
    $dlg.Multiselect = $true
    if ($dlg.ShowDialog() -ne 'OK') { return }

    $pDir = Join-Path $Root 'plugins'
    if (-not (Test-Path $pDir)) { New-Item -ItemType Directory -Force -Path $pDir | Out-Null }

    $okList = @()
    $errList = @()

    foreach ($file in $dlg.FileNames) {
        $fname = [System.IO.Path]::GetFileName($file)
        try {
            $raw = Read-ZipText $file 'plugin.json'
            if (-not $raw) { throw 'plugin.json não encontrado no pacote.' }
            $meta = $raw | ConvertFrom-Json
            if (-not $meta.id -or -not $meta.name -or -not $meta.files) {
                throw 'plugin.json incompleto (faltando id, name ou files).'
            }
            if (-not (Test-ZipEntry $file $meta.files.template)) {
                throw "Modelo Lua ($($meta.files.template)) não encontrado no pacote."
            }
            if (-not (Test-ZipEntry $file $meta.files.xml)) {
                throw "Arquivo XML ($($meta.files.xml)) não encontrado no pacote."
            }
            $destFile = Join-Path $pDir $fname
            Copy-Item -Path $file -Destination $destFile -Force
            $okList += ("{0} v{1} ({2})" -f $meta.name, $meta.version, $fname)
        } catch {
            $errList += ("{0}: {1}" -f $fname, $_.Exception.Message)
        }
    }

    $script:PluginList = @(Get-Plugins)
    if ($script:CurrentPageKind -eq 'plugins') { Show-PluginsPage }
    Update-Status

    $lines = @()
    if ($okList.Count -gt 0) {
        $lines += "Importados com sucesso:`n- " + ($okList -join "`n- ")
    }
    if ($errList.Count -gt 0) {
        $lines += "Ignorados por erro:`n- " + ($errList -join "`n- ")
    }
    if ($lines.Count -gt 0) {
        Show-Overlay 'Importação de plugins' ($lines -join "`n`n") 'OK' $null $null $null
    }
}

function Read-Settings {
    if (Test-Path $SettingsFile) {
        try { return (Get-Content -Raw -Encoding UTF8 -Path $SettingsFile | ConvertFrom-Json) } catch {}
    }
    return $null
}

function Initialize-AllValues {
    $script:AllValues = @{}
    if (-not $script:Settings) { return }

    if ($script:Settings.pluginValues) {
        foreach ($pProp in $script:Settings.pluginValues.PSObject.Properties) {
            $map = @{}
            if ($pProp.Value) {
                foreach ($vProp in $pProp.Value.PSObject.Properties) {
                    $map[$vProp.Name] = $vProp.Value
                }
            }
            $script:AllValues[$pProp.Name] = $map
        }
    }
    elseif ($script:Settings.values -and $script:Settings.pluginId) {
        # Migracao automatica do formato antigo (v0.1) para configuracoes individuais
        $map = @{}
        foreach ($vProp in $script:Settings.values.PSObject.Properties) {
            $map[$vProp.Name] = $vProp.Value
        }
        $script:AllValues[[string]$script:Settings.pluginId] = $map
    }
}

function Save-Settings {
    New-Item -ItemType Directory -Force -Path $AppData | Out-Null
    if ($script:Plugin -and $script:Values) {
        $script:AllValues[$script:Plugin.id] = $script:Values
    }
    $terms = ''
    if ($script:TermsAccepted) { $terms = $TermsVersion }
    $close = $false
    if ($SwClose) { $close = [bool]$SwClose.IsChecked }
    $activeId = ''
    if ($script:Plugin) { $activeId = $script:Plugin.id }

    $obj = [ordered]@{
        termsAccepted = $terms
        closeOnFinish = $close
        pluginId      = $activeId
        destType      = $script:Dest.Type
        destVersion   = $script:Dest.VersionName
        destDrive     = $script:Dest.Drive
        destFolder    = $script:Dest.Folder
        pluginValues  = $script:AllValues
    }
    ($obj | ConvertTo-Json -Depth 6) | Set-Content -Path $SettingsFile -Encoding UTF8
}

function Initialize-Values {
    $script:Values = @{}
    if (-not $script:Plugin) { return }
    $saved = $null
    if ($script:AllValues -and $script:AllValues.ContainsKey($script:Plugin.id)) {
        $saved = $script:AllValues[$script:Plugin.id]
    }
    foreach ($s in $script:Plugin.sections) {
        foreach ($o in $s.options) {
            if ($o.key) {
                $v = $o.default
                if ($saved -and $saved.ContainsKey($o.key)) { $v = $saved[$o.key] }
                $script:Values[$o.key] = $v
            }
        }
    }
    $script:AllValues[$script:Plugin.id] = $script:Values
}

function Get-Ma2Versions($plugin) {
    $res = @()
    if (Test-Path $Ma2Base) {
        foreach ($d in (Get-ChildItem -Path $Ma2Base -Directory -Filter 'gma2_V_*' -ErrorAction SilentlyContinue)) {
            $v = $d.Name -replace '^gma2_V_', ''
            $pl = Join-Path $d.FullName 'plugins'
            $sort = ConvertTo-SafeVersion $v
            $installed = $false
            if ($plugin -and $plugin.files -and $plugin.files.outLua) {
                $installed = Test-Path (Join-Path $pl $plugin.files.outLua)
            }
            $res += [pscustomobject]@{
                Name       = $d.Name
                Version    = $v
                Modified   = $d.LastWriteTime
                PluginsDir = $pl
                Sort       = $sort
                Installed  = $installed
            }
        }
    }
    return @($res | Sort-Object Sort -Descending)
}

function Get-UsbDrives {
    $out = @()
    foreach ($d in [System.IO.DriveInfo]::GetDrives()) {
        try {
            if ($d.DriveType -eq 'Removable' -and $d.IsReady) {
                $out += [pscustomobject]@{
                    Letter = $d.Name.Substring(0, 1).ToUpper()
                    Label  = $d.VolumeLabel
                    SizeGB = [math]::Round($d.TotalSize / 1GB, 1)
                }
            }
        } catch {}
    }
    return $out
}

function Update-Versions {
    $script:Versions  = @(Get-Ma2Versions $script:Plugin)
    $script:UsbDrives = @(Get-UsbDrives)
    $script:Dest.Version = $null
    if ($script:Dest.VersionName) {
        $script:Dest.Version = $script:Versions | Where-Object { $_.Name -eq $script:Dest.VersionName } | Select-Object -First 1
    }
}

function Open-Ma2BaseFolder {
    if (Test-Path $Ma2Base) {
        Start-Process explorer.exe $Ma2Base
    } else {
        $parent = Split-Path -Path $Ma2Base -Parent
        if (Test-Path $parent) {
            Start-Process explorer.exe $parent
        } else {
            Show-Overlay 'Pasta não encontrada' "A pasta base do grandMA2 ainda não existe neste computador:`n$Ma2Base`n`nAbra o grandMA2 onPC pelo menos uma vez para que ela seja criada." 'OK' $null $null $null
        }
    }
}

function Get-DestPath {
    switch ($script:Dest.Type) {
        'pc'  { if ($script:Dest.Version) { return $script:Dest.Version.PluginsDir } }
        'usb' { if ($script:Dest.Drive -and (Test-Path ($script:Dest.Drive + ':\'))) { return ($script:Dest.Drive + ':\grandMA2\plugins') } }
        'dir' { if ($script:Dest.Folder -and $script:Dest.Folder.Trim()) { return $script:Dest.Folder.Trim().Trim('"').TrimEnd('\') } }
    }
    return $null
}

function Test-PluginInstalledAt($plugin, [string]$destPath) {
    if (-not $plugin -or -not $destPath) { return $false }
    $lua = Join-Path $destPath $plugin.files.outLua
    $xml = Join-Path $destPath $plugin.files.outXml
    return ((Test-Path $lua) -or (Test-Path $xml))
}

function ConvertTo-LuaValue($opt, $val) {
    if ($val -is [bool]) { return $val.ToString().ToLower() }
    $s = [string]$val
    if ($opt.sanitize) {
        $s = $s -replace '[^A-Za-z0-9_. -]', ''
    } else {
        $s = $s.Replace('\', '\\').Replace('"', '\"')
    }
    return $s.Trim()
}

function Build-Lua {
    $tpl = Read-PluginText $script:Plugin $script:Plugin.files.template
    foreach ($s in $script:Plugin.sections) {
        foreach ($o in $s.options) {
            if ($o.key) {
                $tpl = $tpl.Replace('@@' + $o.key + '@@', (ConvertTo-LuaValue $o $script:Values[$o.key]))
            }
        }
    }
    if ($tpl -match '@@') { throw 'O modelo do plugin ficou com campos sem preencher.' }
    return $tpl
}

function New-Row($label, $value, $level) { [pscustomobject]@{ Label = $label; Value = $value; Level = $level } }

function Get-Readiness {
    $rows = @()
    $reason = $null
    $p = $script:Plugin

    if (-not $p) {
        $rows += New-Row 'Plugin selecionado' 'nenhum (clique em Configurar na Biblioteca)' 'warn'
        $reason = 'Selecione um plugin na Biblioteca'
    } else {
        $rows += New-Row 'Plugin selecionado' ("{0} v{1}" -f $p.name, $p.version) 'ok'

        $tplOk = Test-PluginFile $p $p.files.template
        $xmlOk = Test-PluginFile $p $p.files.xml
        if ($tplOk) { $rows += New-Row 'Modelo do plugin' $p.files.template 'ok' }
        else { $rows += New-Row 'Modelo do plugin' 'não encontrado' 'err'; if (-not $reason) { $reason = 'Arquivo do plugin não encontrado' } }
        if ($xmlOk) { $rows += New-Row 'Cadastro do plugin (XML)' $p.files.xml 'ok' }
        else { $rows += New-Row 'Cadastro do plugin (XML)' 'não encontrado' 'err'; if (-not $reason) { $reason = 'Arquivo do plugin não encontrado' } }

        $missing = @()
        foreach ($s in $p.sections) {
            foreach ($o in $s.options) {
                if ($o.type -eq 'text' -and $o.required) {
                    if ([string]::IsNullOrWhiteSpace((ConvertTo-LuaValue $o $script:Values[$o.key]))) { $missing += $o.title }
                }
            }
        }
        if ($missing.Count -eq 0) { $rows += New-Row 'Configuração do plugin' 'completa' 'ok' }
        else { $rows += New-Row 'Configuração do plugin' ('preencha: ' + ($missing -join ', ')) 'err'; if (-not $reason) { $reason = 'Preencha: ' + ($missing -join ', ') } }
    }

    if ($script:Versions.Count -gt 0) {
        $names = ($script:Versions | ForEach-Object { $_.Version }) -join ', '
        $rows += New-Row 'grandMA2 onPC' ("{0} encontrada(s): {1}" -f $script:Versions.Count, $names) 'ok'
    } else {
        $rows += New-Row 'grandMA2 onPC' 'nenhuma versão neste PC (use pendrive ou outra pasta)' 'warn'
    }

    $dest = Get-DestPath
    if ($dest) { $rows += New-Row 'Pasta de destino' $dest 'ok' }
    else { $rows += New-Row 'Pasta de destino' 'escolha na tela Instalação' 'warn'; if (-not $reason) { $reason = 'Escolha o destino da instalação' } }

    if ($script:TermsAccepted) { $rows += New-Row 'Termos de uso' 'aceitos' 'ok' }
    else { $rows += New-Row 'Termos de uso' 'não aceitos' 'err'; if (-not $reason) { $reason = 'Aceite os termos de uso' } }

    return @{ Ready = (-not $reason); Reason = $reason; Rows = $rows }
}

# ---------------------------------------------------------------------
#  ATUALIZACOES VIA GITHUB
# ---------------------------------------------------------------------
function Invoke-CheckUpdates {
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        $url = "https://api.github.com/repos/$GithubRepo/releases/latest"
        $headers = @{ 'User-Agent' = "RamsoLightLauncher/$AppVersion" }
        $rel = Invoke-RestMethod -Uri $url -Headers $headers -TimeoutSec 12

        $latestRaw = ([string]$rel.tag_name).Trim()
        $latestVer = ConvertTo-SafeVersion $latestRaw
        $curVer    = ConvertTo-SafeVersion $AppVersion
        $script:UpdateUrl = [string]$rel.html_url

        if ($latestVer -gt $curVer) {
            $notes = [string]$rel.body
            if ([string]::IsNullOrWhiteSpace($notes)) { $notes = 'Sem notas de versão informadas na release.' }
            $msg = "Nova versão disponível: $latestRaw (versão atual: v$AppVersion)`n`nRepositório: github.com/$GithubRepo`n`nNovidades:`n$notes"
            Show-Overlay 'Atualização disponível' $msg 'ABRIR NO GITHUB' 'DEPOIS' {
                if ($script:UpdateUrl) { Start-Process $script:UpdateUrl }
            } $null
        } else {
            Show-Overlay 'Tudo atualizado' "Você já está usando a versão mais recente (v$AppVersion).`n`nÚltima release publicada em github.com/$GithubRepo`: $latestRaw" 'OK' $null $null $null
        }
    } catch {
        $status = $null
        if ($_.Exception.Response) {
            try { $status = [int]$_.Exception.Response.StatusCode } catch {}
        }
        $script:RepoUrl = "https://github.com/$GithubRepo"
        if ($status -eq 404) {
            Show-Overlay 'Nenhuma release encontrada' "Não encontrei nenhuma release publicada em:`ngithub.com/$GithubRepo`n`nPublique uma Release no GitHub (ex: tag v0.3) ou confira se o nome do repositório em `$GithubRepo está correto." 'ABRIR REPOSITÓRIO' 'FECHAR' {
                Start-Process $script:RepoUrl
            } $null
        } else {
            Show-Overlay 'Não foi possível verificar' "Erro ao consultar o GitHub ($GithubRepo):`n`n$($_.Exception.Message)`n`nVerifique sua conexão com a internet." 'OK' $null $null $null
        }
    }
}

# ---------------------------------------------------------------------
#  ELEMENTOS DE INTERFACE
# ---------------------------------------------------------------------
function New-Card {
    param([string]$Title, [string]$Desc, $Control)
    $card = New-El ("<Border $NS Style='{DynamicResource Card}'>" +
        "<Grid><Grid.ColumnDefinitions><ColumnDefinition Width='*'/><ColumnDefinition Width='Auto'/></Grid.ColumnDefinitions>" +
        "<StackPanel VerticalAlignment='Center' Margin='0,0,18,0'><TextBlock Style='{DynamicResource CardTitle}'/><TextBlock Style='{DynamicResource CardDesc}'/></StackPanel>" +
        "<ContentControl Grid.Column='1' VerticalAlignment='Center'/></Grid></Border>")
    $stack = $card.Child.Children[0]
    $stack.Children[0].Text = $Title
    if ($Desc) { $stack.Children[1].Text = $Desc } else { $stack.Children[1].Visibility = 'Collapsed' }
    if ($Control) { $card.Child.Children[1].Content = $Control }
    return $card
}

function New-Heading([string]$Text) {
    $tb = New-El "<TextBlock $NS Style='{DynamicResource Heading}'/>"
    $tb.Text = $Text.ToUpper()
    return $tb
}

function New-Button([string]$Text, [string]$StyleKey, $Tag, [scriptblock]$OnClick) {
    $b = New-Object System.Windows.Controls.Button
    $b.Content = $Text
    $b.Style = $window.FindResource($StyleKey)
    $b.Tag = $Tag
    if ($OnClick) { $b.Add_Click($OnClick) }
    return $b
}

function New-Switch($key, $checked) {
    $cb = New-Object System.Windows.Controls.CheckBox
    $cb.Style = $window.FindResource('Switch')
    $cb.IsChecked = [bool]$checked
    $cb.Tag = $key
    $cb.Add_Checked({ param($s, $e) Set-Value $s.Tag $true })
    $cb.Add_Unchecked({ param($s, $e) Set-Value $s.Tag $false })
    return $cb
}

function New-TextInput($key, $text) {
    $tb = New-Object System.Windows.Controls.TextBox
    $tb.Style = $window.FindResource('Input')
    $tb.Width = 270
    $tb.Text = [string]$text
    $tb.Tag = $key
    $tb.Add_TextChanged({ param($s, $e) Set-Value $s.Tag $s.Text })
    return $tb
}

function New-Choice($opt, $current) {
    $sp = New-Object System.Windows.Controls.StackPanel
    $sp.Orientation = 'Horizontal'
    foreach ($it in $opt.choices) {
        $rb = New-Object System.Windows.Controls.RadioButton
        $rb.Style = $window.FindResource('Pill')
        $rb.Content = $it.label
        $rb.GroupName = $opt.key
        $rb.Tag = @($opt.key, $it.value)
        $rb.IsChecked = ($it.value -eq $current)
        $rb.Add_Checked({ param($s, $e) $k = $s.Tag[0]; $v = $s.Tag[1]; Set-Value $k $v })
        $sp.Children.Add($rb) | Out-Null
    }
    return $sp
}

function New-StatusRow($label, $value, $level) {
    $color = '#E5484D'
    if ($level -eq 'ok') { $color = '#3CCB5A' } elseif ($level -eq 'warn') { $color = '#E5B800' }
    New-El ("<Grid $NS Margin='0,0,0,10'><Grid.ColumnDefinitions><ColumnDefinition Width='24'/><ColumnDefinition Width='240'/><ColumnDefinition Width='*'/></Grid.ColumnDefinitions>" +
        "<Ellipse Width='10' Height='10' Fill='$color' HorizontalAlignment='Left' VerticalAlignment='Center'/>" +
        "<TextBlock Grid.Column='1' Text='$(Esc $label)' Foreground='#E8E8E8' FontSize='14'/>" +
        "<TextBlock Grid.Column='2' Text='$(Esc $value)' Foreground='#9A9A9A' FontSize='14' TextWrapping='Wrap'/></Grid>")
}

# ---------------------------------------------------------------------
#  ATUALIZACAO DA TELA
# ---------------------------------------------------------------------
function Test-ShowIf($opt) {
    if (-not $opt.showIf) { return $true }
    foreach ($c in @($opt.showIf)) {
        if ($script:Values[$c.key] -ne $c.value) { return $false }
    }
    return $true
}

function Update-Visibility {
    foreach ($c in $PageHost.Children) {
        $t = $c.Tag
        if ($t -ne $null -and $t.PSObject.Properties['type']) {
            if (Test-ShowIf $t) { $c.Visibility = 'Visible' } else { $c.Visibility = 'Collapsed' }
        }
    }
}

function Update-Preview {
    if (-not $script:PreviewBlock -or -not $script:Values) { return }
    if ($script:Values.ContainsKey('NOME_PARTIAL')) {
        $name = ([string]$script:Values['NOME_PARTIAL']) -replace '[^A-Za-z0-9_. -]', ''
        $name = ($name -replace '\.show\.gz$', '').Trim()
        $auto = ($script:Values['MODO_AUTOMATICO'] -eq $true)
        $stamp = ''
        if ($auto -and $script:Values['USAR_DATA_HORA'] -eq $true) {
            $now = Get-Date
            $stamp = '_' + $now.ToString('ddMM') + '_' + $now.ToString('HHmm')
        }
        $txt = 'Original: ' + ([string]$script:Values['PREFIXO_BACKUP_ORIGINAL']).Trim() + $name + $stamp
        if (-not $auto -or $script:Values['BACKUP_FINAL'] -eq $true) {
            $txt += "`nFinal:    " + ([string]$script:Values['PREFIXO_BACKUP_FINAL']).Trim() + $name + $stamp
        }
        if (-not $auto) { $txt += "`n(no modo manual a mesa pergunta data/hora e backup final)" }
        $script:PreviewBlock.Text = $txt
    } else {
        $lines = @()
        foreach ($k in ($script:Values.Keys | Sort-Object)) {
            $lines += ("{0} = {1}" -f $k, $script:Values[$k])
        }
        $script:PreviewBlock.Text = ($lines -join "`n")
    }
}

function Update-Status {
    if (-not $window -or -not $PillText) { return }
    $r = Get-Readiness
    if ($r.Ready) {
        $PillDot.Fill = Get-Brush '#3CCB5A'
        $PillText.Text = 'Pronto para instalar'
    } else {
        $PillDot.Fill = Get-Brush '#E5B800'
        $PillText.Text = $r.Reason
    }
    $BtnInstall.IsEnabled = $r.Ready
    if ($script:StatusPanel) {
        $script:StatusPanel.Children.Clear()
        foreach ($row in $r.Rows) {
            $script:StatusPanel.Children.Add((New-StatusRow $row.Label $row.Value $row.Level)) | Out-Null
        }
    }
}

function Set-Value($key, $val) {
    $script:Values[$key] = $val
    if ($script:Plugin) { $script:AllValues[$script:Plugin.id] = $script:Values }
    Update-Visibility
    Update-Preview
    Update-Status
}

# ---------------------------------------------------------------------
#  JANELA DE AVISO / TERMOS
# ---------------------------------------------------------------------
function Show-Overlay($Title, $Body, $Btn1, $Btn2, $Act1, $Act2) {
    $OvTitle.Text = $Title
    $OvBody.Text = $Body
    $OvBtn1.Content = $Btn1
    if ($Btn2) { $OvBtn2.Content = $Btn2; $OvBtn2.Visibility = 'Visible' } else { $OvBtn2.Visibility = 'Collapsed' }
    $script:Act1 = $Act1
    $script:Act2 = $Act2
    $Overlay.Visibility = 'Visible'
}

# ---------------------------------------------------------------------
#  DESINSTALACAO DE PLUGIN
# ---------------------------------------------------------------------
function Invoke-Uninstall($plugin) {
    if (-not $plugin) { return }
    $dest = Get-DestPath
    if (-not $dest) {
        Show-Overlay 'Destino não definido' 'Escolha primeiro a versão do grandMA2 onPC, pendrive ou pasta na tela Instalação para saber de onde remover o plugin.' 'IR PARA INSTALAÇÃO' 'CANCELAR' {
            Select-Nav ($script:NavButtons.Count - 2)
        } $null
        return
    }

    $luaOut = Join-Path $dest $plugin.files.outLua
    $xmlOut = Join-Path $dest $plugin.files.outXml
    if (-not (Test-Path $luaOut) -and -not (Test-Path $xmlOut)) {
        Show-Overlay 'Plugin não instalado neste destino' "O plugin '$($plugin.name)' não foi encontrado em:`n$dest" 'OK' $null $null $null
        return
    }

    $script:PendingUninstall = @{
        Plugin = $plugin
        Dest   = $dest
        Files  = @($luaOut, $xmlOut)
    }

    $msg = "Tem certeza que deseja desinstalar '$($plugin.name)' de:`n$dest`n`nSerão removidos os arquivos $($plugin.files.outLua) e $($plugin.files.outXml). Suas configurações salvas no launcher serão mantidas."
    Show-Overlay 'Desinstalar plugin' $msg 'DESINSTALAR' 'CANCELAR' {
        try {
            $info = $script:PendingUninstall
            foreach ($f in $info.Files) {
                if (Test-Path $f) {
                    Set-ItemProperty -Path $f -Name IsReadOnly -Value $false
                    Remove-Item -Path $f -Force
                }
            }
            Update-Versions
            Update-Status
            if ($script:CurrentPageKind -eq 'plugins') { Render-LibraryCards }
            elseif ($script:CurrentPageKind -eq 'install') { Build-DestArea; Update-UninstallInstallBtn }
            Show-Overlay 'Plugin desinstalado' "O plugin '$($info.Plugin.name)' foi removido de:`n$($info.Dest)" 'OK' $null $null $null
        } catch {
            Show-Overlay 'Não consegui desinstalar' "Erro ao remover os arquivos:`n`n$($_.Exception.Message)`n`nTente executar o launcher como administrador." 'OK' $null $null $null
        }
    } $null
}

# ---------------------------------------------------------------------
#  PAGINAS (BIBLIOTECA, SECOES, INSTALACAO, SOBRE)
# ---------------------------------------------------------------------
function Render-LibraryCards {
    if (-not $script:LibraryListPanel) { return }
    $script:LibraryListPanel.Children.Clear()
    $filter = ''
    if ($script:LibraryFilterBox) { $filter = $script:LibraryFilterBox.Text.Trim() }
    $dest = Get-DestPath

    $shown = 0
    foreach ($p in $script:PluginList) {
        if ($filter -and ($p.name -notlike "*$filter*") -and ($p.description -notlike "*$filter*") -and ($p.id -notlike "*$filter*")) {
            continue
        }
        $shown++

        $vers = @(Get-Ma2Versions $p | Where-Object { $_.Installed })
        $isInstalledDest = Test-PluginInstalledAt $p $dest

        if ($vers.Count -gt 0) {
            $st = 'Instalado no onPC: ' + (($vers | ForEach-Object { $_.Version }) -join ', ')
        } else {
            $st = 'Ainda não instalado no onPC deste computador.'
        }
        if ($dest -and $script:Dest.Type -ne 'pc') {
            if ($isInstalledDest) { $st += ' | Instalado no destino atual.' }
        }

        $badges = ''
        if ($p.SourceLabel) {
            $badges += "<Border Background='#252525' BorderBrush='#383838' BorderThickness='1' CornerRadius='3' Padding='6,2' Margin='10,0,0,0' VerticalAlignment='Center'><TextBlock Text='$(Esc $p.SourceLabel)' Foreground='#B0B0B0' FontSize='10' FontWeight='Bold'/></Border>"
        }
        if ($isInstalledDest -or $vers.Count -gt 0) {
            $badges += "<Border Background='#1E3A26' CornerRadius='3' Padding='7,2' Margin='8,0,0,0' VerticalAlignment='Center'><TextBlock Text='INSTALADO' Foreground='#3CCB5A' FontSize='10' FontWeight='Bold'/></Border>"
        }

        $actions = New-Object System.Windows.Controls.StackPanel
        $actions.Orientation = 'Horizontal'

        $btnCfg = New-Button 'Configurar' 'Ghost' $p {
            param($s, $e)
            try { Set-ActivePlugin $s.Tag; Select-Nav 1 } catch { Show-Error $_ }
        }
        $actions.Children.Add($btnCfg) | Out-Null

        if ($isInstalledDest) {
            $btnDel = New-Button 'Desinstalar' 'Danger' $p {
                param($s, $e)
                try { Invoke-Uninstall $s.Tag } catch { Show-Error $_ }
            }
            $btnDel.Margin = '8,0,0,0'
            $actions.Children.Add($btnDel) | Out-Null
        }

        $card = New-El ("<Border $NS Style='{DynamicResource Card}'>" +
            "<Grid><Grid.ColumnDefinitions><ColumnDefinition Width='*'/><ColumnDefinition Width='Auto'/></Grid.ColumnDefinitions>" +
            "<StackPanel VerticalAlignment='Center' Margin='0,0,18,0'>" +
            "<StackPanel Orientation='Horizontal'><TextBlock Text='$(Esc ($p.name + '  v' + $p.version))' Style='{DynamicResource CardTitle}' VerticalAlignment='Center'/>$badges</StackPanel>" +
            "<TextBlock Text='$(Esc ($p.description + "`n" + $st))' Style='{DynamicResource CardDesc}'/>" +
            "</StackPanel>" +
            "<ContentControl Grid.Column='1' VerticalAlignment='Center'/></Grid></Border>")
        $card.Child.Children[1].Content = $actions
        $script:LibraryListPanel.Children.Add($card) | Out-Null
    }

    if ($shown -eq 0) {
        if ($script:PluginList.Count -eq 0) {
            $script:LibraryListPanel.Children.Add((New-Card 'Biblioteca vazia' 'Clique em "Importar .rlp" acima ou coloque pacotes .rlp / pastas de plugin dentro da pasta plugins.' $null)) | Out-Null
        } else {
            $script:LibraryListPanel.Children.Add((New-Card 'Nenhum plugin encontrado' 'Nenhum plugin corresponde ao filtro digitado.' $null)) | Out-Null
        }
    }
}

function Show-PluginsPage {
    $PageHost.Children.Clear()
    $PageHost.Children.Add((New-Heading 'Biblioteca de plugins')) | Out-Null

    $destLabel = Get-DestPath
    if (-not $destLabel) { $destLabel = 'nenhum destino selecionado (defina na aba Instalação)' }

    $bar = New-Object System.Windows.Controls.Grid
    $c1 = New-Object System.Windows.Controls.ColumnDefinition; $c1.Width = '*'
    $c2 = New-Object System.Windows.Controls.ColumnDefinition; $c2.Width = 'Auto'
    $bar.ColumnDefinitions.Add($c1); $bar.ColumnDefinitions.Add($c2)
    $bar.Margin = '0,0,0,12'

    $tb = New-Object System.Windows.Controls.TextBox
    $tb.Style = $window.FindResource('Input')
    $tb.ToolTip = 'Filtrar plugins por nome ou descrição'
    $tb.Add_TextChanged({ param($s, $e) Render-LibraryCards })
    $script:LibraryFilterBox = $tb

    $btnPanel = New-Object System.Windows.Controls.StackPanel
    $btnPanel.Orientation = 'Horizontal'
    $btnPanel.Margin = '10,0,0,0'
    [System.Windows.Controls.Grid]::SetColumn($btnPanel, 1)

    $btnReload = New-Button 'Recarregar biblioteca' 'Ghost' $null {
        param($s, $e)
        try {
            $script:PluginList = @(Get-Plugins)
            $script:Plugin = $null
            $script:Values = @{}
            Update-Versions
            Build-Nav
            Select-Nav 0
            Update-Status
        } catch { Show-Error $_ }
    }
    $btnOpenFolder = New-Button 'Abrir pasta plugins' 'Ghost' $null {
        param($s, $e)
        $pDir = Join-Path $Root 'plugins'
        if (-not (Test-Path $pDir)) { New-Item -ItemType Directory -Force -Path $pDir | Out-Null }
        Start-Process explorer.exe $pDir
    }
    $btnOpenFolder.Margin = '8,0,0,0'

    $btnImport = New-Button 'Importar .rlp' 'Ghost' $null {
        param($s, $e)
        try { Invoke-ImportPlugin } catch { Show-Error $_ }
    }
    $btnImport.Margin = '0,0,8,0'

    $btnPanel.Children.Add($btnImport) | Out-Null
    $btnPanel.Children.Add($btnReload) | Out-Null
    $btnPanel.Children.Add($btnOpenFolder) | Out-Null

    $bar.Children.Add($tb) | Out-Null
    $bar.Children.Add($btnPanel) | Out-Null
    $PageHost.Children.Add($bar) | Out-Null

    $info = New-El "<TextBlock $NS Foreground='#8A8A8A' FontSize='12' TextWrapping='Wrap' Margin='2,0,0,12' Text='$(Esc ("Clique em Configurar em qualquer plugin para abrir as opções dele no menu lateral · Total: " + $script:PluginList.Count + " · Destino atual: " + $destLabel))'/>"
    $PageHost.Children.Add($info) | Out-Null

    $script:LibraryListPanel = New-Object System.Windows.Controls.StackPanel
    $PageHost.Children.Add($script:LibraryListPanel) | Out-Null
    Render-LibraryCards

    $PageHost.Children.Add((New-Heading 'Como adicionar mais plugins')) | Out-Null
    $PageHost.Children.Add((New-Card 'Suporte híbrido (.rlp e pastas)' 'Use o botão "Importar .rlp" para adicionar pacotes fechados ou coloque pastas soltas dentro de "plugins\" durante o desenvolvimento. O launcher lê pacotes .rlp diretamente da memória.' $null)) | Out-Null
}

function Show-SectionPage($section) {
    $PageHost.Children.Clear()
    foreach ($o in $section.options) {
        $el = $null
        switch ($o.type) {
            'toggle'  { $el = New-Card $o.title $o.desc (New-Switch $o.key $script:Values[$o.key]) }
            'text'    { $el = New-Card $o.title $o.desc (New-TextInput $o.key $script:Values[$o.key]) }
            'choice'  { $el = New-Card $o.title $o.desc (New-Choice $o $script:Values[$o.key]) }
            'heading' { $el = New-Heading $o.title }
            'note'    { $el = New-Card $o.title $o.desc $null }
            'preview' {
                $el = New-Card $o.title 'x' $null
                $script:PreviewBlock = $el.Child.Children[0].Children[1]
                $script:PreviewBlock.FontFamily = New-Object System.Windows.Media.FontFamily 'Consolas'
                $script:PreviewBlock.FontSize = 13
                $script:PreviewBlock.Foreground = Get-Brush '#CFCFCF'
            }
        }
        if ($el) {
            $el.Tag = $o
            $PageHost.Children.Add($el) | Out-Null
        }
    }
    Update-Visibility
    Update-Preview
}

function Build-DestArea {
    $area = $script:DestArea
    $area.Children.Clear()
    switch ($script:Dest.Type) {
        'pc' {
            if ($script:Versions.Count -eq 0) {
                $btns = New-Object System.Windows.Controls.StackPanel
                $btns.Orientation = 'Horizontal'
                $btn = New-Button 'Atualizar' 'Ghost' $null { param($s, $e) Update-Versions; Build-DestArea; Update-Status }
                $btnOpenMa2 = New-Button 'Abrir pasta do grandMA2' 'Ghost' $null { param($s, $e) Open-Ma2BaseFolder }
                $btnOpenMa2.Margin = '8,0,0,0'
                $btns.Children.Add($btn) | Out-Null
                $btns.Children.Add($btnOpenMa2) | Out-Null
                $area.Children.Add((New-Card 'Nenhuma versão do grandMA2 onPC encontrada' ("Procurei em: $Ma2Base`nAbra o grandMA2 onPC pelo menos uma vez (a pasta só é criada na primeira abertura) e clique em Atualizar. Você também pode usar pendrive ou outra pasta.") $btns)) | Out-Null
            } else {
                $hint = New-El "<TextBlock $NS Foreground='#9A9A9A' FontSize='12' TextWrapping='Wrap' Margin='2,0,0,10' Text='Escolha a MESMA versão que você abre no dia a dia. O plugin ativo é instalado ou removido em uma versão por vez.'/>"
                $area.Children.Add($hint) | Out-Null
                foreach ($v in $script:Versions) {
                    $tag = ''
                    if ($v.Installed) { $tag = "<Border Background='#1E3A26' CornerRadius='3' Padding='8,2' Margin='12,0,0,0' VerticalAlignment='Center'><TextBlock Text='plugin instalado' Foreground='#3CCB5A' FontSize='11'/></Border>" }
                    $content = New-El ("<Grid $NS><Grid.ColumnDefinitions><ColumnDefinition Width='*'/><ColumnDefinition Width='Auto'/></Grid.ColumnDefinitions>" +
                        "<StackPanel Orientation='Horizontal'><TextBlock Text='grandMA2 onPC' Foreground='#8A8A8A' Margin='0,0,10,0' VerticalAlignment='Center'/>" +
                        "<TextBlock Text='$(Esc $v.Version)' Foreground='#EDEDED' FontSize='16' FontWeight='SemiBold' VerticalAlignment='Center'/>$tag</StackPanel>" +
                        "<TextBlock Grid.Column='1' Text='pasta alterada em $($v.Modified.ToString('dd/MM/yyyy HH:mm'))' Foreground='#8A8A8A' FontSize='12' VerticalAlignment='Center'/></Grid>")
                    $rb = New-Object System.Windows.Controls.RadioButton
                    $rb.Style = $window.FindResource('SelectRow')
                    $rb.GroupName = 'ma2version'
                    $rb.Content = $content
                    $rb.Tag = $v
                    if ($script:Dest.VersionName -eq $v.Name) { $rb.IsChecked = $true; $script:Dest.Version = $v }
                    $rb.Add_Checked({ param($s, $e) $script:Dest.Version = $s.Tag; $script:Dest.VersionName = $s.Tag.Name; Update-Status; Update-UninstallInstallBtn })
                    $area.Children.Add($rb) | Out-Null
                }
                $btnRow = New-Object System.Windows.Controls.StackPanel
                $btnRow.Orientation = 'Horizontal'
                $btnRow.Margin = '0,6,0,0'
                $btn = New-Button 'Atualizar lista' 'Ghost' $null { param($s, $e) Update-Versions; Build-DestArea; Update-Status; Update-UninstallInstallBtn }
                $btnOpenMa2 = New-Button 'Abrir pasta do grandMA2' 'Ghost' $null { param($s, $e) Open-Ma2BaseFolder }
                $btnOpenMa2.Margin = '8,0,0,0'
                $btnRow.Children.Add($btn) | Out-Null
                $btnRow.Children.Add($btnOpenMa2) | Out-Null
                $area.Children.Add($btnRow) | Out-Null
            }
        }
        'usb' {
            $btn = New-Button 'Atualizar' 'Ghost' $null { param($s, $e) Update-Versions; Build-DestArea; Update-Status; Update-UninstallInstallBtn }
            if ($script:UsbDrives.Count -eq 0) {
                $area.Children.Add((New-Card 'Nenhum pendrive encontrado' 'Conecte o pendrive e clique em Atualizar. Se for um HD externo, use a opção "Outra pasta".' $btn)) | Out-Null
            } else {
                foreach ($d in $script:UsbDrives) {
                    $label = $d.Label
                    if (-not $label) { $label = 'Sem nome' }
                    $content = New-El ("<Grid $NS><Grid.ColumnDefinitions><ColumnDefinition Width='*'/><ColumnDefinition Width='Auto'/></Grid.ColumnDefinitions>" +
                        "<StackPanel Orientation='Horizontal'><TextBlock Text='$(Esc ($d.Letter + ':'))' Foreground='#EDEDED' FontSize='16' FontWeight='SemiBold' Margin='0,0,12,0'/>" +
                        "<TextBlock Text='$(Esc ($label + '  ·  ' + $d.SizeGB + ' GB'))' Foreground='#8A8A8A' VerticalAlignment='Center'/></StackPanel>" +
                        "<TextBlock Grid.Column='1' Text='$(Esc ($d.Letter + ':\grandMA2\plugins'))' Foreground='#8A8A8A' FontSize='12' VerticalAlignment='Center'/></Grid>")
                    $rb = New-Object System.Windows.Controls.RadioButton
                    $rb.Style = $window.FindResource('SelectRow')
                    $rb.GroupName = 'usbdrive'
                    $rb.Content = $content
                    $rb.Tag = $d.Letter
                    if ($script:Dest.Drive -eq $d.Letter) { $rb.IsChecked = $true }
                    $rb.Add_Checked({ param($s, $e) $script:Dest.Drive = $s.Tag; Update-Status; Update-UninstallInstallBtn })
                    $area.Children.Add($rb) | Out-Null
                }
                $btn.HorizontalAlignment = 'Left'
                $btn.Margin = '0,6,0,0'
                $area.Children.Add($btn) | Out-Null
            }
        }
        'dir' {
            $tb = New-Object System.Windows.Controls.TextBox
            $tb.Style = $window.FindResource('Input')
            $tb.Width = 300
            $tb.Text = [string]$script:Dest.Folder
            $tb.Add_TextChanged({ param($s, $e) $script:Dest.Folder = $s.Text; Update-Status; Update-UninstallInstallBtn })
            $btn = New-Button 'Procurar…' 'Ghost' $tb {
                param($s, $e)
                $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
                if ($dlg.ShowDialog() -eq 'OK') { $s.Tag.Text = $dlg.SelectedPath }
            }
            $btn.Margin = '8,0,0,0'
            $row = New-Object System.Windows.Controls.StackPanel
            $row.Orientation = 'Horizontal'
            $row.Children.Add($tb) | Out-Null
            $row.Children.Add($btn) | Out-Null
            $area.Children.Add((New-Card 'Pasta de destino' 'Digite o caminho completo ou clique em Procurar. A pasta é criada se não existir.' $row)) | Out-Null
        }
    }
}

function Update-UninstallInstallBtn {
    if (-not $script:UninstallCard) { return }
    $dest = Get-DestPath
    if ($script:Plugin -and (Test-PluginInstalledAt $script:Plugin $dest)) {
        $script:UninstallCard.Visibility = 'Visible'
    } else {
        $script:UninstallCard.Visibility = 'Collapsed'
    }
}

function Show-InstallPage {
    $PageHost.Children.Clear()
    $PageHost.Children.Add((New-Heading 'Onde instalar')) | Out-Null

    $sp = New-Object System.Windows.Controls.StackPanel
    $sp.Orientation = 'Horizontal'
    $sp.Margin = '0,0,0,12'
    $types = @(
        @{ k = 'pc';  t = 'Este computador (grandMA2 onPC)' },
        @{ k = 'usb'; t = 'Pendrive' },
        @{ k = 'dir'; t = 'Outra pasta' }
    )
    foreach ($t in $types) {
        $rb = New-Object System.Windows.Controls.RadioButton
        $rb.Style = $window.FindResource('Pill')
        $rb.GroupName = 'desttype'
        $rb.Content = $t.t
        $rb.Tag = $t.k
        $rb.IsChecked = ($script:Dest.Type -eq $t.k)
        $rb.Add_Checked({ param($s, $e) $script:Dest.Type = $s.Tag; Build-DestArea; Update-Status; Update-UninstallInstallBtn })
        $sp.Children.Add($rb) | Out-Null
    }
    $PageHost.Children.Add($sp) | Out-Null

    $script:DestArea = New-Object System.Windows.Controls.StackPanel
    $PageHost.Children.Add($script:DestArea) | Out-Null
    Build-DestArea

    $PageHost.Children.Add((New-Heading 'Status')) | Out-Null
    $card = New-El "<Border $NS Style='{DynamicResource Card}'/>"
    $script:StatusPanel = New-Object System.Windows.Controls.StackPanel
    $card.Child = $script:StatusPanel
    $PageHost.Children.Add($card) | Out-Null

    if ($script:Plugin) {
        $btnUn = New-Button ('Desinstalar ' + $script:Plugin.name) 'Danger' $null {
            param($s, $e)
            try { Invoke-Uninstall $script:Plugin } catch { Show-Error $_ }
        }
        $script:UninstallCard = New-Card 'Remover plugin do destino selecionado' 'Apaga os arquivos .lua e .xml deste plugin na pasta de destino escolhida acima.' $btnUn
        $PageHost.Children.Add($script:UninstallCard) | Out-Null
    }

    Update-Status
    Update-UninstallInstallBtn
}

function Show-AboutPage {
    $PageHost.Children.Clear()
    $PageHost.Children.Add((New-Heading 'Atualizações')) | Out-Null
    $bUp = New-Button 'Procurar atualizações' 'Ghost' $null { param($s, $e) Invoke-CheckUpdates }
    $PageHost.Children.Add((New-Card ('Repositório GitHub: ' + $GithubRepo) ("Versão atual do launcher: v$AppVersion`nVerifica automaticamente a última release publicada no seu repositório.") $bUp)) | Out-Null

    $PageHost.Children.Add((New-Heading 'Créditos')) | Out-Null
    $b1 = New-Button 'Abrir Instagram' 'Ghost' $null { param($s, $e) Start-Process ('https://instagram.com/' + $Insta.TrimStart('@')) }
    $PageHost.Children.Add((New-Card ('Criado por ' + $Author) ('Instagram: ' + $Insta) $b1)) | Out-Null

    $PageHost.Children.Add((New-Heading 'Termos')) | Out-Null
    $b2 = New-Button 'Ler termos' 'Ghost' $null { param($s, $e) Show-Overlay 'Termos de uso (EULA)' $script:TermsText 'FECHAR' $null $null $null }
    $PageHost.Children.Add((New-Card 'Termos de uso (EULA)' 'Projeto não oficial, uso por conta e risco, uso de inteligência artificial e risco de perda de dados.' $b2)) | Out-Null

    $PageHost.Children.Add((New-Heading 'Launcher')) | Out-Null
    $PageHost.Children.Add((New-Card ('RamsoLight Launcher v' + $AppVersion) ("Biblioteca e Central de Plugins para grandMA2.`nConfigurações individuais salvas em: $SettingsFile") $null)) | Out-Null
}

function Show-Page($item) {
    if ($item.kind -eq 'plugins' -and $script:Plugin -ne $null) {
        Clear-ActivePlugin
        return
    }
    $script:CurrentPageKind = $item.kind
    $script:StatusPanel = $null
    $script:PreviewBlock = $null
    $script:LibraryListPanel = $null
    $script:LibraryFilterBox = $null
    $script:UninstallCard = $null
    switch ($item.kind) {
        'plugins' { Show-PluginsPage }
        'section' { Show-SectionPage $item.section }
        'install' { Show-InstallPage }
        'about'   { Show-AboutPage }
    }
    $PageScroll.ScrollToTop()
}

# ---------------------------------------------------------------------
#  MENU LATERAL (DINAMICO POR PLUGIN)
# ---------------------------------------------------------------------
function Add-NavItem($it, [int]$index) {
    $shortcut = ''
    if ($index -le 9) { $shortcut = "Ctrl+$index" }
    $content = New-El ("<Grid $NS><Grid.ColumnDefinitions><ColumnDefinition Width='Auto'/><ColumnDefinition Width='*'/><ColumnDefinition Width='Auto'/></Grid.ColumnDefinitions>" +
        "<TextBlock FontFamily='Segoe MDL2 Assets' Text='$(Esc $it.icon)' FontSize='18' Foreground='#CFCFCF' Margin='0,0,14,0' VerticalAlignment='Center'/>" +
        "<TextBlock Grid.Column='1' Text='$(Esc $it.title)' FontSize='16' FontWeight='SemiBold' Foreground='#EDEDED' VerticalAlignment='Center'/>" +
        "<TextBlock Grid.Column='2' Text='$shortcut' FontSize='11' Foreground='#6F6F6F' VerticalAlignment='Center'/></Grid>")
    $rb = New-Object System.Windows.Controls.RadioButton
    $rb.Style = $window.FindResource('NavItem')
    $rb.GroupName = 'nav'
    $rb.Content = $content
    $rb.Tag = $it
    $rb.Add_Checked({ param($s, $e) try { Show-Page $s.Tag } catch { Show-Error $_ } })
    $NavPanel.Children.Add($rb) | Out-Null
    $script:NavButtons += $rb
}

function Build-Nav {
    $NavPanel.Children.Clear()
    $script:NavButtons = @()
    $i = 0

    $i++
    Add-NavItem @{ title = 'Biblioteca'; icon = [string][char]0xE8F1; kind = 'plugins' } $i

    if ($script:Plugin) {
        $hdr = New-El "<Border $NS BorderBrush='#262626' BorderThickness='0,1,0,0' Margin='6,8,6,6' Padding='8,10,0,2'><TextBlock Text='$(Esc $script:Plugin.name.ToUpper())' FontSize='11' FontWeight='Bold' Foreground='#C8102E'/></Border>"
        $NavPanel.Children.Add($hdr) | Out-Null

        foreach ($s in $script:Plugin.sections) {
            $i++
            Add-NavItem @{ title = $s.title; icon = [string]$s.icon; kind = 'section'; section = $s } $i
        }

        $sep = New-El "<Border $NS Height='1' Background='#262626' Margin='6,6,6,10'/>"
        $NavPanel.Children.Add($sep) | Out-Null
    }

    $i++
    Add-NavItem @{ title = 'Instalação'; icon = [string][char]0xE896; kind = 'install' } $i

    $i++
    Add-NavItem @{ title = 'Sobre'; icon = [string][char]0xE946; kind = 'about' } $i

    if ($script:Plugin) {
        $Subtitle.Text = ('v{0}  ·  Configurando: {1}  ·  Biblioteca de plugins para grandMA2' -f $AppVersion, $script:Plugin.name)
    } else {
        $Subtitle.Text = ('v{0}  ·  Biblioteca de plugins para grandMA2' -f $AppVersion)
    }
}

function Select-Nav([int]$i) {
    if ($i -ge 0 -and $i -lt $script:NavButtons.Count) { $script:NavButtons[$i].IsChecked = $true }
}

function Clear-ActivePlugin {
    if ($script:Plugin) {
        $script:AllValues[$script:Plugin.id] = $script:Values
        Save-Settings
    }
    $script:Plugin = $null
    $script:Values = @{}
    Update-Versions
    Build-Nav
    Update-Status
    Select-Nav 0
}

function Set-ActivePlugin($p) {
    if ($script:Plugin -and $script:Plugin.id -ne $p.id) {
        $script:AllValues[$script:Plugin.id] = $script:Values
        Save-Settings
    }
    $script:Plugin = $p
    Initialize-Values
    Update-Versions
    Build-Nav
    Update-Status
}

# ---------------------------------------------------------------------
#  INSTALACAO
# ---------------------------------------------------------------------
function Invoke-Install {
    $r = Get-Readiness
    if (-not $r.Ready) {
        Show-Overlay 'Falta um passo' $r.Reason 'OK' $null $null $null
        return
    }
    $p = $script:Plugin
    $dest = Get-DestPath
    try {
        if (-not (Test-Path $dest)) { New-Item -ItemType Directory -Force -Path $dest | Out-Null }
        $luaOut = Join-Path $dest $p.files.outLua
        $xmlOut = Join-Path $dest $p.files.outXml
        foreach ($f in @($luaOut, $xmlOut)) {
            if (Test-Path $f) { Set-ItemProperty -Path $f -Name IsReadOnly -Value $false }
        }
        $lua = Build-Lua
        [System.IO.File]::WriteAllText($luaOut, $lua, (New-Object System.Text.UTF8Encoding($false)))
        Copy-PluginFile $p $p.files.xml $xmlOut
        Set-ItemProperty -Path $luaOut -Name IsReadOnly -Value $true
        Save-Settings
        Update-Versions
        Update-Status
        if ($script:CurrentPageKind -eq 'plugins') { Render-LibraryCards }
        elseif ($script:CurrentPageKind -eq 'install') { Build-DestArea; Update-UninstallInstallBtn }

        $script:LastDest = $dest
        $msg = "Plugin gravado em:`n$dest`n`nArquivos: $($p.files.outLua) e $($p.files.outXml)`n`nPRÓXIMO PASSO`nAbra o grandMA2 e importe o plugin '$($p.name)' na janela de Plugins, em um slot vazio. O passo a passo está no README.md.`n`nO arquivo .lua ficou protegido contra alteração acidental. Para mudar as opções, use este launcher de novo."
        Show-Overlay 'Instalado com sucesso' $msg 'OK' 'ABRIR PASTA' {
            if ($SwClose.IsChecked) { $window.Close() }
        } {
            Start-Process explorer.exe $script:LastDest
        }
    } catch {
        Show-Overlay 'Não consegui instalar' ("Não consegui gravar os arquivos em:`n$dest`n`n$($_.Exception.Message)`n`nTente abrir o launcher como administrador (botão direito, Executar como administrador) ou escolha outra pasta.") 'OK' $null $null $null
    }
}

# =====================================================================
#  INICIO
# =====================================================================
try {
    $script:PluginList = @(Get-Plugins)

    $script:Settings = Read-Settings
    Initialize-AllValues
    $script:TermsAccepted = ($script:Settings -and ($script:Settings.termsAccepted -eq $TermsVersion))
    $termsFile = Join-Path $Root 'termos.txt'
    if (Test-Path $termsFile) { $script:TermsText = Get-Content -Raw -Encoding UTF8 -Path $termsFile }
    else { $script:TermsText = 'Arquivo termos.txt não encontrado. Reinstale o pacote do launcher.' }

    $script:Dest = @{ Type = 'pc'; Version = $null; VersionName = $null; Drive = $null; Folder = '' }
    if ($script:Settings) {
        if ($script:Settings.destType)    { $script:Dest.Type = [string]$script:Settings.destType }
        if ($script:Settings.destVersion) { $script:Dest.VersionName = [string]$script:Settings.destVersion }
        if ($script:Settings.destDrive)   { $script:Dest.Drive = [string]$script:Settings.destDrive }
        if ($script:Settings.destFolder)  { $script:Dest.Folder = [string]$script:Settings.destFolder }
    }

    # Inicia na Biblioteca sem nenhum plugin aberto no menu lateral
    $script:Plugin = $null
    $script:Values = @{}
    Update-Versions

    $window     = [System.Windows.Markup.XamlReader]::Parse($MainXaml)
    $NavPanel   = $window.FindName('NavPanel')
    $PageHost   = $window.FindName('PageHost')
    $PageScroll = $window.FindName('PageScroll')
    $Subtitle   = $window.FindName('Subtitle')
    $PillDot    = $window.FindName('PillDot')
    $PillText   = $window.FindName('PillText')
    $BtnUpdate  = $window.FindName('BtnUpdate')
    $BtnInstall = $window.FindName('BtnInstall')
    $SwClose    = $window.FindName('SwClose')
    $Overlay    = $window.FindName('Overlay')
    $OvTitle    = $window.FindName('OvTitle')
    $OvBody     = $window.FindName('OvBody')
    $OvBtn1     = $window.FindName('OvBtn1')
    $OvBtn2     = $window.FindName('OvBtn2')

    if ($script:Settings -and $script:Settings.closeOnFinish -eq $true) { $SwClose.IsChecked = $true }

    $OvBtn1.Add_Click({
        param($s, $e)
        $a = $script:Act1
        $Overlay.Visibility = 'Collapsed'
        if ($a) { try { & $a } catch { Show-Error $_ } }
    })
    $OvBtn2.Add_Click({
        param($s, $e)
        $a = $script:Act2
        $Overlay.Visibility = 'Collapsed'
        if ($a) { try { & $a } catch { Show-Error $_ } }
    })
    $BtnUpdate.Add_Click({ param($s, $e) try { Invoke-CheckUpdates } catch { Show-Error $_ } })
    $BtnInstall.Add_Click({ param($s, $e) try { Invoke-Install } catch { Show-Error $_ } })

    $window.Add_PreviewKeyDown({
        param($s, $e)
        try {
            if ($Overlay.Visibility -eq 'Visible') { return }
            if ([System.Windows.Input.Keyboard]::Modifiers -band [System.Windows.Input.ModifierKeys]::Control) {
                $map = @{ D1 = 0; D2 = 1; D3 = 2; D4 = 3; D5 = 4; D6 = 5; D7 = 6; D8 = 7; D9 = 8 }
                $k = $e.Key.ToString()
                if ($map.ContainsKey($k)) { Select-Nav $map[$k]; $e.Handled = $true }
            }
            elseif ($e.Key -eq 'Return' -and -not ($e.OriginalSource -is [System.Windows.Controls.TextBox]) -and $BtnInstall.IsEnabled) {
                Invoke-Install
                $e.Handled = $true
            }
        } catch { Show-Error $_ }
    })

    $window.Add_Closing({ try { Save-Settings } catch {} })

    Build-Nav
    Select-Nav 0
    Update-Status

    if (-not $script:TermsAccepted) {
        Show-Overlay 'Termos de uso (EULA)' $script:TermsText 'ACEITO' 'NÃO ACEITO' {
            $script:TermsAccepted = $true
            Save-Settings
            Update-Status
        } {
            $window.Close()
        }
    }

    [void]$window.ShowDialog()
}
catch {
    Show-Error $_
}
