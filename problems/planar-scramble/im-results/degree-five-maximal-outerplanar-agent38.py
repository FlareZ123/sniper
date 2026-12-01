from fractions import Fraction as Q
from itertools import product
import random


def edge(E,u,v):
    assert u!=v
    E.add(tuple(sorted((u,v))))


def square(n):
    return {(i,i+k) for i in range(n) for k in (1,2) if i+k<n}


def attach(E,a,b,j,n):
    p=[a,b]+list(range(n,n+j-2))
    for i,k in square(j): edge(E,p[i],p[k])
    return p,n+j-2


def graph5(m,j):
    # Labels of A_i, B_i, C_i are 1+3i, 2+3i, 3+3i.
    E={(0,1)}; p=[]; n=3*m+2
    for i in range(m):
        a,b,c=1+3*i,2+3*i,3+3*i
        for u,v in [(c-3,b),(a,b),(a,c),(b,c),(a,a+3),(c,a+3)]: edge(E,u,v)
        q,n=attach(E,c,b,j,n); p.append(q)
    layers=[[0]]+[[1+3*i,2+3*i,3+3*i]+p[i][2:] for i in range(m)]+[[3*m+1]]
    assert len(E)==2*n-3
    return E,p,layers,n


def graph7(m,j):
    E=square(m); p=[None]*m; n=m
    for k in range(1,m-1): p[k],n=attach(E,k-1,k+1,j,n)
    layers=[[k]+([] if p[k] is None else p[k][2:]) for k in range(m)]
    assert len(E)==2*n-3
    return E,p,layers,n


def adj(E,n):
    A=[[] for _ in range(n)]
    for u,v in E: A[u].append(v); A[v].append(u)
    return A


def lap(A,f): return [sum(f[v]-f[w] for w in N) for v,N in enumerate(A)]


def solve(A,b):
    M=[list(map(Q,row))+[Q(rhs)] for row,rhs in zip(A,b)]; n=len(M)
    for k in range(n):
        i=next(i for i in range(k,n) if M[i][k]); M[k],M[i]=M[i],M[k]
        a=M[k][k]; M[k]=[x/a for x in M[k]]
        for i in range(n):
            if i!=k:
                a=M[i][k]; M[i]=[x-a*y for x,y in zip(M[i],M[k])]
    return [r[-1] for r in M]


def test_conductance():
    t=s=1
    for j in range(2,26):
        A=adj(square(j),j)
        u=solve([[len(A[v]) if v==w else -(w in A[v]) for w in range(2,j)] for v in range(2,j)], [int(0 in A[v]) for v in range(2,j)])
        f=[Q(1),Q(0)]+u
        assert lap(A,f)[0]==Q(t,s)
        t,s=2*t+s,t+s


def test_rank():
    checks=0
    for j in range(3,19):
        A=adj(square(j),j)
        D=[1,3,1]+[0]*(j-3)
        for t in range(2,j):
            f=[-min(max(i-1,0),t-1) for i in range(j)]
            B=[x-y for x,y in zip(D,lap(A,f))]
            assert min(B)>=0 and B[t]>=1; checks+=1
        for m in range(1,13):
            E,p,layers,n=graph5(m,j); A=adj(E,n)
            assert max(map(len,A))<=5 and n==m*(j+1)+2
            D=[0]*n
            for u in range(3*m+2): D[u]=1
            for q in p: D[q[1]]=3; D[q[2]]=1
            assert sum(D)==6*m+2
            for q in p:
                for t in range(2,j):
                    f=[0]*n
                    for i,u in enumerate(q): f[u]=-min(max(i-1,0),t-1)
                    B=[x-y for x,y in zip(D,lap(A,f))]
                    assert min(B)>=0 and B[q[t]]>=1; checks+=1
    return checks


def runs(F):
    for sign in (-1,1):
        i=0
        while i<len(F):
            if sign*F[i]<=0: i+=1; continue
            a=i
            while i<len(F) and sign*F[i]>0: i+=1
            yield sign,a,i-1


