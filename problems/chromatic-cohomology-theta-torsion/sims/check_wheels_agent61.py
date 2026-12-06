from itertools import product
from math import comb
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def cols(N,d):
    return [p for p in product(range(3),repeat=N) if sum(p)==d]

def direct(N,delta):
    v=N+1; edges=[(0,i) for i in range(1,v)]+[(i,i%N+1) for i in range(1,v)]
    mons=cols(v,delta); idx={x:i for i,x in enumerate(mons)}; mat=[]
    for i,j in edges:
        others=[a for a in range(v) if a not in (i,j)]
        for p in cols(v-1,delta-2):
            c=[0]*len(mons)
            for k in range(3):
                x=[0]*v; x[i]=p[0]+k; x[j]=2-k
                if x[i]>2:continue
                for l,t in zip(others,p[1:]):x[l]=t
                c[idx[tuple(x)]]+=1
            mat.append(c)
    if not mat:return []
    a=smith_normal_form(Matrix(mat).T,domain=ZZ)
    return sorted(abs(int(a[i,i])) for i in range(min(a.shape)) if abs(a[i,i])>1)

def shifted(N,delta):
    def basis(d):return [(a,S) for a in range(3) for S in range(1<<N) if a+S.bit_count()==d]
    bs=basis(delta);idx={x:i for i,x in enumerate(bs)}
    def mul(a,S,i):
        if a>2:return []
        if not(S>>i&1):return [(1,a,S|(1<<i))]
        return [(-3,a+1,S),(-3,a+2,S^(1<<i))]
    mat=[]
    for i in range(N):
        j=(i+1)%N
        for a,S in basis(delta-2):
            c=[0]*len(bs)
            for t,b,T in mul(a,S,i):
                for u,e,U in mul(b,T,j):
                    if e<=2:c[idx[e,U]]+=t*u
            if a+2<=2:c[idx[a+2,S]]-=3
            if any(c):mat.append(c)
    if not mat:return []
    M=smith_normal_form(Matrix(mat).T,domain=ZZ)
    return sorted(abs(int(M[i,i])) for i in range(min(M.shape)) if abs(M[i,i])>1)

def expected(N,d):
    k=d-2
    if k==1:return [3]*(N-1)+([6] if N%2 else [])
    if 2<=k<=N//2:return [3]*(N*comb(N-k,k)//(N-k))
    return []

if __name__=='__main__':
    from collections import Counter
    for N in range(3,10):
        for delta in range(2,N+3):
            got=shifted(N,delta);assert got==expected(N,delta),(N,delta,got,expected(N,delta))
            if N<=6 and delta<=5:assert direct(N,delta)==got,(N,delta)
            if got:print(N+1,delta,dict(Counter(got)),flush=True)
    print('PASS shifted wheel quotient N=3..9, all degrees; independent original differential N=3..6, delta=2..5')
