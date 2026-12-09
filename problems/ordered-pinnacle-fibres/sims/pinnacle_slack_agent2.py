#!/usr/bin/env python3
"""Exact endpoint/slack code recognizer and extremal element classifier."""
from itertools import permutations
from collections import defaultdict
import sys

def pinnacle(w):return tuple(w[i] for i in range(1,len(w)-1) if w[i-1]<w[i]>w[i+1])
def code(w):
    q=[0]*len(w);mask=0
    for x in w:q[x-1]=(mask&((1<<(x-1))-1)).bit_count();mask|=1<<(x-1)
    return tuple(q)
def decode(v):
    w=[]
    for i,x in enumerate(v,1):w.insert(x,i)
    return tuple(w)

def info(n,s):
    k=len(s);d=tuple(min(a,b) for a,b in zip((n+1,)+s,s+(n+1,)))
    S=set(s);T=[]
    # Linear preparation by frequency counts.
    freq=[0]*(n+2)
    for x in d:freq[x]+=1
    D=0;R=freq[n+1]
    T=[0]*(n+1)
    for i in range(n,-1,-1):
        T[i]=n-2*k-1-D+R
        if i not in S:D+=1
        R+=freq[i]
    return d,T

def baseline(h):return 2*h+1 if h else 0
def classify(n,s):
    if n==0:return ((),(),(),()) if not s else None
    if not s:
        return (tuple(0 for _ in range(n)),tuple(range(n)),tuple(0 for _ in range(n)),tuple(range(n)))
    if len(set(s))!=len(s) or any(x<1 or x>n for x in s):return None
    m=max(s)
    if m<n:
        r=classify(m,s)
        if r is None:return None
        return tuple(v+((0,)*(n-m) if j%2==0 else tuple(range(m,n))) for j,v in enumerate(r))
    k=len(s);d,T=info(n,s)
    if min(T)<0:return None
    regions0=[(0,k,n)];peakpos={x:i for i,x in enumerate(s)}
    def run(right):
        regions=regions0.copy();g=[0]*n;ext=[0]*n;lastzero=None
        for i in range(n,0,-1):
            if T[i]==0:lastzero=i
            assert sum(L-baseline(b-a) for a,b,L in regions)==T[i]
            if i in peakpos:
                h=peakpos[i];j=next(j for j,(a,b,L) in enumerate(regions) if a<=h<b)
                a,b,L=regions[j];lo=2*(h-a)+1;hi=L-1-(2*(b-h-1)+1)
                assert lo<=hi
                ell=hi if right else lo
                c=sum(L for a,b,L in regions[:j])+ell
                g[i-1]=ext[i-1]=c
                regions[j:j+1]=[(a,h,ell),(h+1,b,L-1-ell)]
            else:
                js=[j for j,(a,b,L) in enumerate(regions) if L>baseline(b-a)];assert js
                j=js[-1] if right else js[0]
                a,b,L=regions[j];c=sum(L for a,b,L in regions[:j])+(L-1 if right else 0)
                g[i-1]=c
                if lastzero is None:ext[i-1]=i-1 if right else 0
                else:
                    possible=[j for j,(a,b,L) in enumerate(regions) if a==b and i<d[a]<=lastzero]
                    assert possible
                    z=possible[-1] if right else possible[0]
                    ext[i-1]=i-1-sum(baseline(b-a) for a,b,L in regions[z+1:]) if right else sum(baseline(b-a) for a,b,L in regions[:z])
                regions[j]=(a,b,L-1)
        return tuple(g),tuple(ext)
    lo,mi=run(False);hi,ma=run(True)
    assert pinnacle(decode(lo))==s and pinnacle(decode(hi))==s
    return lo,hi,mi,ma

def recognize(n,s,c):
    if len(c)!=n or len(set(s))!=len(s) or any(x<1 or x>n for x in s):return False
    if n==0:return not s
    regions=[(0,len(s),n)];p={x:i for i,x in enumerate(s)}
    if n<baseline(len(s)):return False
    for i in range(n,0,-1):
        x=c[i-1]
        if not 0<=x<i:return False
        start=0
        for j,(a,b,L) in enumerate(regions):
            if start<=x<start+L:break
            start+=L
        else:return False
        loc=x-start
        if i in p:
            h=p[i]
            if not (a<=h<b and loc>=2*(h-a)+1 and L-1-loc>=2*(b-h-1)+1):return False
            regions[j:j+1]=[(a,h,loc),(h+1,b,L-1-loc)]
        else:
            if L<=baseline(b-a) or loc not in (0,L-1):return False
            regions[j]=(a,b,L-1)
    return all(a==b and L==0 for a,b,L in regions)

def main(N=9):
    nf=0;np=0;nb=0;ne=0
    for n in range(N+1):
        F=defaultdict(list)
        for w in permutations(range(1,n+1)):
            s=pinnacle(w);v=code(w);F[s].append(v);np+=1
            assert recognize(n,s,v)
        for k in range(max(0,(n-1)//2)+1):
            for s in permutations(range(1,n+1),k):
                r=classify(n,s);P=F.get(s,());nf+=1
                assert bool(P)==(r is not None),(n,s,r,len(P))
                if not P:continue
                lo,hi,mi,ma=r;T=set(P)
                assert mi==tuple(map(min,zip(*P))) and ma==tuple(map(max,zip(*P))),(n,s,r)
                assert (lo==mi)==(mi in T) and (hi==ma)==(ma in T),(n,s,r)
                assert recognize(n,s,mi)==(mi in T) and recognize(n,s,ma)==(ma in T)
                nb+=int(mi in T and ma in T);ne+=1
        print(n,len(F),'fibres',flush=True)
    print('PASS permutations',np,'admissibility checks',nf,'extrema pairs',ne,'bounded',nb)

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 9)
