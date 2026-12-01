"""Exact finite base for the cubic-growth theorem; all arithmetic integer."""
from collections import defaultdict
from itertools import combinations, permutations
from math import comb, prod
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

R,y,z,Q=ring('y,z,Q',ZZ)

def sequence(N, weights):
    v=[R.one]; out=[R.one]
    for n in range(1,N+1):
        w=[R.zero]*(n+1)
        for i,p in enumerate(v):
            if not p: continue
            for a in range(i+1):
                u=p*comb(i,a)*z**a
                for h in range(i-a+1):
                    w[i+1-a-h]+=u
                    if h<i-a: u=u*y*weights(i-a-h)
        v=w; out.append(sum(v,R.zero))
    return out

def det(A):
    A=[list(a) for a in A]; n=len(A); den=R.one; sign=1
    for k in range(n-1):
        if not A[k][k]:
            r=next((i for i in range(k+1,n) if A[i][k]),None)
            if r is None: return R.zero
            A[k],A[r]=A[r],A[k]; sign=-sign
        pivot=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                A[i][j]=(pivot*A[i][j]-A[i][k]*A[k][j]).exquo(den)
            A[i][k]=R.zero
        den=pivot
    return sign*A[-1][-1]

def lists(N):
    for n in range(2,N+1):
        for a in range(n//2+1):
            b=n-a
            for k in range(2,a+2):
                for I0 in combinations(range(a),k-1):
                    I=I0+(a,)
                    for J0 in combinations(range(b),k-1):
                        J=J0+(b,)
                        if a==b and I>J: continue
                        yield I,J

def shifted_nonnegative(co,A=2):
    co={e:c for e,c in co.items() if c}
    if not co or min(co.values())>=0: return True
    m=max(co)
    if co[m]*A**m>=sum(-c*A**e for e,c in co.items() if c<0):
        return True
    return all(sum(c*comb(e,k)*A**(e-k) for e,c in co.items() if e>=k)>=0
               for k in range(m+1))

def check():
    fs=sequence(6,lambda i:Q**(3**(i-1)))
    checks=0; minors=0; support=0; stage=[0]*5
    for I,J in lists(6):
        n=I[-1]+J[-1]; k=len(I); D=sum(I)+sum(J)
        m=k-int(I[0]==J[0]==0); C=D-n-(m-1)
        H=det([[fs[u+v] for v in J] for u in I]); minors+=1
        g=defaultdict(dict)
        for (r,s,e),c in H.items(): g[r,s][e]=int(c)
        allowed={(r,s) for r in range(D-m+1) for s in range(D-m-r+1)
                 if s>=comb(max(k-r,0),2)}
        assert set(g)==allowed,(I,J,set(g)-allowed,allowed-set(g))
        for (r,s),co in g.items():
            support+=1
            assert shifted_nonnegative(co),(I,J,r,s,co)
            if r==0: continue
            j=n-1 if s<=C else n-2
            if j>4: continue
            co2={e:2*c for e,c in co.items()}
            e=3**(j-1); co2[e]=co2.get(e,0)-1
            assert shifted_nonnegative(co2),(I,J,r,s,j,co2)
            checks+=1; stage[j]+=1
    assert (minors,support,checks,stage[1:])==(55,1370,571,[3,25,110,433])
    print("base:",minors,"minors,",support,"support,",checks,"strong inequalities",stage[1:])
    f=sequence(9,lambda i:1)
    f=[sum(p.values()) for p in f]
    assert f==[1,1,3,14,84,600,4908,44952,454344,5016768]
    maxima=[]
    for j in (5,6,7):
        B=max(sum(prod(f[u+w] for u,w in zip(I,p)) for p in permutations(J))
              for I,J in lists(j+2))
        maxima.append(B)
        # 32*7*3^(j-1)/432 is an integer for j>=5.
        assert 4*B < 2**(32*7*3**(j-1)//432)
    assert maxima==[3739166832,10209389771040,58413102500683008]
    print("unsigned maxima:",maxima)
    fs=sequence(5,lambda i:1)
    H=det([[fs[u+v] for v in (1,2,3)] for u in (0,1,2)])
    assert H.get((3,1,0))==-1
    print("constant effective weights counterexample: [x^5 y^3 z]=-1")

if __name__=="__main__": check()
