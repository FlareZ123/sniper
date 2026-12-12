#!/usr/bin/env python3
"""Exact 77-orbit catalog for the six-tree closure certificate.

Decode zlib-compressed XOR-delta data into the decimal state format accepted
by verify6.cpp. Each record starts with a little-endian uint16 state size,
followed by that many little-endian uint48 XOR deltas (previous mask starts
at zero in each record). The output bytes are hash-checked before emission.
"""
import base64
import hashlib
import struct
import sys
import zlib

DATA = """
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
7nZNGNvDji8G/w/Hs7NH
"""

def decode():
    data = zlib.decompress(base64.b64decode(DATA))
    states = []
    pos = 0
    while pos < len(data):
        n, = struct.unpack_from('<H', data, pos)
        pos += 2
        assert n > 0 and pos + 6*n <= len(data)
        prev = 0
        state = []
        for _ in range(n):
            prev ^= int.from_bytes(data[pos:pos+6], 'little')
            pos += 6
            assert not state or state[-1] < prev
            state.append(prev)
        states.append(state)
    assert len(states) == 77 and states[0] == [0]
    result = ''.join(''.join(f'{v},' for v in state) + '\n' for state in states).encode('ascii')
    assert hashlib.sha256(result).hexdigest() == "7f312da30ddf3a44972e33c51b3d5513071ed9aa041c2c0c467a5b59b88ef782"
    return result

if __name__ == '__main__':
    sys.stdout.buffer.write(decode())
