"""Exact small-group tests of the universal connected graph construction."""
from fractions import Fraction as F
from itertools import product, combinations
from math import prod
import random


def group(mods):
    g=list(product(*(range(m) for m in mods))); ix={x:i for i,x in enumerate(g)}
    return [[ix[tuple((a+b)%m for a,b,m in zip(x,y,mods))] for y in g] for x in g]


def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):r[i+j]+=x*y
    return r


def polynomial(h,d):
    Q=h-1;R=h-2
    f=mul([1,-F(1,R*Q)],[1,-F(1,R*Q+1)])
    for _ in range(d):f=mul(f,[1,F(1,R)])
    f=[-x for x in f];f[0]+=1
    p=mul(f,f);assert p[:2]==[0,0]
    return p


def conv(a,b,add):
    h=len(add);out=[0]*h
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[add[i][j]]+=x*y
    return out


def kernel(h,t,k,add):
    f=[0]+[h-2+int(e==t) for e in range(1,h)];v=[1]+[0]*(h-1)
    for _ in range(k):v=conv(v,f,add)
    return v


def test_approx(add):
    h=len(add);R=h-2;checks=0
    for t in range(h):
        for d in (1,2,4,8):
            p=polynomial(h,d);v=[F(0)]*h
            for k,c in enumerate(p):
                if c:
                    w=kernel(h,t,k,add)
                    v=[x+c*y for x,y in zip(v,w)]
            assert all(abs(x-int(i==0))<=F(24,R**d) for i,x in enumerate(v))
            checks+=h
    return checks


def path_table(h,s):
    Q=h-1;R=h-2
    # Entries indexed by endpoint label and opposite cavity. Multiply two
    # parity-chain counts to obtain the whole connector.
    return {(a,b):F(Q,R**s)*sum((F(R**s,Q)+(-1)**s*(int(a==c)-F(1,Q))) for c in range(1,h) if c!=b)
            for a in range(1,h) for b in range(h)}


def check_paths(h):
    Q=h-1;R=h-2;checks=0
    for s in (1,2,3):
        tab=path_table(h,s);L=2*s+2
        for a,c in product(range(1,h),repeat=2):
            # Enumerate middle labels once, then all cavity conditions.
            counts={(b,d):0 for b,d in product(range(h),repeat=2)}
            for mid in product(range(1,h),repeat=L-2):
                x=(a,*mid,c)
                if any(x[i-1]==x[i+1] for i in range(1,L-1)):continue
                for b,d in counts:
                    counts[b,d]+=int(b!=x[1] and d!=x[-2])
            for (b,d),count in counts.items():
                y=tab[a,d]*tab[c,b];assert y==F(Q*Q,R**(2*s))*count
                assert abs(y-(R+int(b==0))*(R+int(d==0)))<=F(3*Q*Q,R**s)
                checks+=1
    return checks


def block_count(add,k):
    # Three-edge claw, attach k two-edge pendants at its hub.
    h=len(add);Q=h-1;R=h-2;ans=0
    for a in product(range(1,h),repeat=3):
        u=add[add[a[0]][a[1]]][a[2]]
        for t in range(h):
            if t in a:continue
            s=next(e for e in range(h) if add[u][e]==t)
            ans+=kernel(h,t,k,add)[s]
    return ans


def literal_claw(add,k):
    h=len(add);R=h-2;ans=0
    for a in product(range(1,h),repeat=3+k):
        t=0
        for e in a:t=add[t][e]
        if t in a[:3]:continue
        ans+=prod(R+int(e==t) for e in a[3:])
    return ans


def multiplicities(table):
    T=len(table);k=len(table[0]);pairs=[[] for _ in range(k)]
    for a,b in combinations(range(T),2):
        i=max(i for i in range(k) if table[a][i]!=table[b][i]);pairs[i].append((a,b))
    vals=[1]*T;es=[]
    for i,P in enumerate(pairs):
        for e in range(1,len(P)+2):
            nextvals=[v*row[i]**e for v,row in zip(vals,table)]
            if all(nextvals[a]!=nextvals[b] for a,b in P):break
        else:raise AssertionError('no exponent')
        vals=nextvals;es.append(e)
    assert len(set(vals))==T and sum(es)<=k+T*(T-1)//2
    return es


def join_check(add):
    h=len(add);Q=h-1;R=h-2
    # Two identical cores consisting of a hub with one ordinary leaf;
    # add two marked pendant paths at each hub and join them in a ring.
    states=[];B=0
    for x,a,c in product(range(1,h),repeat=3):
        t=add[add[x][a]][c]
        if t==x:continue
        b=add[x][c];d=add[x][a];states.append((a,b,c,d))
        B+=(R+int(b==0))*(R+int(d==0))
    s=40;tab=path_table(h,s);value=F(0)
    for a,b,c,d in states:
        for A,Bb,C,D in states:
            value+=tab[c,Bb]*tab[A,d]*tab[C,b]*tab[a,D]
    assert abs(value-B*B)<F(1,4)
    return B,len(states)


def main():
    checks=0
    for mods in ((4,),(2,2),(6,),(8,),(4,2),(2,2,2),(9,),(3,3),(12,),(3,2,2),(16,),(4,4)):
        add=group(mods);checks+=test_approx(add)
        if len(add)<=9:
            for k in (0,2,3):assert block_count(add,k)==literal_claw(add,k)
        if len(add)==4:print('join',mods,join_check(add))
    print('Fourier-free exact convolution entries',checks,'literal path kernels',check_paths(4))
    rng=random.Random(99)
    for T in range(2,31):
        for _ in range(25):
            table=[]
            while len(table)<T:
                x=tuple(rng.randint(1,20) for _ in range(5))
                if x not in table:table.append(x)
            multiplicities(table)
    print('PASS: 725 positive count tables, marked-claw counts, connectors, polynomial kernels')


if __name__=='__main__':main()
