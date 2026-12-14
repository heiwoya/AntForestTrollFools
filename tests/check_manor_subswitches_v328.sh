#!/bin/sh
set -eu

source_file="$(dirname "$0")/../antforest/AntForestManager.m"
header_file="$(dirname "$0")/../antforest/AntForestManager.h"
entry_file="$(dirname "$0")/../PortEntry.m"

echo "[1/5] Checking all 11 manor properties in header..."
grep -Fq 'enableManorSign' "$header_file"
grep -Fq 'enableManorQuiz' "$header_file"
grep -Fq 'enableManorTaskFeed' "$header_file"
grep -Fq 'enableManorFeedChicken' "$header_file"
grep -Fq 'enableManorManure' "$header_file"
grep -Fq 'manorHireFriendIds' "$header_file"
grep -Fq 'enableManorKitchen' "$header_file"
grep -Fq 'enableManorDraw' "$header_file"
grep -Fq 'enableManorEgg' "$header_file"
grep -Fq 'enableManorRecall' "$header_file"
grep -Fq 'enableManorHire' "$header_file"

echo "[2/5] Checking manor method guards in implementation..."
grep -Fq 'if (!self.enableAutoManor || !self.enableManorSign) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorQuiz) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !taskType.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !bizKey.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorTaskFeed || !taskId.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorFeedChicken) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorManure || !potNo.length) return;' "$source_file"
grep -Fq 'if (!self.enableAutoManor || !self.enableManorManure) return;' "$source_file"
# 331 增强子开关守卫
grep -Fq '!self.enableManorQuiz || !isWithinTaskActiveHours()' "$source_file"
grep -Fq '!self.enableManorKitchen || !isWithinTaskActiveHours()' "$source_file"
grep -Fq '!self.enableManorEgg || !farmId.length' "$source_file"
grep -Fq '!self.enableManorRecall || !animalId.length' "$source_file"
grep -Fq '!self.enableManorHire || isEnergyPriorityQuietWindow()' "$source_file"
grep -Fq '!self.enableManorDraw || !taskSceneCode.length' "$source_file"
grep -Fq '!self.enableManorDraw || !scene.length' "$source_file"

echo "[3/5] Checking 331 enhanced manor methods present..."
for m in syncManorAnimalStatus effectiveManorBridge effectiveManorUrlForBridge runManorDailyQuizBackground runManorKitchenBackground harvestManorEggsWithFarmId recallManorChickenWithAnimalId startManorHireChickenScanWithNeededCount probeNextManorHireCandidate runManorBackgroundMonitor queryManorDrawTaskListForScene queryManorDrawMachineActivityForScene receiveManorDrawTaskAward runManorDrawMachineBackground handleManorDrawTaskList isSafeManorDrawTask; do
    grep -Fq "$m" "$source_file" || { echo "ERROR: missing method $m" >&2; exit 1; }
done

echo "[4/5] Checking no duplicated guard fragments..."
if grep -Fq '!self.enableManorManure || !self.enableManorManure' "$source_file"; then
    echo "ERROR: duplicated enableManorManure guard" >&2
    exit 1
fi

echo "[5/5] Checking settings panel, hire panel & persisted defaults..."
grep -Fq 'AntForestManorTasksPanel' "$entry_file"
grep -Fq 'showManorTasks' "$entry_file"
grep -Fq 'for (NSString *manorSwitchKey in @[@"enableManorSign"' "$entry_file"
grep -Fq '"enableManorHire"' "$entry_file"
grep -Fq '蚂蚁庄园 · %@已%@' "$entry_file"
grep -Fq '@interface AntForestManorHirePanel' "$entry_file"
grep -Fq '@implementation AntForestManorHirePanel' "$entry_file"
grep -Fq 'showManorHire' "$entry_file"
grep -Fq 'manorHireFriendIds' "$entry_file"

echo "✅ All 3.2.8 manor (3.3.1 full port) sub-switch checks passed successfully!"
