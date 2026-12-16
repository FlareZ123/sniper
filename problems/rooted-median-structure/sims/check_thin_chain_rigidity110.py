#!/usr/bin/env python3
"""Exhaustive naturally ordered thin posets and equality-compatible chain pairs.

Every finite poset has a topological ordering. At each extension the new
maximal element's predecessor set is an ideal. Pruning any rank containing
more than two ideals is safe, since all those ideals survive extensions.
"""
from collections import Counter
from itertools import combinations
import argparse


def layers(ideals,n):
    out=[0]*(n+1)
    for i in ideals: out[i.bit_count()]+=1
    return out


def extend(ps,ideals):
    n=len(ps); bit=1<<n
    for pred in ideals:
        new=ideals+tuple(x|bit for x in ideals if x&pred==pred)
        if max(layers(new,n+1))<=2: yield ps+(pred,),new


def ladder(ps):
    n=len(ps)
    for s in range(n):
        if ps[s] or any(p&(1<<s) for p in ps): continue
        rem=[i for i in range(n) if i!=s]
        if all(ps[j]&(1<<i) for i,j in combinations(rem,2)): return True
    return False


def check(ps,ideals):
    n=len(ps); full=(1<<n)-1; I=set(ideals)
    if n<2 or layers(ideals,n)!=[1]+[2]*(n-1)+[1]: return None
    chains=[]; allpass=(1<<len(ideals))-1
    def grow(C,d):
        if d>=2:
            l,u=C[0],C[-1]
            mask=sum(1<<j for j,p in enumerate(ideals) if l|(p&u) in C)
            if mask!=allpass: chains.append((C,d,mask))
        if d==min(n,3): return
        x=C[-1]
        for b in range(n):
            if not x&(1<<b) and (y:=x|(1<<b)) in I: grow(C+(y,),d+1)
    for l in ideals: grow((l,),0)
    endpoints=(1<<ideals.index(0))|(1<<ideals.index(full))
    counts=Counter()
    for (C,d,m),(D,e,k) in combinations(chains,2):
        if m&k!=endpoints: continue
        double=int(C[0]==D[0]==0)+int(C[-1]==D[-1]==full)
        t=d+e-4
        if n==2:
            if t!=0: continue
        elif not 0<=t<=double: continue
        assert ladder(ps),(ps,C,D,d,e,t)
        assert n<=3 or t==0,(ps,C,D,d,e,t)
        if t==2: assert n==3 and d==e==3
        if t==1: assert n==3 and {d,e}=={2,3}
        counts[t]+=1
    return counts


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-rank',type=int,default=10); args=ap.parse_args()
    states=[((),(0,))]; total=Counter()
    for n in range(1,args.max_rank+1):
        states=[y for ps,I in states for y in extend(ps,I)]
        thin=0; c=Counter()
        for ps,I in states:
            a=check(ps,I)
            if a is not None: thin+=1; c.update(a)
        total.update(c)
        print(f'rank={n} retained_posets={len(states)} thin_posets={thin} compatible_pairs={dict(c)}',flush=True)
    print('PASS total pairs',dict(total),flush=True)

if __name__=='__main__': main()
