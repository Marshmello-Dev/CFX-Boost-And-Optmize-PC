# ============================================================
#  CFX BOOSTER v3.0 - FiveM / RedM Optimizer  (WPF Edition)
#  Dashboard - All disks - Network monitor - Custom game paths
#  Run via Start-Booster.bat (auto admin)
# ============================================================

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase
Add-Type -AssemblyName System.Windows.Forms   # for FolderBrowserDialog

# ------------------------------------------------------------
#  Config (custom game paths)
# ------------------------------------------------------------
$script:ConfigDir  = Join-Path $env:APPDATA 'CFXBooster'
$script:ConfigFile = Join-Path $script:ConfigDir 'config.json'
$script:Config     = @{ FiveMPath = ''; RedMPath = ''; Lang = 'TH' }

function Load-Config {
    if (Test-Path $script:ConfigFile) {
        try {
            $j = Get-Content $script:ConfigFile -Raw | ConvertFrom-Json
            if ($j.FiveMPath) { $script:Config.FiveMPath = [string]$j.FiveMPath }
            if ($j.RedMPath)  { $script:Config.RedMPath  = [string]$j.RedMPath }
            if ($j.Lang)      { $script:Config.Lang      = [string]$j.Lang }
        } catch { }
    }
}
function Save-Config {
    if (-not (Test-Path $script:ConfigDir)) { New-Item -ItemType Directory -Path $script:ConfigDir -Force | Out-Null }
    $script:Config | ConvertTo-Json | Set-Content $script:ConfigFile -Encoding UTF8
}
Load-Config

# ------------------------------------------------------------
#  Bilingual string table (TH / EN)
# ------------------------------------------------------------
$script:Lang = $script:Config.Lang
if ($script:Lang -ne 'EN') { $script:Lang = 'TH' }

$S = @{
    subtitle    = @{ TH='ปรับแต่ง FiveM + RedM';       EN='FiveM + RedM Optimizer' }
    navDash     = @{ TH="⌂  แดชบอร์ด";           EN="⌂  Dashboard" }
    navFive     = @{ TH="▸  FiveM";              EN="▸  FiveM" }
    navRed      = @{ TH="▸  RedM";               EN="▸  RedM" }
    navBoost    = @{ TH="⚡  ปรับแต่ง + Boost";   EN="⚡  Tweaks + Boost" }
    navBackup   = @{ TH="💾  สำรองข้อมูล";       EN="💾  Backup" }
    navSet      = @{ TH="⚙  ตั้งค่า";            EN="⚙  Settings" }
    adminOn     = @{ TH='โหมด ADMIN';                   EN='ADMIN MODE' }
    adminLtd    = @{ TH='โหมดจำกัดสิทธิ์';               EN='LIMITED MODE' }

    dash        = @{ TH='แดชบอร์ด';                     EN='Dashboard' }
    storage     = @{ TH='พื้นที่จัดเก็บ - ทุกไดรฟ์';     EN='STORAGE - ALL DRIVES' }
    fiveCache   = @{ TH='แคช FiveM';                    EN='FiveM cache' }
    redCache    = @{ TH='แคช RedM';                     EN='RedM cache' }
    junkTitle   = @{ TH="🧹  ไฟล์ขยะในระบบ";     EN="🧹  System junk files" }
    junkDefault = @{ TH='ไฟล์ชั่วคราว, Prefetch, ถังขยะ, เศษไฟล์ Windows Update, แคชรูปย่อและเบราว์เซอร์, dump ตอนแครช, รายงานข้อผิดพลาด';
                     EN='Temp, Prefetch, Recycle Bin, Windows Update leftovers, thumbnail & browser caches, crash dumps, error reports' }
    btnScanShort= @{ TH='สแกน';   EN='Scan' }
    btnClearShort=@{ TH='ล้าง';   EN='Clear' }
    junkScanBtn = @{ TH="↻  สแกน";  EN="↻  Scan" }
    junkClearBtn= @{ TH="🗑  ล้าง"; EN="🗑  Clear" }
    btnScanSizes= @{ TH="↻  สแกนขนาด";        EN="↻  Scan sizes" }
    btnTemp     = @{ TH="🧹  ล้าง Temp + DNS"; EN="🧹  Clean Temp + DNS" }
    btnAll      = @{ TH="✨  ปรับแต่งทั้งหมด";   EN="✨  OPTIMIZE ALL" }
    pressScan   = @{ TH='กด Scan';  EN='press Scan' }

    clearAllFive= @{ TH='ล้างแคช FiveM ทั้งหมด';  EN='Clear ALL FiveM cache' }
    clearAllRed = @{ TH='ล้างแคช RedM ทั้งหมด';   EN='Clear ALL RedM cache' }
    setPriority = @{ TH='ตั้ง priority เป็น HIGH (ตอนเล่นอยู่)'; EN='Set priority HIGH (while playing)' }

    tweaks      = @{ TH='ปรับแต่ง';  EN='Tweaks' }
    tweaksSub   = @{ TH='  ค่าเดิมจะถูกสำรองอัตโนมัติก่อนเปลี่ยนทุกครั้ง'; EN='  originals are backed up automatically before every change' }
    applyAll    = @{ TH='ใช้ทั้งหมด';     EN='APPLY ALL' }
    restoreAll  = @{ TH='คืนค่าทั้งหมด';  EN='RESTORE ALL' }

    backup      = @{ TH='สำรองข้อมูล';    EN='Backup' }
    backupNow   = @{ TH="💾  สำรองเดี๋ยวนี้"; EN="💾  BACKUP NOW" }
    del         = @{ TH='ลบ';  EN='Delete' }

    settings    = @{ TH='ตั้งค่า';  EN='Settings' }
    settingsDesc= @{ TH='ตั้งโฟลเดอร์เกมเองได้ ถ้าเกมไม่ได้อยู่ตำแหน่งมาตรฐาน เลือกโฟลเดอร์ FiveM.app / RedM.app หรือโฟลเดอร์ที่มีมันอยู่ข้างใน';
                     EN='Set custom install folders if your games are not in the default location. Pick the FiveM.app / RedM.app folder, or the folder that contains it.' }
    fiveFolder  = @{ TH='โฟลเดอร์ FiveM';  EN='FiveM folder' }
    redFolder   = @{ TH='โฟลเดอร์ RedM';   EN='RedM folder' }
    browse      = @{ TH='เลือก...';  EN='Browse...' }
    defaultBtn  = @{ TH='ค่าเริ่มต้น';  EN='Default' }
    activityLog = @{ TH='บันทึกการทำงาน';  EN='ACTIVITY LOG' }

    apply       = @{ TH='ใช้';     EN='Apply' }
    restore     = @{ TH='คืนค่า';  EN='Restore' }
    backupBtn   = @{ TH='สำรอง';   EN='Backup' }

    # cache row / status
    sizeDash    = @{ TH='ขนาด: --';  EN='size: --' }
    checking    = @{ TH='  -  กำลังตรวจสอบ...';  EN='  -  checking...' }
    notFound    = @{ TH='ไม่พบ';  EN='not found' }
    scanningDot = @{ TH='กำลังสแกน...';  EN='scanning...' }

    # category headers
    catFPS      = @{ TH='FPS BOOST';                 EN='FPS BOOST' }
    catInput    = @{ TH='INPUT LAG (ดีเลย์การกด)';   EN='INPUT LAG' }
    catLatency  = @{ TH='LATENCY (ความหน่วงเน็ต)';   EN='LATENCY' }

    origBackedUp= @{ TH='[สำรองค่าเดิมแล้ว]';  EN='[original backed up]' }
    noBackupYet = @{ TH='ยังไม่มีข้อมูลสำรอง';  EN='no backup yet' }
    backedAt    = @{ TH='สำรองเมื่อ';  EN='backed up' }

    usingDefault= @{ TH='ใช้ค่าเริ่มต้น';  EN='using default' }
    pathSaved   = @{ TH='บันทึก path แล้ว';  EN='custom path saved' }
    pathNotFound= @{ TH='ไม่พบ path!';  EN='path not found!' }

    srcCustom   = @{ TH='กำหนดเอง';  EN='custom' }
    srcDefault  = @{ TH='ค่าเริ่มต้น';  EN='default' }

    complete    = @{ TH='เสร็จแล้ว!';  EN='Complete!' }
    notInstalledMsg = @{ TH='ไม่พบ';  EN='not found' }
}

# Cache-folder labels (also bilingual)
$SL = @{
    'Game cache'           = @{ TH='แคชเกม';           EN='Game cache' }
    'Server cache'         = @{ TH='แคชเซิร์ฟเวอร์';    EN='Server cache' }
    'Private server cache' = @{ TH='แคชเซิร์ฟส่วนตัว';  EN='Private server cache' }
    'Crash dumps'          = @{ TH='dump ตอนแครช';     EN='Crash dumps' }
    'Log files'            = @{ TH='ไฟล์ log';          EN='Log files' }
}

function T([string]$key) {
    if ($S.ContainsKey($key)) { return $S[$key][$script:Lang] }
    return $key
}
function TL([string]$label) {
    if ($SL.ContainsKey($label)) { return $SL[$label][$script:Lang] }
    return $label
}

