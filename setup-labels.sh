#!/bin/sh
# Creates the labels in your GitHub repository. Run once: sh setup-labels.sh OWNER/REPO   (needs the GitHub CLI, signed in)
REPO="$1"; [ -z "$REPO" ] && { echo "usage: sh setup-labels.sh OWNER/REPO"; exit 1; }
python3 -c 'import json,sys; [print("\t".join([l["name"],l["color"],l["description"]])) for l in json.load(open("labels.json"))]' |
while IFS="$(printf '\t')" read -r name color desc; do
  gh label create "$name" --repo "$REPO" --color "$color" --description "$desc" --force
done
