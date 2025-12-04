#!/usr/bin/env bash

MODULE_ID="$1"

if [[ -z "$MODULE_ID" ]]; then
  echo "Usage: ./get_module.sh <module_id>"
  exit 1
fi

docker exec -i module_db \
  mysql -u root -prootpw modulesdb --batch --raw \
  -e "
SELECT
  JSON_OBJECT(
    'module_id', m.module_id,
    'name', m.name,
    'powersupply', JSON_OBJECT(
        'powersupply_id', p.powersupply_id,
        'voltage', p.voltage,
        'amperage', p.amperage
    )
  ) AS result
FROM modules m
LEFT JOIN powersupplies p ON m.powersupply_id = p.powersupply_id
WHERE m.module_id = ${MODULE_ID};
" | tail -n 1
