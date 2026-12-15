#!/usr/bin/env python3
"""Directed fixed-point gate for A68 + arbitrary A19/A78 BOUND records.
All finite and permanent decisions use integers, including rate ordering.
An unresolved length is not a counterexample.
"""
import re,sys
from fractions import Fraction as F
from gate68_union import load
BITS=1024
SCALE=1<<BITS
Q=10**10
N=20

def rounded(x,upper):
    return (x.numerator+(x.denominator-1 if upper else 0))//x.denominator

def new_rays(path,sign):
    for line in open(path):
        if not line.startswith("BOUND "): continue
        d=dict(re.findall(r"(\w+)=([0-9]+)",line))
        assert int(d["t"])==(10 if sign==1 else 11)
        assert int(d["upper"])==(sign==-1)
        yield int(d["m"]),F(int(d["num"]),int(d["den"])),F(int(d["rate_num"]),int(d["rate_den"])),1

def intervals(xs):
    a=[]
    for x in xs:
        if a and a[-1][1]==x-1:a[-1][1]=x
        else:a.append([x,x])
    return a

def gate(direct,rays,limit=3000,verbose=True):
    entries={1:[],-1:[]}
    for sg in (1,-1):
        up=sg==-1
        for m,c,r,d in rays[sg]:
            # Bound normalized count by integer / SCALE, rate by integer / Q.
            assert c>0 and r>0 and d in (1,2)
            v=rounded(c*SCALE/N**m,up)
            k=rounded(r*Q/N**d,up)
            assert k>0
            # Effective two-step rate with common denominator Q^2.
            eff=k*k if d==1 else k*Q
            entries[sg].append([m,v,k,d,eff])
    starts={0:None,1:None}
    strict=[];gaps=[]
    for m in range(12,limit+1):
        active={1:[],-1:[]}
        for sg in (1,-1):
            up=sg==-1
            for row in entries[sg]:
                a,v,k,d,eff=row
                # Move a ray to its latest applicable length; preserves direction.
                while a+d<=m:
                    v=(v*k+(Q-1 if up else 0))//Q
                    a+=d
                row[0],row[1]=a,v
                if a==m:active[sg].append((eff,v))
        if m in direct[1]:active[1].append((-1,rounded(direct[1][m]*SCALE/N**m,False)))
        if m in direct[-1]:active[-1].append((-1,rounded(direct[-1][m]*SCALE/N**m,True)))
        lo=max((v for _,v in active[1]),default=0)
        hi=min((v for _,v in active[-1]),default=None)
        ok=(hi is not None and lo>hi) or starts[m%2] is not None
        (strict if ok else gaps).append(m)
        # Compare same-parity rays with lower rate >= upper rate. Sort to
        # maintain the smallest upper value among compatible effective rates.
        if starts[m%2] is None:
            U=sorted((r,v) for r,v in active[-1] if r>=0)
            L=sorted((r,v) for r,v in active[1] if r>=0)
            p=0;u=None
            for r,v in L:
                while p<len(U) and U[p][0]<=r:
                    u=U[p][1] if u is None else min(u,U[p][1]);p+=1
                if u is not None and v>u:
                    starts[m%2]=m
                    if not ok:gaps.pop();strict.append(m)
                    break
        if all(x is not None for x in starts.values()):break
    if verbose:
        print("strict intervals checked",intervals(strict))
        print("unresolved intervals checked",intervals(gaps))
        print("permanent parity starts",starts)
        if all(x is not None for x in starts.values()):
            print("ALL LENGTHS CERTIFIED" if not gaps else "PARTIAL; no full comparison claimed")
        else: print("No joint permanent tail found within limit")
    return strict,gaps,starts

if __name__=="__main__":
    d,r=load(sys.argv[1])
    gate(d,r,verbose=True)
    for sg,path in [(1,sys.argv[2]),(-1,sys.argv[3])] if len(sys.argv)>3 else []:
        if path!="-":r[sg].extend(new_rays(path,sg))
    if len(sys.argv)>3:gate(d,r,verbose=True)
