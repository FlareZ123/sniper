#!/usr/bin/env python3
"""Finite Q=C4^2 critical-case enumeration with justified elementary reductions.

Each class is independently translated. One distinguished largest class is
normalized by the full GL2(Z/4) action; other classes are unordered within each
size, but are not compared to that distinguished class. Internal star colors
must be independent globally, a consequence of R6. No unknown lift is fixed.
"""
from __future__ import annotations

import argparse
import collections
import itertools
import json
from pathlib import Path
import sys
import time

from colored_lifts_agent96 import Group,partitions

coords=tuple(itertools.product(range(4),repeat=2))
idx={v:i for i,v in enumerate(coords)}


def translate_canonical(cl):
    return min(tuple(sorted(idx[((x-a)%4,(y-b)%4)] for x,y in (coords[i] for i in cl))) for a,b in (coords[i] for i in cl))


AUT=tuple(tuple(idx[((a*x+b*y)%4,(c*x+d*y)%4)] for x,y in coords) for a,b,c,d in itertools.product(range(4),repeat=4) if (a*d-b*c)%2)
assert len(AUT)==96 and len(set(AUT))==96


def affine_canonical(cl):
    return min(translate_canonical(tuple(t[i] for i in cl)) for t in AUT)


def internal_colors(cl):
    roots={}
    result=[]
    for i in cl:
        x,y=coords[i]
        key=(x%2,y%2)
        if key not in roots:
            roots[key]=(x,y)
            continue
        a,b=roots[key]
        result.append((((x-a)%4)//2)*2+(((y-b)%4)//2))
    return tuple(result)


def add_independent(basis,colors):
    out=list(basis)
    for u in colors:
        z=u
        for b in out:z=min(z,z^b)
        if not z:return None
        out.append(z)
        out.sort(reverse=True)
    return tuple(out)


def catalog():
    allclasses={}
    firstclasses={}
    info={}
    for e in range(1,6):
        classes=set()
        for tail in itertools.combinations(range(1,16),e):
            cl=(0,)+tail
            colors=internal_colors(cl)
            if add_independent((),colors) is None:continue
            classes.add(translate_canonical(cl))
        classes=sorted(classes)
        first=sorted({affine_canonical(cl) for cl in classes})
        allclasses[e]=classes
        firstclasses[e]=first
        for cl in classes:info[cl]=internal_colors(cl)
        for cl in first:info[cl]=internal_colors(cl)
    return allclasses,firstclasses,info


def tails(parts,allclasses,info,basis,previous=None):
    if not parts:
        yield ()
        return
    e=parts[0]
    for i,cl in enumerate(allclasses[e]):
        if previous is not None and previous[0]==e and i<previous[1]:continue
        nb=add_independent(basis,info[cl])
        if nb is None:continue
        for tail in tails(parts[1:],allclasses,info,nb,(e,i)):
            yield (cl,)+tail


def run(test=False,limit=None):
    started=time.monotonic()
    allclasses,firstclasses,info=catalog()
    print(json.dumps({"translation_class_counts":{e:len(c) for e,c in allclasses.items()},"affine_orbit_counts":{e:len(c) for e,c in firstclasses.items()},"seconds":time.monotonic()-started}),flush=True)
    g=Group((4,4))
    counts={}
    tested=0
    for ascending in partitions(7):
        parts=tuple(reversed(ascending))
        if parts[0]>5:
            counts[",".join(map(str,parts))]=0
            continue
        # All pair classes are already excluded by the primary sequence theorem;
        # they may nevertheless be included in this bounded independent check.
        count=0
        for first in firstclasses[parts[0]]:
            basis=add_independent((),info[first])
            assert basis is not None
            for tail in tails(parts[1:],allclasses,info,basis):
                classes=(first,)+tail
                count+=1
                tested+=1
                if test:
                    result=g.feasibility(classes)
                    if result["feasible"]:
                        return {"q":[4,4],"excess":7,"tested":tested,"witness":result,"completed_counts":counts,"current_partition":parts,"current_count":count,"seconds":time.monotonic()-started}
                if limit is not None and tested>=limit:
                    return {"q":[4,4],"excess":7,"tested":tested,"interrupted":True,"completed_counts":counts,"current_partition":parts,"current_count":count,"seconds":time.monotonic()-started}
        counts[",".join(map(str,parts))]=count
        print(json.dumps({"partition":parts,"count":count,"total":tested,"seconds":time.monotonic()-started}),flush=True)
    return {"q":[4,4],"excess":7,"mode":"exact feasibility" if test else "count only","complete":True,"tested":tested,"witness":None,"partition_counts":counts,"seconds":time.monotonic()-started}


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--test",action="store_true")
    p.add_argument("--limit",type=int)
    p.add_argument("--output",type=Path)
    a=p.parse_args()
    result=run(a.test,a.limit)
    if a.output:a.output.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    print(json.dumps(result),flush=True)
