#!/usr/bin/env python3
"""Independent exact check of Agent28's fixed-k=3 classification.
Coordinate gauge for central C2 extensions, full-table canonicalization
under ordered generating pairs, Bron--Kerbosch enumeration of maximal
independent sets. Large semidirect obstructions use checked packings.
"""
from itertools import combinations, product
from random import Random
import json

def insert(v,piv):
    while v:
        i=(v&-v).bit_length()-1
        if i not in piv:piv[i]=v;return True
        v^=piv[i]
    return False

def cocycle_tables(T):
    n=len(T);coords=list(product(range(1,n),repeat=2));k=len(coords)
    pos={p:i for i,p in enumerate(coords)}
    def bit(a,b):return 1<<pos[a,b] if (a,b) in pos else 0
    eq={}
    for a,b,c in product(range(1,n),repeat=3):
        insert(bit(a,b)^bit(T[a][b],c)^bit(b,c)^bit(a,T[b][c]),eq)
    # Coordinate gauges: select independent evaluations of delta g.
    # Setting these coordinates to zero meets each class exactly once.
    gauge={}
    for i,(a,b) in enumerate(coords):
        row=((1<<a)^(1<<b)^(1<<T[a][b]))&~1
        if insert(row,gauge):assert insert(1<<i,eq),(n,i)
    pivots=sorted(eq,reverse=True);basis=[]
    for i in range(k):
        if i in eq:continue
        f=1<<i
        for j in pivots:
            if (eq[j]&f).bit_count()%2:f^=1<<j
        assert all((f&r).bit_count()%2==0 for r in eq.values())
        basis.append(f)
    for coeff in range(1<<len(basis)):
        f=0
        for i,b in enumerate(basis):
            if coeff>>i&1:f^=b
        yield tuple(tuple(2*T[a//2][b//2]+(((a^b)&1)^bool(f&bit(a//2,b//2))) for b in range(2*n)) for a in range(2*n))

def invs(T):return [row.index(0) for row in T]
def canonical(T):
    n=len(T);iv=invs(T);best=None
    for a in range(1,n):
        for b in range(1,n):
            if a==b:continue
            steps=(a,b,iv[a],iv[b]);order=[0];idx={0:0}
            for x in order:
                for g in steps:
                    y=T[x][g]
                    if y not in idx:idx[y]=len(order);order.append(y)
            if len(order)!=n:continue
            key=tuple(idx[T[x][y]] for x in order for y in order)
            if best is None or key<best:best=key
    return best

def graph(T,x,y):
    I=invs(T);A=(0,x,y);D={T[I[a]][b] for a,b in product(A,repeat=2)}
    return [sum(1<<T[d][v] for d in D) for v in range(len(T))]

def sizes(N,stop=2):
    n=len(N);full=(1<<n)-1;adj=[full^m for m in N];results=set()
    def bk(P,X,k):
        if len(results)>=stop:return
        if not (P|X):results.add(k);return
        u=max((i for i in range(n) if (P|X)>>i&1),key=lambda i:(P&adj[i]).bit_count())
        C=P&~adj[u]
        while C and len(results)<stop:
            b=C&-C;i=b.bit_length()-1
            bk(P&adj[i],X&adj[i],k+1)
            P^=b;X|=b;C^=b
    bk(adj[0],0,1);assert results
    return results

def stable(T):
    I=invs(T)
    for x,y in combinations(range(1,len(T)),2):
        a=sizes(graph(T,x,y));b=sizes(graph(T,I[x],I[y]))
        if len(a)>1 or len(b)>1 or a!=b:return False
    return True

def cyclic(n):return tuple(tuple((a+b)%n for b in range(n)) for a in range(n))
def direct(A,B):
    m=len(B);n=len(A)*m
    return tuple(tuple(m*A[a//m][b//m]+B[a%m][b%m] for b in range(n)) for a in range(n))
def semidirect(m,n,s):return tuple(tuple(n*((a//n+pow(s,a%n,m)*(b//n))%m)+(a+b)%n for b in range(m*n)) for a in range(m*n))
def d8q8(q):return tuple(tuple(2*((a//2+(-1 if a%2 else 1)*(b//2)+(2 if q and a%2 and b%2 else 0))%4)+(a+b)%2 for b in range(8)) for a in range(8))
def swapC4():
    def swap(x):return ((x&1)<<1)|(x>>1)
    return tuple(tuple(4*((a//4)^(swap(b//4) if a%2 else b//4))+(a+b)%4 for b in range(16)) for a in range(16))
def check_central():
    source=[direct(cyclic(2),cyclic(2))]
    expected={8:[direct(cyclic(4),cyclic(2)),d8q8(False),d8q8(True)],16:[semidirect(4,4,3),swapC4(),semidirect(8,2,3)],32:[]}
    expected_counts={8:(8,3,3),16:(20,8,3),32:(28,12,0)};report=[]
    for n in (8,16,32):
        classes={};nc=0
        for T in source:
            for E in cocycle_tables(T):
                nc+=1;I=invs(E)
                assert all(E[I[i]][i]==0 for i in range(n))
                assert all(E[E[a][b]][c]==E[a][E[b][c]] for a,b,c in product(range(n),repeat=3))
                key=canonical(E)
                if key is not None:classes[key]=E
        good={key:E for key,E in classes.items() if stable(E)}
        for key,E in classes.items():
            if key not in good:
                assert any(len(sizes(graph(E,x,y)))>1 for x,y in combinations(range(1,n),2))
        counts=(nc,len(classes),len(good));assert counts==expected_counts[n],counts
        assert set(good)=={canonical(E) for E in expected[n]}
        report.append([n,*counts]);print('central',report[-1],flush=True)
        source=list(good.values())
    return report

def check_packing(N,B):
    B=set(B)
    assert all(B.intersection(N[v])=={v} for v in B)
    assert set().union(*(set(N[v]) for v in B))==set(range(len(N)))

def verify_abelian():
    cases=[(4,4),(5,5),(2,6),(3,6),(2,8),(7,7),(11,11)];results=[]
    for m,n in cases:
        T=direct(cyclic(m),cyclic(n));N=graph(T,n,1)
        if m<7:s=sizes(N);assert len(s)>1
        else:
            B=[x*n+y for x,y in product(range(m),range(n)) if (x-y)%m in ([0,3] if m==7 else [0,3,6])]
            C=[x*n+y for x,y in product(range(m),range(n)) if (x+3*y)%m in ([0] if m==7 else [0,4])]
            sets=[{j for j in range(len(N)) if v>>j&1} for v in N]
            for b in (B,C):check_packing(sets,b)
            s={len(B),len(C)};assert len(s)>1
        results.append([m,n,*sorted(s)])
    for n in range(3,13):assert stable(cyclic(n))==(n in {3,4,5,6,7,8,11})
    assert stable(direct(cyclic(3),cyclic(3)))
    assert stable(direct(cyclic(2),cyclic(2)))
    assert stable(direct(cyclic(4),cyclic(2)))
    print('abelian',results,flush=True);return results

def verify_small_obstructions():
    UT=tuple(tuple(9*((a//9+b//9)%3)+3*((a//3%3+b//3%3)%3)+(a%3+b%3+(a//9)*(b//3%3))%3 for b in range(27)) for a in range(27))
    def rot(x,y,i):
        for _ in range(i):x,y=-y%3,x
        return x,y
    def mul(a,b):
        u,v=a//4//3,a//4%3;x,y=rot(b//4//3,b//4%3,a%4)
        return 4*(3*((u+x)%3)+(v+y)%3)+(a+b)%4
    R=tuple(tuple(mul(a,b) for b in range(36)) for a in range(36));results=[]
    for T,a,b in [(UT,6,18),(semidirect(3,4,2),3,8),(R,3,8),(direct(cyclic(3),semidirect(3,2,2)),1,16)]:
        s=sizes(graph(T,a,b));assert len(s)>1,(len(T),a,b,s)
        results.append([len(T),a,b,*sorted(s)])
    print('small obstructions',results,flush=True);return results

def semidirect_witness(r,p,poly):
    d=len(poly);m=r**d
    def digits(x):
        z=[]
        for _ in range(d):z.append(x%r);x//=r
        return z
    def encode(z):return sum(a*r**i for i,a in enumerate(z))
    def plus(x,y):return encode([(a+b)%r for a,b in zip(digits(x),digits(y))])
    def neg(x):return encode([(-a)%r for a in digits(x)])
    def timesX(x):
        z=digits(x);lead=z.pop();z=[0]+z
        return encode([(a-lead*b)%r for a,b in zip(z,poly)])
    act=[list(range(m))]
    for _ in range(p):act.append([timesX(x) for x in act[-1]])
    assert act[-1]==act[0] and act[1]!=act[0]
    assert all(pow(r,i,p)!=1 for i in range(1,d)) and pow(r,d,p)==1
    def mul(a,b):
        x,i=divmod(a,p);y,j=divmod(b,p)
        return p*plus(x,act[i][y])+(i+j)%p
    def inv(a):
        x,i=divmod(a,p);return p*neg(act[-i%p][x])+(-i)%p
    A=(0,p,1);D={mul(inv(a),b) for a,b in product(A,repeat=2)}
    N=[{mul(d,v) for d in D} for v in range(m*p)]
    assert all(mul(inv(v),v)==mul(v,inv(v))==0 for v in range(m*p))
    sizes_seen={}
    for seed in range(100):
        order=list(range(m*p));Random(41000+seed).shuffle(order)
        B=[];covered=set()
        for v in order:
            if v not in covered:B.append(v);covered.update(N[v])
        check_packing(N,B);sizes_seen[len(B)]=seed
        if len(sizes_seen)>1:break
    assert len(sizes_seen)>1,(r,p)
    return [r,p,m*p,sorted(sizes_seen.items())]

def verify_frobenius():
    cases=[(2,3,[1,1]),(7,3,[3]),(11,5,[2]),(2,5,[1]*4),(2,7,[1,1,0]),(2,11,[1]*10),(3,5,[1]*4),(3,7,[1]*6),(3,11,[2,2,1,2,0])]
    results=[semidirect_witness(*x) for x in cases]
    print('Frobenius',results,flush=True);return results

if __name__=='__main__':
    out={'abelian':verify_abelian(),'central':check_central(),'small':verify_small_obstructions(),'Frobenius':verify_frobenius()}
    print(json.dumps(out,sort_keys=True))
