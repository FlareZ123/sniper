#!/usr/bin/env python3
"""Exact scalar and diagnostic checks for arbitrary-lifetime run surgery.
Run from sims/ beside check_metered_clusters18.py. No external dependencies.
"""
from collections import defaultdict, deque
from fractions import Fraction as F
from itertools import product
from math import factorial
import random
from check_metered_clusters18 import trace, components

C, K, L = 1024, 817, 192


def scalars():
    x, y = F(1,8), F(3,4)
    a = (1+y)/y*(1+x)**2
    b = y*(1+(1+y)*x)**2*(1+x)**2/x
    assert a*a*b < 99 and x*b/((a-1)*(b-1)) < F(3,40)
    assert 99*F(33,4) < K and F(48,40)/(F(33,4)**2) < F(1,50)
    assert F(7**7,6**6) < 18
    X = F(1,C-2)
    low = sum(F((q-1)**q*min((2*q)**(q-2),q**(q-1)),factorial(q-2))*X**(q-2)
              for q in range(4,L+1))
    q = L+1
    r = F((q+1)**3,q**3)*K*X
    assert r < 1
    hi = F(q**3,50)*K**q*X**(q-2)/(1-r)
    gain = F(C,C-2)**2*(low+hi)
    assert gain < F(1,200)
    q=11
    lo = sum(F((2*k)**(2*k-2),factorial(k-1))*X**(k-1) for k in range(2,q))
    hi = q*99**q*X**(q-1)/(1-F(q+1,q)*99*X)
    tag = F(C,C-2)*(lo+hi)
    lo2 = sum(F((2*k*k)**k,factorial(k))*X**k for k in range(1,q))
    hi2 = (99*X)**q/(1-99*X)
    cell=lo2+hi2
    bad=2*tag+4*cell
    assert bad < F(1,20)
    # Simplified uniform first-order constants at alpha <= 1/C.
    assert F(C,20)+F(C,200)<58
    assert 8+48*F(C,C-2)**3+F(C,200)<64
    print('scalar bounds PASS; gain upper',float(gain),'bad upper',float(bad),flush=True)


def runs(cells):
    bycol=defaultdict(list)
    for b,x in cells:bycol[x].append(b)
    R=[]
    for x,bs in sorted(bycol.items()):
        bs=sorted(bs);lo=hi=bs[0]
        for b in bs[1:]:
            if b==hi+1:hi=b
            else:R.append((x,lo,hi));lo=hi=b
        R.append((x,lo,hi))
    return R


def encode(cells, root=(0,0)):
    R=runs(cells)
    idx={(b,x):i for i,(x,lo,hi) in enumerate(R) for b in range(lo,hi+1)}
    start=idx[root];seen={start};todo=deque([start]);spec=[];norm=[]
    _,lo,hi=R[start];lens=[(hi-lo+1,root[0]-lo)]
    while todo:
        x,lo,hi=R[todo.popleft()]
        for z in (x-1,x+1):
            for b in range(lo-1,hi+2):
                slot=idx.get((b,z));new=slot is not None and slot not in seen
                (spec if b==lo-1 else norm).append(int(new))
                if new:
                    seen.add(slot);todo.append(slot)
                    _,l,h=R[slot]
                    offset=b-l
                    assert b==lo-1 or offset==0
                    lens.append((h-l+1,offset))
    assert len(seen)==len(R)
    assert len(spec)==2*len(R) and len(norm)==2*len(cells)+2*len(R)
    assert sum(spec)+sum(norm)==len(R)-1
    return tuple(spec),tuple(norm),tuple(lens)


def decode(code,root=(0,0)):
    spec,norm,lens=map(iter,code)
    length,offset=next(lens)
    x=root[1];lo=root[0]-offset;hi=lo+length-1
    todo=deque([(x,lo,hi)]);cells=set()
    while todo:
        x,lo,hi=todo.popleft()
        for b in range(lo,hi+1):
            assert (b,x) not in cells;cells.add((b,x))
        for z in (x-1,x+1):
            for b in range(lo-1,hi+2):
                if next(spec if b==lo-1 else norm):
                    length,offset=next(lens)
                    if b!=lo-1:assert offset==0
                    todo.append((z,b-offset,b-offset+length-1))
    for it in (spec,norm,lens):assert next(it,None) is None
    return frozenset(cells)


def animals():
    sets={frozenset({(0,0)})};total=0
    for v in range(1,7):
        codes=set()
        for S in sets:
            code=encode(S)
            assert decode(code)==S and code not in codes
            codes.add(code);total+=1
        if v<6:
            sets={S|{(b+db,x+dx)} for S in sets for b,x in S
                  for db in (-1,0,1) for dx in (-1,0,1) if (b+db,x+dx) not in S}
    print('rooted animal encode/decode checks',total,'PASS',flush=True)


