"""Finite diagnostics for partial principal Schur contraction; no external dependencies."""
from itertools import combinations
from random import Random
from functools import reduce
from operator import xor

def dot(x,y): return (x & y).bit_count() & 1
def mv(A,x): return sum(dot(row,x)<<i for i,row in enumerate(A))
def diag(A): return sum(((row>>i)&1)<<i for i,row in enumerate(A))
def restrict(x,I): return sum(((x>>j)&1)<<i for i,j in enumerate(I))
def sub(A,I): return [restrict(A[i],I) for i in I]
def inverse(A):
    n=len(A); a=[x|(1<<(i+n)) for i,x in enumerate(A)]
    for i in range(n):
        p=next((j for j in range(i,n) if a[j]>>i&1),None)
        if p is None: return None
        a[i],a[p]=a[p],a[i]
        for j in range(n):
            if j!=i and a[j]>>i&1: a[j]^=a[i]
    return [x>>n for x in a]
def generalized_inverse(A):
    n=len(A)
    for r in range(n,-1,-1):
        for J in combinations(range(n),r):
            R0=inverse(sub(A,J))
            if R0 is not None:
                R=[0]*n
                for i,j in enumerate(J):
                    R[j]=sum(((R0[i]>>a)&1)<<b for a,b in enumerate(J))
                assert all(mv(A,mv(R,mv(A,x)))==mv(A,x) for x in range(1<<n))
                assert all(mv(R,mv(A,mv(R,x)))==mv(R,x) for x in range(1<<n))
                return R
def parity(B,S): return [sum(B[i][j] for j in S if i!=j)&1 for i in S]
def good(p): return len(set(p))==1
def trial(rng,k,classes,n_resid,m):
    Q=[0]*k
    for i in range(k):
        for j in range(i,k):
            b=rng.randrange(2); Q[i]|=b<<j
            if i!=j: Q[j]|=b<<i
    v=[]; orbits=len(classes)+n_resid
    b=[[0]*orbits for _ in range(orbits)]
    for i,j in combinations(range(orbits),2): b[i][j]=rng.randrange(2); b[j][i]=b[i][j]^1
    for o,g in enumerate(classes):
        q=rng.randrange(1<<k); v.extend([(o,g,q,0),(o,g,q,1<<g)])
    for o in range(len(classes),orbits): v.append((o,None,rng.randrange(1<<k),0))
    n=len(v); B=[[0]*n for _ in v]
    for i,j in combinations(range(n),2):
        oi,gi,qi,si=v[i]; oj,gj,qj,sj=v[j]
        x=rng.randrange(2) if oi==oj else b[oi][oj]^dot(si,qj)^dot(qi,sj)^dot(si,mv(Q,sj))
        B[i][j]=x; B[j][i]=x^1
    checked=0
    for Ibits in range(1<<k):
        I=[g for g in range(k) if Ibits>>g&1]; M=sub(Q,I); R=generalized_inverse(M)
        K=[z for z in range(1<<len(I)) if mv(M,z)==0]
        reps=[i for i,(o,g,q,s) in enumerate(v) if not(g in I and s)]
        rep={i:(i-1 if v[i][1] in I and v[i][3] else i) for i in range(n)}
        u={i:restrict(v[i][2]^mv(Q,v[i][3]),I) for i in reps}
        T={z:[[B[i][j]^(dot(u[i],mv(R,u[j]))^dot(u[i]^u[j],z)) if i!=j else 0 for j in reps] for i in reps] for z in K}
        counts={}
        for S in combinations(range(n),m):
            ell=reduce(xor,(v[i][2] for i in S),0); C=reduce(xor,(v[i][3] for i in S),0)
            d=ell^mv(Q,C)^diag(Q)
            f=parity(B,S)
            for i,j in combinations(range(m),2):
                if v[S[i]][0]==v[S[j]][0]:
                    assert f[i]^f[j]==1^((d>>v[S[i]][1])&1)
            if d&Ibits: continue
            if len({rep[i] for i in S})!=m:
                assert not good(f); continue
            Sc=tuple(sorted(rep[i] for i in S)); U=reduce(xor,(u[i] for i in Sc),0); c=restrict(C,I)
            assert mv(M,c)==U^diag(M)
            z=c^mv(R,U^diag(M)); assert z in K
            Fc=parity(T[z],[reps.index(i) for i in Sc])
            assert f==Fc,(Q,I,S,d,f,Fc)
            h=len({v[i][1] for i in Sc if v[i][1] in I})
            t=sum(v[i][1] in I for i in Sc)
            counts[(Sc,z)]=counts.get((Sc,z),0)+1
            assert counts[(Sc,z)]<=2**(t-h)
            checked+=1
        for (Sc,z),c in counts.items():
            h=len({v[i][1] for i in Sc if v[i][1] in I}); t=sum(v[i][1] in I for i in Sc)
            assert c==2**(t-h)
    return checked
if __name__=='__main__':
    rng=Random(551213)
    checked=0
    for _ in range(100):
        k=rng.randrange(1,6); classes=[rng.randrange(k) for _ in range(rng.randrange(2,5))]
        n_resid=rng.randrange(1,4); n=2*len(classes)+n_resid
        m=rng.choice([x for x in (3,5,7) if x<=n])
        checked+=trial(rng,k,classes,n_resid,m)
    print('100 seeded hosts; exact feasible lifted row vectors checked:',checked)
