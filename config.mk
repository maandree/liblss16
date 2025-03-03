PREFIX    = /usr
MANPREFIX = $(PREFIX)/share/man

CC = c99

CPPFLAGS = -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_XOPEN_SOURCE=700 -D_GNU_SOURCE -DHARDEN
CFLAGS   =
LDFLAGS  =

LINKING = dynamic
# dynamic: dynamically link included utilities
# static:  statically link included utilities
