#!/bin/sh
set -eu

entry_file="$(dirname "$0")/../PortEntry.m"

echo "[1/3] Checking log category UI declarations..."
grep -Fq 'UISegmentedControl *categoryControl' "$entry_file"
grep -Fq 'NSArray<NSString *> *visibleLogs' "$entry_file"
grep -Fq 'logCategories' "$entry_file"

echo "[2/3] Checking log category filtering logic..."
grep -Fq 'categoryOfLog:' "$entry_file"
grep -Fq 'categoryChanged:' "$entry_file"
grep -Fq 'containsString:@"蚂蚁庄园"' "$entry_file"
grep -Fq 'containsString:@"海洋"' "$entry_file"
grep -Fq 'containsString:@"农场"' "$entry_file"
grep -Fq 'self.visibleLogs = reversed' "$entry_file"
grep -Fq 'if ([self categoryOfLog:log] == cat)' "$entry_file"

echo "[3/3] Checking log table uses visibleLogs..."
grep -Fq 'return self.visibleLogs.count' "$entry_file"
grep -Fq 'label.text = self.visibleLogs[indexPath.row]' "$entry_file"

echo "✅ All log category checks passed successfully!"
