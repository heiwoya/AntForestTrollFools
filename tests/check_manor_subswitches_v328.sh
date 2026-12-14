#!/bin/sh
set -eu

source_file="$(dirname "$0")/../antforest/AntForestManager.m"
header_file="$(dirname "$0")/../antforest/AntForestManager.h"
entry_file="$(dirname "$0")/../PortEntry.m"

echo "[1/4] Checking 5 manor sub-switch properties in header..."
grep -Fq 'enableManorSign' "$header_file"
grep -Fq 'enableManorQuiz' "$header_file"
grep -Fq 'enableManorTaskFeed' "$header_file"
grep -Fq 'enableManorFeedChicken' "$header_file"
grep -Fq 'enableManorManure' "$header_file"

echo "[2/4] Checking manor method guards in implementation..."
grep -Fq 'if (!self.enableAutoManor || !self.enableManorSign) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorQuiz) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !taskType.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !bizKey.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !taskId.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !taskList.count) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorFeedChicken) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorManure) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorManure || !potNo.length) return;' "$source_file"

echo "[3/4] Checking no duplicated guard fragments..."
if grep -Fq '!self.enableManorManure || !self.enableManorManure' "$source_file"; then
    echo "ERROR: duplicated enableManorManure guard" >&2
    exit 1
fi

echo "[4/4] Checking settings panel & persisted defaults..."
grep -Fq 'AntForestManorTasksPanel' "$entry_file"
grep -Fq 'showManorTasks' "$entry_file"
grep -Fq 'for (NSString *manorSwitchKey in @[@"enableManorSign"' "$entry_file"
grep -Fq '蚂蚁庄园 · %@已%@' "$entry_file"

echo "✅ All 3.2.8 manor sub-switch checks passed successfully!"
