#!/usr/bin/env python3
"""Literal independent checks of path-radical identity and form prefix DP."""
import itertools,random
from agent18_path_radical_bound import form_dp

def rank(rows):
    p={}
    for x in rows:
        while x:
            i=x.bit_length()-1
            if i in p:x^=p[i]
            else:p[i]=x;break
    return len(p)
def parity(x):return x.bit_count()&1
def apply(A,x):return sum(parity(r&x)<<i for i,r in enumerate(A))
def transpose(A,n=None):
    if n is None:n=len(A)
    return [sum((r>>i&1)<<j for j,r in enumerate(A)) for i in range(n)]
def mul(A,B):
    Bt=transpose(B,len(B));return [sum(parity(r&s)<<j for j,s in enumerate(Bt)) for r in A]
def dot(x,y):return parity(x&y)
def matrix(n,pi,delta):
    pos=[0]*n
    for i,j in enumerate(pi):pos[j]=i
    D=[0]*n
    for i in range(n):
        D[i]|=(delta>>i&1)<<i
        for j in range(i+1,n):
            x=int(pos[i]>pos[j])^((i^j)&1)
            D[i]|=x<<j;D[j]|=x<<i
    return D

def test_match(n,pi,delta):
    D=matrix(n,pi,delta);X=[(1<<i)^(1<<((i+1)%n)) for i in range(n)]
    Y=[(1<<pi[i])^(1<<pi[(i+1)%n]) for i in range(n)]
    B=mul(mul(X,D),transpose(Y));G=[[] for _ in range(2*n)]
    pos=[0]*n
    for i,v in enumerate(pi):pos[v]=i
    for v in range(n):
        ee=[(v-1)%n,v];ff=[(pos[v]-1)%n,pos[v]]
        if delta>>v&1:ff.reverse()
        for i,j in zip(ee,ff):G[i].append(n+j);G[n+j].append(i)
    BB=[sum((G[i].count(n+j)&1)<<j for j in range(n)) for i in range(n)]
    assert B==BB
    seen=set();c=e=0
    for v in range(2*n):
        if v in seen:continue
        q=[v];seen.add(v);k=0
        for x in q:
            k+=int(x<n)
            for y in G[x]:
                if y not in seen:seen.add(y);q.append(y)
        c+=1;e+=int(k%2==0)
    assert rank(B)==n-c
    assert rank(mul(transpose(B),B))==n-c-e
    J=[sum(1<<j for j in [i-1,i+1] if 0<=j<n) for i in range(n)]
    d=rank(D);rho=d-rank(mul(mul(D,J),D))
    assert 0<=rho<=min(d,n-d,d-n+c+e+2)

if __name__=='__main__':
    for n in [2,4,6]:
        C=0
        for pi in itertools.permutations(range(n)):
            for delta in range(1<<n):test_match(n,pi,delta);C+=1
        print('matching/path exhaustive',n,C,flush=True)
    rng=random.Random(18)
    for n in [8,12,20,30]:
        for z in range(200):
            pi=list(range(n));rng.shuffle(pi);test_match(n,pi,rng.randrange(1<<n))
        print('matching/path random',n,200,flush=True)
    for d in range(1,8):
        for z in range(50):
            h=[rng.randrange(1<<d) for _ in range(d)];ht=transpose(h)
            rho=d-rank([a^b for a,b in zip(h,ht)])
            C=form_dp(d,rho,rank(h))
            states={frozenset([0]):1}
            for i in range(min(3,(d+rho)//2)+1):
                counts={}
                for S,c in states.items():
                    f=rank([apply(h,x) for x in S]+[apply(ht,x) for x in S]);counts[f]=counts.get(f,0)+c
                assert all(v<=C[i].get(f,0) for f,v in counts.items()),(d,h,i,counts,C[i])
                E={}
                for S,c in states.items():
                    for x in range(1,1<<d):
                        if x in S or dot(x,apply(h,x)):continue
                        if any(dot(y,apply(h,x)) or dot(x,apply(h,y)) for y in S):continue
                        T=S|frozenset(x^y for y in S);E[T]=E.get(T,0)+c
                states=E
        print('form DP random',d,50,flush=True)
