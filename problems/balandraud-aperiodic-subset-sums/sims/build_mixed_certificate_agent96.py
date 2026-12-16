#!/usr/bin/env python3
"""Build short exact contradictions for all mixed C4 x C2 color systems.

Every output row is a pair of literal subset masks on the actual class labels.
It uses at most eight distinct labels. No Gaussian-elimination state is trusted
by the separate certificate checker.
"""
from __future__ import annotations

import collections
import hashlib
import itertools
import json
from pathlib import Path
import time

from colored_lifts_agent96 import Group, partitions, configurations


def contradiction(group, classes, budget=8):
    n=sum(map(len,classes))
    offsets=[]
    points=[]
    colors=[]
    leaf_bits=[]
    bit=0
    for i,cl in enumerate(classes):
        offsets.append(len(points))
        for j,a in enumerate(cl):
            points.append(group.coords[a])
            colors.append(i)
            leaf_bits.append(0 if not j else 1<<bit)
            if j:bit+=1
    assert bit==5
    subset_sums=[group.zero]*(1<<n)
    leaf_masks=[0]*(1<<n)
    counts=[(0,)*len(classes)]*(1<<n)
    states=collections.defaultdict(list)
    basis={}
    rows=[]
    def insert(lhs,rhs,left,right):
        index=len(rows)
        rows.append((left,right))
        combination=1<<index
        while lhs:
            lead=lhs.bit_length()-1
            old=basis.get(lead)
            if old is None:
                basis[lead]=(lhs,rhs,combination)
                return None
            m,r,c=old
            lhs^=m;rhs^=r;combination^=c
        if rhs:
            return [rows[j] for j in range(len(rows)) if combination>>j&1]
        return None
    for mask in range(1<<n):
        if mask:
            low=mask&-mask
            j=low.bit_length()-1
            prev=mask^low
            subset_sums[mask]=group.plus(subset_sums[prev],points[j])
            leaf_masks[mask]=leaf_masks[prev]^leaf_bits[j]
            cs=list(counts[prev]);cs[colors[j]]+=1;counts[mask]=tuple(cs)
        key=(counts[mask],group.projected(subset_sums[mask]))
        for old in states[key]:
            if (mask^old).bit_count()>budget:
                continue
            cert=insert(leaf_masks[mask]^leaf_masks[old],group.carry(subset_sums[mask],subset_sums[old]),mask,old)
            if cert is not None:
                assert len(cert)<=6
                return cert
        states[key].append(mask)
    return None


def build():
    g=Group((4,2))
    candidates={k:[(0,)+tail for tail in itertools.combinations(range(1,8),k)] for k in range(1,6)}
    certificates=[]
    counts={}
    histogram=collections.Counter()
    t=time.monotonic()
    for parts in partitions(5):
        count=0
        for classes in configurations(candidates,parts):
            cert=contradiction(g,classes)
            if cert is None:
                raise AssertionError(("unruled configuration",classes))
            certificates.append(cert)
            histogram[len(cert)]+=1
            count+=1
        counts[",".join(map(str,parts))]=count
        print(json.dumps({"partition":parts,"count":count,"seconds":time.monotonic()-t}),flush=True)
    return {"format":"mixed-core-8-v1","quotient_moduli":[4,2],"parent_moduli":[8,4],"excess":5,"max_signed_labels":8,"configuration_count":len(certificates),"partition_counts":counts,"certificate_rows_histogram":dict(histogram),"certificates":certificates}


if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    result=build()
    data=(json.dumps(result,separators=(",",":"),sort_keys=True)+"\n").encode()
    args.output.write_bytes(data)
    print(json.dumps({"output":str(args.output),"bytes":len(data),"sha256":hashlib.sha256(data).hexdigest(),"configurations":len(result["certificates"]),"histogram":result["certificate_rows_histogram"]}),flush=True)
