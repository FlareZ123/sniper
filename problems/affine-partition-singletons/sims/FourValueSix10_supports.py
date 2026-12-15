#!/usr/bin/env python3
"""Replay six-time grid supports; all arithmetic exact, no external libraries."""
import itertools as it, collections, sys
p=17;TIMES=[(2,4,6),(2,3,5),(3,4,6),(2,4,5),(2,3,10),(2,3,4),(2,5,6),(3,5,6),(5,6,8),(4,5,11)]
def verify_orbits():
    G=[[((x+1)%p if x<p else p) for x in range(18)],
       [(3*x%p if x<p else p) for x in range(18)],
       [(pow(x,-1,p) if 0<x<p else 0 if x==p else p) for x in range(18)]]
    rem={sum(1<<x for x in c) for c in it.combinations(range(18),6)}
    reps=[];sizes=[]
    while rem:
        x=min(rem);rem.remove(x);Q=[x]
        for y in Q:
            for g in G:
                z=sum(1<<g[k] for k in range(18) if y>>k&1)
                if z in rem:rem.remove(z);Q.append(z)
        z=min(y for y in Q if (y&3)==3 and y>>17&1)
        reps.append(tuple(k for k in range(2,17) if z>>k&1));sizes.append(len(Q))
    assert reps==TIMES and sum(sizes)==18564
    print("six-time orbits",reps,sizes)
def masks(fs,k,minsize):
    fs=sorted(fs,key=int.bit_count,reverse=True);n=len(fs);cs=[z.bit_count() for z in fs]
    def dfs(i,k,size,m):
        if k==0:yield m;return
        for j in range(i,n-k+1):
            if size+sum(cs[j:j+k])<minsize:break
            yield from dfs(j+1,k-1,size+cs[j],m|fs[j])
    yield from dfs(0,k,0,0)
def ev(Q,t):return Q[2] if t==17 else sum(v*t**j for j,v in enumerate(Q))%17
def main():
    verify_orbits()
    D=[(1,x,y) for x in range(17) for y in range(17)]+[(0,1,x) for x in range(17)]+[(0,0,1)]
    hist=collections.Counter();maxbound=0;bad=[];n=0;grids=collections.Counter()
    seen=set()
    for file in sys.argv[1:]:
        for line in open(file):
            if not line.startswith("GRID "):continue
            x=list(map(int,line.split()[1:]));assert len(x)==13
            assert tuple(x) not in seen;seen.add(tuple(x))
            orb=x[0];A=x[1:5];B=x[5:9];C=x[9:13];n+=1;grids[orb]+=1
            q=[(a,(b-a-c)%17,c) for a,b,c in it.product(A,B,C)]
            fs=[[sum(1<<i for i,Q in enumerate(q) if ev(Q,t)==z) for z in range(17)] for t in TIMES[orb]]
            hs={z for m in masks(fs[0],4,16) for y in masks([x&m for x in fs[1]],4,16)
                for z in masks([x&y for x in fs[2]],4,16)}
            assert hs
            for z in hs:
                Q=[v for i,v in enumerate(q) if z>>i&1]
                K=len(Q);assert 16<=K<=18
                mf=0
                for d in D:
                    vals=[sum(a*b for a,b in zip(v,d))%17 for v in Q];h=collections.Counter(vals)
                    mf=max(mf,max(h.values()))
                    for zz,hz in h.items():
                        if 3*K+hz<64:continue
                        w=[4 if v==zz else 3 for v in vals];cap=[]
                        for t in (0,1,17,*TIMES[orb]):
                            row=collections.Counter()
                            for v,wi in zip(Q,w):row[ev(v,t)]+=wi
                            cap.append(sum(min(c,17) for c in row.values()))
                        b=min(cap);bad.append((orb,A,B,C,z,K,tuple(d),zz,b))
                        assert b<64
                hist[K,mf]+=1;maxbound=max(maxbound,3*K+mf)
    assert grids=={4:32,9:1} and n==33
    assert hist=={(16,8):31,(16,6):30,(16,10):19,(16,7):14,(18,8):8,(17,11):5,(18,12):2}
    assert len(bad)==2 and all(r[-1]==62 for r in bad)
    print("grids",n,"support hist",hist,"max initial bound",maxbound,"row-capped exceptions",bad)
    print("PASS six-time recovery <=18 and T64 six-match exclusion")
if __name__=="__main__":main()
