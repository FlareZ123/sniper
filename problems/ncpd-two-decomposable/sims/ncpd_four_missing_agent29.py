#!/usr/bin/env python3
"""Exact local replay for the residual-score identity and four-zero gluing.
The theorem is analytic; this only exercises concrete Boolean downsets.
"""
from itertools import combinations
from random import Random

def downsets(n):
    ds=[0,1]
    for k in range(n):
        width=1<<k
        ds=[a|(b<<width) for a in ds for b in ds if b&a==b]
    return ds

def members(mask):
    while mask:
        l=mask&-mask
        yield l.bit_length()-1
        mask-=l

def mu_values(I):
    # Upper-zeta inversion of 1_I, independently from direct alternating sum.
    m={x:1 for x in I}
    for x in sorted(I,key=int.bit_count,reverse=True):
        m[x]-=sum(m[y] for y in I if y!=x and y&x==x)
    return m

def minima(Z,x):
    a=[]
    for z in sorted(Z,key=int.bit_count):
        if z!=x and z&x==x and not any(w&z==w for w in a):a.append(z)
    return a

def graph(I,z):
    return [(i,j) for i,j in combinations(range(len(z)),2) if z[i]|z[j] in I]

def pseudoforest(k,edges):
    left=set(range(k))
    while left:
        C={left.pop()}
        while True:
            D={j for i,j in edges if i in C}|{i for i,j in edges if j in C}|C
            if D==C:break
            C=D
        if sum(i in C and j in C for i,j in edges)>len(C):return False
        left-=C
    return True

def qualifies(I,zeros):
    for x in I:
        z=minima(zeros,x);e=graph(I,z)
        if not pseudoforest(len(z),e) and not (len(z)==4 and len(e)<6):return False
    return True

def e(A):return sum(1 if x.bit_count()%2==0 else -1 for x in A)

def audit(I):
    if not I:return None
    mu=mu_values(I);zeros=[x for x in I if mu[x]==0];z=minima(zeros,0)
    if len(z)!=4:return None
    g=graph(I,z)
    if len(g)==6:return None
    missing=next((i,j) for i,j in combinations(range(4),2) if (i,j) not in g)
    z=[z[i] for i in range(4) if i not in missing]+[z[i] for i in missing]
    U={x for x in I if any(x&w==w for w in z)};R=I-U
    C={}
    t={}
    unions={}
    for m in range(16):
        Z=0
        for i in range(4):
            if m>>i&1:Z|=z[i]
        unions[m]=Z
        C[m]={x for x in I if x|Z in I}
        t[m]=e({x for x in I if x&Z==Z})
    s={m:e(C[m]&R) for m in C}
    for m in range(1,16):
        assert e(C[m])==0
        assert s[m]==sum((-1)**l.bit_count()*t[l] for l in range(1,16) if unions[m]&unions[l]==unions[m])
    for i in range(4):
        assert sum((-1)**(m.bit_count()+1)*s[m] for m in range(1,16) if m>>i&1)==0
    assert s[4]-s[5]-s[6]+s[7]==0 and s[8]-s[9]-s[10]+s[11]==0
    # Guarded abstract states with actual zero-region set and residual score.
    E=sum(x.bit_count()%2==0 for x in R);O=len(R)-E
    def check(a):
        A,q=a
        assert A<=U and -O<=q<=E
        return a
    def add(a,b):
        assert not a[0]&b[0]
        return check((a[0]|b[0],a[1]+b[1]))
    def sub(a,b):
        assert b[0]<=a[0]
        return check((a[0]-b[0],a[1]-b[1]))
    if mu[0]!=0:
        # Singleton reconfiguration strips all residuals.
        S={m:(C[m]&U,0) for m in C}
    else:
        S={m:(C[m]&U,s[m]) for m in C}
    P=sub(S[1],S[9]);Q=S[11];W=sub(S[8],S[10])
    T=sub(S[2],S[6]);V=sub(S[4],S[5]);D=sub(S[3],S[7])
    A=add(add(P,Q),W);B=add(T,V);result=add(A,sub(B,D))
    assert result[0]==U
    if mu[0]==0:
        assert A[1]==s[1] and B[1]==s[2]-s[7]
        assert result[1]==E-O
    return (len(g),mu[0]==0,qualifies(I,zeros),tuple(sorted(I)),tuple(z))

def main():
    stats={};example={};checked=0
    def consume(I):
        nonlocal checked
        checked+=1
        a=audit(I)
        if a:
            key=a[:3];stats[key]=stats.get(key,0)+1;example.setdefault(key,a[3:])
    for n in range(6):
        for mask in downsets(n):consume(set(members(mask)))
    rng=Random(2952)
    for _ in range(3000):
        n=rng.randrange(6,10);I=set()
        for __ in range(rng.randrange(3,14)):
            x=rng.randrange(1<<n);y=x
            while True:
                I.add(y)
                if y==0:break
                y=(y-1)&x
        consume(I)
    print('downsets checked',checked,'four-zero missing-edge local cases',sum(stats.values()))
    for k in sorted(stats):print(k,stats[k], 'first',example[k] if k[0]==5 and k[1] else '')
    I=set()
    for facet in (21,22,25,26,28):
        x=facet
        while True:
            I.add(x)
            if x==0:break
            x=(x-1)&facet
    mu=mu_values(I);zeros=[x for x in I if mu[x]==0]
    z=minima(zeros,0);g=graph(I,z)
    assert set(z)=={1,2,4,8} and len(g)==5 and mu[0]==0
    assert qualifies(I,zeros)
    for i in range(4):
        N=[j for j in range(4) if j!=i and tuple(sorted((i,j))) in g]
        if any(tuple(sorted((j,k))) not in g for j,k in combinations(N,2)):continue
        assert any({x for x in I if x|z[i] in I and x|z[j] in I}!={x for x in I if x|z[i]|z[j] in I} for j in N)
    print('strictness example PASS; no star-simplicial vertex')
    print('PASS')
if __name__=='__main__':main()
