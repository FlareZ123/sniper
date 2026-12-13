"""Exact coefficientwise inverse-Z calculation for Dowling geometries."""
from math import comb,factorial
from itertools import combinations

def mul(A,B):
    c=[0]*(len(A)+len(B)-1)
    for i,x in enumerate(A):
        for j,y in enumerate(B):c[i+j]+=x*y
    return c

def blog(n):
    a=[]
    for i in range(n+1):
        k=min(i,n-i)
        p,q=factorial(n-1)*n**k,2**k*factorial(k)
        assert p%q==0
        a.append(p//q)
    return a

def calc(N):
    D=[[[1]]];B=[None]+[blog(n) for n in range(1,N+1)]
    checks=ratios=0
    for n in range(1,N+1):
        F=[[0]*n for _ in range(n+1)]
        for b in range(1,n+1):
            fac=comb(n-1,b-1)
            for i,x in enumerate(B[b]):
                for j,P in enumerate(D[n-b]):
                    for k,y in enumerate(P):F[i+j][k+b-1]+=fac*x*y
        D.append(F)
        assert F==F[::-1]
        for i in range(1,n//2+1):
            x=mul(F[i],F[i]);y=mul(F[i-1],F[i+1]);v=[a-b for a,b in zip(x,y)]
            assert min(v)>=0 and v[0]>0,(n,i,v)
            checks+=len(v)
            L=[2*i*x-n*y for x,y in zip(F[i],F[i-1])]
            assert min(L)>=0,(n,i,L)
            # Stronger experimental upper inequality, coefficients in h-1.
            U=[(n+1)*y-2*i*x for x,y in zip(F[i],F[i-1])]
            V=[sum(comb(j,k)*U[j] for j in range(k,n)) for k in range(n)]
            assert min(V)>=0,(n,i,V)
            ratios+=n
        print(n,'PASS',flush=True)
    print('PASS',checks,'LC determinant coefficients;',ratios,'each lower/upper ratio coefficients')
    return D

def represented_flats(n,h,q,alpha):
    def vec(i,j=None,a=None):
        x=[0]*n;x[i]=1
        if j is not None:x[j]=(-a)%q
        return tuple(x)
    cols=[vec(i) for i in range(n)]+[vec(i,j,pow(alpha,k,q)) for i,j in combinations(range(n),2) for k in range(h)]
    assert len({pow(alpha,k,q) for k in range(h)})==h and pow(alpha,h,q)==1
    sub={frozenset([(0,)*n]):0}
    for v in cols:
        for S,r in list(sub.items()):
            if v not in S:
                W=frozenset(tuple((x+t*y)%q for x,y in zip(u,v)) for u in S for t in range(q))
                sub[W]=r+1
    return [(sum(1<<j for j,v in enumerate(cols) if v in S),r) for S,r in sub.items()],len(cols)

def compare_lattices(D):
    from equiv_fixed import fixed_Y
    cnt=0
    for h,q,a in [(1,2,1),(2,3,2),(3,7,2),(4,5,2)]:
        for n in range(1,min(4,len(D)-1)+1):
            F,N=represented_flats(n,h,q,a);Y=fixed_Y(F,tuple(range(N)))
            exp=tuple(sum(x*h**j for j,x in enumerate(P)) for P in D[n])
            assert Y==exp,(n,h,Y,exp);cnt+=1
            print('independent lattice',n,h,len(F),Y,flush=True)
    print('PASS',cnt,'independent represented lattices')

if __name__=='__main__':
    import sys
    compare_lattices(calc(int(sys.argv[1]) if len(sys.argv)>1 else 40))
