#!/usr/bin/env python3
"""Independent Agent140 support-family/CSP audit and literal k=5 witness."""
from collections import Counter
from itertools import combinations, permutations
from fractions import Fraction
from math import factorial

def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b

def packing(words,n,k,expected):
    E=[tuple(map(int,w)) for w in words.split()]
    assert len(E)==expected
    assert len({frozenset(e) for e in E})==len(E)
    assert all(len(e)==k==len(set(e)) and set(e)<=set(range(n)) for e in E)
    for a,b in combinations(E,2):
        assert any(x in b and y in b and b.index(x)>b.index(y)
                   for x,y in combinations(a,2))
    hits=0
    for p in permutations(range(n)):
        pos={v:i for i,v in enumerate(p)}
        c=sum(all(pos[x]<pos[y] for x,y in zip(e,e[1:])) for e in E)
        assert c<=1
        hits+=c
    assert hits==expected*factorial(n)//factorial(k)
    print("literal packing",k,n,expected,"orders",factorial(n),"covered",hits)

def support_certificate():
    S=[s for s in range(256) if s.bit_count()==4]
    adj=[sum(1<<j for j,b in enumerate(S) if i!=j and (a&b).bit_count()>=2)
         for i,a in enumerate(S)]
    hist=Counter(); counts=Counter(); survivors=set()
    nodes=0
    def examine(R):
        hist[len(R)]+=1
        for C in combinations(sorted(S[i] for i in R),13):
            counts["subsets"]+=1
            d=Counter(); co=Counter(); U=0
            for m in C:
                U|=m
                d.update(bits(m))
                co.update(combinations(bits(m),2))
            if min(d.values())<4:
                counts["degree"]+=1
            elif max(co.values())>6:
                counts["paircap"]+=1
            else:
                assert U.bit_count()==6
                counts["six"]+=1
                survivors.add(C)
    def bk(R,P,X):
        nonlocal nodes
        nodes+=1
        if len(R)+P.bit_count()<13: return
        if not(P|X):
            examine(R)
            return
        u=max(bits(P|X),key=lambda a:(P&adj[a]).bit_count())
        for v in bits(P&~adj[u]):
            b=1<<v
            bk(R+[v],P&adj[v],X&adj[v])
            P^=b
            X|=b
    i=S.index(15)
    bk([i],adj[i],0)
    assert hist=={14:728,15:12,17:17}
    assert counts=={"subsets":51912,"degree":50944,"paircap":338,"six":630}
    assert len(survivors)==630
    print("support certificate",nodes,dict(hist),dict(counts))

def orient_csp(missing):
    S=[s for s in range(64) if s.bit_count()==4 and s not in missing]
    P=[list(permutations(bits(s))) for s in S]
    N=len(S)
    allowed={}
    for i,j in permutations(range(N),2):
        allowed[i,j]=[
            sum(1<<v for v,b in enumerate(P[j])
                if any(x in b and y in b and b.index(x)>b.index(y)
                       for x,y in combinations(a,2)))
            for a in P[i]]
    nodes=dead=changes=0
    def solve(D):
        nonlocal nodes,dead,changes
        nodes+=1
        while True:
            changed=False
            for i,j in permutations(range(N),2):
                new=sum(1<<a for a in bits(D[i]) if allowed[i,j][a]&D[j])
                if not new:
                    dead+=1
                    return False
                if new!=D[i]:
                    changes+=1
                    D[i]=new
                    changed=True
            if not changed: break
        if all(x.bit_count()==1 for x in D): return True
        i=min((i for i in range(N) if D[i].bit_count()>1),key=lambda i:D[i].bit_count())
        for a in bits(D[i]):
            child=D.copy()
            child[i]=1<<a
            if solve(child): return True
        return False
    assert not solve([(1<<24)-1]*N)
    print("orientation CSP",missing,"nodes",nodes,"dead",dead,"revisions",changes)

def delta(k):
    s=Fraction(0)
    for j in range(k+1):
        a=Fraction((-2)**j,factorial(j))
        for i in range(j): a*=Fraction(k-j+1+2*i,k+1+i)
        s+=a
    return s

def poly_add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c

def poly_mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def product(factors):
    a=[1]
    for b in factors: a=poly_mul(a,b)
    return a

def arithmetic():
    expected=[Fraction(1,6),Fraction(2,15),Fraction(23,168),
              Fraction(1027,7560),Fraction(7523,55440),
              Fraction(73279,540540),Fraction(35155363,259459200)]
    assert [delta(k) for k in range(2,9)]==expected
    D=product([[i,1] for i in range(1,10)])
    C=[-2*factorial(9)*x for x in D]
    for j in range(10):
        p=product([[1-j+2*i,1] for i in range(j)]+[[i,1] for i in range(j+1,10)])
        c=15*factorial(9)//factorial(j)*(-2)**j
        C=poly_add(C,[c*x for x in p])
    assert C==[179005075200,111762927360,40681854720,12386173440,
               3381194880,708301440,102574080,9596160,501120,9600]
    # Poisson polynomial transforms of the first three Taylor coefficients.
    P=[[0,Fraction(-1,2),Fraction(-1,2)],
       [0,Fraction(-1,4),Fraction(-1,8),Fraction(1,4),Fraction(1,8)],
       [0,0,Fraction(1,24),Fraction(1,16),Fraction(-1,48),
        Fraction(-1,16),Fraction(-1,48)]]
    T=[[1]]
    for n in range(1,7):
        a=T[-1]; b=[0]*(len(a)+1)
        for i,v in enumerate(a):
            b[i+1]+=v
            b[i]+=i*v
        T.append(b)
    def poisson(p):
        return sum(c*sum(v*(-2)**i for i,v in enumerate(T[j])) for j,c in enumerate(p))
    assert [poisson(p) for p in P]==[0,0,Fraction(2,3)]
    print("exact projection arithmetic and cubic asymptotic coefficients PASS")

if __name__=="__main__":
    packing("0123 5432 5341 5213 4231 3540 3052 2451 1450 1204 1025 0314",6,4,12)
    support_certificate()
    orient_csp([60,58])
    orient_csp([60,51])
    packing("""
60523 17504 56412 53140 45312 27041 51632 71532 60275 27430
10657 54617 36540 10725 56014 06125 62403 24736 71263 01623
06271 34520 20763 45236 03164 24567 51364 63057 72416 02641
13705 42570 23075 02746 35476 43750 37104 74251 65074 47321
74352
""",8,5,41)
    arithmetic()
