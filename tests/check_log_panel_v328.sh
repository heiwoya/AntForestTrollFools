#!/bin/sh
set -eu

entry_file="$(dirname "$0")/../PortEntry.m"

echo "[1/3] Checking log panel aligned to 3.3.1 viewDidLoad..."
grep -Fq 'title.text = @"收取记录"' "$entry_file"
grep -Fq 'rainDetail.text = @"首页后台满分收能量雨（设置页指定赠好友）"' "$entry_file"
grep -Fq 'loopDetail.text = @"每隔设定分钟自动巡检收能量、照看庄园与任务"' "$entry_file"
grep -Fq 'versionLabel.text = @"当前版本：v3.2.8 增强版"' "$entry_file"

echo "[2/3] Checking log panel sheet is expandable (3.3.1 detents)..."
grep -Fq 'return MIN(context.maximumDetentValue * 0.88, 740);' "$entry_file"
grep -Fq 'panel.sheetPresentationController.detents = @[logDetent, [UISheetPresentationControllerDetent largeDetent]];' "$entry_file"
grep -Fq 'panel.sheetPresentationController.selectedDetentIdentifier = @"log";' "$entry_file"
if grep -Fq 'customDetentWithIdentifier:@"log" resolver:^CGFloat(id<UISheetPresentationControllerDetentResolutionContext> context) { return 600; }' "$entry_file"; then
    echo "ERROR: old fixed 600pt single-detent still present" >&2
    exit 1
fi

echo "[3/3] Checking no leftover 3.2.8 old wording..."
if grep -Fq '当前版本：v3.2.8 正式版' "$entry_file"; then
    echo "ERROR: old 3.2.8 version wording still present" >&2
    exit 1
fi
if grep -Fq '手动进入能量雨后自动点击能量雨滴' "$entry_file"; then
    echo "ERROR: old 3.2.8 rain wording still present" >&2
    exit 1
fi
if grep -Fq '按设定间隔在后台定时静默轮询' "$entry_file"; then
    echo "ERROR: old 3.2.8 loop wording still present" >&2
    exit 1
fi
# 版本宏块应已被替换为单条赋值，不应残留探针宏
if grep -Fq 'ENABLE_RAIN_CANVAS_PROBE' "$entry_file"; then
    echo "WARN: ENABLE_RAIN_CANVAS_PROBE still referenced (check log panel)" >&2
fi

echo "✅ Log panel (收取记录) 3.3.1 port checks passed successfully!"