# ------------------------------------------------------------
#  XAML UI
# ------------------------------------------------------------
$xaml = @'
<Window
    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
    Title="CFX Booster" Height="700" Width="1020"
    WindowStartupLocation="CenterScreen"
    WindowStyle="None" AllowsTransparency="True" Background="Transparent"
    ResizeMode="CanMinimize">

  <Window.Resources>

    <Style x:Key="ActionBtn" TargetType="Button">
      <Setter Property="Foreground" Value="White"/>
      <Setter Property="FontFamily" Value="Segoe UI"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Background" Value="#FF7A2F"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="bd" Background="{TemplateBinding Background}" CornerRadius="10" Padding="14,9">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="bd" Property="Opacity" Value="0.85"/>
              </Trigger>
              <Trigger Property="IsPressed" Value="True">
                <Setter TargetName="bd" Property="Opacity" Value="0.65"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="NavBtn" TargetType="Button">
      <Setter Property="Foreground" Value="#B9B9C6"/>
      <Setter Property="FontFamily" Value="Segoe UI"/>
      <Setter Property="FontSize" Value="14"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Background" Value="Transparent"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="bd" Background="{TemplateBinding Background}" CornerRadius="10" Padding="14,11" Margin="10,3">
              <ContentPresenter HorizontalAlignment="Left" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="bd" Property="Background" Value="#232333"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="WinBtn" TargetType="Button">
      <Setter Property="Foreground" Value="#8A8A99"/>
      <Setter Property="FontSize" Value="14"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Background" Value="Transparent"/>
      <Setter Property="Width" Value="36"/>
      <Setter Property="Height" Value="30"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="bd" Background="{TemplateBinding Background}" CornerRadius="8">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="bd" Property="Background" Value="#33333F"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="Card" TargetType="Border">
      <Setter Property="Background" Value="#1A1A26"/>
      <Setter Property="CornerRadius" Value="14"/>
      <Setter Property="Padding" Value="16,12"/>
    </Style>

    <Style x:Key="Meter" TargetType="ProgressBar">
      <Setter Property="Height" Value="9"/>
      <Setter Property="Foreground" Value="#FF7A2F"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="ProgressBar">
            <Grid>
              <Border Background="#2A2A38" CornerRadius="4"/>
              <Border x:Name="PART_Indicator" Background="{TemplateBinding Foreground}" CornerRadius="4" HorizontalAlignment="Left"/>
              <Border x:Name="PART_Track" Background="Transparent"/>
            </Grid>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>

    <Style x:Key="PathBox" TargetType="TextBox">
      <Setter Property="Background" Value="#0F0F17"/>
      <Setter Property="Foreground" Value="#D8D8E2"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="FontFamily" Value="Consolas"/>
      <Setter Property="FontSize" Value="12"/>
      <Setter Property="Padding" Value="10,8"/>
      <Setter Property="IsReadOnly" Value="True"/>
      <Setter Property="VerticalContentAlignment" Value="Center"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="TextBox">
            <Border Background="{TemplateBinding Background}" CornerRadius="8">
              <ScrollViewer x:Name="PART_ContentHost" Margin="{TemplateBinding Padding}" VerticalAlignment="Center"/>
            </Border>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>


  </Window.Resources>

  <Border CornerRadius="16" Background="#0F0F17" BorderBrush="#26263A" BorderThickness="1">
    <Grid>
      <Grid.ColumnDefinitions>
        <ColumnDefinition Width="210"/>
        <ColumnDefinition Width="*"/>
      </Grid.ColumnDefinitions>

      <!-- ================= SIDEBAR ================= -->
      <Border Grid.Column="0" Background="#14141E" CornerRadius="16,0,0,16">
        <Grid>
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
          </Grid.RowDefinitions>

          <StackPanel Grid.Row="0" Margin="20,24,20,10">
            <TextBlock Text="CFX" FontSize="26" FontWeight="Black" Foreground="#FF7A2F" FontFamily="Segoe UI"/>
            <TextBlock Text="BOOSTER" FontSize="15" FontWeight="Bold" Foreground="White" Margin="1,-4,0,0"/>
            <TextBlock x:Name="LblSubtitle" Text="ปรับแต่ง FiveM + RedM" FontSize="10" Foreground="#666677" Margin="1,3,0,10"/>
            <StackPanel Orientation="Horizontal">
              <Button x:Name="LangTH" Style="{StaticResource ActionBtn}" Content="TH" Background="#FF7A2F" Width="52" Height="28" Margin="0,0,6,0"/>
              <Button x:Name="LangEN" Style="{StaticResource ActionBtn}" Content="EN" Background="#2A2A38" Width="52" Height="28"/>
            </StackPanel>
          </StackPanel>

          <StackPanel Grid.Row="1">
            <Button x:Name="NavDash"  Style="{StaticResource NavBtn}" Content="&#x2302;  แดชบอร์ด"/>
            <Button x:Name="NavFive"  Style="{StaticResource NavBtn}" Content="&#x25B8;  FiveM"/>
            <Button x:Name="NavRed"   Style="{StaticResource NavBtn}" Content="&#x25B8;  RedM"/>
            <Button x:Name="NavBoost" Style="{StaticResource NavBtn}" Content="&#x26A1;  ปรับแต่ง + Boost"/>
            <Button x:Name="NavBackup" Style="{StaticResource NavBtn}" Content="&#x1F4BE;  สำรองข้อมูล"/>
            <Button x:Name="NavSet"   Style="{StaticResource NavBtn}" Content="&#x2699;  ตั้งค่า"/>
          </StackPanel>

          <Border Grid.Row="2" Margin="14,10,14,16" Background="#1C1C2A" CornerRadius="10" Padding="12,9">
            <StackPanel>
              <TextBlock x:Name="AdminBadge" Text="โหมด ADMIN" FontSize="10" FontWeight="Bold" Foreground="#4ADE80"/>
              <TextBlock Text="v3.0  -  WPF Edition" FontSize="10" Foreground="#666677" Margin="0,3,0,0"/>
            </StackPanel>
          </Border>
        </Grid>
      </Border>

      <!-- ================= MAIN AREA ================= -->
      <Grid Grid.Column="1">
        <Grid.RowDefinitions>
          <RowDefinition Height="40"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="140"/>
        </Grid.RowDefinitions>

        <Grid x:Name="TitleBar" Grid.Row="0" Background="Transparent">
          <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center" Margin="0,0,12,0">
            <Button x:Name="BtnMin"   Style="{StaticResource WinBtn}" Content="&#x2500;"/>
            <Button x:Name="BtnClose" Style="{StaticResource WinBtn}" Content="&#x2715;"/>
          </StackPanel>
        </Grid>

        <!-- ======== PAGE: DASHBOARD ======== -->
        <Grid x:Name="PageDash" Grid.Row="1" Margin="24,0,24,8" Visibility="Visible">
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
          </Grid.RowDefinitions>

          <TextBlock x:Name="LblDash" Grid.Row="0" Text="แดชบอร์ด" FontSize="22" FontWeight="Bold" Foreground="White" Margin="0,0,0,10"/>

          <!-- system cards -->
          <Grid Grid.Row="1">
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>

            <Border Grid.Column="0" Style="{StaticResource Card}" Margin="0,0,6,0">
              <StackPanel>
                <TextBlock Text="CPU" FontSize="11" FontWeight="Bold" Foreground="#FF7A2F"/>
                <TextBlock x:Name="CpuName" Text="..." FontSize="11" Foreground="White" TextTrimming="CharacterEllipsis" Margin="0,5,0,0"/>
                <TextBlock x:Name="CpuLoad" Text="Load: --" FontSize="11" Foreground="#8A8A99" Margin="0,4,0,0"/>
              </StackPanel>
            </Border>

            <Border Grid.Column="1" Style="{StaticResource Card}" Margin="6,0,6,0">
              <StackPanel>
                <TextBlock Text="GPU" FontSize="11" FontWeight="Bold" Foreground="#F472B6"/>
                <TextBlock x:Name="GpuName" Text="..." FontSize="11" Foreground="White" TextTrimming="CharacterEllipsis" Margin="0,5,0,0"/>
                <TextBlock x:Name="GpuInfo" Text="--" FontSize="11" Foreground="#8A8A99" Margin="0,4,0,0" TextTrimming="CharacterEllipsis"/>
              </StackPanel>
            </Border>

            <Border Grid.Column="2" Style="{StaticResource Card}" Margin="6,0,6,0">
              <StackPanel>
                <TextBlock Text="MEMORY" FontSize="11" FontWeight="Bold" Foreground="#4ADE80"/>
                <TextBlock x:Name="RamText" Text="..." FontSize="12" Foreground="White" Margin="0,5,0,6"/>
                <ProgressBar x:Name="RamBar" Style="{StaticResource Meter}" Minimum="0" Maximum="100" Value="0"/>
              </StackPanel>
            </Border>

            <Border Grid.Column="3" Style="{StaticResource Card}" Margin="6,0,0,0">
              <StackPanel>
                <TextBlock Text="NETWORK" FontSize="11" FontWeight="Bold" Foreground="#A78BFA"/>
                <TextBlock x:Name="NetName" Text="..." FontSize="11" Foreground="White" TextTrimming="CharacterEllipsis" Margin="0,5,0,0"/>
                <Grid Margin="0,4,0,0">
                  <TextBlock x:Name="NetPing" Text="Ping: --" FontSize="11" Foreground="#8A8A99" HorizontalAlignment="Left"/>
                  <TextBlock x:Name="NetSpeed" Text="-- Mbps" FontSize="11" Foreground="#8A8A99" HorizontalAlignment="Right"/>
                </Grid>
              </StackPanel>
            </Border>
          </Grid>

          <!-- all disks -->
          <StackPanel Grid.Row="2" Margin="0,12,0,0">
            <TextBlock x:Name="LblStorage" Text="พื้นที่จัดเก็บ - ทุกไดรฟ์" FontSize="10" FontWeight="Bold" Foreground="#555566" Margin="2,0,0,6"/>
            <ScrollViewer HorizontalScrollBarVisibility="Auto" VerticalScrollBarVisibility="Disabled">
              <StackPanel x:Name="DiskPanel" Orientation="Horizontal"/>
            </ScrollViewer>
          </StackPanel>

          <!-- cache summary -->
          <Grid Grid.Row="3" Margin="0,12,0,0">
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>

            <Border Grid.Column="0" Style="{StaticResource Card}" Margin="0,0,8,0">
              <Grid>
                <StackPanel>
                  <TextBlock x:Name="LblFiveCache" Text="แคช FiveM" FontSize="12" FontWeight="Bold" Foreground="White"/>
                  <TextBlock x:Name="DashFiveSize" Text="กด Scan" FontSize="18" FontWeight="Bold" Foreground="#FF7A2F" Margin="0,3,0,0"/>
                </StackPanel>
                <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center">
                  <Button x:Name="DashFiveScan" Style="{StaticResource ActionBtn}" Content="สแกน" Background="#2D5AAA" Width="74" Margin="0,0,8,0"/>
                  <Button x:Name="DashFiveClear" Style="{StaticResource ActionBtn}" Content="ล้าง" Background="#B0362F" Width="74"/>
                </StackPanel>
              </Grid>
            </Border>

            <Border Grid.Column="1" Style="{StaticResource Card}" Margin="8,0,0,0">
              <Grid>
                <StackPanel>
                  <TextBlock x:Name="LblRedCache" Text="แคช RedM" FontSize="12" FontWeight="Bold" Foreground="White"/>
                  <TextBlock x:Name="DashRedSize" Text="กด Scan" FontSize="18" FontWeight="Bold" Foreground="#E05555" Margin="0,3,0,0"/>
                </StackPanel>
                <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center">
                  <Button x:Name="DashRedScan" Style="{StaticResource ActionBtn}" Content="สแกน" Background="#2D5AAA" Width="74" Margin="0,0,8,0"/>
                  <Button x:Name="DashRedClear" Style="{StaticResource ActionBtn}" Content="ล้าง" Background="#B0362F" Width="74"/>
                </StackPanel>
              </Grid>
            </Border>
          </Grid>

          <!-- junk files -->
          <Border Grid.Row="4" Style="{StaticResource Card}" Margin="0,10,0,0" VerticalAlignment="Top">
            <Grid>
              <StackPanel>
                <StackPanel Orientation="Horizontal">
                  <TextBlock x:Name="LblJunkTitle" Text="&#x1F9F9;  ไฟล์ขยะในระบบ" FontSize="12" FontWeight="Bold" Foreground="White"/>
                  <TextBlock x:Name="JunkSize" Text="กด Scan" FontSize="18" FontWeight="Bold" Foreground="#4ADE80" Margin="12,-2,0,0"/>
                </StackPanel>
                <TextBlock x:Name="JunkDetail" Text="ไฟล์ชั่วคราว, Prefetch, ถังขยะ, เศษไฟล์ Windows Update, แคชรูปย่อและเบราว์เซอร์, dump ตอนแครช, รายงานข้อผิดพลาด" FontSize="11" Foreground="#8A8A99" Margin="0,4,0,0" TextWrapping="Wrap" MaxWidth="560" HorizontalAlignment="Left"/>
              </StackPanel>
              <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center">
                <Button x:Name="JunkScan" Style="{StaticResource ActionBtn}" Content="&#x21BB;  สแกน" Background="#2D5AAA" Width="90" Margin="0,0,8,0"/>
                <Button x:Name="JunkClear" Style="{StaticResource ActionBtn}" Content="&#x1F5D1;  ล้าง" Background="#B0362F" Width="90"/>
              </StackPanel>
            </Grid>
          </Border>

          <!-- quick actions -->
          <StackPanel Grid.Row="5" Orientation="Horizontal" VerticalAlignment="Bottom" Margin="0,12,0,2">
            <Button x:Name="BtnScan" Style="{StaticResource ActionBtn}" Content="&#x21BB;  สแกนขนาด" Background="#2D5AAA" Width="145" Margin="0,0,10,0"/>
            <Button x:Name="BtnTemp" Style="{StaticResource ActionBtn}" Content="&#x1F9F9;  ล้าง Temp + DNS" Background="#2D8850" Width="185" Margin="0,0,10,0"/>
            <Button x:Name="BtnAll"  Style="{StaticResource ActionBtn}" Content="&#x2728;  ปรับแต่งทั้งหมด" Background="#C83C78" Width="175"/>
          </StackPanel>
        </Grid>

        <!-- ======== PAGE: FIVEM ======== -->
        <Grid x:Name="PageFive" Grid.Row="1" Margin="24,0,24,8" Visibility="Collapsed">
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
          </Grid.RowDefinitions>
          <StackPanel Grid.Row="0" Orientation="Horizontal" Margin="0,0,0,4">
            <TextBlock Text="FiveM" FontSize="22" FontWeight="Bold" Foreground="#FF7A2F"/>
            <TextBlock x:Name="FiveStatus" Text="  -  กำลังตรวจสอบ..." FontSize="13" Foreground="#8A8A99" VerticalAlignment="Bottom" Margin="6,0,0,3"/>
          </StackPanel>
          <TextBlock Grid.Row="1" x:Name="FivePathInfo" Text="" FontSize="11" FontFamily="Consolas" Foreground="#666677" Margin="1,0,0,10" TextTrimming="CharacterEllipsis"/>

          <StackPanel Grid.Row="2" x:Name="FiveRows"/>

          <StackPanel Grid.Row="3" Orientation="Horizontal" Margin="0,10,0,2">
            <Button x:Name="FiveClearAll" Style="{StaticResource ActionBtn}" Content="ล้างแคช FiveM ทั้งหมด" Background="#B0362F" Width="215" Margin="0,0,10,0"/>
            <Button x:Name="FivePriority" Style="{StaticResource ActionBtn}" Content="ตั้ง priority เป็น HIGH (ตอนเล่นอยู่)" Background="#6E3CAA" Width="255" Margin="0,0,10,0"/>
            <Button x:Name="FiveAuto" Style="{StaticResource ActionBtn}" Content="Auto-boost: ปิด" Background="#3A3A4A" Width="165"/>
          </StackPanel>
        </Grid>

        <!-- ======== PAGE: REDM ======== -->
        <Grid x:Name="PageRed" Grid.Row="1" Margin="24,0,24,8" Visibility="Collapsed">
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
          </Grid.RowDefinitions>
          <StackPanel Grid.Row="0" Orientation="Horizontal" Margin="0,0,0,4">
            <TextBlock Text="RedM" FontSize="22" FontWeight="Bold" Foreground="#E05555"/>
            <TextBlock x:Name="RedStatus" Text="  -  กำลังตรวจสอบ..." FontSize="13" Foreground="#8A8A99" VerticalAlignment="Bottom" Margin="6,0,0,3"/>
          </StackPanel>
          <TextBlock Grid.Row="1" x:Name="RedPathInfo" Text="" FontSize="11" FontFamily="Consolas" Foreground="#666677" Margin="1,0,0,10" TextTrimming="CharacterEllipsis"/>

          <StackPanel Grid.Row="2" x:Name="RedRows"/>

          <StackPanel Grid.Row="3" Orientation="Horizontal" Margin="0,10,0,2">
            <Button x:Name="RedClearAll" Style="{StaticResource ActionBtn}" Content="ล้างแคช RedM ทั้งหมด" Background="#B0362F" Width="215" Margin="0,0,10,0"/>
            <Button x:Name="RedPriority" Style="{StaticResource ActionBtn}" Content="ตั้ง priority เป็น HIGH (ตอนเล่นอยู่)" Background="#6E3CAA" Width="255" Margin="0,0,10,0"/>
            <Button x:Name="RedAuto" Style="{StaticResource ActionBtn}" Content="Auto-boost: ปิด" Background="#3A3A4A" Width="165"/>
          </StackPanel>
        </Grid>

        <!-- ======== PAGE: TWEAKS / BOOST ======== -->
        <Grid x:Name="PageBoost" Grid.Row="1" Margin="24,0,24,8" Visibility="Collapsed">
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
          </Grid.RowDefinitions>
          <Grid Grid.Row="0" Margin="0,0,0,10">
            <StackPanel Orientation="Horizontal" HorizontalAlignment="Left">
              <TextBlock x:Name="LblTweaks" Text="ปรับแต่ง" FontSize="22" FontWeight="Bold" Foreground="White"/>
              <TextBlock x:Name="LblTweaksSub" Text="  ค่าเดิมจะถูกสำรองอัตโนมัติก่อนเปลี่ยนทุกครั้ง" FontSize="11" Foreground="#8A8A99" VerticalAlignment="Bottom" Margin="6,0,0,5"/>
            </StackPanel>
            <StackPanel Orientation="Horizontal" HorizontalAlignment="Right">
              <Button x:Name="BoostAllBtn" Style="{StaticResource ActionBtn}" Content="ใช้ทั้งหมด" Background="#C83C78" Width="108" Margin="0,0,8,0"/>
              <Button x:Name="RestoreAllBtn" Style="{StaticResource ActionBtn}" Content="คืนค่าทั้งหมด" Background="#3A3A4A" Width="118"/>
            </StackPanel>
          </Grid>
          <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto">
            <StackPanel x:Name="BoostRows" Margin="0,0,6,0"/>
          </ScrollViewer>
        </Grid>

        <!-- ======== PAGE: BACKUP ======== -->
        <Grid x:Name="PageBackup" Grid.Row="1" Margin="24,0,24,8" Visibility="Collapsed">
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
          </Grid.RowDefinitions>

          <Grid Grid.Row="0" Margin="0,0,0,6">
            <TextBlock x:Name="LblBackup" Text="สำรองข้อมูล" FontSize="22" FontWeight="Bold" Foreground="White" HorizontalAlignment="Left"/>
            <StackPanel Orientation="Horizontal" HorizontalAlignment="Right">
              <Button x:Name="BackupNowBtn" Style="{StaticResource ActionBtn}" Content="&#x1F4BE;  สำรองเดี๋ยวนี้" Background="#2D5AAA" Width="150" Margin="0,0,8,0"/>
              <Button x:Name="RestoreBackupBtn" Style="{StaticResource ActionBtn}" Content="คืนค่าทั้งหมด" Background="#6E3CAA" Width="122" Margin="0,0,8,0"/>
              <Button x:Name="DeleteBackupBtn" Style="{StaticResource ActionBtn}" Content="ลบ" Background="#3A3A4A" Width="80"/>
            </StackPanel>
          </Grid>

          <TextBlock Grid.Row="1" x:Name="BackupStatus" Text="" FontSize="12" Foreground="#8A8A99" Margin="1,0,0,10" TextWrapping="Wrap"/>

          <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
            <StackPanel x:Name="BackupRows" Margin="0,0,6,0"/>
          </ScrollViewer>
        </Grid>

        <!-- ======== PAGE: SETTINGS ======== -->
        <Grid x:Name="PageSet" Grid.Row="1" Margin="24,0,24,8" Visibility="Collapsed">
          <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
          </Grid.RowDefinitions>
          <TextBlock x:Name="LblSettings" Grid.Row="0" Text="ตั้งค่า" FontSize="22" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
          <TextBlock x:Name="LblSettingsDesc" Grid.Row="1" Text="ตั้งโฟลเดอร์เกมเองได้ ถ้าเกมไม่ได้อยู่ตำแหน่งมาตรฐาน เลือกโฟลเดอร์ FiveM.app / RedM.app หรือโฟลเดอร์ที่มีมันอยู่ข้างใน" FontSize="12" Foreground="#8A8A99" TextWrapping="Wrap" Margin="0,0,0,14"/>

          <StackPanel Grid.Row="2">

            <Border Style="{StaticResource Card}" Margin="0,0,0,10">
              <StackPanel>
                <Grid Margin="0,0,0,8">
                  <TextBlock x:Name="LblFiveFolder" Text="โฟลเดอร์ FiveM" FontSize="13" FontWeight="Bold" Foreground="#FF7A2F" HorizontalAlignment="Left"/>
                  <TextBlock x:Name="FiveSetStatus" Text="" FontSize="11" Foreground="#4ADE80" HorizontalAlignment="Right"/>
                </Grid>
                <Grid>
                  <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                    <ColumnDefinition Width="Auto"/>
                  </Grid.ColumnDefinitions>
                  <TextBox Grid.Column="0" x:Name="FivePathBox" Style="{StaticResource PathBox}" Text=""/>
                  <Button Grid.Column="1" x:Name="FiveBrowse" Style="{StaticResource ActionBtn}" Content="เลือก..." Background="#2D5AAA" Width="100" Margin="8,0,0,0"/>
                  <Button Grid.Column="2" x:Name="FiveReset" Style="{StaticResource ActionBtn}" Content="ค่าเริ่มต้น" Background="#3A3A4A" Width="90" Margin="8,0,0,0"/>
                </Grid>
              </StackPanel>
            </Border>

            <Border Style="{StaticResource Card}">
              <StackPanel>
                <Grid Margin="0,0,0,8">
                  <TextBlock x:Name="LblRedFolder" Text="โฟลเดอร์ RedM" FontSize="13" FontWeight="Bold" Foreground="#E05555" HorizontalAlignment="Left"/>
                  <TextBlock x:Name="RedSetStatus" Text="" FontSize="11" Foreground="#4ADE80" HorizontalAlignment="Right"/>
                </Grid>
                <Grid>
                  <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                    <ColumnDefinition Width="Auto"/>
                  </Grid.ColumnDefinitions>
                  <TextBox Grid.Column="0" x:Name="RedPathBox" Style="{StaticResource PathBox}" Text=""/>
                  <Button Grid.Column="1" x:Name="RedBrowse" Style="{StaticResource ActionBtn}" Content="เลือก..." Background="#2D5AAA" Width="100" Margin="8,0,0,0"/>
                  <Button Grid.Column="2" x:Name="RedReset" Style="{StaticResource ActionBtn}" Content="ค่าเริ่มต้น" Background="#3A3A4A" Width="90" Margin="8,0,0,0"/>
                </Grid>
              </StackPanel>
            </Border>

          </StackPanel>

          <TextBlock Grid.Row="3" x:Name="ConfigInfo" Text="" FontSize="11" FontFamily="Consolas" Foreground="#555566" VerticalAlignment="Bottom" Margin="1,0,0,2"/>
        </Grid>

        <!-- ======== GLOBAL PROGRESS BAR ======== -->
        <Border x:Name="ProgressWrap" Grid.Row="2" Background="#11111C" Padding="16,8,16,10" Visibility="Collapsed">
          <Grid>
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <StackPanel Grid.Column="0">
              <TextBlock x:Name="ProgTask" Text="" FontSize="11" Foreground="#B9B9C6" Margin="0,0,0,5"/>
              <ProgressBar x:Name="GlobalProg" Style="{StaticResource Meter}" Minimum="0" Maximum="100" Value="0"/>
            </StackPanel>
            <TextBlock Grid.Column="1" x:Name="ProgPct" Text="0%" FontSize="15" FontWeight="Bold" Foreground="#FF7A2F" VerticalAlignment="Center" Margin="14,0,0,0"/>
          </Grid>
        </Border>

        <!-- ======== LOG ======== -->
        <Border Grid.Row="3" Background="#0A0A12" CornerRadius="0,0,16,0" Padding="16,10">
          <Grid>
            <Grid.RowDefinitions>
              <RowDefinition Height="Auto"/>
              <RowDefinition Height="*"/>
            </Grid.RowDefinitions>
            <TextBlock x:Name="LblActivityLog" Grid.Row="0" Text="บันทึกการทำงาน" FontSize="10" FontWeight="Bold" Foreground="#555566"/>
            <ScrollViewer Grid.Row="1" x:Name="LogScroll" VerticalScrollBarVisibility="Auto" Margin="0,6,0,0">
              <StackPanel x:Name="LogPanel"/>
            </ScrollViewer>
          </Grid>
        </Border>

      </Grid>
    </Grid>
  </Border>
