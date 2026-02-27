import os
import re

def fix_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()

    # HugeIcons v1.1.0 returns a List of dynamic instead of IconData? or IconData
    # Change type signatures to dynamic for `icon` parameters
    content = re.sub(r'IconData(\?)? icon', r'dynamic icon', content)
    content = re.sub(r'IconData(\?)? hugeIcon', r'dynamic hugeIcon', content)
    
    # Fix widget test error
    content = content.replace('const MyApp()', 'const DailyPlannerApp()')
    
    # Fix app_theme CardTheme -> CardThemeData (already fixed mostly)
    content = content.replace('cardTheme: const CardTheme(', 'cardTheme: CardThemeData(')

    # Fix const constructors
    content = content.replace('final _pieColors = [', 'final _pieColors = const [')
    
    with open(filepath, 'w') as f:
        f.write(content)

for root, dirs, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            fix_file(os.path.join(root, file))

for root, dirs, files in os.walk('test'):
    for file in files:
        if file.endswith('.dart'):
            fix_file(os.path.join(root, file))
