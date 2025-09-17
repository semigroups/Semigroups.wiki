#!/bin/bash

DATE=$(date +%F)
sed -i "7i* [[$DATE|Wednesday Meeting, $DATE]]" Wednesday-Meeting-Minutes.md
git add Wednesday-Meeting-Minutes.md

LAST_MEETING=$(ls Wednesday-Meeting,-* | sort | tail -1)
NEXT_MEETING="Wednesday-Meeting,-$DATE.md"

touch $NEXT_MEETING
git add $NEXT_MEETING
rm $NEXT_MEETING

cp $LAST_MEETING $NEXT_MEETING
sed -i "s/20..\-..\-../$DATE/g" $NEXT_MEETING

ln -sf $NEXT_MEETING latest-meeting.md
