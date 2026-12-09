"""Exact diagnostics for sharp single-conflict extension and normalized deletion."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from random import Random

def covers(n, edges, totals=None):
    p = list(totals if totals is not None else [F(1)] * n)
    x = [[F(0)]*n for _ in range(n)]
    for (i,j), v in edges.items():
        x[i][j] = x[j][i] = v
        p[i] -= v; p[j] -= v
    assert min(p, default=F(0)) >= 0
    @lru_cache(None)
    def go(S):
        if not S: return [(F(1), frozenset(), frozenset())]
        v, *rest = S
        out=[]
        if p[v]:
            out.extend((p[v]*w, N|{v}, D) for w,N,D in go(tuple(rest)))
        for center in S:
            leaves=[i for i in S if i!=center and x[center][i]]
            for k in range(1 if center==v else 2,len(leaves)+1):
                for L in combinations(leaves,k):
                    if center!=v and v not in L: continue
                    w0=F(1)
                    for i in L: w0 *= x[center][i]
                    R=tuple(i for i in S if i!=center and i not in L)
                    if k==1:
                        e=tuple(sorted((center,L[0])))
                        out.extend((w0*w,N,D|{e}) for w,N,D in go(R))
                    else:
                        out.extend((w0*w,N|set(L),D) for w,N,D in go(R))
        return out
    return go(tuple(range(n)))

def W(n,e,totals=None):return sum(w for w,_,_ in covers(n,e,totals))
def C(t):return 1-t+t*t/3

def m_actual(t,c):
    return max(C(t-sum(c[i] for i in S))*prod(1-c[i] for i in S)
               for k in range(len(c)+1) for S in combinations(range(len(c)),k))
def prod(xs):
    r=F(1)
    for x in xs:r*=x
    return r

def make_old(rng,n,h):
    # Marks 0..h-1. The only possible co-leaf conflict is 0--1.
    e={};budget=[12]*n;adj=[set() for _ in range(n)]
    pairs=list(combinations(range(n),2));rng.shuffle(pairs)
    for i,j in pairs:
        if rng.randrange(3)==0:continue
        ni=adj[i]|{j};nj=adj[j]|{i}
        if any(len({a,b}-{0,1})>0 for L in (ni,nj) for a,b in combinations(sorted(L & set(range(h))),2)):continue
        val=rng.randrange(min(budget[i],budget[j])+1)
        if val:
            e[i,j]=F(val,12);budget[i]-=val;budget[j]-=val
            adj[i].add(j);adj[j].add(i)
    return e,budget

def tests():
    rng=Random(947122);count=0
    for h in range(2,6):
        for _ in range(150):
            n=h+rng.randrange(1,4);e,budget=make_old(rng,n,h)
            tnum=rng.randrange(13);remaining=tnum
            marks=[0]*h;order=list(range(h));rng.shuffle(order)
            for i in order:
                marks[i]=rng.randrange(min(budget[i],remaining)+1);remaining-=marks[i]
            t=F(tnum,12);a=[F(v,12) for v in marks]
            ne=dict(e);ne.update({(i,n):a[i] for i in range(h) if a[i]})
            full=W(n+1,ne,[F(1)]*n+[t]);old=W(n,e)
            assert full >= (1-m_actual(t,a[2:]))*old
            count+=1
    # Sharp full-row witness. Only pair 0--1 has a common old neighbor.
    for m in range(1,9):
        z=F(m-1,m+2);a=(1-z)/2;c=z/m
        n=m+3;old={(0,2):F(1,2),(1,2):F(1,2)}
        new={**old,(0,n):a,(1,n):a,**{(i,n):c for i in range(3,n)}}
        M=F((m*m+m+1)**(m+1),(m+2)**(m+2)*m**m)
        assert C(1-z)*(1-c)**m==M
        assert W(n+1,new)/W(n,old)==1-M
    for m in range(1,5):
        for tnum in range(1,13):
            t=F(tnum,12)
            for k in range(0,tnum+1):
                z=F(k,12);a=(t-z)/2;c=z/m;n=m+3
                old={(0,2):F(1,2),(1,2):F(1,2)}
                new={**old,(0,n):a,(1,n):a,**{(i,n):c for i in range(3,n)}}
                assert W(n+1,new,[F(1)]*n+[t])/W(n,old)==1-C(t-z)*(1-c)**m
    # Exact normalized deletion identity on arbitrary full weighted graphs.
    deletion=0
    for n in range(2,8):
        for _ in range(50):
            e={};budget=[12]*n;pairs=list(combinations(range(n),2));rng.shuffle(pairs)
            for i,j in pairs:
                z=rng.randrange(min(budget[i],budget[j])+1)
                if z:e[i,j]=F(z,12);budget[i]-=z;budget[j]-=z
            cv=covers(n,e);w=sum(z for z,_,_ in cv)
            def x(i,j):return e.get(tuple(sorted((i,j))),F(0))
            for v in range(n):
                rem={i:i-(i>v) for i in range(n) if i!=v}
                ne={(rem[i],rem[j]):z for (i,j),z in e.items() if v not in (i,j)}
                loss=F(0)
                for z,N,D in cv:
                    for i,j in D:
                        if v in (i,j):
                            u=i+j-v
                            loss+=z*(1-x(u,v)-sum(x(u,k) for k in N))
                assert W(n-1,ne)-w==loss
                deletion+=1
    print(f'{count} conditional single-conflict extensions; 8 exact full extrema; 360 partial witness grid; {deletion} deletion identities PASS')
if __name__=='__main__':tests()
