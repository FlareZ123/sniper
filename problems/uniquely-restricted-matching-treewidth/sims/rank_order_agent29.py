#!/usr/bin/env python3
"""Two-flag rank decomposition DP, exact small-instance diagnostic.
Shares only independent literal oracle with extreme_order_agent29.py.
Coordinates use n-bit exterior rows; row-space rank, not ambient n,
bounds the number of flag states. A sibling cross form is evaluated
via a stored representation by actual vertices of its left row space.
"""
from functools import lru_cache
from itertools import combinations
import random,argparse
from extreme_order_agent29 import literal

def basis(vecs):
    B={}
    for x in vecs:
        for p in sorted(B,reverse=True):
            if x>>p&1:x^=B[p]
        if x:
            p=x.bit_length()-1
            for q in list(B):
                if B[q]>>p&1:B[q]^=x
            B[p]=x
    return tuple(B[p] for p in sorted(B,reverse=True))

def balanced(vertices,rng=None):
    v=list(vertices)
    if len(v)==1:return v[0]
    if rng:rng.shuffle(v)
    m=len(v)//2 if rng is None else rng.randrange(1,len(v))
    return (balanced(v[:m],rng),balanced(v[m:],rng))

def solve(n,edges,mode='bip',sides=None,tree=None):
    adj=[0]*n
    for u,v in edges:adj[u]|=1<<v;adj[v]|=1<<u
    full=(1<<n)-1
    if not n:return 0
    if tree is None:tree=balanced(range(n))
    # State (initial R span, list of (L prefix,R suffix,pending or None), specials)
    # Pending stores (shore, cut-row vector), and specials stores up to two rows.
    def rec(t):
        if isinstance(t,int):
            mask=1<<t;v=adj[t];B=basis([v]);out={((),(),()):0}
            if v:
                for s in ((sides[t],) if sides is not None else (0,1)):
                    out[(B if s else (),((() if s else B,(),(s,v)),),())]=0
            if mode=='split' and sides[t]==1:out[((),(),(v,))]=0
            return mask,out
        X,A=rec(t[0]);Y,B=rec(t[1]);XY=X|Y;ext=full^XY
        # Build linear map from X exterior row to representative subset of X.
        # For a row x on X exterior, rep(x) is a combination of X vertex rows.
        reps={}
        for i in range(n):
            if not X>>i&1:continue
            v=adj[i]&(full^X);w=1<<i
            for p in sorted(reps,reverse=True):
                if v>>p&1:a,b=reps[p];v^=a;w^=b
            if v:reps[v.bit_length()-1]=(v,w)
        @lru_cache(None)
        def represent(v):
            w=0
            for p in sorted(reps,reverse=True):
                if v>>p&1:a,b=reps[p];v^=a;w^=b
            assert not v
            return w
        @lru_cache(None)
        def pair(x,y):return (represent(x)&y).bit_count()%2
        @lru_cache(None)
        def orth(U,V):return not any(pair(u,v) for u in U for v in V)
        @lru_cache(None)
        def project(U,V):return basis(x&ext for x in U+V)
        rho=len(basis(adj[i]&ext for i in range(n) if XY>>i&1))
        out={}
        for (RA,ea,za),sa in A.items():
            LA=ea[-1][0] if ea else ()
            for (RB,eb,zb),sb in B.items():
                LB=eb[-1][0] if eb else ()
                if len(za)+len(zb)>2 or not orth(LA,LB):continue
                if mode=='bip' and not orth(RA,RB):continue
                if not orth(za,LB) or not orth(LA,zb):continue
                specials=tuple(sorted(x&ext for x in za+zb));R0=project(RA,RB)
                # Enumerate visible interleavings. Hidden owned events change no flag.
                def go(i,j,trace,score,pc):
                    if i==len(ea) and j==len(eb):
                        key=R0,trace,specials;out[key]=max(out.get(key,-1),score);return
                    la,ra=ea[i-1][:2] if i else ((),RA)
                    lb,rb=eb[j-1][:2] if j else ((),RB)
                    oldl,oldr=project(la,lb),project(ra,rb)
                    def step(di,dj,p,inc):
                        ii,jj=i+di,j+dj
                        l,r=ea[ii-1][:2] if ii else ((),RA)
                        L,R=eb[jj-1][:2] if jj else ((),RB)
                        if not orth(r,L) or not orth(l,R):return
                        nl,nr=project(l,L),project(r,R)
                        q=pc
                        if p is not None:
                            s,v=p;v&=ext
                            if not v or pc>=rho:return
                            p=(s,v);q+=1
                        nt=trace+((nl,nr,p),) if (nl,nr)!=(oldl,oldr) or p is not None else trace
                        go(ii,jj,nt,score+inc,q)
                    if i<len(ea):step(1,0,ea[i][2],0)
                    if j<len(eb):step(0,1,eb[j][2],0)
                    if i<len(ea) and j<len(eb):
                        pa,pb=ea[i][2],eb[j][2]
                        if pa is not None and pb is not None and pa[0]!=pb[0] and pair(pa[1],pb[1]):step(1,1,None,1)
                go(0,0,(),sa+sb,0)
        return XY,out
    _,states=rec(tree)
    return max(v+len(z)//2 for (r,e,z),v in states.items() if not any(p is not None for _,_,p in e) and len(z) in (0,2))

def split_sides(n,edges):
    for m in range(1<<n):
        if all(((i,j) not in edges) if (m>>i&1 and m>>j&1) else ((i,j) in edges) if not(m>>i&1 or m>>j&1) else True for i,j in combinations(range(n),2)):
            return {i:0 if m>>i&1 else 1 for i in range(n)}

def main():
    p=argparse.ArgumentParser();p.add_argument('--exhaustive-n',type=int,default=5);p.add_argument('--random',type=int,default=200);a=p.parse_args();rng=random.Random(291206);cnt=0;sc=0
    def check(n,E,random_tree=False):
        nonlocal cnt,sc
        T=balanced(range(n),rng if random_tree else None)
        for mode in ('half','bip'):
            v=solve(n,E,mode,tree=T);u=literal(n,E,mode);assert v==u,(n,E,T,mode,v,u);cnt+=1
        sides=split_sides(n,E)
        if sides is not None:
            v=solve(n,E,'split',sides,T);u=literal(n,E);assert v==u,(n,E,T,sides,v,u);sc+=1
    for n in range(1,a.exhaustive_n+1):
        es=list(combinations(range(n),2))
        for m in range(1<<len(es)):check(n,{e for i,e in enumerate(es) if m>>i&1})
        print('exhaustive n',n,'half/bip',cnt,'split',sc,flush=True)
    for j in range(a.random):
        n=rng.randrange(2,9);prob=rng.random();E={e for e in combinations(range(n),2) if rng.random()<prob};check(n,E,True)
        if j%50==49:print('random',j+1,'half/bip',cnt,'split',sc,flush=True)
    print('PASS',cnt,'half/bip',sc,'split; seed 291206')
if __name__=='__main__':main()
