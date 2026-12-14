#!/usr/bin/env python3
"""Necessary mixed patterns for the M309,C>=2,three-restoration stratum.

Consumes the existing canonical support census. Does not regenerate it.
Each stdout line uses the usual support-index, eight masks, 88 histogram
entries format. Optional metadata identifies the distinguished big root.
"""
import argparse
import hashlib
import itertools
import json
from collections import Counter


def choose2(n):
    return n*(n-1)//2


def patterns(s):
    e=[mask.bit_count()-1 for mask in s]
    if sorted(e)!=[1,1,1,1,2,2,2,4] or e[0] not in (1,2):
        return []
    w=e.index(4)
    incoming=[tuple(b for b in range(8) if b!=z and s[b]>>z&1) for z in range(8)]
    lengths=list(map(len,incoming))
    if lengths[0]!=1:
        return []
    assert all(lengths[z]>0 for z in range(8) if z!=w)
    occurrences=[(b,z) for b in range(8) if b!=w and s[w]>>b&1
                 for z in range(1,8) if z!=b and s[b]>>z&1
                 and not s[w]>>z&1 and z not in incoming[w]]
    output={}
    for moves in itertools.combinations(occurrences,2):
        if moves[0][0]==moves[1][0]:
            continue
        moved=Counter(z for b,z in moves)
        if any(lengths[z]<2*k for z,k in moved.items()):
            continue
        ab=[list(range(8)) for _ in range(11)]
        for z in range(8):
            for b in incoming[z]:
                ab[z][b]=z
        for b,z in moves:
            assert ab[z][b]==z and ab[w][b]==b
            ab[z][b]=b
            ab[w][b]=z
        literal_u=[tuple(row.count(z) for z in range(8)) for row in ab]
        assert all(not literal_u[x][z] or ab[x][z]==z
                   for x in range(11) for z in range(8))
        u=tuple(sorted(literal_u))
        assert u.count((1,)*8)==3
        assert sum(choose2(11-d) for d in e)==309
        mixed_overlap=sum(min(u[x][z],u[y][z])
                          for x in range(11) for y in range(x+1,11) for z in range(8))
        assert mixed_overlap-309==2
        root=literal_u[w]
        assert u.count(root)==1
        key=(u,u.index(root))
        output[key]={"big_colour":w,"big_root_row":u.index(root),
                     "big_incoming_count":lengths[w],"min_big_root_aa_degree":7,
                     "moves":[list(item) for item in moves]}
    return [(u,root,output[(u,root)]) for u,root in sorted(output)]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("census")
    parser.add_argument("--metadata")
    args=parser.parse_args()
    digest=hashlib.sha256();metadata=[];support_count=0;zero_incoming=0
    with open(args.census) as handle:
        for index,line in enumerate(handle):
            s=tuple(map(int,line.split()))
            assert len(s)==8 and all(s[b]>>b&1 for b in range(8))
            assert all((s[b]&s[c]).bit_count()<=1 for b in range(8) for c in range(b+1,8))
            current=patterns(s)
            support_count+=bool(current)
            for u,root,record in current:
                record={"line":len(metadata),"support_index":index,**record}
                zero_incoming+=record["big_incoming_count"]==0
                metadata.append(record)
                data=(" ".join(map(str,(index,*s,*itertools.chain.from_iterable(u))))+"\n")
                digest.update(data.encode())
                print(data,end="")
    summary={"stratum":"M309,C>=2,three restored coordinates",
             "patterns":len(metadata),"supports":support_count,
             "patterns_with_inactive_big_colour":zero_incoming,
             "input_sha256":digest.hexdigest(),"metadata":metadata}
    if args.metadata:
        with open(args.metadata,"w") as handle:
            json.dump(summary,handle,indent=2,sort_keys=True)
            handle.write("\n")
    import sys
    print(json.dumps({key:value for key,value in summary.items() if key!="metadata"},sort_keys=True),file=sys.stderr)


if __name__=="__main__":
    main()
