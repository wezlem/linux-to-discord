#!/bin/bash

# yapistirilicaklar fln
WEBHOOK_URL="BURAYA_WEBHOOK_LINKINI_YAZ"
KLASOR="BURAYA_IZLENECEK_KLASOR_YOLUNU_YAZ"

inotifywait -m -e close_write -e moved_to --format '%f' "$KLASOR" | while read DOSYA
do
  # .txt sadece
  if [[ "$DOSYA" == *.txt ]]; then
    echo "Yeni dosya algilandi: $DOSYA"

    curl -s -F "file=@${KLASOR}/${DOSYA}" \
         -F "payload_json={\"content\":\"📄 Yeni dosya: ${DOSYA}\"}" \
         "$WEBHOOK_URL"

    echo "Gonderildi: $DOSYA"
  fi
done
