#!/usr/bin/env python3
"""Export the complete, justified 36,970-case critical Q44 enumeration."""
import json
from pathlib import Path
from q44_reduced_census96 import catalog,partitions,tails,add_independent


def export(output):
    allclasses,firstclasses,info=catalog()
    rows=[]
    counts={}
    mixed_subgroup_survivors=0
    for ascending in partitions(7):
        parts=tuple(reversed(ascending))
        if parts[0]>5:
            counts[",".join(map(str,parts))]=0
            continue
        count=0
        for first in firstclasses[parts[0]]:
            basis=add_independent((),info[first])
            for tail in tails(parts[1:],allclasses,info,basis):
                classes=(first,)+tail
                rows.append(" ".join(map(str,[len(classes)]+[v for cl in classes for v in (len(cl),*cl)])))
                count+=1
                good=True
                for a,b in [(1,0),(0,1),(1,1)]:
                    cuts=sum(len({(a*(v//4)+b*(v%4))%2 for v in cl})-1 for cl in classes)
                    if cuts<3:good=False
                mixed_subgroup_survivors+=good
        counts[",".join(map(str,parts))]=count
    output.write_text("\n".join(rows)+"\n")
    return {"cases":len(rows),"partition_counts":counts,"optional_mixed_subgroup_survivors":mixed_subgroup_survivors,"optional_filter_applied":False}


if __name__=="__main__":
    import argparse
    p=argparse.ArgumentParser();p.add_argument("output",type=Path);a=p.parse_args()
    print(json.dumps(export(a.output),sort_keys=True))
