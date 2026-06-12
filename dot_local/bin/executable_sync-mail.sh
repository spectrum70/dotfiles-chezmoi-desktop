#!/bin/bash

cd /home/angelo/mailbox-baylibre
# lieer sync
gmi sync
# update the Notmuch index with new files and tags
notmuch new
