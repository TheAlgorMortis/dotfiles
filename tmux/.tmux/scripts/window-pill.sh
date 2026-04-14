#!/usr/bin/env bash

idx="$1"
name="$2"
is_current="$3"
activebright=#300030
activedark=#00ddff
inactivebright=#300030
inactivedark=#ff55ff

sepl=""
sepr=""

if [ "$is_current" = "1" ]; then
  # Active window: Fluximux bright purple.
  printf "#[fg=${activedark},bold]%s#[bg=${activedark},fg=${activebright},bold]%s#[fg=${activedark},bg=${activebright},bold]%s %s #[fg=${activebright},bg=default,bold]%s " "$sepl" "$idx" "$sepr" "$name" "$sepr"
else
  # Inactive window: Fluximux dark purple.
  printf "#[fg=${inactivedark},bold]%s#[bg=${inactivedark},fg=${inactivebright},bold]%s#[fg=${inactivedark},bg=${inactivebright},bold]%s %s #[fg=${inactivebright},bg=default,bold]%s " "$sepl" "$idx" "$sepr" "$name" "$sepr"
fi