</Window>
'@

$reader = New-Object System.Xml.XmlNodeReader ([xml]$xaml)
$win = [Windows.Markup.XamlReader]::Load($reader)

$el = @{}
foreach ($name in @(
    'TitleBar','BtnMin','BtnClose','AdminBadge',
    'LangTH','LangEN','LblSubtitle','LblDash','LblStorage','LblFiveCache','LblRedCache',
    'LblJunkTitle','LblTweaks','LblTweaksSub','LblBackup','LblSettings','LblSettingsDesc',
    'LblFiveFolder','LblRedFolder','LblActivityLog',
    'NavDash','NavFive','NavRed','NavBoost','NavSet','NavBackup',
    'PageDash','PageFive','PageRed','PageBoost','PageSet','PageBackup',
    'ProgressWrap','ProgTask','ProgPct','GlobalProg',
    'BackupNowBtn','RestoreBackupBtn','DeleteBackupBtn','BackupStatus','BackupRows',
    'CpuName','CpuLoad','GpuName','GpuInfo','RamText','RamBar',
    'NetName','NetPing','NetSpeed','DiskPanel',
    'DashFiveSize','DashRedSize','DashFiveClear','DashRedClear','DashFiveScan','DashRedScan',
    'JunkSize','JunkDetail','JunkScan','JunkClear',
    'BtnScan','BtnTemp','BtnAll',
    'FiveStatus','FivePathInfo','FiveRows','FiveClearAll','FivePriority','FiveAuto',
    'RedStatus','RedPathInfo','RedRows','RedClearAll','RedPriority','RedAuto',
    'BoostRows','BoostAllBtn','RestoreAllBtn',
    'FivePathBox','FiveBrowse','FiveReset','FiveSetStatus',
    'RedPathBox','RedBrowse','RedReset','RedSetStatus','ConfigInfo',
    'LogPanel','LogScroll')) {
    $el[$name] = $win.FindName($name)
}

# ------------------------------------------------------------
#  Logging
# ------------------------------------------------------------
function Write-Log {
    param([string]$Text, [string]$Color = '#B9B9C6')
    $tb = New-Object System.Windows.Controls.TextBlock
    $tb.Text = "[$(Get-Date -Format 'HH:mm:ss')] $Text"
    $tb.FontFamily = 'Consolas'
    $tb.FontSize = 12
    $tb.Foreground = New-Object System.Windows.Media.SolidColorBrush (
        [System.Windows.Media.ColorConverter]::ConvertFromString($Color))
    $el.LogPanel.Children.Add($tb) | Out-Null
    $el.LogScroll.ScrollToEnd()
    $win.Dispatcher.Invoke([action]{}, 'Background')
}

# ------------------------------------------------------------
#  Global progress bar (1-100% + Complete, auto-hides)
# ------------------------------------------------------------
$script:ProgHide = New-Object System.Windows.Threading.DispatcherTimer
$script:ProgHide.Interval = [TimeSpan]::FromMilliseconds(1500)
$script:ProgHide.Add_Tick({
    $script:ProgHide.Stop()
    $el.ProgressWrap.Visibility = 'Collapsed'
})

function Show-Progress([string]$Task) {
    $script:ProgHide.Stop()
    $el.ProgTask.Text = $Task
    $el.GlobalProg.Value = 0
    $el.ProgPct.Text = '0%'
    $el.ProgPct.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#FF7A2F'))
    $el.ProgressWrap.Visibility = 'Visible'
    $win.Dispatcher.Invoke([action]{}, 'Background')
}

function Set-Progress([int]$Pct, [string]$Task = '') {
    if ($Pct -lt 0) { $Pct = 0 }; if ($Pct -gt 100) { $Pct = 100 }
    $el.GlobalProg.Value = $Pct
    $el.ProgPct.Text = "$Pct%"
    if ($Task) { $el.ProgTask.Text = $Task }
    $win.Dispatcher.Invoke([action]{}, 'Background')
}

function Complete-Progress([string]$Task = 'Complete') {
    $el.GlobalProg.Value = 100
    $el.ProgPct.Text = '100%'
    $el.ProgPct.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#4ADE80'))
    $el.ProgTask.Text = "$Task - เสร็จแล้ว!"
    $win.Dispatcher.Invoke([action]{}, 'Background')
    $script:ProgHide.Start()
}

# ------------------------------------------------------------
#  Core helpers
# ------------------------------------------------------------
function Get-FolderSizeMB {
    param([string]$Path)
    if (-not (Test-Path $Path)) { return 0 }
    try {
        $b = (Get-ChildItem -LiteralPath $Path -Recurse -Force -ErrorAction SilentlyContinue |
              Measure-Object Length -Sum -ErrorAction SilentlyContinue).Sum
        if ($null -eq $b) { return 0 }
        return [math]::Round($b / 1MB, 1)
    } catch { return 0 }
}

function Format-Size([double]$mb) {
    if ($mb -ge 1024) { return "$([math]::Round($mb/1024,2)) GB" }
    return "$mb MB"
}

function Test-GameRunning([string]$Name) {
    [bool](Get-Process -Name $Name -ErrorAction SilentlyContinue)
}

$CacheDefs = @(
    @{ Key='cache';        Label='Game cache';           Sub='data\cache' }
    @{ Key='server-cache'; Label='Server cache';         Sub='data\server-cache' }
    @{ Key='priv';         Label='Private server cache'; Sub='data\server-cache-priv' }
    @{ Key='crashes';      Label='Crash dumps';          Sub='crashes' }
    @{ Key='logs';         Label='Log files';            Sub='logs' }
)

# ---- Custom-path aware game folder resolver ----
function Resolve-AppFolder {
    param([string]$Game, [string]$Custom)
    # accepts: the .app folder itself, or a folder containing <Game>.app
    if ([string]::IsNullOrWhiteSpace($Custom)) { return $null }
    if (-not (Test-Path $Custom)) { return $null }
    $leaf = Split-Path $Custom -Leaf
    if ($leaf -ieq "$Game.app") { return $Custom }
    $inner = Join-Path $Custom "$Game.app"
    if (Test-Path $inner) { return $inner }
    # folder itself looks like an app dir (has data\cache structure)
    if (Test-Path (Join-Path $Custom 'data')) { return $Custom }
    return $Custom   # fall back: trust the user's choice
}

function Get-GameApp([string]$Game) {
    $custom = if ($Game -eq 'FiveM') { $script:Config.FiveMPath } else { $script:Config.RedMPath }
    $resolved = Resolve-AppFolder $Game $custom
    if ($resolved) { return $resolved }
    return (Join-Path $env:LOCALAPPDATA "$Game\$Game.app")
}

function Get-PathSourceLabel([string]$Game) {
    $custom = if ($Game -eq 'FiveM') { $script:Config.FiveMPath } else { $script:Config.RedMPath }
    if (-not [string]::IsNullOrWhiteSpace($custom) -and (Test-Path $custom)) { return 'กำหนดเอง' }
    return 'ค่าเริ่มต้น'
}

function Clear-GamePath {
    param([string]$Game, [string]$Sub, [string]$Label)
    $p = Join-Path (Get-GameApp $Game) $Sub
    if (-not (Test-Path $p)) {
        $msg = if ($script:Lang -eq 'EN') { "$Game / $(TL $Label) : not found (skip)" } else { "$Game / $(TL $Label) : ไม่พบ (ข้าม)" }
        Write-Log $msg '#666677'; return
    }
    $size = Get-FolderSizeMB $p
    Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue |
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    $done = if ($script:Lang -eq 'EN') { "$Game / $(TL $Label) cleared  (freed $(Format-Size $size))" } else { "$Game / $(TL $Label) ล้างแล้ว  (คืนพื้นที่ $(Format-Size $size))" }
    Write-Log $done '#4ADE80'
}

function Clear-GameAll {
    param([string]$Game)
    if (Test-GameRunning $Game) {
        [System.Windows.MessageBox]::Show("$Game กำลังเปิดอยู่ ปิดเกมก่อน", 'เกมกำลังเปิด', 'OK', 'Warning') | Out-Null
        Write-Log "$Game กำลังเปิดอยู่ - ยกเลิกการล้าง" '#F59E0B'
        return
    }
    if (-not (Test-Path (Get-GameApp $Game))) { Write-Log "ไม่พบโฟลเดอร์ $Game - ตั้งค่าในหน้า ตั้งค่า" '#F59E0B'; return }
    Write-Log "กำลังล้างแคช $Game ทั้งหมด... ($(Get-GameApp $Game))" '#60A5FA'
    Show-Progress "กำลังล้างแคช $Game..."
    $n = $CacheDefs.Count; $i = 0
    foreach ($d in $CacheDefs) {
        Set-Progress ([int]($i / $n * 100)) "$(if($script:Lang -eq 'EN'){'Clearing'}else{'กำลังล้าง'}) $Game : $(TL $d.Label)..."
        Clear-GamePath $Game $d.Sub $d.Label
        $i++
        Set-Progress ([int]($i / $n * 100))
    }
    Complete-Progress "ล้างแคช $Game แล้ว"
    Write-Log "$Game เสร็จแล้ว การเข้าเซิร์ฟครั้งแรกจะโหลด asset ใหม่ (ปกติ)" '#4ADE80'
    Update-GamePage $Game
    Update-DashSizes
}

