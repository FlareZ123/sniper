#!/usr/bin/env python3
"""Exact local certificate for r_a >= (2821/1410) delta.

For four distinct labels satisfying 3a+b=2c+2d.  The companion note
gives the arbitrary-group bridge and the disjoint-lift extension to the
other sole-triple mass-four patterns.  Python standard library only;
no optimization package, floating point, or finite group-order cutoff.
"""
import argparse
from base64 import b64decode
from fractions import Fraction
from itertools import product
import json
from pathlib import Path
from struct import unpack
from zlib import decompress


def states(word, n):
    return tuple((word >> (2*i)) & 3 for i in range(n))


def pack(values):
    return sum(v << (2*i) for i, v in enumerate(values))


def legal(values, edges):
    """Both incident degrees of the literal bipartite graph are <=1."""
    incoming = [0]*len(values)
    outgoing = [0]*len(values)
    for right, left in edges:
        if values[right] & 2 and values[left] & 1:
            incoming[left] += 1
            outgoing[right] += 1
            if incoming[left] > 1 or outgoing[right] > 1:
                return False
    return True


def critic_sites(nx, ny):
    return list(product(range(nx), range(ny), range(2)))


def critic_edges(nx, ny):
    sites = critic_sites(nx, ny)
    index = {x:i for i, x in enumerate(sites)}
    out = []
    for i, (x, y, z) in enumerate(sites):
        for dx, dy, dz in ((0,0,0),(1,0,0),(0,1,0),(1,1,1)):
            target = (x+dx, y+dy, (z+dz) % 2)
            if target in index:
                out.append((i, index[target]))
    return out


def canonical(values):
    return min(pack(values), pack(values[i ^ 1] for i in range(len(values))))


def reversed_swapped(values):
    return tuple(((v & 1) << 1) | (v >> 1) for v in reversed(values))


def critic_potential(nx, ny, compressed):
    """Decode the published integer table, including its exact symmetries."""
    n = 2*nx*ny
    edges = critic_edges(nx, ny)
    all_legal = []
    keys = []
    for word in range(4**n):
        values = states(word, n)
        if not legal(values, edges):
            continue
        a = canonical(values)
        b = canonical(reversed_swapped(values))
        all_legal.append((word, a, b))
        if word == a and word < b:
            keys.append(word)
    raw = decompress(b64decode(compressed))
    assert len(raw) == 2*len(keys)
    reduced = dict(zip(keys, unpack('<'+'h'*len(keys), raw)))
    return {word:reduced.get(a, 0)-reduced.get(b, 0)
            for word, a, b in all_legal}


def check(path):
    cert = json.loads(path.read_text())
    assert cert['format'] == 'sole-triple-mass-four-strict-v1'
    assert cert['source_labels'] == [[0,0],[1,0],[0,1],[2,2]]
    assert cert['critic_scale'] == 940
    assert cert['perturbation_multiplier'] == 4
    full_sites = critic_sites(3, 2)
    shape = sorted({(x-z, y-z) for x, y, z in full_sites})
    assert shape == list(map(tuple, cert['shape']))
    assert len(shape) == 10
    index = {x:i for i, x in enumerate(shape)}
    labels = ((0,0),(1,0),(0,1),(2,2))
    source_edges = []
    for i, (x, y) in enumerate(shape):
        for dx, dy in labels:
            target = (x+dx, y+dy)
            if target in index:
                source_edges.append((i, index[target]))
    assert len(source_edges) == 25
    lifted_edges = critic_edges(3, 2)
    assert len(lifted_edges) == 30
    lifted_indices = [index[(x-z, y-z)] for x, y, z in full_sites]
    lifted_layers = [z for x, y, z in full_sites]
    potential0 = critic_potential(2, 2, cert['critic_data0'])
    potential1 = critic_potential(3, 1, cert['critic_data1'])
    faces = []
    for shift, stored in zip(((1,0),(0,1),(1,1)), cert['perturbation_faces']):
        assert list(shift) == stored['shift']
        dx, dy = shift
        base = [p for p in shape if (p[0]+dx, p[1]+dy) in index]
        lower = [index[p] for p in base]
        upper = [index[(p[0]+dx, p[1]+dy)] for p in base]
        assert lower == stored['lower_indices']
        assert upper == stored['upper_indices']
        raw = decompress(b64decode(stored['signed_int8_zlib_base64']))
        assert len(raw) == stored['entry_count'] == 4**len(base)
        values = unpack('<'+'b'*len(raw), raw)
        faces.append((lower, upper, values))
    assert len(faces) == len(cert['perturbation_faces']) == 3

    count = inherited_tight = new_tight = 0
    minimum = None
    for word in range(4**len(shape)):
        source = states(word, len(shape))
        if not legal(source, source_edges):
            continue
        # Delete only the right occupation at layer-zero original a-edges.
        lifted = tuple(1 if source[i] == 3 and z == 0 else source[i]
                       for i, z in zip(lifted_indices, lifted_layers))
        assert legal(lifted, lifted_edges), word
        left_face = pack(lifted[:8])
        right_face = pack(lifted[4:])
        lower_face = pack(lifted[i] for i in (0,1,4,5,8,9))
        upper_face = pack(lifted[i] for i in (2,3,6,7,10,11))
        surplus = sum((v & 1)+(v >> 1)-1 for v in lifted)
        inherited = (potential0[left_face]-potential0[right_face]
                     +potential1[lower_face]-potential1[upper_face]
                     -cert['critic_scale']*surplus)
        assert inherited >= 0, (word, inherited)
        v = source[index[(0,0)]]
        perturbation = (v & 1)+(v >> 1)-1
        for lower, upper, values in faces:
            perturbation += (values[pack(source[i] for i in lower)]
                             -values[pack(source[i] for i in upper)])
        slack = inherited-cert['perturbation_multiplier']*perturbation
        assert slack >= 0, (word, slack)
        count += 1
        inherited_tight += inherited == 0
        new_tight += slack == 0
        minimum = slack if minimum is None else min(minimum, slack)
    assert count == cert['expected_legal_words'] == 109536
    assert inherited_tight == cert['expected_inherited_tight_words'] == 5170
    ratio = 2+Fraction(cert['perturbation_multiplier'], 6*cert['critic_scale'])
    assert ratio == Fraction(cert['claimed_ratio_numerator'],
                             cert['claimed_ratio_denominator'])
    assert ratio == Fraction(2821, 1410)
    print('PASS:', count, 'literal legal source words;', inherited_tight,
          'inherited tight;', new_tight, 'new tight; minimum slack', minimum,
          '; ratio', ratio)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('certificate', nargs='?', type=Path,
                        default=Path(__file__).with_name('triple_overlap_strict_certificate113.json'))
    check(parser.parse_args().certificate)
