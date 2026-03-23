$text = [IO.File]::ReadAllText('d:\Downloads\lucas\index.html', [Text.Encoding]::UTF8)
$text = $text.Replace('Â', '').Replace('â', '–').Replace('â', '').Replace('â', '').Replace('âœ', '').Replace('â', '').Replace('Ã', '').Replace('âœ', '').Replace('â', '').Replace('â', '')
[IO.File]::WriteAllText('d:\Downloads\lucas\index.html', $text, [Text.Encoding]::UTF8)