function Set-GamePriority([string]$Game) {
    # FiveM/RedM spawn many processes - only the *_GTAProcess/*_RDRProcess one is the actual game.
    # ChromeBrowser processes are just UI (NUI); boosting them would steal CPU from the game.
    $all = Get-Process -Name "$Game*" -ErrorAction SilentlyContinue
    if (-not $all) {
        $msg = if ($script:Lang -eq 'EN') { "$Game is not running - open the game first" } else { "$Game ยังไม่เปิด - เปิดเกมก่อน" }
        Write-Log $msg '#F59E0B'; return
    }
    $boosted = 0
    foreach ($p in $all) {
        try {
            if ($p.ProcessName -match 'GTAProcess|RDRProcess') {
                $p.PriorityClass = 'High'
                Write-Log "$($p.ProcessName) (PID $($p.Id)) priority = HIGH  <-- $(if($script:Lang -eq 'EN'){'the actual game process'}else{'ตัวเกมจริง'})" '#4ADE80'
                $boosted++
            }
            elseif ($p.ProcessName -eq $Game) {
                $p.PriorityClass = 'AboveNormal'
                Write-Log "$($p.ProcessName) (PID $($p.Id)) priority = Above Normal" '#4ADE80'
                $boosted++
            }
            # ChromeBrowser / DumpServer / ROS* : intentionally skipped
        } catch {
            $msg = if ($script:Lang -eq 'EN') { "Cannot change PID $($p.Id)" } else { "เปลี่ยน PID $($p.Id) ไม่ได้" }
            Write-Log $msg '#F59E0B'
        }
    }
    $skipped = $all.Count - $boosted
    if ($boosted -eq 0) {
        $msg = if ($script:Lang -eq 'EN') { "Game process not found yet - join a server first, then press again" } else { "ยังไม่พบ process ตัวเกม - เข้าเซิร์ฟก่อนแล้วค่อยกดอีกครั้ง" }
        Write-Log $msg '#F59E0B'
    } else {
        $msg = if ($script:Lang -eq 'EN') { "Done. Boosted $boosted process(es), skipped $skipped helper process(es) (UI/background) on purpose - boosting those would hurt FPS." } else { "เสร็จแล้ว ตั้ง $boosted process, ข้าม $skipped process ช่วยเหลือ (UI/เบื้องหลัง) โดยตั้งใจ - ถ้าตั้งพวกนั้นด้วยจะแย่ง CPU ตัวเกม" }
        Write-Log $msg '#60A5FA'
    }
}

# ------------------------------------------------------------
#  Permanent priority (IFEO) target discovery
#  Finds the current versioned game exe names, e.g. FiveM_b3258_GTAProcess.exe
# ------------------------------------------------------------
function Get-PermPrioTargets {
    $targets = @()
    foreach ($game in 'FiveM','RedM') {
        # 1) from running processes (most reliable - exact current build)
        $running = Get-Process -Name "$game*" -ErrorAction SilentlyContinue |
                   Where-Object { $_.ProcessName -match 'GTAProcess|RDRProcess' }
        foreach ($r in $running) { $targets += @{ Exe = "$($r.ProcessName).exe"; Pri = 3 } }

        # 2) from files on disk (works even when the game is closed)
        $app = Get-GameApp $game
        if (Test-Path $app) {
            $searchDirs = @($app, (Join-Path $app 'data\cache\subprocess'))
            foreach ($dir in $searchDirs) {
                if (-not (Test-Path $dir)) { continue }
                foreach ($pat in '*_GTAProcess.exe','*_RDRProcess.exe') {
                    foreach ($fl in (Get-ChildItem -Path $dir -Filter $pat -File -ErrorAction SilentlyContinue)) {
                        $targets += @{ Exe = $fl.Name; Pri = 3 }
                    }
                }
            }
            # launcher exe (FiveM.exe / RedM.exe) - AboveNormal (6)
            $launcherPaths = @((Join-Path $app "$game.exe"), (Join-Path (Split-Path $app -Parent) "$game.exe"))
            foreach ($lp in $launcherPaths) {
                if (Test-Path $lp) { $targets += @{ Exe = "$game.exe"; Pri = 6 }; break }
            }
        }
        if (Get-Process -Name $game -ErrorAction SilentlyContinue) { $targets += @{ Exe = "$game.exe"; Pri = 6 } }
    }
    # dedupe by exe name
    $seen = @{}; $out = @()
    foreach ($t in $targets) {
        if (-not $seen.ContainsKey($t.Exe)) { $seen[$t.Exe] = 1; $out += $t }
    }
    return $out
}

# ------------------------------------------------------------
#  Auto-boost watcher: keeps the game process at HIGH while the app is open
# ------------------------------------------------------------
$script:AutoBoost = $false
$script:BoostedPids = @{}

function Invoke-AutoBoost {
    $procs = Get-Process -Name 'FiveM*' -ErrorAction SilentlyContinue
    $procs += Get-Process -Name 'RedM*' -ErrorAction SilentlyContinue
    foreach ($p in $procs) {
        if ($p.ProcessName -notmatch 'GTAProcess|RDRProcess') { continue }
        try {
            if ($p.PriorityClass -ne 'High') {
                $p.PriorityClass = 'High'
                if (-not $script:BoostedPids.ContainsKey($p.Id)) {
                    $script:BoostedPids[$p.Id] = 1
                    Write-Log "Auto-boost: $($p.ProcessName) (PID $($p.Id)) -> HIGH" '#4ADE80'
                }
            }
        } catch { }
    }
}

function Update-AutoBoostButtons {
    if ($script:AutoBoost) {
        $txt = if ($script:Lang -eq 'EN') { 'Auto-boost: ON' } else { 'Auto-boost: เปิด' }
        $bg = '#2D8850'
    } else {
        $txt = if ($script:Lang -eq 'EN') { 'Auto-boost: OFF' } else { 'Auto-boost: ปิด' }
        $bg = '#3A3A4A'
    }
    foreach ($b in @($el.FiveAuto, $el.RedAuto)) {
        $b.Content = $txt
        $b.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($bg))
    }
}

function Toggle-AutoBoost {
    $script:AutoBoost = -not $script:AutoBoost
    Update-AutoBoostButtons
    if ($script:AutoBoost) {
        $m = if ($script:Lang -eq 'EN') { 'Auto-boost ON - the game process will be kept at HIGH while this app stays open' } else { 'เปิด Auto-boost - แอปจะคอยตั้งตัวเกมเป็น HIGH ตลอด (ต้องเปิดแอปค้างไว้ตอนเล่น)' }
        Write-Log $m '#4ADE80'
        Invoke-AutoBoost
    } else {
        $m = if ($script:Lang -eq 'EN') { 'Auto-boost OFF' } else { 'ปิด Auto-boost' }
        Write-Log $m '#B9B9C6'
    }
}

function Clear-WindowsTemp {
    Write-Log 'กำลังล้าง Windows temp + DNS...' '#60A5FA'
    Show-Progress 'กำลังล้าง Windows temp...'
    Set-Progress 10 'กำลังวัดขนาด user temp...'
    $t = Get-FolderSizeMB $env:TEMP
    Set-Progress 25 'กำลังลบ user temp...'
    Get-ChildItem $env:TEMP -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Set-Progress 50 'กำลังวัดขนาด Windows temp...'
    $t2 = Get-FolderSizeMB 'C:\Windows\Temp'
    Set-Progress 65 'กำลังลบ Windows temp...'
    Get-ChildItem 'C:\Windows\Temp' -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Set-Progress 90 'กำลังล้าง DNS cache...'
    ipconfig /flushdns | Out-Null
    Complete-Progress "ล้าง temp แล้ว - คืน ~$(Format-Size ($t + $t2))"
    Write-Log "ล้าง temp แล้ว (คืน ~$(Format-Size ($t + $t2))), ล้าง DNS แล้ว" '#4ADE80'
}

# ------------------------------------------------------------
#  System junk scanner / cleaner
# ------------------------------------------------------------
function Get-JunkLocations {
    $lp = $env:LOCALAPPDATA
    $list = @(
        @{ Label='User temp';               Path=$env:TEMP }
        @{ Label='Windows temp';            Path='C:\Windows\Temp' }
        @{ Label='Prefetch';                Path='C:\Windows\Prefetch' }
        @{ Label='Windows Update cache';    Path='C:\Windows\SoftwareDistribution\Download' }
        @{ Label='Delivery Optimization';   Path='C:\Windows\SoftwareDistribution\DeliverOptimization' }
        @{ Label='Thumbnail cache';         Path=(Join-Path $lp 'Microsoft\Windows\Explorer') ; Filter='thumbcache_*.db' }
        @{ Label='Windows Error Reporting'; Path=(Join-Path $env:ProgramData 'Microsoft\Windows\WER') }
        @{ Label='Crash dumps';             Path=(Join-Path $lp 'CrashDumps') }
        @{ Label='INetCache (IE/Edge)';     Path=(Join-Path $lp 'Microsoft\Windows\INetCache') }
        @{ Label='Chrome cache';            Path=(Join-Path $lp 'Google\Chrome\User Data\Default\Cache') }
        @{ Label='Edge cache';              Path=(Join-Path $lp 'Microsoft\Edge\User Data\Default\Cache') }
        @{ Label='Firefox cache';           Path=(Join-Path $lp 'Mozilla\Firefox\Profiles') ; Filter='__cache__' }
        @{ Label='Nvidia shader cache';     Path=(Join-Path $lp 'NVIDIA\DXCache') }
        @{ Label='DirectX shader cache';    Path=(Join-Path $lp 'D3DSCache') }
    )
    return $list
}

function Get-JunkItemSizeMB {
    param($Item)
    $p = $Item.Path
    if ([string]::IsNullOrWhiteSpace($p) -or -not (Test-Path $p)) { return 0 }
    try {
        if ($Item.Filter -and $Item.Filter -like '*`**' ) {
            $b = (Get-ChildItem -LiteralPath $p -Filter $Item.Filter -Force -ErrorAction SilentlyContinue |
                  Measure-Object Length -Sum -ErrorAction SilentlyContinue).Sum
        } else {
            $b = (Get-ChildItem -LiteralPath $p -Recurse -Force -ErrorAction SilentlyContinue |
                  Measure-Object Length -Sum -ErrorAction SilentlyContinue).Sum
        }
        if ($null -eq $b) { return 0 }
        return [math]::Round($b / 1MB, 1)
    } catch { return 0 }
}

function Get-RecycleBinSizeMB {
    try {
        $shell = New-Object -ComObject Shell.Application
        $bin = $shell.Namespace(10)   # Recycle Bin
        if (-not $bin) { return 0 }
        $bytes = 0
        foreach ($it in $bin.Items()) { $bytes += $it.Size }
        return [math]::Round($bytes / 1MB, 1)
    } catch { return 0 }
}

$script:JunkScanTotal = 0

function Scan-Junk {
    Show-Progress 'กำลังสแกนไฟล์ขยะ...'
    Write-Log 'กำลังสแกนไฟล์ขยะในระบบ...' '#60A5FA'
    $items = Get-JunkLocations
    $n = $items.Count + 1; $i = 0
    $total = 0
    $found = @()
    foreach ($it in $items) {
        Set-Progress ([int]($i / $n * 100)) "กำลังสแกน: $($it.Label)..."
        $s = Get-JunkItemSizeMB $it
        if ($s -gt 0) { $found += "$($it.Label) $(Format-Size $s)" }
        $total += $s
        $i++
        Set-Progress ([int]($i / $n * 100))
    }
    Set-Progress ([int]($i / $n * 100)) 'กำลังสแกน: ถังขยะ...'
    $rb = Get-RecycleBinSizeMB
    if ($rb -gt 0) { $found += "Recycle Bin $(Format-Size $rb)" }
    $total += $rb

    $script:JunkScanTotal = $total
    $el.JunkSize.Text = Format-Size $total
    if ($found.Count -gt 0) {
        $top = ($found | Select-Object -First 4) -join '   '
        $more = if ($found.Count -gt 4) { "   +$($found.Count - 4) more" } else { '' }
        $el.JunkDetail.Text = "$top$more"
    } else {
        $el.JunkDetail.Text = 'ไม่พบไฟล์ขยะ - เครื่องสะอาดดี'
    }
    Complete-Progress "สแกนไฟล์ขยะ - พบ $(Format-Size $total)"
    Write-Log "สแกนไฟล์ขยะเสร็จ: $(Format-Size $total) จาก $($found.Count) แห่ง" '#4ADE80'
}

function Clear-RecycleBin2 {
    try {
        if (Get-Command Clear-RecycleBin -ErrorAction SilentlyContinue) {
            Clear-RecycleBin -Force -ErrorAction SilentlyContinue
        } else {
            $shell = New-Object -ComObject Shell.Application
            $bin = $shell.Namespace(10)
            foreach ($it in @($bin.Items())) { Remove-Item $it.Path -Recurse -Force -ErrorAction SilentlyContinue }
        }
        return $true
    } catch { return $false }
}

function Clear-Junk {
    $items = Get-JunkLocations
    Show-Progress 'กำลังล้างไฟล์ขยะ...'
    Write-Log 'กำลังล้างไฟล์ขยะในระบบ...' '#60A5FA'
    $n = $items.Count + 1; $i = 0
    $freed = 0
    foreach ($it in $items) {
        Set-Progress ([int]($i / $n * 100)) "กำลังล้าง: $($it.Label)..."
        $before = Get-JunkItemSizeMB $it
        $p = $it.Path
        if ($p -and (Test-Path $p)) {
            try {
                if ($it.Filter -and $it.Filter -like '*`**') {
                    Get-ChildItem -LiteralPath $p -Filter $it.Filter -Force -ErrorAction SilentlyContinue |
                        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
                } else {
                    Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue |
                        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
                }
            } catch { }
            $after = Get-JunkItemSizeMB $it
            $diff = $before - $after
            if ($diff -gt 0) { $freed += $diff; Write-Log "  - $($it.Label): $(if($script:Lang -eq 'EN'){'freed'}else{'คืน'}) $(Format-Size $diff)" '#4ADE80' }
        }
        $i++
        Set-Progress ([int]($i / $n * 100))
    }
    Set-Progress ([int]($i / $n * 100)) 'กำลังเทถังขยะ...'
    $rb = Get-RecycleBinSizeMB
    if (Clear-RecycleBin2) { if ($rb -gt 0) { $freed += $rb; Write-Log "  - ถังขยะ: คืน $(Format-Size $rb)" '#4ADE80' } }

    $script:JunkScanTotal = 0
    $el.JunkSize.Text = '0 MB'
    $el.JunkDetail.Text = "ล้างแล้ว! คืนพื้นที่ประมาณ $(Format-Size $freed) กด สแกน เพื่อตรวจอีกครั้ง"
    Complete-Progress "ล้างไฟล์ขยะแล้ว - คืน ~$(Format-Size $freed)"
    Write-Log "ล้างไฟล์ขยะเสร็จ คืนพื้นที่ ~$(Format-Size $freed)" '#4ADE80'
}

