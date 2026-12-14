#!/usr/bin/env python3
"""Exact local certificate: r_a >= 5delta.

The companion note proves the bridge to arbitrary finite abelian groups
and all three sole-triple mass-four relation patterns.
All arithmetic below uses Python integers; no solver is required.
"""
import argparse
from base64 import b64decode
import json
from pathlib import Path
from struct import unpack
from zlib import decompress


def pack(values):
    return sum(v << (2*i) for i, v in enumerate(values))


def check(path):
    data = json.loads(path.read_text())
    assert data['format'] == 'sole-triple-five-homogeneous-v1'
    assert data['source_labels'] == [[0,0],[1,0],[0,1],[2,2]]
    shape = [(-1,-1),(-1,0),(0,-1),(0,0),(0,1),
             (1,-1),(1,0),(1,1),(2,0),(2,1)]
    assert shape == list(map(tuple, data['shape']))
    index = {x:i for i, x in enumerate(shape)}
    edges = []
    for i, (x, y) in enumerate(shape):
        for dx, dy in ((0,0),(1,0),(0,1),(2,2)):
            target = (x+dx, y+dy)
            if target in index:
                edges.append((i, index[target]))
    assert len(edges) == 25
    faces = []
    for shift, stored in zip(((1,0),(0,1),(1,1)), data['potential_faces']):
        dx, dy = shift
        base = [p for p in shape if (p[0]+dx, p[1]+dy) in index]
        lower = [index[p] for p in base]
        upper = [index[(p[0]+dx, p[1]+dy)] for p in base]
        assert stored['shift'] == list(shift)
        assert stored['lower_indices'] == lower
        assert stored['upper_indices'] == upper
        raw = decompress(b64decode(stored['signed_int32_zlib_base64']))
        count = 4**len(base)
        assert count == stored['entry_count'] and len(raw) == 4*count
        values = unpack('<'+'i'*count, raw)
        faces.append((lower, upper, values))
    assert len(faces) == len(data['potential_faces']) == 3
    scale, factor, allowance = data['scale'], data['factor'], data['local_allowance']
    assert (scale, factor, allowance) == (100000000, 5, 0)

    legal_count = tight = 0
    maximum = None
    for word in range(4**len(shape)):
        state = tuple((word >> (2*i)) & 3 for i in range(len(shape)))
        incoming, outgoing = [0]*len(shape), [0]*len(shape)
        for right, left in edges:
            if state[right] & 2 and state[left] & 1:
                incoming[left] += 1
                outgoing[right] += 1
        if max(incoming+outgoing) > 1:
            continue
        v = state[index[(0,0)]]
        q = (v & 1)+(v >> 1)-1
        defect = scale*(factor*q-int(v == 3))
        for lower, upper, values in faces:
            defect += (values[pack(state[i] for i in lower)]
                       -values[pack(state[i] for i in upper)])
        assert defect <= allowance, (word, defect)
        legal_count += 1
        tight += defect == allowance
        maximum = defect if maximum is None else max(maximum, defect)
    assert legal_count == data['expected_legal_words'] == 109536
    assert maximum == allowance
    print('PASS:', legal_count, 'literal legal source words;', len(edges),
          'edges; maximum local defect', maximum, ';', tight,
          'tight; uniform r_a >= 5delta')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('certificate', nargs='?', type=Path,
                        default=Path(__file__).with_name('triple_overlap_five_certificate.json'))
    check(parser.parse_args().certificate)
