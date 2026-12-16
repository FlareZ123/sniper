#!/usr/bin/env python3
"""Exact threshold oracle for heavy star-port complete bipartite multigraphs.
No closed formula used in the decision oracle. Weighted mixed deletions are
exhaustively enumerated; orientation constraints solved by exact search.
"""
from itertools import combinations
from functools import lru_cache


def expected(a,b,p):
    if a>b:a,b=b,a
    if a==1:return p*b+1
    if p==1:return a+b-1 if a==2 or (a==b==3) else a+b
    return max(p*b+a-1,p*(a+b-2))


def threshold(a,b,p,k):
    n=a+b;full=(1<<n)-1
    if p*max(a,b)+1>=k:return True,0,0,0
    edges=[(u,a+v) for u in range(a) for v in range(b)]
    m=len(edges)
    cuts=[]
    for S in range(1,full,2):
        if S.bit_count() in (1,n-1):continue
        c=p*sum(((S>>u)^(S>>v))&1 for u,v in edges)
        if c<k:cuts.append(S)
    C=len(cuts);allcut=(1<<C)-1
    pos=[0]*(1<<n);neg=pos.copy()
    for E in range(1,full+1):
        for j,S in enumerate(cuts):
            if E&S==E:pos[E]|=1<<j
            elif not E&S:neg[E]|=1<<j
    constraints=set();states=0
    # Retained bundle graph, iterate broken-bundle sets by price.
    for f in range(min(m,(k-1)//p)+1):
        for F in combinations(range(m),f):
            adj=[0]*n
            removed=set(F)
            keep=[]
            for i,(u,v) in enumerate(edges):
                if i not in removed:
                    adj[u]|=1<<v;adj[v]|=1<<u;keep.append((u,v))
            for d in range(min(n,k-1-p*f)+1):
                for Dlist in combinations(range(n),d):
                    D=sum(1<<v for v in Dlist)
                    remain=full^D;supports=set()
                    while remain:
                        todo=remain&-remain;comp=todo;remain^=todo
                        while todo:
                            bit=todo&-todo;todo^=bit;u=bit.bit_length()-1
                            fresh=adj[u]&remain;todo|=fresh;comp|=fresh;remain^=fresh
                        reach=comp
                        for u in range(n):
                            if comp>>u&1:reach|=adj[u]&D
                        if reach.bit_count()>=2:supports.add(reach)
                    for u,v in keep:
                        if D>>u&1 and D>>v&1:supports.add((1<<u)|(1<<v))
                    states+=1
                    if not supports:return False,states,C,len(constraints)
                    # If a support meets every shore, this deletion state
                    # imposes no conditions on the orientations.
                    if any(not (pos[S]|neg[S]) for S in supports):continue
                    # A larger support only has weaker requirements.
                    maximal=tuple(sorted(S for S in supports if not any(S!=T and S&T==S for T in supports)))
                    constraints.add(maximal)
    constraints=[tuple(set((pos[E],neg[E]) for E in S)) for S in constraints]
    nodes=0
    @lru_cache(None)
    def solve(P,N):
        nonlocal nodes
        nodes+=1
        while True:
            changed=False;branch=None
            for options in constraints:
                live=[];cp=cn=allcut
                for x,y in options:
                    if x&N or y&P:continue
                    if x&~P==0 and y&~N==0:break
                    live.append((x,y));cp&=x;cn&=y
                else:
                    if not live:return False
                    if cp&~P or cn&~N:
                        P|=cp;N|=cn;changed=True
                    if branch is None or len(live)<len(branch):branch=live
            if not changed:break
        if branch is None:return True
        return any(solve(P|x,N|y) for x,y in branch)
    yes=solve(0,0)
    return yes,states,C,len(constraints)


def check():
    count=states=0
    for a,b in [(1,b) for b in range(1,6)]+[(2,b) for b in range(2,7)]+[(3,3),(3,4),(3,5),(4,4)]:
        for p in range(1,5 if a+b<=6 else 3):
            K=expected(a,b,p)
            lo=threshold(a,b,p,K);hi=threshold(a,b,p,K+1)
            assert lo[0] and not hi[0],(a,b,p,K,lo,hi)
            count+=2;states+=lo[1]+hi[1]
            print(a,b,p,'sn',K,'checks',lo,hi,flush=True)
    print('PASS',count,'thresholds;',states,'compressed deletion states',flush=True)

if __name__=='__main__':check()
