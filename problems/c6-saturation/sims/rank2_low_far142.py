"""Exact literal rank-two spine quotient and screened-root witness replay.
Usage: rank2_low_far142.py spines f target profile_file
       rank2_low_far142.py finish f target spine_file root_file sole
Only verified core automorphisms are used; full rank and literal F witnesses are retained.
"""
from itertools import permutations, product
from functools import lru_cache
from collections import Counter
import sys,time
from rank2_high_far142 import core,skeleta,base,valid_bound

@lru_cache(None)
def automorphisms(t,p,q,l):
    n0=1 if t=='fig' else 2
    spec=[(0,0,p),(0,0,q)] if t=='fig' else ([(0,0,p),(1,1,q),(0,1,l)] if t=='dumb' else [(0,1,p),(0,1,q),(0,1,l)])
    paths=[]; n=n0
    for u,v,L in spec:
        paths.append([u,*range(n,n+L-1),v]); n+=L-1
    g=core(t,p,q,l)
    results=set()
    for hp in permutations(range(n0)):
        for ep in permutations(range(len(spec))):
            for flips in product((False,True),repeat=len(spec)):
                mp=list(hp)+[-1]*(n-n0)
                valid=True
                for i,j in enumerate(ep):
                    P=paths[i]; Q=paths[j][::-1] if flips[i] else paths[j]
                    if len(P)!=len(Q) or mp[P[0]]!=Q[0] or mp[P[-1]]!=Q[-1]:valid=False;break
                    for a,b in zip(P[1:-1],Q[1:-1]):mp[a]=b
                if not valid:continue
                assert sorted(mp)==list(range(n))
                assert all({mp[v] for v in g[u]}==g[mp[u]] for u in range(n))
                results.add(tuple(mp))
    assert tuple(range(n)) in results
    return tuple(sorted(results))

def bits(xs):return sum(1<<v for v in xs)

def spines(filename,f,target):
    nmax=5*target+3+6*f;cnt=Counter();total=0
    for line in open(filename):
        t,*args=line.split();p,q,l=map(int,args[:3]);prof=tuple(tuple(map(int,s.split(':'))) for s in args[3:])
        assert len(prof)==f and tuple(sorted(prof))==prof
        if not all(tuple(sorted((mp[i],d) for i,d in prof))>=prof for mp in automorphisms(t,p,q,l)):continue
        cnt[t]+=1
        for g,FF in skeleta(t,p,q,l,prof):
            if len(g)>nmax:continue
            assert len(g)<63
            assert all(base.path(g,u,v,1) or base.path(g,u,v,5) for u in FF for v in FF if u<v)
            print(len(g),bits(FF),*(bits(N) for N in g));total+=1
    print('canonical',dict(cnt),'spines',total,file=sys.stderr)
    if target==0 and f in (3,4):
        assert total=={3:29891,4:13292}[f]
        assert sum(cnt.values())=={3:39533,4:15509}[f]

def add(g,r,v,role):
    h=[set(x) for x in g];n=len(h);h.append({v});h[v].add(n)
    return h,r+[role],n

def loadroot(line,mask,hue):
    n,F,*adj=map(int,line.split())
    g=[{j for j in range(n) if a>>j&1} for a in adj]
    r=[-2 if F>>j&1 else 2 if mask>>j&1 else -1 for j in range(n)]
    for w,c in list(enumerate(r)):
        if c==-2 and not any(r[b]==-1 for b in g[w]):g,r,_=add(g,r,w,-1)
    for b,c in list(enumerate(r)):
        if c==-1 and not any(r[a]>=0 for a in g[b]):g,r,_=add(g,r,b,2)
    assert hue&~sum(1<<j for j,c in enumerate(r) if c>=0)==0
    r=[int(bool(hue>>j&1)) if c>=0 else c for j,c in enumerate(r)]
    return g,r

def finish(f,target,spinefile,rootfile,sole):
    spines=open(spinefile).read().splitlines();rows=open(rootfile).read().splitlines()
    cnt=Counter();seen=set();start=time.time()
    for i,line in enumerate(rows):
        idx,mask,hue=map(int,line.split());g,r=loadroot(spines[idx],mask,hue)
        assert r.count(-2)==f and not base.c6(base.aug(g,r)) and valid_bound(g,r,target,False)
        base.search(g,r,cnt,seen,target,sole=sole)
        if i%10==0 or i+1==len(rows):print(i,idx,dict(cnt),round(time.time()-start,3),flush=True)
    print('FINAL',len(rows),dict(cnt),flush=True)
    assert not cnt['unresolved']
    if target==0 and f in (3,4) and not sole:
        assert len(rows)=={3:53,4:308}[f] and cnt['states']=={3:114,4:924}[f]

if __name__=='__main__':
    mode=sys.argv[1];f,target=map(int,sys.argv[2:4])
    if mode=='spines':spines(sys.argv[4],f,target)
    else:
        assert mode=='finish'
        finish(f,target,sys.argv[4],sys.argv[5],bool(int(sys.argv[6])))
