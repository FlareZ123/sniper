"""Exact checks, no floating point. Requires Python and SymPy only for Phi_d."""
from itertools import product
from collections import Counter
from functools import lru_cache
from sympy import symbols, cyclotomic_poly, Poly

@lru_cache(None)
def phi(d):
    return tuple(map(int,reversed(Poly(cyclotomic_poly(d,symbols('q'))).all_coeffs())))

def reduce_phi(coeffs,d):
    p=phi(d); a=list(coeffs)+[0]*max(0,len(p)-1-len(coeffs))
    for i in range(len(a)-1,len(p)-2,-1):
        c=a[i]
        if c:
            for j,x in enumerate(p): a[i-len(p)+1+j]-=c*x
    return tuple(a[:len(p)-1])

def paths(n,w):
    for a in product(range(w),repeat=n):
        if any(a[(i+1)%n]>a[i]+1 for i in range(n)):continue
        b=[]
        for i in range(n):b.extend([0]*(a[i-1]+1-a[i])+[1])
        k=sum(b[i-1]>b[i] for i in range(len(b)))
        maj=sum(i for i in range(1,len(b)) if b[i-1]>b[i])
        yield a,k,maj

for n in range(1,9):
    for w in range(1,5):
        p=list(paths(n,w))
        for d in range(1,n+1):
            if n%d:continue
            hist=Counter((k,m%d) for _,k,m in p)
            small=Counter(k*d for _,k,_ in paths(n//d,w))
            fixed=Counter(k for a,k,_ in p if all(a[i]==a[(i+n//d)%n] for i in range(n)))
            assert fixed==small
            for k in range(n+1):
                c=[hist[k,j] for j in range(d)];c[0]-=fixed[k]
                assert not any(reduce_phi(c,d)),(n,w,d,k,c)
    print('CDP exact root checks n=',n)

# Independent monodromy checks, including odd trace powers. Ring Z[q]/(q^d-1).
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):
    d=len(a);c=[0]*d
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:c[(i+j)%d]+=x*y
    return tuple(c)
def matmul(A,B,d):
    m=len(A);out=[[(0,)*d for _ in range(m)] for _ in range(m)]
    for i in range(m):
        for k in range(m):
            if not any(A[i][k]):continue
            for j in range(m):
                if any(B[k][j]):out[i][j]=add(out[i][j],mul(A[i][k],B[k][j]))
    return out

def identity(m,d):return [[(int(i==j),)+(0,)*(d-1) for j in range(m)]for i in range(m)]
def transfer(w,d,t,phase):
    E=[(h,s) for h in range(w+1) for s in (-1,1) if 0<=h-s<=w]
    A=[]
    for h,s in E:
        row=[]
        for hh,ss in E:
            z=[0]*d
            if hh==h+ss:
                if s==-1 and ss==1:z[phase%d]=t
                else:z[0]=1
            row.append(tuple(z))
        A.append(row)
    return A

def trace(A,d):return tuple(sum(A[i][i][j] for i in range(len(A))) for j in range(d))

for w in range(1,5):
    for d in range(1,7):
        for t in (0,1,2,-1):
            A=identity(2*w,d)
            for i in range(d):A=matmul(A,transfer(w,d,t,i),d)
            B=transfer(w,d,t**d,0)
            P=Q=identity(2*w,d)
            for power in range(1,2*w+1):
                P=matmul(P,A,d);Q=matmul(Q,B,d)
                diff=tuple(x-y for x,y in zip(trace(P,d),trace(Q,d)))
                assert not any(reduce_phi(diff,d)),(w,d,t,power,diff)
    print('monodromy exact traces width=',w)
