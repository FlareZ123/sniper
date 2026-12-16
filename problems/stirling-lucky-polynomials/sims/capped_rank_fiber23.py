"""Exact scalar certificate and finite diagnostic, not a census premise."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, prod

P = Q(8449, 20000)
p = Q(13, 50)
q = Q(73, 100)
B = Q(21, 5)
GRID = [730]*32 + [718,705,691,677,662,646,629,611,591,571,549,525,499,471,440,405,365,318]
CAPS = (1, 2, 9)


def scalars():
    g = P/(p*q)
    assert P == p*q+(q*q-p*p)/2
    assert len(GRID) == 50
    for j,u in enumerate(GRID):
        assert Q(u,1000) >= q or Q(u,1000)**2 >= p*p+2*P*Q(100-2*j,100-j)
    assert (P*B)**100*prod(Q(1000-u,1000) for u in GRID) >= 1
    assert factorial(9) >= B**9*q*Q(6,5)
    assert 9*q*g/(2*p) <= 29
    assert 18*q*g/(1-q) <= 109
    assert q*q <= p*p+4*P/3
    assert 4500*p/(q*g)*(1-p-q) >= 3
    h = 40500
    assert 8*(h+1)*27**55*comb((h+1)//2,55)*comb(h+29,29) <= Q(6,5)**4500
    assert Q(40510,40501)**30*Q(20201,20196)**55 <= Q(6,5)
    assert Q(40502,40501)**30*Q(20197,20196)**55 <= 9/B


def carries(c):
    a=[0]
    for x in c: a.append(max(0,a[-1]+x-1))
    return a


@lru_cache(None)
def state(c):
    n=len(c); a=carries(c); e=a[-1]; z=max(j for j in range(n+1) if a[j]==0)
    highest=max((j for j in range(1,n+1) if c[j-1]==1), default=0)
    # Closed excursions, roots and capped prefix sums.
    data={}; prefix=[0]*len(CAPS); r=1
    while r<=z:
        if a[r]==0: r+=1; continue
        b=next(j for j in range(r+1,z+1) if a[j]==0)
        t=sum(x==2 for x in c[r-1:b]); data[r]=(b,t,tuple(prefix))
        for k,cap in enumerate(CAPS): prefix[k]+=min(t,cap)
        r=b+1
    T=sum(x==2 for x in c[:z]); assert 2*T<=z and e<=n-z
    edges=[]
    for j in range(1,n+1):
        x=c[j-1]
        if not (x==1 and j==highest or x==2 and j>highest): continue
        b=next((v for v in range(j,n+1) if a[v]==0),n+e)
        d=b-j; t=list(c);t[j-1]-=1
        r=tb=0; pref=(0,)*len(CAPS)
        if d and b<=n:
            r=max(v for v in range(j) if a[v]==0)+1
            bb,tb,pref=data[r];assert b==bb
            pre=sum(v==2 for v in c[r-1:j-1]);post=sum(v==2 for v in c[j:b])
            assert all(v!=1 for v in c[j:b]) and a[j-1]<=pre
            if x==2: assert d==a[j-1]+1+2*post and d+1<=2*tb
            else: assert d==a[j-1]+2*post and d<=2*tb
        edges.append((j,x,b,d,tuple(t),r,tb,pref))
    groups=defaultdict(list)
    for ed in edges: groups[ed[3]].append(ed)
    out=[]
    for group in groups.values():
        io=[ed for ed in group if ed[1]==2 and ed[3] and ed[2]<=n]
        ic=[ed for ed in group if ed[1]==1 and ed[3] and ed[2]<=n]
        assert len(ic)<=1 and len({ed[5] for ed in io})==len(io)
        for ed in group:
            j,x,b,d,*_=ed
            amb=b>n and len(group)>1
            if amb:
                assert x==2 and d>=e>0 and 2*e<n
                assert len(io)*(e+1)<=2*T
                if ic:
                    assert all(2*w+2*e<=n for w in ic[0][7])
            out.append((ed,T,e,amb,tuple(ic[0][7]) if ic else None))
    return out


def paths(max_n=7):
    num=pairs=ambiguous=rank_cells=0
    for n in range(1,max_n+1):
        def dfs(c,hist):
            nonlocal num,pairs,ambiguous,rank_cells
            if any(c):
                for rec in state(c): dfs(rec[0][4],hist+[rec])
                return
            num+=1
            opens=[r[0] for r in hist if r[0][1]==2 and r[0][3] and r[0][2]<=n]
            L=sum(r[0][3]==0 for r in hist); i=len(opens); R=i
            counts=Counter(ed[5] for ed in opens); rem=counts.copy(); assigned={}
            assert len(counts)<=L
            A=sum(r[3] for r in hist); s=A
            ext_close=sum(r[0][1]==1 and r[0][2]>n for r in hist)
            assert ext_close==i
            for ed,T,e,amb,ic in hist:
                j,x,b,d,_,r,tb,pref=ed
                assert T<=R
                if amb:
                    ambiguous+=1
                    assert e>=2*s-(n-2*i);s-=1
                    if ic is not None:
                        for w in ic:
                            rank_cells+=1
                            assert w*(n-e)<=R*(n-2*e)
                if x==2 and d and b<=n:
                    assert rem[r]<=tb
                    assigned[j]=(r,pref,R);rem[r]-=1;R-=1
                if x==1 and j in assigned:
                    oldroot,oldpref,oldR=assigned.pop(j)
                    if oldroot==j: assert d==0
                    else:
                        pairs+=1
                        assert d>0 and b<=n
                        assert all(w>=v for w,v in zip(pref,oldpref))
                        assert all(w*oldR>=v*R for w,v in zip(pref,oldpref))
            assert not assigned and R==0 and s==0
            for cap in CAPS:
                phi=lambda m:prod(min(j,cap) for j in range(1,m+1))
                b,r=divmod(i,L)
                assert prod(phi(m) for m in counts.values())>=phi(b)**(L-r)*phi(b+1)**r
        dfs((2,)*n,[])
    return num,pairs,ambiguous,rank_cells,state.cache_info().currsize


if __name__=='__main__':
    scalars();print('exact scalar inequalities PASS')
    print('paths, paired closes, external ambiguities, rank cells, cached states:',paths())