# ------------------------------------------------------------
#  Tweaks + Backup system
#  Every tweak saves the ORIGINAL value to backup.json the first
#  time it is applied, so Restore always returns the true original.
# ------------------------------------------------------------
$script:BackupFile = Join-Path $script:ConfigDir 'backup.json'
$script:Backup = @{}

function Load-Backup {
    if (Test-Path $script:BackupFile) {
        try {
            $j = Get-Content $script:BackupFile -Raw | ConvertFrom-Json
            foreach ($p in $j.PSObject.Properties) { $script:Backup[$p.Name] = $p.Value }
        } catch { }
    }
}
function Save-Backup {
    if (-not (Test-Path $script:ConfigDir)) { New-Item -ItemType Directory -Path $script:ConfigDir -Force | Out-Null }
    $script:Backup | ConvertTo-Json -Depth 8 | Set-Content $script:BackupFile -Encoding UTF8
}
Load-Backup

function Read-RegValue([string]$Path, [string]$Name) {
    try {
        $key = Get-Item -Path $Path -ErrorAction Stop
        if ($key.GetValueNames() -contains $Name) {
            return @{ Path = $Path; Name = $Name; Existed = $true
                      Kind = "$($key.GetValueKind($Name))"; Data = $key.GetValue($Name) }
        }
    } catch { }
    return @{ Path = $Path; Name = $Name; Existed = $false }
}

function Write-RegValue([string]$Path, [string]$Name, [string]$Kind, $Data) {
    $rp = $Path -replace '^HKCU:\\', 'HKCU\' -replace '^HKLM:\\', 'HKLM\'
    $t = switch ($Kind) {
        'DWord'        { 'REG_DWORD' }
        'QWord'        { 'REG_QWORD' }
        'ExpandString' { 'REG_EXPAND_SZ' }
        default        { 'REG_SZ' }
    }
    reg add "$rp" /v "$Name" /t $t /d "$Data" /f | Out-Null
}

function Remove-RegValue([string]$Path, [string]$Name) {
    $rp = $Path -replace '^HKCU:\\', 'HKCU\' -replace '^HKLM:\\', 'HKLM\'
    reg delete "$rp" /v "$Name" /f 2>$null | Out-Null
}

# ---- Tweak definitions ----
$MMPath = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'

# Nagle's algorithm entries are per-network-interface, so build them dynamically
$NagleReg = @()
try {
    $nicRoot = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces'
    foreach ($k in (Get-ChildItem $nicRoot -ErrorAction SilentlyContinue)) {
        $p = $k.Name -replace '^HKEY_LOCAL_MACHINE', 'HKLM:'
        $NagleReg += @{ Path = $p; Name = 'TcpAckFrequency'; Kind = 'DWord'; Data = 1 }
        $NagleReg += @{ Path = $p; Name = 'TCPNoDelay';      Kind = 'DWord'; Data = 1 }
    }
} catch { }

$TweakDefs = @(
    # ============ FPS BOOST ============
    @{ Id='powerplan'; Cat='FPS Boost'; NameTH='แผนพลังงาน Ultimate Performance'; DescTH='รีด CPU เต็มกำลัง ไม่หรี่ความเร็ว'; NameEN='Ultimate Performance power plan'; DescEN="Max CPU power, no throttling"
       CustomBackup = {
           $out = "$(powercfg /getactivescheme)"
           if ($out -match '([a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12})') { @{ Scheme = $Matches[1] } }
           else { @{ Scheme = '' } } }
       CustomApply = {
           $u='e9a42b02-d5df-448d-aa00-03f14749eb61'; $h='8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'
           powercfg -duplicatescheme $u 2>$null | Out-Null
           if ((powercfg /list) -match $u) { powercfg /setactive $u 2>$null; Write-Log 'แผนพลังงาน: Ultimate Performance' '#4ADE80' }
           else { powercfg /setactive $h 2>$null; Write-Log 'แผนพลังงาน: High Performance' '#4ADE80' } }
       CustomRestore = { param($c)
           if ($c -and $c.Scheme) { powercfg /setactive $c.Scheme 2>$null; Write-Log "คืนแผนพลังงาน: $($c.Scheme)" '#A78BFA' } } }

    @{ Id='gamedvr'; Cat='FPS Boost'; NameTH='ปิด Xbox Game DVR'; DescTH='หยุดการอัดวิดีโอเบื้องหลัง (เพิ่ม FPS ได้เยอะ)'; NameEN='Disable Xbox Game DVR'; DescEN="Stops background recording (big FPS gain)"
       Reg = @(
           @{ Path='HKCU:\System\GameConfigStore'; Name='GameDVR_Enabled'; Kind='DWord'; Data=0 }
           @{ Path='HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR'; Name='AppCaptureEnabled'; Kind='DWord'; Data=0 } ) }

    @{ Id='gamemode'; Cat='FPS Boost'; NameTH='เปิด Windows Game Mode'; DescTH='จัดสรรทรัพยากรให้เกมก่อนอัตโนมัติ'; NameEN='Enable Windows Game Mode'; DescEN="Prioritizes game resources automatically"
       Reg = @( @{ Path='HKCU:\Software\Microsoft\GameBar'; Name='AutoGameModeEnabled'; Kind='DWord'; Data=1 } ) }

    @{ Id='gpusched'; Cat='FPS Boost'; NameTH='Hardware GPU scheduling'; DescTH='ลด latency (ต้องรีสตาร์ท Windows)'; NameEN='Hardware GPU scheduling'; DescEN="Lower latency (restart Windows required)"
       Reg = @( @{ Path='HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'; Name='HwSchMode'; Kind='DWord'; Data=2 } ) }

    @{ Id='sysresp'; Cat='FPS Boost'; NameTH='การตอบสนองระบบสำหรับเกม'; DescTH='กัน CPU ให้งานเบื้องหลังน้อยลง + ไม่หน่วงเน็ต'; NameEN='Gaming system responsiveness'; DescEN="Less CPU reserved for background tasks + no network throttling"
       Reg = @(
           @{ Path=$MMPath; Name='SystemResponsiveness';   Kind='DWord'; Data=10 }
           @{ Path=$MMPath; Name='NetworkThrottlingIndex'; Kind='DWord'; Data=4294967295 } ) }

    @{ Id='gamestask'; Cat='FPS Boost'; NameTH='ให้ GPU กับเกมก่อน'; DescTH='ตัวจัดคิว Windows เทเวลา GPU ให้เกมก่อน'; NameEN='Game task GPU priority'; DescEN="Windows scheduler favors games for GPU time"
       Reg = @(
           @{ Path="$MMPath\Tasks\Games"; Name='GPU Priority';        Kind='DWord';  Data=8 }
           @{ Path="$MMPath\Tasks\Games"; Name='Priority';            Kind='DWord';  Data=6 }
           @{ Path="$MMPath\Tasks\Games"; Name='Scheduling Category'; Kind='String'; Data='High' } ) }

    @{ Id='permprio'; Cat='FPS Boost'; NameTH='Priority ถาวรให้ตัวเกม'; DescTH='Windows ตั้ง High ให้อัตโนมัติทุกครั้งที่เปิดเกม - กดใช้ซ้ำหลังเกมอัปเดตใหญ่'; NameEN='Permanent game priority'; DescEN='Windows auto-sets HIGH every launch - re-apply after major game updates'
       CustomBackup = {
           $items = @()
           foreach ($t in (Get-PermPrioTargets)) {
               $key = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$($t.Exe)\PerfOptions"
               $v = Read-RegValue $key 'CpuPriorityClass'
               $old = 0; if ($v.Existed) { $old = $v.Data }
               $items += @{ Exe = $t.Exe; HadValue = $v.Existed; Old = $old }
           }
           @{ Items = $items } }
       CustomApply = {
           $targets = Get-PermPrioTargets
           if (@($targets).Count -eq 0) {
               $m = if ($script:Lang -eq 'EN') { 'No game executables found - open the game once, then Apply again' } else { 'ไม่พบไฟล์เกม - เปิดเกม 1 ครั้งแล้วกดใช้อีกที' }
               Write-Log $m '#F59E0B'; return
           }
           foreach ($t in $targets) {
               $rp = "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$($t.Exe)\PerfOptions"
               reg add "$rp" /v CpuPriorityClass /t REG_DWORD /d $t.Pri /f | Out-Null
               $pri = 'Above Normal'; if ($t.Pri -eq 3) { $pri = 'High' }
               Write-Log "  - $($t.Exe) -> $pri" '#4ADE80'
           }
           $m2 = if ($script:Lang -eq 'EN') { 'Permanent priority set - applies automatically on every launch, no need to press the button again' } else { 'ตั้ง priority ถาวรแล้ว - มีผลเองทุกครั้งที่เปิดเกม ไม่ต้องกดปุ่มอีก' }
           Write-Log $m2 '#4ADE80' }
       CustomRestore = { param($c)
           if (-not $c -or -not $c.Items) { return }
           foreach ($it in $c.Items) {
               $rp = "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$($it.Exe)\PerfOptions"
               if ($it.HadValue) { reg add "$rp" /v CpuPriorityClass /t REG_DWORD /d $it.Old /f | Out-Null }
               else { reg delete "$rp" /v CpuPriorityClass /f 2>$null | Out-Null }
           }
           $m = if ($script:Lang -eq 'EN') { 'Permanent priority removed - back to Windows default' } else { 'ยกเลิก priority ถาวรแล้ว - กลับเป็นค่าปกติของ Windows' }
           Write-Log $m '#A78BFA' } }

    @{ Id='transparency'; Cat='FPS Boost'; NameTH='ปิดเอฟเฟกต์โปร่งใส'; DescTH='ตัดภาระการเรนเดอร์เบลอ/กระจกของ Windows'; NameEN='Disable transparency effects'; DescEN="Removes blur/glass rendering overhead"
       Reg = @( @{ Path='HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize'; Name='EnableTransparency'; Kind='DWord'; Data=0 } ) }

    @{ Id='visualfx'; Cat='FPS Boost'; NameTH='เอฟเฟกต์ภาพ: เน้นประสิทธิภาพ'; DescTH='ปิดแอนิเมชัน/เงา (ออกจากระบบ 1 ครั้งให้มีผลเต็มที่)'; NameEN='Visual effects: best performance'; DescEN="Disables animations/shadows (sign out once to fully apply)"
       Reg = @( @{ Path='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects'; Name='VisualFXSetting'; Kind='DWord'; Data=2 } ) }

    @{ Id='hibernation'; Cat='FPS Boost'; NameTH='ปิด Hibernation'; DescTH='คืนพื้นที่ไดรฟ์ C: หลาย GB (ปิด fast startup)'; NameEN='Disable hibernation'; DescEN="Frees several GB of disk space on C: (fast startup off)"
       CustomBackup = { @{ Enabled = (Test-Path 'C:\hiberfil.sys') } }
       CustomApply  = { powercfg /h off 2>$null; Write-Log 'Hibernation: ปิดแล้ว (ลบ hiberfil.sys)' '#4ADE80' }
       CustomRestore = { param($c)
           if ($c -and $c.Enabled) { powercfg /h on 2>$null; Write-Log 'Hibernation: เปิดกลับแล้ว' '#A78BFA' }
           else { Write-Log 'Hibernation ปิดอยู่แล้วแต่แรก' '#A78BFA' } } }

    # ============ INPUT LAG ============
    @{ Id='mouseaccel'; Cat='Input Lag'; NameTH='ปิด Mouse Acceleration'; DescTH='เล็งแบบ 1:1 ลากเท่าไหร่ไปเท่านั้น'; NameEN='Disable mouse acceleration'; DescEN="Raw 1:1 aim - same distance = same movement"
       Reg = @(
           @{ Path='HKCU:\Control Panel\Mouse'; Name='MouseSpeed';      Kind='String'; Data='0' }
           @{ Path='HKCU:\Control Panel\Mouse'; Name='MouseThreshold1'; Kind='String'; Data='0' }
           @{ Path='HKCU:\Control Panel\Mouse'; Name='MouseThreshold2'; Kind='String'; Data='0' } ) }

    @{ Id='inputkbd'; Cat='Input Lag'; NameTH='คีย์บอร์ดตอบสนองไวสุด'; DescTH='ดีเลย์ซ้ำ = 0 + อัตราซ้ำสูงสุด'; NameEN='Fastest keyboard response'; DescEN="Zero repeat delay + max repeat rate"
       Reg = @(
           @{ Path='HKCU:\Control Panel\Keyboard'; Name='KeyboardDelay'; Kind='String'; Data='0' }
           @{ Path='HKCU:\Control Panel\Keyboard'; Name='KeyboardSpeed'; Kind='String'; Data='31' } ) }

    @{ Id='inputqueue'; Cat='Input Lag'; NameTH='ลด buffer เมาส์/คีย์บอร์ด'; DescTH='บัฟเฟอร์อินพุตน้อยลง = ตอบสนองไวขึ้น (ต้องรีสตาร์ท)'; NameEN='Smaller mouse/keyboard buffers'; DescEN="Less input buffering = faster response (restart required)"
       Reg = @(
           @{ Path='HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters'; Name='MouseDataQueueSize';    Kind='DWord'; Data=20 }
           @{ Path='HKLM:\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters'; Name='KeyboardDataQueueSize'; Kind='DWord'; Data=20 } ) }

    @{ Id='fgboost'; Cat='Input Lag'; NameTH='เพิ่ม priority ให้แอปหน้าจอ'; DescTH='Windows แบ่งเวลา CPU ให้เกมที่เปิดอยู่ก้อนใหญ่ขึ้น'; NameEN='Foreground app priority boost'; DescEN="Windows gives the active game bigger CPU time slices"
       Reg = @( @{ Path='HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl'; Name='Win32PrioritySeparation'; Kind='DWord'; Data=38 } ) }

    # ============ LATENCY ============
    @{ Id='nagle'; Cat='Latency'; NameTH="ปิด Nagle's algorithm"; DescTH='ส่งแพ็กเก็ตทันที ลด ping ในเกม (มีผลกับทุก network adapter, ต่อเน็ตใหม่หลังใช้)'; NameEN="Disable Nagle's algorithm"; DescEN="Sends packets immediately - lower in-game ping (applies to all network adapters, reconnect after)"
       Reg = $NagleReg }
)

function Backup-Tweak($t) {
    if ($script:Backup.ContainsKey($t.Id)) { return }   # never overwrite the true original
    Snapshot-Tweak $t
    Save-Backup
    Write-Log "$(if($script:Lang -eq 'EN'){'Original settings backed up'}else{'สำรองค่าเดิมแล้ว'}): $(Get-TweakName $t)" '#60A5FA'
}

