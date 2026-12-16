#!/usr/bin/env python3
"""Certify the 81 local marked quotient classes for the (6,3) dictionary.

Every coefficient is an integer monomial in a formal prime.  The universal
mode delegates Smith elimination to universal_padic15, which accepts only
unit-leading pivots in Z[q]/q^L.  A second, literal modular mode is retained
to independently check the lift-count formula at an actual prime.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from fractions import Fraction
from collections import Counter
import csv
import hashlib
import json
from pathlib import Path
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
from low_cube_pairs15 import pairs


@dataclass(frozen=True)
class Monomial:
    coefficient: int = 1
    degree: int = 1

    def __mul__(self, other):
        other = as_monomial(other)
        return Monomial(self.coefficient * other.coefficient,
                        self.degree + other.degree)

    __rmul__ = __mul__

    def __neg__(self):
        return Monomial(-self.coefficient, self.degree)

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        return Monomial(self.coefficient ** n, self.degree * n)

    def evaluate(self, prime):
        return self.coefficient * prime ** self.degree

    def series(self, length):
        return tuple(self.coefficient if i == self.degree else 0
                     for i in range(length))


def as_monomial(value):
    return value if isinstance(value, Monomial) else Monomial(int(value), 0)


Q = Monomial()


def inverse_and_determinant(matrix):
    """Exact rational Gauss elimination; no numerical or symbolic dependency."""
    n = len(matrix)
    assert all(len(row) == n for row in matrix)
    a = [[Fraction(x) for x in row] + [Fraction(i == j) for j in range(n)]
         for i, row in enumerate(matrix)]
    determinant = Fraction(1)
    for j in range(n):
        pivot = next((i for i in range(j, n) if a[i][j]), None)
        assert pivot is not None, 'Hom cardinalities do not separate the dictionary'
        if pivot != j:
            a[j], a[pivot] = a[pivot], a[j]
            determinant = -determinant
        diagonal = a[j][j]
        determinant *= diagonal
        a[j] = [x / diagonal for x in a[j]]
        for i in range(n):
            if i != j and a[i][j]:
                factor = a[i][j]
                a[i] = [x - factor * y for x, y in zip(a[i], a[j])]
    assert all(a[i][j] == (i == j) for i in range(n) for j in range(n))
    return [row[n:] for row in a], determinant


def antichains_from_relation(n, relation):
    comparable = [0] * n
    for i, j in relation:
        comparable[i] |= 1 << j
        comparable[j] |= 1 << i
    def visit(available, selected):
        if not available:
            yield selected
            return
        bit = available & -available
        i = bit.bit_length() - 1
        yield from visit(available ^ bit, selected)
        yield from visit(available & ~comparable[i], selected + (i,))
    return list(visit((1 << n) - 1, ()))


def all_capacity_labels(primitive, r, s):
    out = []
    current = [0] * len(primitive)
    def visit(i, high, low):
        if i == len(primitive):
            out.append(tuple(current))
            return
        a, b = primitive[i]['capacity']
        assert a or b
        limit = min(high // a if a else high + low,
                    low // b if b else high + low)
        for multiplicity in range(limit + 1):
            current[i] = multiplicity
            visit(i + 1, high - a * multiplicity, low - b * multiplicity)
        current[i] = 0
    visit(0, r, s)
    return sorted(out)


def cover_graph(primitive, schemes, r, s):
    """Apply the certified local schemes to arbitrary multiplicity labels."""
    labels = all_capacity_labels(primitive, r, s)
    index = {x: i for i, x in enumerate(labels)}
    lengths = [sum(x['exps']) for x in primitive]
    ranks = [6 * r + 3 * s - sum(m * length for m, length in zip(label, lengths))
             for label in labels]
    edges = set()
    for i, label in enumerate(labels):
        for scheme in schemes:
            removed = [kind for kind, coordinate in scheme['atoms']]
            if not all(label[kind] for kind in removed):
                continue
            target = list(label)
            for kind in removed:
                target[kind] -= 1
            target = tuple(a + b for a, b in zip(target, scheme['quotient_multiplicities']))
            j = index[target]
            assert ranks[j] == ranks[i] + 1
            edges.add((i, j))
    ordered = sorted(edges)
    digest = hashlib.sha256(json.dumps(ordered, separators=(',', ':')).encode()).hexdigest()
    return dict(r=r, s=s, label_count=len(labels), cover_count=len(edges),
                rank_counts=dict(sorted(Counter(ranks).items())),
                edge_sha256=digest, interpretation='formula application, not an independent census')


def write_human_table(path, primitive, schemes):
    with path.open('w', newline='') as handle:
        writer = csv.writer(handle)
        writer.writerow(['scheme', 'socle_support', 'line_in_mark', 'quotient'])
        for number, scheme in enumerate(schemes, 1):
            support = ' + '.join(primitive[i]['name'] + ':e' + str(j + 1)
                                 for i, j in scheme['atoms'])
            quotient = ' + '.join((str(m) + '*' if m > 1 else '') + primitive[i]['name']
                                 for i, m in enumerate(scheme['quotient_multiplicities']) if m)
            writer.writerow([number, support, scheme['line_in_mark'], quotient or '0'])


def direct_sum(objects):
    exps = [e for x in objects for e in x['exps']]
    orders = [e for x in objects for e in x['orders']]
    gens = []
    offset = 0
    for obj in objects:
        for g in obj['generators']:
            gens.append([0] * offset + list(g)
                        + [0] * (len(exps) - offset - len(g)))
        offset += len(obj['exps'])
    return dict(name='+'.join(x['name'] for x in objects), exps=exps,
                generators=gens, orders=orders)


def atom_is_marked(obj, coordinate):
    """The primitive mark socles are coordinate flags in the displayed bases."""
    if obj['kind'] == 'zero':
        return False
    if obj['kind'] == 'cyclic':
        return coordinate == 0
    assert obj['kind'] == 'noncyclic'
    return coordinate < 2


def hom_lift_system(source, target, kill_coordinates=()):
    """Congruence system counting Hom(source,target / <socle line>).

    Ambient-image lifts Y have orders target.exps.  Mark-image lifts U have
    orders target.orders.  When a line is present beta and gamma record its
    coefficient in source torsion relations and marked-image relations.

    Return monomial rows, common modulus exponent, variable count, uniform
    variable redundancy, and the number of source ambient/marked generators.
    The final quotient lift multiplicity is handled by hom_log below.
    """
    ss, tt = source['exps'], target['exps']
    sg, tg = source['generators'], target['generators']
    so, to = source['orders'], target['orders']
    ns, nt, ks, kt = len(ss), len(tt), len(so), len(to)
    length = max(ss + tt)
    killing = bool(kill_coordinates)
    base = nt * ns + kt * ks
    nvars = base + (ns + ks if killing else 0)
    selected = set(kill_coordinates)
    assert len(selected) == len(kill_coordinates)
    rows = []
    for j, tj in enumerate(tt):
        scale = length - tj
        for i, si in enumerate(ss):
            row = [0] * nvars
            row[j * ns + i] = Q ** (scale + si)
            if killing and j in selected:
                row[base + i] = -(Q ** (length - 1))
            rows.append(row)
        for k, g in enumerate(sg):
            row = [0] * nvars
            for i, entry in enumerate(g):
                row[j * ns + i] = Q ** scale * entry
            for ell, h in enumerate(tg):
                row[nt * ns + ell * ks + k] = -(Q ** scale * h[j])
            if killing and j in selected:
                row[base + ns + k] = -(Q ** (length - 1))
            rows.append(row)
    redundancy = ns * sum(length - t for t in tt)
    redundancy += ks * sum(length - t for t in to)
    if killing:
        redundancy += (ns + ks) * (length - 1)
    return rows, length, nvars, redundancy, ns, ks


def hom_log(source, target, kill_coordinates=(), line_in_mark=False,
            prime=None, universal_solver=None):
    rows, length, nvars, redundancy, ns, ks = hom_lift_system(
        source, target, kill_coordinates)
    if prime is not None:
        numeric = [[as_monomial(x).evaluate(prime) for x in row] for row in rows]
        kernel_log = literal_kernel_log(numeric, nvars, prime, length)
        certificate = None
    else:
        assert universal_solver is not None
        series = [[as_monomial(x).series(length) for x in row] for row in rows]
        kernel_log, certificate = universal_solver(series, nvars, length)
    result = kernel_log - redundancy
    if kill_coordinates:
        result -= ns + int(line_in_mark) * ks
    assert result >= 0
    return result, certificate


def literal_kernel_log(rows, nvars, prime, length):
    """Independent integer congruence elimination for optional diagnostics."""
    modulus = prime ** length
    a = [[value % modulus for value in row] for row in rows]
    def valuation(value):
        if not value:
            return length
        exponent = 0
        while value % prime == 0:
            value //= prime
            exponent += 1
        return exponent
    valuations = []
    step = 0
    while step < min(len(a), nvars):
        pivot = min(((valuation(a[i][j]), i, j)
                     for i in range(step, len(a)) for j in range(step, nvars)),
                    default=(length, 0, 0))
        exponent, i, j = pivot
        if exponent == length:
            break
        a[step], a[i] = a[i], a[step]
        for row in a:
            row[step], row[j] = row[j], row[step]
        divisor = prime ** exponent
        inverse = pow(a[step][step] // divisor, -1, modulus)
        a[step] = [value * inverse % modulus for value in a[step]]
        assert a[step][step] == divisor
        for i in range(step + 1, len(a)):
            assert a[i][step] % divisor == 0
            multiplier = a[i][step] // divisor
            if multiplier:
                a[i] = [(x - multiplier * y) % modulus
                        for x, y in zip(a[i], a[step])]
        for j in range(step + 1, nvars):
            assert a[step][j] % divisor == 0
            a[step][j] = 0
        valuations.append(exponent)
        step += 1
    assert all(not a[i][j] for i in range(len(a)) for j in range(nvars)
               if i != j or i >= step)
    return length * nvars - sum(length - d for d in valuations)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--prime', type=int,
                        help='literal numeric diagnostic (omit for universal proof)')
    default_data = HERE / 'low_cube_universal15.json'
    if not default_data.exists():
        default_data = HERE.parent / 'research/automorphic/sims/low_cube_universal15.json'
    parser.add_argument('--socle-data', type=Path, default=default_data)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--graphs', nargs='*', default=['2,2', '3,3'],
                        help='capacity pairs r,s for formula-generated cover graphs')
    args = parser.parse_args()
    begin = perf_counter()
    prim = pairs(Q)
    universal_solver = None
    if args.prime is None:
        from universal_padic15 import kernel_certificate
        def universal_solver(rows, nvars, length):
            answer = kernel_certificate(rows, nvars, length, [])
            return answer['kernel_log'], answer['valuations']
    certificates = []
    h = []
    for source in prim:
        row = []
        for target in prim:
            value, certificate = hom_log(source, target, prime=args.prime,
                                        universal_solver=universal_solver)
            row.append(value)
            certificates.append(certificate)
        h.append(row)
    inverse, determinant = inverse_and_determinant(h)
    assert determinant.denominator == 1
    determinant = int(determinant)
    print(json.dumps({'hom_matrix_rank': len(h), 'hom_matrix_determinant': determinant,
                      'elapsed_seconds': round(perf_counter()-begin, 3)}), flush=True)
    assert determinant == 1
    data = json.loads(args.socle_data.read_text())
    assert data['nodes'] == [[i, j] for i, obj in enumerate(prim)
                             for j in range(len(obj['exps']))]
    if args.prime is None:
        assert data['result'] == 'ALL_PRIME_UNIT_PIVOTS_AND_INTEGER_IMAGE_LATTICES_PASS'
        assert data['hom_logs'] == h, 'two independent Hom encodings must agree'
    antichains = antichains_from_relation(len(data['nodes']), data['relation'])
    assert len(antichains) == 82 and max(map(len, antichains)) == 2
    schemes = []
    for antichain in antichains:
        if not antichain:
            continue
        atoms = [data['nodes'][i] for i in antichain]
        types = [i for i, j in atoms]
        assert len(set(types)) == len(types)
        target = direct_sum([prim[i] for i in types])
        kills = []
        offset = 0
        for i, j in atoms:
            kills.append(offset + j)
            offset += len(prim[i]['exps'])
        in_mark = all(atom_is_marked(prim[i], j) for i, j in atoms)
        logs = []
        local_certificates = []
        for source in prim:
            value, certificate = hom_log(source, target, kills, in_mark,
                                        prime=args.prime, universal_solver=universal_solver)
            logs.append(value)
            local_certificates.append(certificate)
        mults = [sum(x * y for x, y in zip(row, logs)) for row in inverse]
        assert all(m.denominator == 1 and m >= 0 for m in mults), (atoms, mults)
        mults = [int(m) for m in mults]
        assert sum(sum(x['exps']) * m for x, m in zip(prim, mults)) == sum(target['exps']) - 1
        assert sum(sum(x['orders']) * m for x, m in zip(prim, mults)) == sum(target['orders']) - int(in_mark)
        schemes.append(dict(antichain=antichain, atoms=atoms, line_in_mark=in_mark,
                            hom_logs=logs, quotient_multiplicities=mults,
                            quotient={prim[i]['name']: m for i, m in enumerate(mults) if m},
                            pivot_valuations=local_certificates))
    output = dict(mode='universal' if args.prime is None else 'literal', prime=args.prime,
        primitive_names=[x['name'] for x in prim], hom_matrix=h,
        hom_matrix_determinant=determinant, hom_matrix_pivot_valuations=certificates,
        quotient_scheme_count=len(schemes), quotient_schemes=schemes,
        cover_graphs=[cover_graph(prim, schemes, *map(int, item.split(',')))
                      for item in args.graphs],
        seconds=round(perf_counter()-begin, 3))
    path = args.output or HERE / ('low_cube_quotients15_' +
        ('universal' if args.prime is None else 'p' + str(args.prime)) + '.json')
    path.write_text(json.dumps(output, indent=2) + '\n')
    write_human_table(path.with_suffix('.csv'), prim, schemes)
    print(json.dumps({key: value for key, value in output.items() if key not in
        ('primitive_names', 'hom_matrix', 'hom_matrix_pivot_valuations', 'quotient_schemes')},
        indent=2))


if __name__ == '__main__':
    main()
