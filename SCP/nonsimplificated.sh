#!/bin/bash

/usr/sbin/sshd -D &
java -jar /opt/Streama/streama.jar