# Snapshot = read the CURRENT value of a tweak and store it (overwrites)
function Snapshot-Tweak($t) {
    $entry = @{ SavedAt = (Get-Date).ToString('s') }
    if ($t.Reg)          { $entry.Values = @( foreach ($v in $t.Reg) { Read-RegValue $v.Path $v.Name } ) }
    if ($t.CustomBackup) { $entry.Custom = & $t.CustomBackup }
    $script:Backup[$t.Id] = $entry
}

# Manual full backup of everything, from the Backup page
function Backup-AllNow {
    $existing = @($TweakDefs | Where-Object { $script:Backup.ContainsKey($_.Id) }).Count
    if ($existing -gt 0) {
        $r = [System.Windows.MessageBox]::Show(
            "มีข้อมูลสำรองของ $existing รายการอยู่แล้ว`nต้องการเขียนทับด้วยค่าปัจจุบันของเครื่องนี้ไหม?`n`n(เลือก No เพื่อเก็บข้อมูลสำรองเดิมไว้)",
            'เขียนทับข้อมูลสำรอง?', 'YesNo', 'Warning')
        if ($r -ne 'Yes') { Write-Log 'ยกเลิกการสำรอง - เก็บข้อมูลสำรองเดิมไว้' '#F59E0B'; return }
    }
    Write-Log 'กำลังสำรองค่าปัจจุบันทั้งหมด...' '#60A5FA'
    Show-Progress 'กำลังสำรองค่าปัจจุบัน...'
    $n = $TweakDefs.Count; $i = 0
    foreach ($t in $TweakDefs) {
        Set-Progress ([int]($i / $n * 100)) "$(if($script:Lang -eq 'EN'){'Backing up'}else{'กำลังสำรอง'}): $(Get-TweakName $t)..."
        Snapshot-Tweak $t
        $i++
        Set-Progress ([int]($i / $n * 100))
    }
    Save-Backup
    Complete-Progress 'สำรองข้อมูลแล้ว'
    Write-Log "สำรองเสร็จ - บันทึก $($TweakDefs.Count) รายการลง backup.json" '#4ADE80'
    Refresh-BackupPage
}

function Apply-Tweak($t) {
    Backup-Tweak $t
    if ($t.Reg) {
        foreach ($v in $t.Reg) { Write-RegValue $v.Path $v.Name $v.Kind $v.Data }
        Write-Log "$(if($script:Lang -eq 'EN'){'Applied'}else{'ใช้แล้ว'}): $(Get-TweakName $t)" '#4ADE80'
    }
    if ($t.CustomApply) { & $t.CustomApply }
}

function Restore-Tweak($t) {
    if (-not $script:Backup.ContainsKey($t.Id)) {
        Write-Log "$(if($script:Lang -eq 'EN'){"No backup for '$(Get-TweakName $t)' - it was never applied by this app"}else{"ไม่มีข้อมูลสำรองของ '$(Get-TweakName $t)' - ยังไม่เคยใช้ผ่านแอปนี้"})" '#F59E0B'
        return
    }
    $entry = $script:Backup[$t.Id]
    if ($t.Reg -and $entry.Values) {
        foreach ($v in $entry.Values) {
            if ($v.Existed) { Write-RegValue $v.Path $v.Name $v.Kind $v.Data }
            else            { Remove-RegValue $v.Path $v.Name }
        }
        Write-Log "$(if($script:Lang -eq 'EN'){'Restored original'}else{'คืนค่าเดิมแล้ว'}): $(Get-TweakName $t)" '#A78BFA'
    }
    if ($t.CustomRestore) { & $t.CustomRestore $entry.Custom }
}

function Invoke-TweakAll {
    Write-Log '=== กำลังใช้ทุก tweak (สำรองค่าเดิมก่อน) ===' '#C83C78'
    Show-Progress 'กำลังใช้ทุก tweak...'
    $n = $TweakDefs.Count; $i = 0
    foreach ($t in $TweakDefs) {
        Set-Progress ([int]($i / $n * 100)) "$(if($script:Lang -eq 'EN'){'Applying'}else{'กำลังใช้'}): $(Get-TweakName $t)..."
        Apply-Tweak $t
        $i++
        Set-Progress ([int]($i / $n * 100))
    }
    Complete-Progress 'ใช้ทุก tweak แล้ว'
    Write-Log 'ใช้ทุก tweak แล้ว รีสตาร์ท Windows 1 ครั้งให้มีผลเต็มที่' '#C83C78'
}

function Restore-TweakAll {
    Write-Log '=== กำลังคืนค่าเดิมทั้งหมดจากข้อมูลสำรอง ===' '#A78BFA'
    $todo = @($TweakDefs | Where-Object { $script:Backup.ContainsKey($_.Id) })
    if ($todo.Count -eq 0) { Write-Log 'ไม่มีอะไรให้คืน - ยังไม่ได้ใช้ tweak เลย' '#F59E0B'; return }
    Show-Progress 'กำลังคืนค่าเดิม...'
    $n = $todo.Count; $i = 0
    foreach ($t in $todo) {
        Set-Progress ([int]($i / $n * 100)) "$(if($script:Lang -eq 'EN'){'Restoring'}else{'กำลังคืนค่า'}): $(Get-TweakName $t)..."
        Restore-Tweak $t
        $i++
        Set-Progress ([int]($i / $n * 100))
    }
    Complete-Progress 'คืนค่าเดิมแล้ว'
    Write-Log 'คืนค่าเสร็จ รีสตาร์ท Windows เพื่อย้อนกลับเต็มที่' '#A78BFA'
}

# ------------------------------------------------------------
#  Dynamic rows
# ------------------------------------------------------------
function New-Row {
    param([string]$Title, [string]$SubText, [string]$BtnText, [string]$BtnColor, [scriptblock]$OnClick)
    $card = New-Object System.Windows.Controls.Border
    $card.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#1A1A26'))
    $card.CornerRadius = 12
    $card.Padding = '16,9,16,9'
    $card.Margin  = '0,0,0,7'

    $g = New-Object System.Windows.Controls.Grid
    $c1 = New-Object System.Windows.Controls.ColumnDefinition
    $c2 = New-Object System.Windows.Controls.ColumnDefinition; $c2.Width = 'Auto'
    $g.ColumnDefinitions.Add($c1); $g.ColumnDefinitions.Add($c2)

    $sp = New-Object System.Windows.Controls.StackPanel
    $t1 = New-Object System.Windows.Controls.TextBlock
    $t1.Text = $Title; $t1.FontSize = 13; $t1.FontWeight = 'SemiBold'
    $t1.Foreground = [System.Windows.Media.Brushes]::White
    $t2 = New-Object System.Windows.Controls.TextBlock
    $t2.Text = $SubText; $t2.FontSize = 11
    $t2.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#8A8A99'))
    $t2.Margin = '0,2,0,0'
    $sp.Children.Add($t1) | Out-Null
    $sp.Children.Add($t2) | Out-Null
    [System.Windows.Controls.Grid]::SetColumn($sp, 0)
    $g.Children.Add($sp) | Out-Null

    $btn = New-Object System.Windows.Controls.Button
    $btn.Content = $BtnText
    $btn.Style = $win.Resources['ActionBtn']
    $btn.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($BtnColor))
    $btn.Width = 108
    $btn.VerticalAlignment = 'Center'
    $btn.Add_Click($OnClick)
    [System.Windows.Controls.Grid]::SetColumn($btn, 1)
    $g.Children.Add($btn) | Out-Null

    $card.Child = $g
    return @{ Card = $card; Sub = $t2 }
}

$RowRefs = @{ FiveM = @{}; RedM = @{} }

function Build-GamePage {
    param([string]$Game, $Panel)
    $Panel.Children.Clear()
    $RowRefs[$Game] = @{}
    foreach ($d in $CacheDefs) {
        $sub = $d.Sub; $label = $d.Label; $g = $Game
        $row = New-Row -Title (TL $label) -SubText "$(T 'sizeDash')" -BtnText (T 'btnClearShort') -BtnColor '#B0362F' -OnClick {
            if (Test-GameRunning $g) { Write-Log "$g $(if($script:Lang -eq 'EN'){'is running - close it first'}else{'กำลังเปิดอยู่ - ปิดก่อน'})" '#F59E0B'; return }
            Clear-GamePath $g $sub $label
            Update-GamePage $g
            Update-DashSizes
        }.GetNewClosure()
        $Panel.Children.Add($row.Card) | Out-Null
        $RowRefs[$Game][$d.Key] = $row.Sub
    }
}

function Update-GamePage {
    param([string]$Game)
    $app = Get-GameApp $Game
    $status = if ($Game -eq 'FiveM') { $el.FiveStatus } else { $el.RedStatus }
    $pathInfo = if ($Game -eq 'FiveM') { $el.FivePathInfo } else { $el.RedPathInfo }
    $src = if ((Get-PathSourceLabel $Game) -eq 'custom') { T 'srcCustom' } else { T 'srcDefault' }
    $pathInfo.Text = "[$src] $app"
    if (-not (Test-Path $app)) {
        $status.Text = if ($script:Lang -eq 'EN') { '  -  folder not found (set path in Settings)' } else { '  -  ไม่พบโฟลเดอร์ (ตั้ง path ในหน้า ตั้งค่า)' }
        return
    }
    if (Test-GameRunning $Game) {
        $running = if ($script:Lang -eq 'EN') { 'RUNNING - close before clearing' } else { 'กำลังเปิด - ปิดก่อนล้าง' }
    } else {
        $running = if ($script:Lang -eq 'EN') { 'found, not running' } else { 'พบแล้ว, ยังไม่เปิด' }
    }
    $status.Text = "  -  $running"
    $sizeWord = if ($script:Lang -eq 'EN') { 'size' } else { 'ขนาด' }
    foreach ($d in $CacheDefs) {
        $s = Get-FolderSizeMB (Join-Path $app $d.Sub)
        $RowRefs[$Game][$d.Key].Text = "$sizeWord`: $(Format-Size $s)"
    }
}

function Update-DashSizes {
    param([string]$Only = '', [switch]$WithProgress)
    $games = if ($Only) { @($Only) } else { @('FiveM','RedM') }
    $totalSteps = $games.Count * $CacheDefs.Count; $step = 0
    foreach ($game in $games) {
        $app = Get-GameApp $game
        $target = if ($game -eq 'FiveM') { $el.DashFiveSize } else { $el.DashRedSize }
        if (Test-Path $app) {
            $tot = 0
            foreach ($d in $CacheDefs) {
                if ($WithProgress) { Set-Progress ([int]($step / $totalSteps * 100)) "$(if($script:Lang -eq 'EN'){'Scanning'}else{'กำลังสแกน'}) $game : $(TL $d.Label)..." }
                $tot += Get-FolderSizeMB (Join-Path $app $d.Sub)
                $step++
                if ($WithProgress) { Set-Progress ([int]($step / $totalSteps * 100)) }
            }
            $target.Text = Format-Size $tot
        } else {
            $target.Text = 'ไม่พบ'
            $step += $CacheDefs.Count
            if ($WithProgress) { Set-Progress ([int]($step / $totalSteps * 100)) }
        }
    }
}

# Build tweak rows (Apply + Restore per tweak)
function Get-TweakName($Tweak) { if ($script:Lang -eq 'EN' -and $Tweak.NameEN) { return $Tweak.NameEN } return $Tweak.NameTH }
function Get-TweakDesc($Tweak) { if ($script:Lang -eq 'EN' -and $Tweak.DescEN) { return $Tweak.DescEN } return $Tweak.DescTH }

function New-TweakRow {
    param($Tweak)
    $card = New-Object System.Windows.Controls.Border
    $card.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#1A1A26'))
    $card.CornerRadius = 12
    $card.Padding = '16,9,16,9'
    $card.Margin  = '0,0,0,7'

    $g = New-Object System.Windows.Controls.Grid
    $c1 = New-Object System.Windows.Controls.ColumnDefinition
    $c2 = New-Object System.Windows.Controls.ColumnDefinition; $c2.Width = 'Auto'
    $c3 = New-Object System.Windows.Controls.ColumnDefinition; $c3.Width = 'Auto'
    $g.ColumnDefinitions.Add($c1); $g.ColumnDefinitions.Add($c2); $g.ColumnDefinitions.Add($c3)

    $sp = New-Object System.Windows.Controls.StackPanel
    $t1 = New-Object System.Windows.Controls.TextBlock
    $t1.Text = Get-TweakName $Tweak; $t1.FontSize = 13; $t1.FontWeight = 'SemiBold'
    $t1.Foreground = [System.Windows.Media.Brushes]::White
    $t2 = New-Object System.Windows.Controls.TextBlock
    $t2.FontSize = 11
    $t2.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#8A8A99'))
    $t2.Margin = '0,2,0,0'
    $hasBackup = $script:Backup.ContainsKey($Tweak.Id)
    $t2.Text = if ($hasBackup) { "$(Get-TweakDesc $Tweak)   $(T 'origBackedUp')" } else { Get-TweakDesc $Tweak }
    $sp.Children.Add($t1) | Out-Null
    $sp.Children.Add($t2) | Out-Null
    [System.Windows.Controls.Grid]::SetColumn($sp, 0)
    $g.Children.Add($sp) | Out-Null

    $tw = $Tweak; $status = $t2

    $btnA = New-Object System.Windows.Controls.Button
    $btnA.Content = T 'apply'
    $btnA.Style = $win.Resources['ActionBtn']
    $btnA.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#2D8850'))
    $btnA.Width = 88
    $btnA.VerticalAlignment = 'Center'
    $btnA.Margin = '8,0,0,0'
    $btnA.Add_Click({
        Apply-Tweak $tw
        $status.Text = "$(Get-TweakDesc $tw)   $(T 'origBackedUp')"
    }.GetNewClosure())
    [System.Windows.Controls.Grid]::SetColumn($btnA, 1)
    $g.Children.Add($btnA) | Out-Null

    $btnR = New-Object System.Windows.Controls.Button
    $btnR.Content = T 'restore'
    $btnR.Style = $win.Resources['ActionBtn']
    $btnR.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#3A3A4A'))
    $btnR.Width = 88
    $btnR.VerticalAlignment = 'Center'
    $btnR.Margin = '8,0,0,0'
    $btnR.Add_Click({ Restore-Tweak $tw }.GetNewClosure())
    [System.Windows.Controls.Grid]::SetColumn($btnR, 2)
    $g.Children.Add($btnR) | Out-Null

    $card.Child = $g
    return $card
}

$TweakCats = @('FPS Boost', 'Input Lag', 'Latency')
$CatColors = @{ 'FPS Boost' = '#FF7A2F'; 'Input Lag' = '#4ADE80'; 'Latency' = '#A78BFA' }
$CatKeys   = @{ 'FPS Boost' = 'catFPS'; 'Input Lag' = 'catInput'; 'Latency' = 'catLatency' }

