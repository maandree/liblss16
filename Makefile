.POSIX:

CONFIGFILE = config.mk
include $(CONFIGFILE)

OS = linux
# Linux:   linux
# Mac OS:  macos
# Windows: windows
include mk/$(OS).mk


LIB_MAJOR = 1
LIB_MINOR = 0
LIB_VERSION = $(LIB_MAJOR).$(LIB_MINOR)
LIB_NAME = lss16


BIN =\
	lss16toppm\
	ppmtolss16

OBJ_LIB =\
	liblss16_decoder_init.o\
	liblss16_decode_to_colour_index.o\
	liblss16_decode_strerror.o\
	liblss16_encoder_init.o\
	liblss16_encode_from_colour_index.o\
	liblss16_encode_strerror.o\
	liblss16_optimise.o

OBJ =\
	$(OBJ_LIB)\
	$(BIN:=.o)

HDR =\
	liblss16.h

LOBJ = $(OBJ_LIB:.o=.lo)

MAN1 = $(BIN:=.1)
MAN3 = $(OBJ_LIB:.o=.3)
MAN5 = lss16.5
MAN7 = liblss16.7


all: liblss16.a liblss16.$(LIBEXT) $(BIN)
$(OBJ): $(HDR)
$(LOBJ): $(HDR)

include mk/$(LINKING).mk

.c.o:
	$(CC) -c -o $@ $< $(CFLAGS) $(CPPFLAGS)

.c.lo:
	$(CC) -fPIC -c -o $@ $< $(CFLAGS) $(CPPFLAGS)

lss16toppm: lss16toppm.o $(BIN_DEP)
	$(CC) -o $@ $@.o $(LDFLAGS) $(BIN_LDFLAGS)

ppmtolss16: ppmtolss16.o $(BIN_DEP)
	$(CC) -o $@ $@.o $(LDFLAGS) $(BIN_LDFLAGS) $(LDFLAGS_LIBQUANTA)

liblss16.a: $(OBJ_LIB)
	@rm -f -- $@
	$(AR) rc $@ $(OBJ_LIB)
	$(AR) ts $@ > /dev/null

liblss16.$(LIBEXT): $(LOBJ)
	$(CC) $(LIBFLAGS) -o $@ $(LOBJ) $(LDFLAGS)

install: liblss16.a liblss16.$(LIBEXT) $(BIN)
	mkdir -p -- "$(DESTDIR)$(PREFIX)/bin"
	mkdir -p -- "$(DESTDIR)$(PREFIX)/lib"
	mkdir -p -- "$(DESTDIR)$(PREFIX)/include"
	cp -- $(BIN) "$(DESTDIR)$(PREFIX)/bin/"
	cp -- liblss16.a "$(DESTDIR)$(PREFIX)/lib/"
	cp -- liblss16.$(LIBEXT) "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBMINOREXT)"
	$(FIX_INSTALL_NAME) "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBMINOREXT)"
	ln -sf -- liblss16.$(LIBMINOREXT) "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBMAJOREXT)"
	ln -sf -- liblss16.$(LIBMAJOREXT) "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBEXT)"
	cp -- liblss16.h "$(DESTDIR)$(PREFIX)/include/"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man1"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man3"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man5"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man7"
	cp -- $(MAN1) "$(DESTDIR)$(MANPREFIX)/man1/"
	cp -- $(MAN3) "$(DESTDIR)$(MANPREFIX)/man3/"
	cp -- $(MAN5) "$(DESTDIR)$(MANPREFIX)/man5/"
	cp -- $(MAN7) "$(DESTDIR)$(MANPREFIX)/man7/"

uninstall:
	-cd -- "$(DESTDIR)$(PREFIX)/bin/" && rm -f -- $(BIN)
	-rm -f -- "$(DESTDIR)$(PREFIX)/lib/liblss16.a"
	-rm -f -- "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBMAJOREXT)"
	-rm -f -- "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBMINOREXT)"
	-rm -f -- "$(DESTDIR)$(PREFIX)/lib/liblss16.$(LIBEXT)"
	-rm -f -- "$(DESTDIR)$(PREFIX)/include/liblss16.h"
	-cd -- "$(DESTDIR)$(MANPREFIX)/man1/" && rm -f -- $(MAN1)
	-cd -- "$(DESTDIR)$(MANPREFIX)/man3/" && rm -f -- $(MAN3)
	-cd -- "$(DESTDIR)$(MANPREFIX)/man5/" && rm -f -- $(MAN5)
	-cd -- "$(DESTDIR)$(MANPREFIX)/man7/" && rm -f -- $(MAN7)

clean:
	-rm -f -- *.o *.a *.lo *.su *.so *.so.* *.dll *.dylib
	-rm -f -- *.gch *.gcov *.gcno *.gcda *.$(LIBEXT) $(BIN)

.SUFFIXES:
.SUFFIXES: .lo .o .c

.PHONY: all install uninstall clean