def validate(n,s,p,l,j,rng):
    ll=list(l);ll[j]+=1;i=j+ll[j]
    a,b=trace(p,l),trace(p,ll)
    comps=components(s,a,b)
    for T,J in comps:
        R=runs(T);primary={(k//s,max(a[k],b[k])) for k in J}
        assert all((lo,x) in primary for x,lo,hi in R)
        assert len(R)<=len(J) and len({x for _,x in T})<=len(J)
        rows={r for r,x in T};assert max(rows)-min(rows)+1==len(rows)
        cols={x for r,x in T};assert max(cols)-min(cols)+1==len(cols)
        wide={(r,x) for b0,x in T for r in (b0,b0+1)}
        assert len(wide)==len(T)+len(R)
        for k in J:
            assert (k//s,a[k]) in T and (k//s,b[k]) in T
            assert (k//s,p[k]) in T or (k//s-1,p[k]) in T
    sa,sb=max(a.values())<=n,max(b.values())<=n
    g=sb and not sa;loss=sa and not sb
    if g or loss:
        T,J=next((T,J) for T,J in comps if j in J);q=len(J)
        assert i in J and len(T)<=2*q-1
        assert min(p[k] for k in J)>=n-q+2
        assert any(x==n for _,x in T) and any(x==n+1 for _,x in T)
        if g:
            k=next(k for k in a if a[k]>n)
            assert q>=4 and j<i<k and any(i<h<k and a[h]!=b[h] for h in J)
        else:assert q>=2
    surgeries=0
    if rng is not None and (sa or sb):
        tr,life=(a,l) if sa else (b,ll)
        for _,J in comps:
            outside={k:x for k,x in tr.items() if k not in J}
            assert trace(p,life,J)==outside
            chosen={};new=list(p)
            for k in sorted(J):
                avoid={x for r,x in outside.items() if abs(r-k)<=s}
                avoid|={x for r,x in chosen.items() if k-r<=s}
                assert len(avoid)<=2*s
                choices=[x for x in range(1,n+1) if x not in avoid]
                assert len(choices)>=n-2*s
                if not choices:break
                new[k]=chosen[k]=rng.choice(choices)
            else:
                assert trace(new,life)==outside|chosen;surgeries+=1
    return int(g),int(loss),surgeries


def count(n, ls):
    # Weighted DP on active labels; lifetime zero is released immediately.
    D={():1};active=[]
    for i in range(len(ls)):
        new={};keep=[j for j,r in enumerate(active) if i-r<ls[r]]
        for q,w in D.items():
            prev=0
            for x in range(1,n+1):
                if x in q:continue
                Q=tuple(q[j] for j in keep)+((x,) if ls[i]>0 else ())
                new[Q]=new.get(Q,0)+w*(x-prev);prev=x
        D=new;active=[active[j] for j in keep]+([i] if ls[i]>0 else [])
    return sum(D.values())


def main():
    scalars();animals();rng=random.Random(181024)
    g=loss=surgeries=0
    for _ in range(12000):
        s=rng.randint(1,8);n=rng.randint(s+1,8*s);m=rng.randint(2,50)
        l=[rng.randint(0,s) for k in range(m)];j=rng.randrange(m-1)
        l[j]=rng.randrange(min(s,m-1-j));p=[rng.randint(1,n) for k in range(m)]
        a,b,v=validate(n,s,p,l,j,rng);g+=a;loss+=b;surgeries+=v
    print('arbitrary lifetime union diagnostics',12000,'gains',g,'losses',loss,'surgeries',surgeries,flush=True)
    exhaustive=eg=el=0
    n,s,m=3,2,5
    for l in product(*(range(min(s,m-1-j)+1) for j in range(m))):
        for j in range(m-1):
            if l[j]>=min(s,m-1-j):continue
            for p in product(range(1,n+1),repeat=m):
                g0,l0,_=validate(n,s,p,l,j,None)
                exhaustive+=1;eg+=g0;el+=l0
    print('exhaustive general trace pairs',exhaustive,'gains',eg,'losses',el,flush=True)
    # Check exact count DP against word enumeration on small arbitrary schedules.
    for _ in range(150):
        n=rng.randint(2,4);m=rng.randint(1,6);l=[rng.randrange(n) for _ in range(m)]
        brute=sum(max(trace(p,l).values())<=n for p in product(range(1,n+1),repeat=m))
        assert count(n,l)==brute
    comparisons=0
    for n in range(2,7):
        for s in range(1,min(n,4)):
            for m in range(2,9):
                vals={l:count(n,l) for l in product(*(range(min(s,m-1-j)+1) for j in range(m)))}
                for l,a in vals.items():
                    for j in range(m-1):
                        if l[j]<min(s,m-1-j):
                            comparisons+=1
                            assert vals[l[:j]+(l[j]+1,)+l[j+1:]]<=a
    print('exact dense arbitrary-schedule comparisons',comparisons,'PASS; 150 brute DP checks PASS',flush=True)
    # Pathwise number of visited sites on a circle is NOT monotone.
    def circle(p,life,n):
        out=[]
        for k,x in enumerate(p):
            occupied={out[r] for r in range(k) if k-r<=life[r]}
            while x in occupied:x=(x+1)%n
            out.append(x)
        return out
    p=(0,3,0,0,1);a=circle(p,[1]*5,4);b=circle(p,[2,1,1,1,1],4)
    assert a==[0,3,0,1,2] and b==[0,3,1,0,1] and len(set(a))>len(set(b))
    print('circular pathwise obstruction PASS')

if __name__=='__main__':main()
