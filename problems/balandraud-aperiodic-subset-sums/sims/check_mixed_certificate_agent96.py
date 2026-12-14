#!/usr/bin/env python3
"""Independent standard-library replay of the C4 x C2 balanced-lift proof.

This program does not import the generator or its Gaussian elimination.
It independently enumerates every possible unordered rooted color system
of excess five, verifies every displayed relation directly, then verifies
that the XOR of each contradiction has zero variable coefficients and
nonzero carry. The exact theorem and its scope are in mixed_core_theorem.md.
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import itertools
import json
from pathlib import Path


def excess_partitions(total,smallest=1):
    if total==0:
        yield ()
        return
    for first in range(smallest,total+1):
        for rest in excess_partitions(total-first,first):
            yield (first,)+rest


def cases_for_partition(parts):
    # Different recursion from the writer: select each maximal equal-size
    # block by combinations_with_replacement, then take the product of blocks.
    blocks=[]
    for excess,values in itertools.groupby(parts):
        count=len(tuple(values))
        options=[(0,)+x for x in itertools.combinations(range(1,8),excess)]
        blocks.append(itertools.combinations_with_replacement(options,count))
    for choice in itertools.product(*blocks):
        yield tuple(c for block in choice for c in block)


def check_relation(classes,left,right):
    assert isinstance(left,int) and isinstance(right,int)
    n=sum(map(len,classes))
    assert 0<=left<(1<<n) and 0<=right<(1<<n) and left!=right
    actual=left^right
    assert actual.bit_count()<=8
    shift=0
    variable=0
    lhs=0
    sums=[0,0]
    for cl in classes:
        length=len(cl)
        bits=(1<<length)-1
        assert ((left>>shift)&bits).bit_count()==((right>>shift)&bits).bit_count()
        for j,point in enumerate(cl):
            sign=((left>>(shift+j))&1)-((right>>(shift+j))&1)
            sums[0]+=sign*(point//2)
            sums[1]+=sign*(point%2)
            if j:
                if sign:lhs^=1<<variable
                variable+=1
        shift+=length
    assert variable==5
    assert sums[0]%4==0 and sums[1]%2==0
    rhs=((sums[0]//4)&1) | (((sums[1]//2)&1)<<1)
    return lhs,rhs,actual.bit_count()


def replay(path):
    raw=path.read_bytes()
    data=json.loads(raw)
    assert data["format"]=="mixed-core-8-v1"
    assert data["quotient_moduli"]==[4,2] and data["parent_moduli"]==[8,4]
    assert data["excess"]==5 and data["max_signed_labels"]==8
    certificates=data["certificates"]
    index=0
    counts={}
    rows_histogram=collections.Counter()
    length_histogram=collections.Counter()
    for parts in excess_partitions(5):
        count=0
        for classes in cases_for_partition(parts):
            assert index<len(certificates)
            cert=certificates[index]
            assert isinstance(cert,list) and 1<=len(cert)<=6
            xor_lhs=xor_rhs=0
            checked=[]
            for left,right in cert:
                lhs,rhs,length=check_relation(classes,left,right)
                checked.append((lhs,rhs))
                xor_lhs^=lhs;xor_rhs^=rhs
                length_histogram[length]+=1
            assert xor_lhs==0 and xor_rhs!=0,(index,classes,cert)
            # Every returned contradiction is irredundant: no proper nonempty
            # subcollection already has zero LHS and nonzero RHS.
            for selected in range(1,(1<<len(checked))-1):
                a=b=0
                for j,(lhs,rhs) in enumerate(checked):
                    if selected>>j&1:a^=lhs;b^=rhs
                assert a!=0 or b==0
            rows_histogram[len(cert)]+=1
            count+=1;index+=1
        counts[",".join(map(str,parts))]=count
    assert index==len(certificates)==data["configuration_count"]==5824
    assert counts==data["partition_counts"]
    assert {str(k):v for k,v in rows_histogram.items()}==data["certificate_rows_histogram"]
    return {"status":"PASS","configuration_count":index,"partition_counts":counts,"certificate_rows_histogram":dict(sorted(rows_histogram.items())),"signed_relation_length_histogram":dict(sorted(length_histogram.items())),"relations_checked":sum(length_histogram.values()),"certificate_bytes":len(raw),"certificate_sha256":hashlib.sha256(raw).hexdigest(),"scope":"exact exhaustive balanced-lift contradiction for Q=C4xC2 under R8; analytic reduction required"}


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("certificate",type=Path)
    args=parser.parse_args()
    print(json.dumps(replay(args.certificate),sort_keys=True))
