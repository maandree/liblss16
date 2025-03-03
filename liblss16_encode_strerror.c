/* See LICENSE file for copyright and license details. */
#include "liblss16.h"


const char *
liblss16_encode_strerror(enum liblss16_encode_error error)
{
	switch ((int)error) {
	case LIBLSS16_ENCODE_BAD_IMAGE_SIZE:
		return "Unencodable image: unsupported image size";

	case LIBLSS16_ENCODE_BAD_COLOUR:
		return "Invalid colour map: 6-bit colours encoded with additional bits";

	default:
		return "Unrecognised error";
	}
}
