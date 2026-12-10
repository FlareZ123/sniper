#!/usr/bin/env python3
"""Exact mass-ten exceptional-grid search: k=4 and k=3.
No external packages; row masks retain all 24 label matchings at all 17 times.
"""
from itertools import combinations, permutations
from collections import defaultdict
import sys
P = 17
PERMS = list(permutations(range(4)))
PERM3 = list(permutations(range(3)))
INV = [0]+[pow(i,-1,P) for i in range(1,P)]
GROUP = sum(1 << (32*t) for t in range(P))
ALL = sum(((1 << 24)-1) << (32*t) for t in range(P))

def agl_reps(n):
    unseen=set(combinations(range(P),n)); reps=[]
    while unseen:
        x=min(unseen); reps.append(x)
        unseen.difference_update(tuple(sorted((a*u+b)%P for u in x))
                                 for a in range(1,P) for b in range(P))
    return reps

def times(mask):
    for i in (16,8,4,2,1): mask |= mask >> i
    return (mask & GROUP).bit_count()

def search(X,Y):
    grid=list((x,y) for x in X for y in Y)
    candidates=[]
    for m in range(1,P):
        for b in range(P):
            mask=sum(1<<i for i,(x,y) in enumerate(grid) if (m*x+y)%P==b)
            if mask.bit_count()>=2:
                rows=0
                for t in range(P):
                    yy=(*Y,t)
                    for i,perm in enumerate(PERMS):
                        if any((m*X[j]+yy[perm[j]])%P==b for j in range(4)):
                            rows |= 1 << (32*t+i)
                candidates.append((m,b,mask,rows))
    nodes=[0]*7; leaves=[]
    def dfs(start,dirs,once,twice,rowmask,chosen):
        n=len(chosen); nodes[n]+=1
        if n==6:
            leaves.append((tuple(chosen),rowmask))
            return
        for i in range(start,len(candidates)-(6-n)+1):
            m,b,g,rows=candidates[i]
            if dirs>>m&1 or g&twice: continue
            rm=rowmask&rows
            if times(rm)<8: continue
            dfs(i+1,dirs|(1<<m),once|g,twice|(once&g),rm,chosen+[(m,b)])
    dfs(0,0,0,0,ALL,[])
    return len(candidates),nodes,leaves

def options(X,Y,m,b):
    by_t=[]
    for t in range(P):
        d=defaultdict(int); yy=(*Y,t)
        for i,perm in enumerate(PERMS):
            v=sorted((m*X[j]+yy[perm[j]])%P for j in range(4))
            if b in v:
                v.remove(b);d[tuple(v)] |= 1<<(32*t+i)
        by_t.append(d)
    tested=set(); opts=set()
    for t in range(11):
        for s in range(t+1,11):
            inv=INV[s-t]
            for v in by_t[t]:
                for vv in by_t[s]:
                    for perm in PERM3:
                        ab=[]
                        for i,j in enumerate(perm):
                            a=(vv[j]-v[i])*inv%P
                            if not a:break
                            ab.append((a,(v[i]-a*t)%P))
                        if len(ab)!=3:continue
                        ab=tuple(sorted(ab))
                        if ab in tested:continue
                        tested.add(ab)
                        mask=0; n=0
                        for tt in range(P):
                            vvv=tuple(sorted((a*tt+c)%P for a,c in ab))
                            if vvv in by_t[tt]:
                                mask|=by_t[tt][vvv];n+=1
                            if n+(16-tt)<8:break
                        if n>=8:
                            opts.add(mask)
    return len(tested),opts

def run(i0,i1):
    nconf=0; nodes=[0]*7; leavesN=0; tests=0; optsN=0; partial=0; final=0; optnodes=0
    for ix,(X,Y) in enumerate((X,Y) for X in agl_reps(4) for Y in agl_reps(3)):
        if not i0<=ix<i1: continue
        nconf+=1
        _,nn,leaves=search(X,Y);nodes=[a+b for a,b in zip(nodes,nn)];leavesN+=len(leaves)
        pairs=sorted(set(l for ls,_ in leaves for l in ls)); opts={}
        localtests=localopts=localpartial=localfinal=0
        for m,b in pairs:
            n,op=options(X,Y,m,b);opts[m,b]=op;localtests+=n;localopts+=len(op)
        for ls,rm in leaves:
            domains=[set(o&rm for o in opts[l] if times(o&rm)>=8) for l in ls]
            if any(not d for d in domains):continue
            localpartial+=1
            domains.sort(key=len)
            def dfs(i,mask):
                nonlocal optnodes
                optnodes+=1
                if i==len(domains):return True
                for o in domains[i]:
                    nm=mask&o
                    if times(nm)>=8 and dfs(i+1,nm):return True
                return False
            if dfs(0,rm):
                localfinal+=1
                print('SURVIVOR',ix,X,Y,ls,rm,flush=True)
        tests+=localtests;optsN+=localopts;partial+=localpartial;final+=localfinal
        print('CONF',ix,X,Y,'leaves',len(leaves),'tested',localtests,'opts',localopts,'partial',localpartial,'full',localfinal,flush=True)
    print('TOTAL',nconf,nodes,leavesN,tests,optsN,partial,final,optnodes,flush=True)

if __name__=='__main__':
    run(int(sys.argv[1]),int(sys.argv[2]))
