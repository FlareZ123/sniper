"""Finite diagnostics for the sharp degree-five complement quadratic theorem."""
from itertools import combinations
from math import comb
from random import Random
from fractions import Fraction as Q

def submasks(x):
    s=x
    while True:
        yield s
        if not s:return
        s=(s-1)&x

def adjacency(n,edges):
    a=[0]*n
    for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
    return a

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def check(a):
    n=len(a);allmask=(1<<n)-1;deg=[s.bit_count() for s in a]
    assert max(deg,default=0)<=5
    H=[allmask^(1<<i)^s for i,s in enumerate(a)]
    if 0 in H:return 0
    D=[0]*n;shadow={0};A2=A3=0
    for s,k in zip(a,deg):
        A2+=comb(k,2);A3+=comb(k,3)
        shadow.update(submasks(s))
        for i in bits(s):D[i]|=s^(1<<i)
    E=sum(x.bit_count() for x in D)//2
    J=sum((D[i]&D[j]).bit_count() for i in range(n) for j in bits(D[i]) if j>i)//3
    T=sum(s.bit_count()==3 for s in shadow);R=A2-E;W=19*E-3*J
    assert R>=0 and W>=0 and A3-T<=R
    seen=set();md=[0]*7;clean=[0]*7
    for s in shadow:
        for i in bits(allmask^s):
            v=s|1<<i
            if v in seen or v in shadow:continue
            seen.add(v)
            if any((v^(1<<j)) not in shadow for j in bits(v)):continue
            md[v.bit_count()]+=1
            # A selected vertex with an external singleton H-witness cannot be in a subfort.
            un=v
            for j in bits(allmask^v):
                x=H[j]&v
                if x.bit_count()==1:un&=~x
            good=True
            for x in submasks(un):
                if x and not any((H[j]&x).bit_count()==1 for j in bits(allmask^x)):
                    good=False;break
            if good:clean[v.bit_count()]+=1
    assert 4*md[4]<=15*R and 2*md[5]<=R and 45*clean[6]<=R
    z=deg.count(0);p=n-z
    assert clean[1]==z and clean[2]<=comb(p,2)-E and clean[3]<=J-T
    e=sum(clean)
    assert e<=z+comb(p,2)+Q(16,3)*A2-A3-Q(11,180)*R-Q(1,3)*W
    assert e<=comb(n,2)+Q(130,3)*n
    return e

# F_4 = F_2[u]/(u^2+u+1), encode a+bu as a+2b.
def mul(a,b):
    r=0
    while b:
        if b&1:r^=a
        b>>=1;a<<=1
        if a&4:a^=7
    return r

def plane():
    vecs=[]
    for i in range(4):
        for j in range(4):
            for k in range(4):
                v=(i,j,k)
                if any(v) and next(x for x in v if x)==1:vecs.append(v)
    assert len(vecs)==21
    a=adjacency(42,[(i,21+j) for i,v in enumerate(vecs) for j,w in enumerate(vecs) if (mul(v[0],w[0])^mul(v[1],w[1])^mul(v[2],w[2]))==0])
    assert all(x.bit_count()==5 for x in a)
    assert all((a[i]&a[j]).bit_count()==1 for i,j in combinations(range(21),2))
    assert all((a[i]&a[j]).bit_count()==1 for i,j in combinations(range(21,42),2))
    return a

def union(*graphs):
    a=[]
    for g in graphs:
        shift=len(a);a.extend(x<<shift for x in g)
    return a

if __name__=='__main__':
    ncases=0;maxes=[]
    for n in range(1,7):
        es=list(combinations(range(n),2));m=0
        for code in range(1<<len(es)):
            a=adjacency(n,[e for i,e in enumerate(es) if code>>i&1]);m=max(m,check(a));ncases+=1
        maxes.append(m)
    print(ncases,'all labeled graphs through order 6; maxes',maxes,'PASS',flush=True)
    rng=Random(170005)
    for _ in range(1000):
        n=rng.randrange(7,31);edges=list(combinations(range(n),2));rng.shuffle(edges);a=[0]*n
        for i,j in edges:
            if a[i].bit_count()<5 and a[j].bit_count()<5 and rng.random()<0.5:a[i]|=1<<j;a[j]|=1<<i
        check(a)
    print('1000 degree-five bounded random complements: PASS',flush=True)
    P=plane();C=adjacency(12,[(i,6+j) for i in range(6) for j in range(6) if i!=j])
    check(C)
    for k in (1,2,3):
        a=union(*([P]*k));t=len(a);e=check(a);assert e==comb(t,2)+130*t//3
        print('PG(2,4) components',k,'order',t,'clean count',e,'PASS',flush=True)
    for t in range(44,86):
        k,s=divmod(t,42)
        if s==1:k-=1;s+=42
        gs=[P]*k
        if s%3==1:gs.append(adjacency(4,[(0,1),(1,2),(2,3)]));s-=4
        elif s%3==2:gs.append(adjacency(2,[(0,1)]));s-=2
        gs.extend([adjacency(3,[(0,1),(1,2)])]*(s//3))
        a=union(*gs);assert len(a)==t
        e=check(a);assert comb(t,2)+Q(130,3)*t-e<=Q(5635,3)
    print('42 residue-filler witnesses: PASS')
