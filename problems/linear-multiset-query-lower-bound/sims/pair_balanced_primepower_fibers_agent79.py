#!/usr/bin/env python3
"""Exact diagnostics of prime-power fibers. No finite computation is a proof premise."""
from itertools import product
from random import Random
from pair_balanced_signlocks_agent79 import valid, key, deck, even_queries

def levels(f, p, a, M=1):
    n=len(f); assert n==M*p**a
    A=[]
    for j in range(a+1):
        d=M*p**j; sums=[sum(f[x::d])*d for x in range(d)]
        A.append([sums[x%d] for x in range(n)])
    C=[A[0]]+[[x-y for x,y in zip(A[j],A[j-1])] for j in range(1,a+1)]
    return A,C # scaled by n

def graph(f,p,a,M=1):
    n=len(f); A,C=levels(f,p,a,M); active=[j for j in range(a+1) if any(C[j])]
    parent=list(range(a+1))
    def root(j):
        while parent[j]!=j:j=parent[j]
        return j
    owners=[0 if x else None for x in A[0]]
    for j in range(1,a+1):
        new=[]
        for x in range(n):
            if A[j-1][x] and C[j][x]:
                k=owners[x]; assert k is not None
                parent[root(j)]=root(k)
            if not A[j][x]:new.append(None)
            elif not A[j-1][x]:new.append(j)
            else:new.append(owners[x])
        owners=new
    groups={}
    for j in active:groups.setdefault(root(j),[]).append(j)
    blocks=[]
    for G in groups.values():
        q=[sum(C[j][x] for j in G) for x in range(n)]
        assert all(x in (-n,0,n) for x in q)
        blocks.append([x//n for x in q])
    assert all(sum(abs(b[x]) for b in blocks)==abs(f[x]) for x in range(n))
    return list(groups.values()),blocks,C

def compare_signs(f,p,a,M=1):
    n=len(f);groups,blocks,C=graph(f,p,a,M);active=[j for j in range(a+1) if any(C[j])]
    tested=accepted=0
    for e in product((-1,1),repeat=len(active)):
        sig=dict(zip(active,e));t=[sum(sig[j]*C[j][x] for j in active) for x in range(n)]
        ok=all(abs(t[x])==n*abs(f[x]) for x in range(n))
        assert ok==all(len({sig[j] for j in G})==1 for G in groups)
        tested+=1;accepted+=ok
    assert accepted==2**len(groups)
    return tested,len(groups)

def balanced(d,full):
    if full:
        assert d%4==1
        return [0]+[(1,-1,-1,1)[(i-1)%4] for i in range(1,d)]
    assert d>=5
    g=[0]*d;g[1]=g[-1]=1;g[2]=g[-2]=-1;return g

def layer(n,m,d,full):
    g=balanced(d,full)
    return [g[(x//m)%d] if x%m==0 else 0 for x in range(n)]

def witness(p,a,M=1,full=False):
    n=M*p**a
    if not full and p==3:
        blocks=[];c=1
        for j in range(2,a+1):
            m=3**(j-1);d=3*m;g=[0]*d
            g[c]=g[-c%d]=1;g[c+m]=g[-c-m]=-1
            blocks.append([g[x%d] for x in range(n)]);c+=2*m
        if not blocks:blocks=[[int(x!=0) for x in range(n)]]
        return blocks
    step=2 if full and p%4==3 else 1
    start=a%step
    m=M*p**start;blocks=[]
    if m>1:blocks.append([int(x%m!=0) for x in range(n)])
    for j in range(start,a,step):blocks.append(layer(n,M*p**j,p**step,full))
    return blocks

def max_groups(p,a,M,full):
    if M>1:
        assert full
        return 1+(a if p%4==1 else a//2)
    if full and p%4==3:return (a+1)//2
    if p==3 and not full:return max(1,a-1)
    return a

def exhaustive(p,a,M,full):
    n=M*p**a;cache={};count=signs=0;peak=0
    for v in product(*[(1,-1) if full or 2*i==n else (0,1,-1) for i in range(1,n//2+1)]):
        if next((x for x in v if x),0)<0:continue
        f=[0]*n
        for i,x in enumerate(v,1):f[i]=f[-i%n]=x
        assert valid(f)
        t,g=compare_signs(f,p,a,M); signs+=t;peak=max(peak,g);count+=1
        k=key(f);cache[k]=cache.get(k,0)+1
    assert max(cache.values())==2**(max_groups(p,a,M,full)-1)==2**(peak-1)
    return count,signs

def digit(s,p,j):return s//p**j%p

def check_digit(p,a,full,rng):
    n=p**a;g=balanced(p,full);P=[sum(g[:i+1]) for i in range(p)];assert set(P)<=set((-1,0,1))
    blocks=witness(p,a,full=full);b=[0]*n
    for x in range(1,n//2+1):
        if not any(U[x] for U in blocks):b[x]=1;b[-x%n]=-1
    def cross(e,s):
        if s==0 or s==n:return 0
        j=0
        while s%p**(j+1)==0:j+=1
        return 2*e[j]*g[digit(s,p,j)]*sum(e[k]*P[digit(s,p,k)] for k in range(j+1,a))
    diag=[sum(sum(U[i]*U[s-i] for i in range(max(0,s-n+1),min(n-1,s)+1)) for U in blocks) for s in range(n+1)]
    count=literal=0;decks=[]
    for _ in range(8):
        e=[1]+[rng.choice((-1,1)) for _ in range(a-1)];f=[sum(e[j]*blocks[j][x] for j in range(a)) for x in range(n)]
        for s in range(n+1):
            v=sum(f[i]*f[s-i] for i in range(max(0,s-n+1),min(n-1,s)+1));assert v-diag[s]==cross(e,s);count+=1
        if n<=125:
            ori=[(f[i]+b[i]+1)//2 for i in range(1,n)];D=deck(ori);decks.append((e,D))
    for e,D in decks[1:]:
        e0,D0=decks[0]
        for j in even_queries(n-1):assert D[j]==D0[j]
        for j in range(1,n-1):
            L=sum(D[2*j+1][i]-D0[2*j+1][i] for i in (j-1,j+1))
            assert -2*L==cross(e,j)+cross(e,j+1)-cross(e0,j)-cross(e0,j+1)
            literal+=1
    for weights in product((-1,0,1),repeat=a-1):
        s=2+sum(P.index(w)*p**k for k,w in enumerate(weights,1));assert 1<=s<n-1
        for e,_ in decks:
            assert cross(e,s)+cross(e,s+1)==2*(g[2]+g[3])*sum(w*t for w,t in zip(weights,e[1:]))
    return count,literal

def matrix(j):
    A=[[1]]
    for _ in range(j):
        k=len(A)
        A=[r+r+[int(i==h) for h in range(k)] for i,r in enumerate(A)]+[r+[-x for x in r]+[0]*k for r in A]
    return A

def decode(v,j):
    if j==0:assert v[0] in (0,1);return v
    k=len(v)//2;t,b=v[:k],v[k:];z=[(x+y)%2 for x,y in zip(t,b)]
    return decode([(x+y-w)//2 for x,y,w in zip(t,b,z)],j-1)+decode([(x-y-w)//2 for x,y,w in zip(t,b,z)],j-1)+z

def main():
    rng=Random(79);words=signs=ext=rand=conv=literal=mat=0
    for p,a,M,full in ((3,1,1,False),(3,2,1,False),(5,1,1,False),(7,1,1,False),(3,2,1,True),(5,2,1,True),(3,1,2,True),(3,2,2,True),(5,1,4,True)):
        w,s=exhaustive(p,a,M,full);words+=w;signs+=s
    for p in (3,5,7,13):
        for a in range(1,5):
            for M,full in ((1,False),(1,True),(2,True),(4,True)):
                n=M*p**a
                if n>3000:continue
                blocks=witness(p,a,M,full);f=[sum(b[x] for b in blocks) for x in range(n)]
                assert valid(f) and (not full or all(f[1:]));assert len(graph(f,p,a,M)[0])==len(blocks)==max_groups(p,a,M,full);ext+=1
                for _ in range(4):
                    f=[0]*n
                    for x in range(1,n//2+1):f[x]=f[-x%n]=rng.choice((-1,1) if full else (-1,0,1))
                    t,g=compare_signs(f,p,a,M);assert g<=max_groups(p,a,M,full);signs+=t;rand+=1
    for p,a,full in ((5,2,False),(5,3,False),(7,2,False),(5,3,True),(13,2,True)):
        c,l=check_digit(p,a,full,rng);conv+=c;literal+=l
    for j in range(7):
        A=matrix(j);m=len(A[0])
        for _ in range(40):
            x=[rng.randrange(2) for _ in range(m)];v=[sum(t*w for t,w in zip(r,x)) for r in A];assert decode(v,j)==x;mat+=1
    print(f'PASS {words} exhaustive words, {rand} sampled fibers, {signs} exact sign choices, {ext} extremal constructions, {conv} digit coefficients, {literal} literal odd-query identities, {mat} signed-matrix decodes')
if __name__=='__main__':main()
