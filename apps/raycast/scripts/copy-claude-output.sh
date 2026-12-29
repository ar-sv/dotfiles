#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Copy Claude Copy
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📋
# @raycast.packageName Terminal Utilities

pbpaste | awk '
  function rtrim(s) { sub(/[[:space:]]+$/, "", s); return s }
  function trim(s)  { sub(/^[[:space:]]+/, "", s); return rtrim(s) }
  function flush()  { if (buf != "") { print buf; buf = "" } }

  # Fenced code blocks: pass through untouched
  /^[[:space:]]*```/ { flush(); in_code = !in_code; print rtrim($0); next }
  in_code            { print rtrim($0); next }

  # Blank line = real paragraph break, keep it
  /^[[:space:]]*$/   { flush(); print ""; next }

  # Structural lines start fresh: bullets, numbered/lettered/roman items,
  # headings, quotes, table/box rows. Keep their indentation.
  /^[[:space:]]*(- |\* |\+ |• |⏺ |([0-9]+|[A-Za-z]|[ivxIVX]+)[.)] |#+ |> |\||│)/ {
    flush(); buf = rtrim($0); next
  }

  # Everything else is a continuation of the current line: the terminal
  # hard-wrapped it. Glue it back on with a single space.
  {
    if (buf == "") buf = rtrim($0)
    else           buf = buf " " trim($0)
  }

  END { flush() }
' | pbcopy
