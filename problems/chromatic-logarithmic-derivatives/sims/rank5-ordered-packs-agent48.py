#!/usr/bin/env python3
"""Replay ordered cycle packs and the exact rank-five chain envelope."""
import collections
import itertools
import json
import subprocess

IDS = [24,36,37,53,54,63]
EXPECTED = [(25,6,17,2,1,3),(24,7,19,3,2,3),(26,5,13,2,1,3),
            (26,5,15,0,0,None),(28,3,12,0,0,None),(29,2,4,0,0,None)]

def ordered_masks(circuits):
    masks = collections.defaultdict(set)
    def visit(selected, union, units):
        if selected:
            masks[len(selected)].add(units)
        for word in circuits:
            shared = word & union
            if word & ~union and shared.bit_count() <= 1:
                visit(selected+(word,), union|word, units|shared)
    visit((),0,0)
    return masks

def main():
    cores = json.load(open("cores.json"))
    for i, expected in zip(IDS, EXPECTED):
        words = [w for w in cores[i]["code"] if w]
        circuits = [w for w in words if not any(v != w and v&w == v for v in words)]
        pairs = sum(not a&b for a,b in itertools.combinations(circuits,2))
        masks = ordered_masks(circuits)
        result = (len(circuits),pairs,len(masks[3]),
                  sum(m.bit_count()==1 for m in masks[3]),
                  len(masks[4]),min((m.bit_count() for m in masks[4]),default=None))
        assert result == expected, (i,result,expected)
        assert not masks[5]
        print(i, result, flush=True)
    for caps, expected_nodes in [((3,3,3),169217),((9,)*4,78257),((10,)*5,74159)]:
        nodes = 0
        for d in range(2,51):
            parts = subprocess.check_output(["./packed_ratio",str(d),"3",*map(str,caps)],text=True).split()
            k = parts.index(":")
            assert parts[k+3:k+5] == ["/","16384"]
            assert int(parts[k+1]) == int(parts[k+2]), (caps,d,parts)
            nodes += int(parts[-1])
        assert nodes == expected_nodes, (caps,nodes)
        print(caps, "49/49 complete", nodes, flush=True)

if __name__ == "__main__":
    main()