function Build-TweakPage {
    $el.BoostRows.Children.Clear()
    foreach ($cat in $TweakCats) {
        $hdr = New-Object System.Windows.Controls.TextBlock
        $hdr.Text = T $CatKeys[$cat]
        $hdr.FontSize = 11
        $hdr.FontWeight = 'Bold'
        $hdr.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($CatColors[$cat]))
        $hdr.Margin = '2,8,0,7'
        $el.BoostRows.Children.Add($hdr) | Out-Null
        foreach ($t in ($TweakDefs | Where-Object { $_.Cat -eq $cat })) {
            $el.BoostRows.Children.Add((New-TweakRow $t)) | Out-Null
        }
    }
}
Build-TweakPage

# ------------------------------------------------------------
#  Backup page
# ------------------------------------------------------------
function New-BackupRow {
    param($Tweak)
    $card = New-Object System.Windows.Controls.Border
    $card.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#1A1A26'))
    $card.CornerRadius = 12
    $card.Padding = '16,9,16,9'
    $card.Margin  = '0,0,0,7'

    $g = New-Object System.Windows.Controls.Grid
    $c1 = New-Object System.Windows.Controls.ColumnDefinition
    $c2 = New-Object System.Windows.Controls.ColumnDefinition; $c2.Width = 'Auto'
    $c3 = New-Object System.Windows.Controls.ColumnDefinition; $c3.Width = 'Auto'
    $g.ColumnDefinitions.Add($c1); $g.ColumnDefinitions.Add($c2); $g.ColumnDefinitions.Add($c3)

    $sp = New-Object System.Windows.Controls.StackPanel
    $t1 = New-Object System.Windows.Controls.TextBlock
    $t1.Text = Get-TweakName $Tweak; $t1.FontSize = 13; $t1.FontWeight = 'SemiBold'
    $t1.Foreground = [System.Windows.Media.Brushes]::White
    $t2 = New-Object System.Windows.Controls.TextBlock
    $t2.FontSize = 11
    $t2.Margin = '0,2,0,0'
    $has = $script:Backup.ContainsKey($Tweak.Id)
    if ($has) {
        $saved = $script:Backup[$Tweak.Id].SavedAt
        try { $saved = ([datetime]$saved).ToString('yyyy-MM-dd HH:mm') } catch { }
        $t2.Text = "$(T 'backedAt'): $saved"
        $t2.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#4ADE80'))
    } else {
        $t2.Text = T 'noBackupYet'
        $t2.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#666677'))
    }
    $sp.Children.Add($t1) | Out-Null
    $sp.Children.Add($t2) | Out-Null
    [System.Windows.Controls.Grid]::SetColumn($sp, 0)
    $g.Children.Add($sp) | Out-Null

    $tw = $Tweak

    $btnB = New-Object System.Windows.Controls.Button
    $btnB.Content = T 'backupBtn'
    $btnB.Style = $win.Resources['ActionBtn']
    $btnB.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#2D5AAA'))
    $btnB.Width = 88
    $btnB.VerticalAlignment = 'Center'
    $btnB.Margin = '8,0,0,0'
    $btnB.Add_Click({
        Snapshot-Tweak $tw
        Save-Backup
        Write-Log "$(if($script:Lang -eq 'EN'){'Backed up current settings'}else{'สำรองค่าปัจจุบันแล้ว'}): $(Get-TweakName $tw)" '#4ADE80'
        Refresh-BackupPage
    }.GetNewClosure())
    [System.Windows.Controls.Grid]::SetColumn($btnB, 1)
    $g.Children.Add($btnB) | Out-Null

    $btnR = New-Object System.Windows.Controls.Button
    $btnR.Content = T 'restore'
    $btnR.Style = $win.Resources['ActionBtn']
    $btnR.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#6E3CAA'))
    $btnR.Width = 88
    $btnR.VerticalAlignment = 'Center'
    $btnR.Margin = '8,0,0,0'
    $btnR.IsEnabled = $has
    $btnR.Opacity = if ($has) { 1.0 } else { 0.4 }
    $btnR.Add_Click({ Restore-Tweak $tw }.GetNewClosure())
    [System.Windows.Controls.Grid]::SetColumn($btnR, 2)
    $g.Children.Add($btnR) | Out-Null

    $card.Child = $g
    return $card
}

function Refresh-BackupPage {
    $el.BackupRows.Children.Clear()
    foreach ($t in $TweakDefs) {
        $el.BackupRows.Children.Add((New-BackupRow $t)) | Out-Null
    }
    $count = @($TweakDefs | Where-Object { $script:Backup.ContainsKey($_.Id) }).Count
    $latest = ''
    if ($count -gt 0) {
        try {
            $dates = foreach ($t in $TweakDefs) { if ($script:Backup.ContainsKey($t.Id)) { [datetime]$script:Backup[$t.Id].SavedAt } }
            $latestVal = ($dates | Sort-Object -Descending | Select-Object -First 1).ToString('yyyy-MM-dd HH:mm')
            $latest = if ($script:Lang -eq 'EN') { "  -  latest: $latestVal" } else { "  -  ล่าสุด: $latestVal" }
        } catch { }
    }
    if ($script:Lang -eq 'EN') {
        $el.BackupStatus.Text = "$count of $($TweakDefs.Count) tweaks backed up$latest`nfile: $script:BackupFile"
    } else {
        $el.BackupStatus.Text = "สำรองแล้ว $count จาก $($TweakDefs.Count) รายการ$latest`nไฟล์: $script:BackupFile"
    }
}

Build-GamePage 'FiveM' $el.FiveRows
Build-GamePage 'RedM'  $el.RedRows

# ------------------------------------------------------------
#  All-disks cards (built once, refreshed by timer)
# ------------------------------------------------------------
$script:DiskRefs = @{}

function Build-DiskCards {
    $el.DiskPanel.Children.Clear()
    $script:DiskRefs = @{}
    $disks = Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Sort-Object DeviceID
    foreach ($d in $disks) {
        $card = New-Object System.Windows.Controls.Border
        $card.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#1A1A26'))
        $card.CornerRadius = 12
        $card.Padding = '14,10,14,10'
        $card.Margin  = '0,0,8,0'
        $card.Width   = 178

        $sp = New-Object System.Windows.Controls.StackPanel

        $head = New-Object System.Windows.Controls.Grid
        $lt = New-Object System.Windows.Controls.TextBlock
        $lt.Text = "$($d.DeviceID)"
        $lt.FontSize = 13; $lt.FontWeight = 'Bold'
        $lt.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#60A5FA'))
        $lt.HorizontalAlignment = 'Left'
        $lbl = New-Object System.Windows.Controls.TextBlock
        $vol = if ($d.VolumeName) { $d.VolumeName } else { 'Local Disk' }
        $lbl.Text = $vol
        $lbl.FontSize = 10
        $lbl.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#666677'))
        $lbl.HorizontalAlignment = 'Right'
        $lbl.VerticalAlignment = 'Center'
        $lbl.TextTrimming = 'CharacterEllipsis'
        $lbl.MaxWidth = 90
        $head.Children.Add($lt)  | Out-Null
        $head.Children.Add($lbl) | Out-Null
        $sp.Children.Add($head)  | Out-Null

        $txt = New-Object System.Windows.Controls.TextBlock
        $txt.Text = '...'
        $txt.FontSize = 11
        $txt.Foreground = [System.Windows.Media.Brushes]::White
        $txt.Margin = '0,5,0,5'
        $sp.Children.Add($txt) | Out-Null

        $bar = New-Object System.Windows.Controls.ProgressBar
        $bar.Style = $win.Resources['Meter']
        $bar.Minimum = 0; $bar.Maximum = 100; $bar.Value = 0
        $sp.Children.Add($bar) | Out-Null

        $card.Child = $sp
        $el.DiskPanel.Children.Add($card) | Out-Null
        $script:DiskRefs[$d.DeviceID] = @{ Text = $txt; Bar = $bar }
    }
}

function Update-DiskCards {
    $disks = Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3'
    foreach ($d in $disks) {
        if (-not $script:DiskRefs.ContainsKey($d.DeviceID)) { continue }
        if (-not $d.Size) { continue }
        $tot  = [math]::Round($d.Size / 1GB)
        $free = [math]::Round($d.FreeSpace / 1GB)
        $pct  = [math]::Round((($tot - $free) / $tot) * 100)
        $ref = $script:DiskRefs[$d.DeviceID]
        $ref.Text.Text = "$free GB free / $tot GB"
        $ref.Bar.Value = $pct
        # turn the bar red when the drive is nearly full
        $color = if ($pct -ge 90) { '#E05555' } elseif ($pct -ge 75) { '#F59E0B' } else { '#60A5FA' }
        $ref.Bar.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($color))
    }
}

# ------------------------------------------------------------
#  Settings page wiring
# ------------------------------------------------------------
function Refresh-SettingsUI {
    $defF = Join-Path $env:LOCALAPPDATA 'FiveM\FiveM.app'
    $defR = Join-Path $env:LOCALAPPDATA 'RedM\RedM.app'
    if ([string]::IsNullOrWhiteSpace($script:Config.FiveMPath)) {
        $el.FivePathBox.Text = $defF
        $el.FiveSetStatus.Text = T 'usingDefault'
        $el.FiveSetStatus.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#8A8A99'))
    } else {
        $el.FivePathBox.Text = $script:Config.FiveMPath
        $ok = Test-Path $script:Config.FiveMPath
        $el.FiveSetStatus.Text = if ($ok) { T 'pathSaved' } else { T 'pathNotFound' }
        $el.FiveSetStatus.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($(if ($ok) { '#4ADE80' } else { '#E05555' })))
    }
    if ([string]::IsNullOrWhiteSpace($script:Config.RedMPath)) {
        $el.RedPathBox.Text = $defR
        $el.RedSetStatus.Text = T 'usingDefault'
        $el.RedSetStatus.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#8A8A99'))
    } else {
        $el.RedPathBox.Text = $script:Config.RedMPath
        $ok = Test-Path $script:Config.RedMPath
        $el.RedSetStatus.Text = if ($ok) { T 'pathSaved' } else { T 'pathNotFound' }
        $el.RedSetStatus.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($(if ($ok) { '#4ADE80' } else { '#E05555' })))
    }
    $el.ConfigInfo.Text = "config: $script:ConfigFile"
}

function Browse-GamePath([string]$Game) {
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = "Select your $Game folder ($Game.app or the folder that contains it)"
    $dlg.ShowNewFolderButton = $false
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $picked = $dlg.SelectedPath
        $resolved = Resolve-AppFolder $Game $picked
        if ($Game -eq 'FiveM') { $script:Config.FiveMPath = $resolved } else { $script:Config.RedMPath = $resolved }
        Save-Config
        Refresh-SettingsUI
        Update-GamePage $Game
        Update-DashSizes
        Write-Log "ตั้ง path $Game แล้ว: $resolved" '#4ADE80'
        if (-not (Test-Path (Join-Path $resolved 'data'))) {
            Write-Log "หมายเหตุ: ไม่มีโฟลเดอร์ 'data' ข้างใน - ตรวจว่าเป็นโฟลเดอร์ $Game ที่ถูกต้อง" '#F59E0B'
        }
    }
}

$el.FiveBrowse.Add_Click({ Browse-GamePath 'FiveM' })
$el.RedBrowse.Add_Click({  Browse-GamePath 'RedM'  })
$el.FiveReset.Add_Click({
    $script:Config.FiveMPath = ''; Save-Config; Refresh-SettingsUI
    Update-GamePage 'FiveM'; Update-DashSizes
    Write-Log 'รีเซ็ต path FiveM เป็นค่าเริ่มต้น' '#B9B9C6'
})
$el.RedReset.Add_Click({
    $script:Config.RedMPath = ''; Save-Config; Refresh-SettingsUI
    Update-GamePage 'RedM'; Update-DashSizes
    Write-Log 'รีเซ็ต path RedM เป็นค่าเริ่มต้น' '#B9B9C6'
})

# ------------------------------------------------------------
#  Navigation
# ------------------------------------------------------------
$Pages  = @{ Dash = $el.PageDash; Five = $el.PageFive; Red = $el.PageRed; Boost = $el.PageBoost; Backup = $el.PageBackup; Set = $el.PageSet }
$NavMap = @{ Dash = $el.NavDash;  Five = $el.NavFive;  Red = $el.NavRed;  Boost = $el.NavBoost;  Backup = $el.NavBackup;  Set = $el.NavSet }

function Show-Page([string]$Key) {
    foreach ($k in $Pages.Keys) {
        $Pages[$k].Visibility = if ($k -eq $Key) { 'Visible' } else { 'Collapsed' }
        $NavMap[$k].Background = if ($k -eq $Key) {
            New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#2A2A3E'))
        } else { [System.Windows.Media.Brushes]::Transparent }
        $NavMap[$k].Foreground = if ($k -eq $Key) { [System.Windows.Media.Brushes]::White } else {
            New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#B9B9C6'))
        }
    }
    if ($Key -eq 'Five')   { Update-GamePage 'FiveM' }
    if ($Key -eq 'Red')    { Update-GamePage 'RedM'  }
    if ($Key -eq 'Set')    { Refresh-SettingsUI }
    if ($Key -eq 'Backup') { Refresh-BackupPage }
}

$el.NavDash.Add_Click({   Show-Page 'Dash'   })
$el.NavFive.Add_Click({   Show-Page 'Five'   })
$el.NavRed.Add_Click({    Show-Page 'Red'    })
$el.NavBoost.Add_Click({  Show-Page 'Boost'  })
$el.NavBackup.Add_Click({ Show-Page 'Backup' })
$el.NavSet.Add_Click({    Show-Page 'Set'    })

# ------------------------------------------------------------
#  Buttons
# ------------------------------------------------------------
$el.BtnClose.Add_Click({ $win.Close() })
$el.BtnMin.Add_Click({ $win.WindowState = 'Minimized' })
$el.TitleBar.Add_MouseLeftButtonDown({ $win.DragMove() })

