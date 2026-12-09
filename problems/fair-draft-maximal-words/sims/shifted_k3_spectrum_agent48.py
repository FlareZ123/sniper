#!/usr/bin/env python3
"""Exact shifted-Borda K3 reverse-state search with pair/cycle pruning.

Independent compact implementation. This script explores shifted scores rather
than re-verifying the previously solved ordinary positive-Borda theorem.
"""
from collections import defaultdict
from time import perf_counter
import argparse
import json

ARCS=((0,1),(0,2),(1,0),(1,2),(2,0),(2,1))
PAIRS=((0,2),(1,4),(3,5))
CYCLES=((0,3,4),(1,5,2))


def run(beta,max_m):
    assert beta>=-1 and int(beta)==beta
    zero=(0,)*6
    states={(0,zero):{zero:""}}
    rows=[]
    start=perf_counter()
    for k in range(1,max_m+1):
        groups=defaultdict(dict)
        score=k+beta
        for (mask,us),front in states.items():
            seen=mask.bit_count()
            for letter in range(min(3,seen+1)):
                newmask=mask|(1<<letter)
                newu=list(us)
                increments=[0]*6
                for a,(i,j) in enumerate(ARCS):
                    if letter==i:
                        increments[a]=-score
                        newu[a]=max(newu[a]-1,0)
                    elif letter==j:
                        if mask&(1<<j):
                            increments[a]=score
                            newu[a]+=1
                    else:
                        increments[a]=us[a]
                dest=groups[(newmask,tuple(newu))]
                for ds,w in front.items():
                    d=tuple(ds[a]+increments[a] for a in range(6))
                    if any((newmask&(1<<ARCS[a][0])) and (newmask&(1<<ARCS[a][1]))
                           and d[a]+d[b]>0 for a,b in PAIRS):
                        continue
                    if newmask==7 and any(sum(d[a] for a in cy)>0 for cy in CYCLES):
                        continue
                    if d not in dest:
                        dest[d]=w+str(letter+1)
        states={}
        feasible=None
        vectors=0
        largest=0
        for key,dictionary in groups.items():
            front=[]
            for d in sorted(dictionary):
                if any(all(v[a]<=d[a] for a in range(6)) for v in front):
                    continue
                front.append(d)
            if not front:
                continue
            states[key]={d:dictionary[d] for d in front}
            vectors+=len(front)
            largest=max(largest,len(front))
            mask=key[0]
            for d in front:
                if all(not(mask&(1<<j)) or d[a]<=0 for a,(i,j) in enumerate(ARCS)):
                    feasible=states[key][d][::-1]
                    break
        row={"beta":beta,"m":k,"groups":len(states),"states":vectors,
             "max_group":largest,"possible":feasible is not None,"witness":feasible}
        rows.append(row)
        print(json.dumps(row),flush=True)
        if not states:
            # Every future word has a suffix of this depth; pair and cycle
            # infeasibility cannot be repaired. The entire tail is excluded.
            break
    print(json.dumps({"beta":beta,"finished_depth":len(rows),
                      "seconds":perf_counter()-start,
                      "spectrum":[0]+[r["m"] for r in rows if r["possible"]]}),flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--beta",type=int,required=True)
    parser.add_argument("--max-m",type=int,required=True)
    args=parser.parse_args()
    run(args.beta,args.max_m)