def windows_bound(dirty,both,L):
    # Pair indices 0..L-3. Return cluster bound and detect forbidden pattern.
    K=set(range(max(0,L-2))); covered=set(); bound=0; bad=False
    groups=[]
    for c in sorted(dirty):
        if groups and c-groups[-1][-1]<=2: groups[-1].append(c)
        else: groups.append([c])
    for G in groups:
        W=set(range(G[0]-2,G[-1]+1)) & K
        B=2*len(G)+len(set(G)&both)
        if len(W)>B: bad=True
        if 0 in G: assert len(W)<=B-1 or not K
        covered|=W; bound+=B
    return covered,bound,bad


def test_patterns():
    checks=0
    for L in range(3,11):
        for pattern in product(range(3),repeat=L):
            dirty={i for i,x in enumerate(pattern) if x}; both={i for i,x in enumerate(pattern) if x==2}
            W,B,bad=windows_bound(dirty,both,L)
            if not bad: assert len(W)<=B
            checks+=1
    return checks


def test_currents():
    rng=random.Random(381); checks=0; clean_pairs=0
    j=12; S=1; T=1
    for _ in range(2,j): T,S=2*T+S,T+S
    for which in (5,7):
        for m in range(6,23):
            E,p,layers,n=(graph5(m,j) if which==5 else graph7(m,j)); A=adj(E,n)
            for _ in range(180):
                f=[0]*n
                for v in range(3*m+2 if which==5 else m): f[v]=rng.randrange(-2,3) if rng.random()<.30 else 0
                for q in p:
                    if q is None: continue
                    k=rng.choice(q[:2]); f[q[2]:q[2]+j-2]=[f[k]]*(j-2)
                Lf=lap(A,f); D=[max(x,0) for x in Lf]; R=[max(-x,0) for x in Lf]
                for _ in range(rng.randrange(4)):
                    u=rng.randrange(n); D[u]+=1; R[u]+=1
                if sum(D)>=S: continue
                X=[sum(D[u] for u in Q) for Q in layers]; Y=[sum(R[u] for u in Q) for Q in layers]
                F=[]; z=0
                for x,y in zip(X,Y): z+=x-y; F.append(z)
                assert F[-1]==0
                if which==5:
                    clean=[x==y==0 for x,y in zip(X,Y)]
                    for i in range(m-1):
                        if clean[i+1] and clean[i+2]:
                            delta=f[3+3*i]-f[3*i]
                            assert 3*F[i+1]==8*delta
                            assert 3*(f[3+3*(i+1)]-f[3+3*i])==-delta
                            clean_pairs+=1
                    for i in range(m-2):
                        if all(clean[i+1:i+4]): assert F[i+1]==F[i+2]==0
                else:
                    dirty=[False if q is None else any(D[u] or R[u] for u in q[2:]) for q in p]
                    both=[False if q is None else any(D[u] for u in q[2:]) and any(R[u] for u in q[2:]) for q in p]
                    for k in range(m-2):
                        if not any(dirty[k:k+3]): assert F[k]+F[k+1]==0
                for sign,a,b in runs(F):
                    # Witness interval is left of a positive-run target or right of a negative-run target.
                    l,r=(a,b) if sign>0 else (a+1,b+1)
                    mass=sum(X[l:r+1]); loss=sum(Y[l:r+1]); L=r-l+1
                    assert mass>=loss+1
                    if which==5:
                        assert L<=6*mass
                    else:
                        ds={i-l for i in range(l,r+1) if dirty[i]}; bs={i-l for i in range(l,r+1) if both[i]}
                        W,B,bad=windows_bound(ds,bs,L)
                        assert not bad and len(W)==max(0,L-2)
                        assert L<=4*mass
                        if X[l if sign>0 else r]: assert L<=4*mass-1
                    checks+=1
    return checks,clean_pairs


if __name__=='__main__':
    test_conductance()
    print('rank witnesses:',test_rank())
    print('window patterns:',test_patterns())
    print('nonzero current runs and clean-pair identities:',test_currents())