$el.DashFiveClear.Add_Click({ Clear-GameAll 'FiveM' })
$el.DashRedClear.Add_Click({  Clear-GameAll 'RedM'  })
$el.DashFiveScan.Add_Click({
    $el.DashFiveSize.Text = 'กำลังสแกน...'
    Show-Progress 'กำลังสแกนแคช FiveM...'
    Write-Log 'กำลังสแกนแคช FiveM...' '#60A5FA'
    Update-DashSizes 'FiveM' -WithProgress
    Complete-Progress "แคช FiveM: $($el.DashFiveSize.Text)"
    Write-Log "แคช FiveM รวม: $($el.DashFiveSize.Text)" '#4ADE80'
})
$el.DashRedScan.Add_Click({
    $el.DashRedSize.Text = 'กำลังสแกน...'
    Show-Progress 'กำลังสแกนแคช RedM...'
    Write-Log 'กำลังสแกนแคช RedM...' '#60A5FA'
    Update-DashSizes 'RedM' -WithProgress
    Complete-Progress "แคช RedM: $($el.DashRedSize.Text)"
    Write-Log "แคช RedM รวม: $($el.DashRedSize.Text)" '#4ADE80'
})
$el.BtnScan.Add_Click({
    Show-Progress 'กำลังสแกนขนาดแคชทั้งหมด...'
    Write-Log 'กำลังสแกนขนาดแคช...' '#60A5FA'
    Update-DashSizes -WithProgress
    Complete-Progress 'สแกนแคช'
    Write-Log 'สแกนเสร็จ' '#4ADE80'
})
$el.BtnTemp.Add_Click({ Clear-WindowsTemp })
$el.JunkScan.Add_Click({ Scan-Junk })
$el.JunkClear.Add_Click({
    $r = [System.Windows.MessageBox]::Show(
        "ลบไฟล์ขยะที่เจอทั้งหมด (temp, แคช, ถังขยะ, เศษ Windows Update)?`nปลอดภัยแต่ลบถาวร",
        'ล้างไฟล์ขยะ', 'YesNo', 'Question')
    if ($r -eq 'Yes') { Clear-Junk }
})
$el.BtnAll.Add_Click({
    Write-Log '=== เริ่มปรับแต่งทั้งหมด ===' '#C83C78'
    Clear-GameAll 'FiveM'; Clear-GameAll 'RedM'; Clear-WindowsTemp; Clear-Junk; Invoke-TweakAll
    Write-Log '=== ปรับแต่งทั้งหมดเสร็จ ===' '#C83C78'
})
$el.BoostAllBtn.Add_Click({ Invoke-TweakAll })
$el.RestoreAllBtn.Add_Click({
    $r = [System.Windows.MessageBox]::Show(
        'คืนค่าเดิมทั้งหมดจากข้อมูลสำรอง?',
        'คืนค่าจากข้อมูลสำรอง', 'YesNo', 'Question')
    if ($r -eq 'Yes') { Restore-TweakAll }
})
$el.BackupNowBtn.Add_Click({ Backup-AllNow })
$el.RestoreBackupBtn.Add_Click({
    $r = [System.Windows.MessageBox]::Show(
        'คืนค่าทั้งหมดกลับไปตามที่บันทึกในข้อมูลสำรอง?',
        'คืนค่าจากข้อมูลสำรอง', 'YesNo', 'Question')
    if ($r -eq 'Yes') { Restore-TweakAll; Refresh-BackupPage }
})
$el.DeleteBackupBtn.Add_Click({
    if ($script:Backup.Count -eq 0) { Write-Log 'ไม่มีข้อมูลสำรองให้ลบ' '#F59E0B'; return }
    $r = [System.Windows.MessageBox]::Show(
        "ลบไฟล์ข้อมูลสำรอง?`nหลังจากนี้จะคืนค่าเดิมไม่ได้อีก",
        'ลบข้อมูลสำรอง', 'YesNo', 'Warning')
    if ($r -eq 'Yes') {
        $script:Backup = @{}
        if (Test-Path $script:BackupFile) { Remove-Item $script:BackupFile -Force -ErrorAction SilentlyContinue }
        Write-Log 'ลบข้อมูลสำรองแล้ว' '#E05555'
        Refresh-BackupPage
    }
})
$el.FiveClearAll.Add_Click({ Clear-GameAll 'FiveM' })
$el.RedClearAll.Add_Click({  Clear-GameAll 'RedM'  })
$el.FivePriority.Add_Click({ Set-GamePriority 'FiveM' })
$el.RedPriority.Add_Click({  Set-GamePriority 'RedM'  })
$el.FiveAuto.Add_Click({ Toggle-AutoBoost })
$el.RedAuto.Add_Click({  Toggle-AutoBoost })

# ------------------------------------------------------------
#  Live monitor (RAM / CPU / Disks / Network)
# ------------------------------------------------------------
try {
    $cpu = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name
    $el.CpuName.Text = $cpu.Trim()
} catch { $el.CpuName.Text = 'Unknown CPU' }

# ---- GPU detection ----
$script:HasNvidiaSmi = $false
try {
    $gpus = Get-CimInstance Win32_VideoController | Where-Object { $_.Name -notmatch 'Remote|Basic Display|Virtual' }
    $gpu = $gpus | Sort-Object -Property @{Expression={ $_.CurrentHorizontalResolution }} -Descending | Select-Object -First 1
    if (-not $gpu) { $gpu = Get-CimInstance Win32_VideoController | Select-Object -First 1 }
    if ($gpu) {
        $el.GpuName.Text = $gpu.Name.Trim()
        $drv = $gpu.DriverVersion
        $el.GpuInfo.Text = "Driver: $drv"
    } else { $el.GpuName.Text = 'Unknown GPU' }
} catch { $el.GpuName.Text = 'Unknown GPU' }

# NVIDIA cards: use nvidia-smi for live load + VRAM
try {
    $smi = Get-Command 'nvidia-smi' -ErrorAction SilentlyContinue
    if (-not $smi -and (Test-Path "$env:SystemRoot\System32\nvidia-smi.exe")) { $smi = $true }
    if ($smi) {
        $test = & nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>$null
        if ($LASTEXITCODE -eq 0 -and $test) { $script:HasNvidiaSmi = $true }
    }
} catch { }

try {
    $adapter = Get-CimInstance Win32_NetworkAdapter -Filter 'NetConnectionStatus=2' |
               Where-Object { $_.PhysicalAdapter } | Select-Object -First 1
    if ($adapter) {
        $conf = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter "Index=$($adapter.DeviceID)" -ErrorAction SilentlyContinue
        $ip = ($conf.IPAddress | Where-Object { $_ -match '^\d+\.' } | Select-Object -First 1)
        $el.NetName.Text = "$($adapter.Name)"
        if ($ip) { $el.NetName.Text = "$ip  -  $($adapter.Name)" }
    } else { $el.NetName.Text = 'No active adapter' }
} catch { $el.NetName.Text = 'Network info unavailable' }

Build-DiskCards

$script:PingObj = New-Object System.Net.NetworkInformation.Ping
$script:Tick = 0

$timer = New-Object System.Windows.Threading.DispatcherTimer
$timer.Interval = [TimeSpan]::FromSeconds(2)
$timer.Add_Tick({
    $script:Tick++
    try {
        # RAM
        $os = Get-CimInstance Win32_OperatingSystem
        $totalGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
        $freeGB  = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
        $usedGB  = [math]::Round($totalGB - $freeGB, 1)
        $pct     = [math]::Round(($usedGB / $totalGB) * 100)
        $el.RamText.Text = "$usedGB / $totalGB GB  ($pct`%)"
        $el.RamBar.Value = $pct

        # CPU load
        $load = (Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average
        $el.CpuLoad.Text = "Load: $([math]::Round($load))`%"

        # All disks
        Update-DiskCards

        # Auto-boost: keep game process at HIGH
        if ($script:AutoBoost) { Invoke-AutoBoost }

        # Network throughput (Mbps, all interfaces combined)
        try {
            $net = Get-CimInstance Win32_PerfFormattedData_Tcpip_NetworkInterface -ErrorAction SilentlyContinue
            if ($net) {
                $bps = ($net | Measure-Object BytesTotalPersec -Sum).Sum
                $mbps = [math]::Round(($bps * 8) / 1MB, 1)
                $el.NetSpeed.Text = "$mbps Mbps"
            }
        } catch { }

        # Ping + GPU stats every 2nd tick (every 4 s) so the UI never stutters
        if ($script:Tick % 2 -eq 0) {
            try {
                $r = $script:PingObj.Send('1.1.1.1', 400)
                if ($r.Status -eq 'Success') {
                    $ms = $r.RoundtripTime
                    $el.NetPing.Text = "Ping: $ms ms"
                    $el.NetPing.Foreground = New-Object System.Windows.Media.SolidColorBrush (
                        [System.Windows.Media.ColorConverter]::ConvertFromString(
                            $(if ($ms -le 60) { '#4ADE80' } elseif ($ms -le 120) { '#F59E0B' } else { '#E05555' })))
                } else { $el.NetPing.Text = 'Ping: timeout' }
            } catch { $el.NetPing.Text = 'Ping: --' }

            if ($script:HasNvidiaSmi) {
                try {
                    $q = & nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total --format=csv,noheader,nounits 2>$null
                    if ($q) {
                        $parts = ($q | Select-Object -First 1) -split ',\s*'
                        if ($parts.Count -ge 3) {
                            $gLoad = $parts[0]; $vUsed = [math]::Round([double]$parts[1]/1024,1); $vTot = [math]::Round([double]$parts[2]/1024,1)
                            $el.GpuInfo.Text = "Load: $gLoad`%  -  VRAM: $vUsed/$vTot GB"
                        }
                    }
                } catch { }
            }
        }
    } catch { }
})
$timer.Start()

# ------------------------------------------------------------
#  Startup
# ------------------------------------------------------------

# ---- Language switching ----
$script:IsAdminGlobal = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

function Apply-Language {
    # sidebar
    $el.LblSubtitle.Text = T 'subtitle'
    $el.NavDash.Content  = T 'navDash'
    $el.NavFive.Content  = T 'navFive'
    $el.NavRed.Content   = T 'navRed'
    $el.NavBoost.Content = T 'navBoost'
    $el.NavBackup.Content= T 'navBackup'
    $el.NavSet.Content   = T 'navSet'
    if ($script:IsAdminGlobal) { $el.AdminBadge.Text = T 'adminOn' } else { $el.AdminBadge.Text = T 'adminLtd' }

    # dashboard
    $el.LblDash.Text      = T 'dash'
    $el.LblStorage.Text   = T 'storage'
    $el.LblFiveCache.Text = T 'fiveCache'
    $el.LblRedCache.Text  = T 'redCache'
    $el.LblJunkTitle.Text = T 'junkTitle'
    $el.DashFiveScan.Content  = T 'btnScanShort'
    $el.DashFiveClear.Content = T 'btnClearShort'
    $el.DashRedScan.Content   = T 'btnScanShort'
    $el.DashRedClear.Content  = T 'btnClearShort'
    $el.JunkScan.Content  = T 'junkScanBtn'
    $el.JunkClear.Content = T 'junkClearBtn'
    $el.BtnScan.Content = T 'btnScanSizes'
    $el.BtnTemp.Content = T 'btnTemp'
    $el.BtnAll.Content  = T 'btnAll'

    # game pages
    $el.FiveClearAll.Content = T 'clearAllFive'
    $el.RedClearAll.Content  = T 'clearAllRed'
    $el.FivePriority.Content = T 'setPriority'
    $el.RedPriority.Content  = T 'setPriority'
    Update-AutoBoostButtons

    # tweaks
    $el.LblTweaks.Text    = T 'tweaks'
    $el.LblTweaksSub.Text = T 'tweaksSub'
    $el.BoostAllBtn.Content   = T 'applyAll'
    $el.RestoreAllBtn.Content = T 'restoreAll'

    # backup
    $el.LblBackup.Text = T 'backup'
    $el.BackupNowBtn.Content     = T 'backupNow'
    $el.RestoreBackupBtn.Content = T 'restoreAll'
    $el.DeleteBackupBtn.Content  = T 'del'

    # settings
    $el.LblSettings.Text     = T 'settings'
    $el.LblSettingsDesc.Text = T 'settingsDesc'
    $el.LblFiveFolder.Text   = T 'fiveFolder'
    $el.LblRedFolder.Text    = T 'redFolder'
    $el.FiveBrowse.Content   = T 'browse'
    $el.RedBrowse.Content    = T 'browse'
    $el.FiveReset.Content    = T 'defaultBtn'
    $el.RedReset.Content     = T 'defaultBtn'

    # log header
    $el.LblActivityLog.Text = T 'activityLog'

    # dashboard cache size placeholders (only if still showing placeholder)
    foreach ($pair in @(@($el.DashFiveSize), @($el.DashRedSize), @($el.JunkSize))) {
        $tb = $pair[0]
        if ($tb.Text -in @('press Scan','กด Scan','scanning...','กำลังสแกน...')) { $tb.Text = T 'pressScan' }
    }
    # junk detail default
    if ($script:JunkScanTotal -eq 0 -and ($el.JunkDetail.Text -like '*Prefetch*' -or $el.JunkDetail.Text -like '*ชั่วคราว*')) {
        $el.JunkDetail.Text = T 'junkDefault'
    }

    # language button highlight
    $on = '#FF7A2F'; $off = '#2A2A38'
    $el.LangTH.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($(if ($script:Lang -eq 'TH') { $on } else { $off })))
    $el.LangEN.Background = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString($(if ($script:Lang -eq 'EN') { $on } else { $off })))

    # rebuild dynamic panels in the new language
    Build-TweakPage
    Build-GamePage 'FiveM' $el.FiveRows
    Build-GamePage 'RedM'  $el.RedRows
    Refresh-BackupPage
    Refresh-SettingsUI
    Update-GamePage 'FiveM'
    Update-GamePage 'RedM'
}

function Set-Language([string]$lang) {
    if ($lang -ne 'EN') { $lang = 'TH' }
    $script:Lang = $lang
    $script:Config.Lang = $lang
    Save-Config
    Apply-Language
    Write-Log "$(if($lang -eq 'EN'){'Language set to English'}else{'เปลี่ยนภาษาเป็นไทย'})" '#60A5FA'
}

$el.LangTH.Add_Click({ Set-Language 'TH' })
$el.LangEN.Add_Click({ Set-Language 'EN' })

# ------------------------------------------------------------
#  Startup
# ------------------------------------------------------------
$isAdmin = $script:IsAdminGlobal
if (-not $isAdmin) {
    $el.AdminBadge.Foreground = New-Object System.Windows.Media.SolidColorBrush ([System.Windows.Media.ColorConverter]::ConvertFromString('#F59E0B'))
}

Apply-Language
Refresh-SettingsUI
Show-Page 'Dash'
Write-Log 'CFX Booster v3.0 ready.' '#FF7A2F'
if (-not $isAdmin) { Write-Log "$(if($script:Lang -eq 'EN'){'Not admin - power plan / GPU tweaks may be limited. Use Start-Booster.bat.'}else{'ไม่ใช่ admin - tweak แผนพลังงาน/GPU อาจถูกจำกัด ใช้ Start-Booster.bat'})" '#F59E0B' }
Write-Log "$(if($script:Lang -eq 'EN'){'Tweak backups are stored at'}else{'ข้อมูลสำรอง tweak เก็บที่'}): $script:BackupFile" '#B9B9C6'
if ($script:Backup.Count -gt 0) { Write-Log "$(if($script:Lang -eq 'EN'){"Found existing backup for $($script:Backup.Count) tweak(s) - Restore is available."}else{"พบข้อมูลสำรองของ $($script:Backup.Count) รายการ - คืนค่าได้"})" '#60A5FA' }

$win.Add_Closed({
    $timer.Stop()
})
[void]$win.ShowDialog()
