#!/usr/bin/env python3
"""Reduce a supplied complete central-injective C81 affine-orbit census.

Usage: python cyclic81_structure35.py [orbits81.txt]
The orbit census is an explicit input, not silently regenerated here.
Output includes literal C27 obstructions and centered ternary collisions.
"""
import collections
import itertools
import json
import pathlib
import sys

SOURCE = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path('orbits81.txt')
OUT = pathlib.Path(__file__).with_suffix('.json')
CENTRAL = tuple(e for e in itertools.product(range(3), repeat=5) if sum(e) == 5)
UNITS27 = tuple(u for u in range(27) if u % 3)
EXCEPTIONAL = {(0,1,3,8), (0,1,3,10), (0,1,3,11)}

def canonical27(targets):
    return min(tuple(sorted(u*(x-z) % 27 for x in targets))
               for z in targets for u in UNITS27)

def centered_collision(targets, center):
    differences = [(x-center) % 81 for x in targets if x != center]
    previous = {}
    for coefficients in itertools.product(range(3), repeat=4):
        value = sum(a*b for a,b in zip(coefficients, differences)) % 81
        if value in previous:
            return dict(center=center, differences=differences,
                        first=previous[value], second=coefficients, common=value)
        previous[value] = coefficients
    raise AssertionError(('unexpected centered factorization', targets, center))

def main():
    all_targets = []
    for line in SOURCE.read_text().splitlines():
        fields = tuple(map(int, line.split()))
        assert fields[0] == 81 and len(fields) == 6
        targets = fields[1:]
        assert targets[0] == 0 and tuple(sorted(set(targets))) == targets
        assert len({sum(a*b for a,b in zip(e,targets)) % 81 for e in CENTRAL}) == 51
        all_targets.append(targets)
    assert len(set(all_targets)) == len(all_targets) == 371
    no_pair = [s for s in all_targets if not any((a-b) % 81 in (27,54)
               for a,b in itertools.combinations(s,2))]
    assert len(no_pair) == 181
    removed, remaining = [], []
    for targets in no_pair:
        residue_classes = {r:[x for x in targets if x % 3 == r] for r in range(3)}
        thick = [(r,t) for r,t in residue_classes.items() if len(t) >= 4]
        if thick:
            assert len(thick) == 1 and len(thick[0][1]) == 4
            residue, four = thick[0]
            coordinates = [(x-residue)//3 for x in four]
            representative = canonical27(coordinates)
            assert representative in EXCEPTIONAL
            removed.append(dict(targets=targets,residue=residue,four_targets=four,
                cyclic27_coordinates=coordinates,cyclic27_orbit=representative))
        else:
            remaining.append(dict(targets=targets,
                centered_collisions=[centered_collision(targets,z) for z in targets]))
    report = dict(all_central_affine_orbits=len(all_targets),
        no_order_three_difference_orbits=len(no_pair),subgroup_excluded_count=len(removed),
        subgroup_exclusions=removed,remaining_count=len(remaining),remaining=remaining)
    OUT.write_text(json.dumps(report,indent=2)+'\n')
    print({k:v for k,v in report.items() if not isinstance(v,list)})
    print('C27 rejected-orbit counts:',dict(collections.Counter(
        tuple(x['cyclic27_orbit']) for x in removed)))

if __name__ == '__main__':
    main()
