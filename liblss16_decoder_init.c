/* See LICENSE file for copyright and license details. */
#include "liblss16.h"
#include <string.h>


void
liblss16_decoder_init(struct liblss16_decoder *decoder)
{
	memset(decoder, 0, sizeof(*decoder));
}
