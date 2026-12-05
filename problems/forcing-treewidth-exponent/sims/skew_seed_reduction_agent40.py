#!/usr/bin/env python3
"""Literal checks of exact skew-preserving incidence splits and perfect completion."""
from itertools import combinations
from random import Random

def burn(rows,n,seed,witness=False):
    white=((1<<n)-1)^seed
    rm=[sum(1<<v for v in r) for r in rows]
    order=[]
    while True:
        for i,r in enumerate(rm):
            x=r&white
            if x and x&(x-1)==0:
                white^=x;order.append((i,x.bit_length()-1));break
        else:return (white==0,order) if witness else white==0

def optimum(rows,n):
    for k in range(n+1):
        for ss in combinations(range(n),k):
            s=sum(1<<v for v in ss)
            if burn(rows,n,s):return k,s
    raise AssertionError

def z(rows,n):return 2*optimum(rows,n)[0]+len(rows)-n

def split_row(rows,n,i):
    x=sorted(rows[i]);assert len(x)>=4
    a=set(x[:2]);b=set(x[2:]);a.add(n);b.add(n)
    return rows[:i]+[a,b]+rows[i+1:],n+1

def split_col(rows,n,v):
    uses=[i for i,r in enumerate(rows) if v in r]
    if len(uses)<=3:return rows,n
    out=[set(r) for r in rows];copies=[v]+list(range(n,n+len(uses)-1))
    for i,w in zip(uses,copies):out[i].remove(v);out[i].add(w)
    out.extend({a,b} for a,b in zip(copies,copies[1:]))
    return out,n+len(uses)-1

def odd_subdivide(rows,n):
    out=[set() for _ in rows];eq=[]
    for i,r in enumerate(rows):
        for v in sorted(r):out[i].add(n);eq.append({v,n});n+=1
    return out+eq,n

def maxmatching(rows,n):
    mate=[-1]*n
    def aug(i,seen):
        for v in rows[i]:
            if v in seen:continue
            seen.add(v)
            if mate[v]<0 or aug(mate[v],seen):mate[v]=i;return True
        return False
    return sum(aug(i,set()) for i in range(len(rows)))

def completion(rows,n,q=3):
    assert len(rows)==n
    delta=n-maxmatching(rows,n)
    old=q*n;new=old+q*delta+1
    extra=set(range(old,new));out=[]
    for j in range(q):out.extend({v+j*n for v in r}|extra for r in rows)
    out.extend(set(range(new)) for _ in extra)
    return out,new,delta

def cutwidth(rows,n,s,order):
    m=len(rows);layout=[v for v in range(n) if s>>v&1]
    for r,v in order:layout.extend((n+r,v))
    used={r for r,v in order};layout.extend(n+r for r in range(m) if r not in used)
    assert len(set(layout))==m+n
    pos={v:i for i,v in enumerate(layout)};diff=[0]*(m+n+1)
    for r,e in enumerate(rows):
        for v in e:
            a,b=sorted((pos[v],pos[n+r]));diff[a]+=1;diff[b]-=1
    x=w=0
    for d in diff:x+=d;w=max(w,x)
    return w

def diamond(h):
    n=4*h+1;rows=[{v} for v in range(n-1)]+[{0}]
    for i in range(h):
        p,a,b,q=range(4*i,4*i+4)
        rows[p].update((a,b));rows[a].add(q);rows[b].add(q)
        rows[q].add(4*(i+1) if i+1<h else n-1)
    return rows,n

def run():
    count=0;pmcount=0
    for m,n in ((1,4),(2,4),(4,1),(4,2),(3,3)):
        for mask in range(1<<(m*n)):
            rows=[{v for v in range(n) if mask>>(i*n+v)&1} for i in range(m)]
            base=z(rows,n);mu=maxmatching(rows,n)
            for i,r in enumerate(rows):
                if len(r)>=4:
                    rr,nn=split_row(rows,n,i);assert z(rr,nn)==base;assert maxmatching(rr,nn)==mu+1;count+=1
            for v in range(n):
                if sum(v in r for r in rows)>3:
                    rr,nn=split_col(rows,n,v);assert z(rr,nn)==base;assert maxmatching(rr,nn)==mu+nn-n;count+=1
            k,s=optimum(rows,n);ok,order=burn(rows,n,s,True);assert ok
            w=cutwidth(rows,n,s,order)
            dc=[sum(v in r for r in rows) for v in range(n)]
            for d in range(5):
                P=sum(max(0,x-d) for x in dc)+sum(max(0,d-len(r)) for r in rows)
                assert w<=d*k+P+1
            if m==n and n<=3:
                rr,nn,delta=completion(rows,n);assert maxmatching(rr,nn)==nn
                if nn<=12:
                    x=nn-optimum(rr,nn)[0];u=n-k
                    assert 3*u<=x<=3*u+2
                    pmcount+=1
    rng=Random(401205);sub=0
    for _ in range(120):
        m,n=rng.randint(1,3),rng.randint(1,3)
        rows=[{v for v in range(n) if rng.random()<.42} for _ in range(m)]
        rr,nn=odd_subdivide(rows,n)
        assert z(rr,nn)==z(rows,n);assert maxmatching(rr,nn)==maxmatching(rows,n)+nn-n
        sub+=1
    for h in range(1,5):
        rr,nn=diamond(h)
        assert maxmatching(rr,nn)==nn
        assert optimum(rr,nn)[0]==1
    print('PASS splits',count,'perfect completions',pmcount,'odd subdivisions',sub,'diamond chains 4')
if __name__=='__main__':run()
