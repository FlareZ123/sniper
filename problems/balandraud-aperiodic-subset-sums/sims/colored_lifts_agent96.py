#!/usr/bin/env python3
"""Exact lift feasibility for colored balanced subset sums in abelian 2-groups.

No numerical approximations. A color class is normalized to contain 0.
Its remaining projected points are distinct, and one K=P[2] lift bit per
coordinate is unknown. All same-color-cardinality subset-sum collisions
must lift from Q=P/K to equality in P.
"""
from __future__ import annotations

import argparse
import itertools
import json
import time


class Group:
    def __init__(self, q):
        self.q = tuple(q)
        self.p = tuple(2*x for x in q)
        self.coords = tuple(itertools.product(*(range(x) for x in q)))
        self.index = {x:i for i,x in enumerate(self.coords)}
        self.zero = (0,)*len(q)
        self.nu = sum(x-1 for x in q)

    def plus(self, x, y):
        return tuple((a+b)%p for a,b,p in zip(x,y,self.p))

    def projected(self, x):
        return tuple(a%q for a,q in zip(x,self.q))

    def carry(self, x, y):
        ret = 0
        for i,(a,b,q,p) in enumerate(zip(x,y,self.q,self.p)):
            d=(a-b)%p
            assert d in (0,q)
            ret |= int(d==q)<<i
        return ret

    def feasibility(self, classes, return_stats=False):
        # A basis stores equation (bitmask, K-valued RHS). The same LHS
        # serves all coordinate bits, which are otherwise independent.
        basis = {}
        equations = 0
        def add_eq(mask, rhs):
            nonlocal equations
            equations += 1
            while mask:
                lead=mask.bit_length()-1
                if lead not in basis:
                    basis[lead]=(mask,rhs)
                    return True
                m,r=basis[lead]
                mask ^= m
                rhs ^= r
            return rhs == 0

        # key = vector of selected cardinalities, projected sum
        states={((),self.zero):(self.zero,0)}
        variable=0
        class_vars=[]
        for cls in classes:
            assert cls[0]==0
            n=len(cls)
            vs=[None]+list(range(variable,variable+n-1))
            class_vars.append(vs)
            variable += n-1
            options=[]
            for sub in range(1<<n):
                ps=self.zero
                mask=0
                for j,a in enumerate(cls):
                    if sub>>j&1:
                        ps=self.plus(ps,self.coords[a])
                        if j:
                            mask ^= 1<<vs[j]
                options.append((sub.bit_count(),ps,mask))
            new={}
            for (ks,qs),(ps,mask) in states.items():
                for k,cs,cm in options:
                    ns=self.plus(ps,cs)
                    nm=mask^cm
                    key=(ks+(k,),self.projected(ns))
                    old=new.get(key)
                    if old is None:
                        new[key]=(ns,nm)
                    elif not add_eq(nm^old[1],self.carry(ns,old[0])):
                        return {"feasible":False,"equations":equations,"rank":len(basis)}
            states=new
        solution=[0]*variable
        for lead in sorted(basis):
            mask,rhs=basis[lead]
            low=mask^(1<<lead)
            while low:
                b=low&-low
                rhs ^= solution[b.bit_length()-1]
                low ^= b
            solution[lead]=rhs
        lifts=[]
        for cls,vs in zip(classes,class_vars):
            lifted=[]
            for j,a in enumerate(cls):
                bits=0 if j==0 else solution[vs[j]]
                lifted.append(tuple(x+q*((bits>>i)&1) for i,(x,q) in enumerate(zip(self.coords[a],self.q))))
            lifts.append(lifted)
        return {"feasible":True,"equations":equations,"rank":len(basis),"classes":classes,"lifts":lifts}


def partitions(n,lo=1):
    if not n:
        yield ()
    for k in range(lo,n+1):
        for tail in partitions(n-k,k):
            yield (k,)+tail


def configurations(candidates, parts, previous=None):
    if not parts:
        yield ()
        return
    k=parts[0]
    for i,cl in enumerate(candidates[k]):
        if previous is not None and previous[0]==k and i<previous[1]:
            continue
        for tail in configurations(candidates,parts[1:],(k,i)):
            yield (cl,)+tail


def run(q,excess=None,max_cases=None):
    g=Group(q)
    d=g.nu+1 if excess is None else excess
    candidates={k:[(0,)+tail for tail in itertools.combinations(range(1,len(g.coords)),k)] for k in range(1,min(d,len(g.coords)-1)+1)}
    counts={}
    tested=0
    t=time.monotonic()
    for parts in partitions(d):
        if parts[-1]>=len(g.coords):
            continue
        count=0
        for cls in configurations(candidates,parts):
            out=g.feasibility(cls)
            count+=1
            tested+=1
            if out["feasible"]:
                return {"q":q,"nu":g.nu,"excess":d,"tested":tested,"witness":out,"counts":counts,"seconds":time.monotonic()-t}
            if max_cases and tested>=max_cases:
                return {"q":q,"nu":g.nu,"excess":d,"tested":tested,"interrupted":True,"current_partition":parts,"current_count":count,"counts":counts,"seconds":time.monotonic()-t}
        counts[str(parts)]=count
        print(json.dumps({"partition":parts,"count":count,"total":tested,"seconds":time.monotonic()-t}),flush=True)
    return {"q":q,"nu":g.nu,"excess":d,"tested":tested,"witness":None,"complete":True,"counts":counts,"seconds":time.monotonic()-t}


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("q",type=int,nargs="+")
    parser.add_argument("--excess",type=int)
    parser.add_argument("--max-cases",type=int)
    args=parser.parse_args()
    print(json.dumps(run(args.q,args.excess,args.max_cases),sort_keys=True),flush=True)
