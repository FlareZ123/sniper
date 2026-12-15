"""Exact unbounded certificate for the absence of Kemeny lollipop ties."""
from fractions import Fraction as F
from math import factorial
K=4_000_000_000
Q=[(0,3,61727856300),(1,2,-94638987036),(0,2,-203995690920),
   (3,1,-15431964075),(2,1,12685039587),(1,1,137905225245),
   (0,1,114041539143),(4,0,18515758734),(3,0,45395670537),
   (2,0,45076638348),(1,0,-61442842401),(0,0,41815953068)]
P=[(0,4,16),(2,3,32),(0,3,-32),
   (4,2,12),(3,2,-12),(2,2,-72),(1,2,36),(0,2,-28),
   (5,1,-12),(4,1,-24),(3,1,24),(2,1,28),(1,1,-72),(0,1,56),
   (7,0,-3),(6,0,-3),(5,0,6),(4,0,12),(3,0,-21),(2,0,3),(1,0,18),(0,0,-12)]
def pcoeff(k):
    A=12*k**4-12*k**3-72*k*k+36*k-28
    B=12*k**5+24*k**4-24*k**3-28*k*k+72*k-56
    C=3*k**7+3*k**6-6*k**5-12*k**4+21*k**3-3*k*k-18*k+12
    return [16,32*(k*k-1),A,-B,-C]
def coeff_at(poly,k):
    n=max(j for i,j,c in poly)
    return [sum(c*k**i for i,j,c in poly if j==d) for d in range(n,-1,-1)]
def mul(a,b,n):
    z=[F(0)]*(n+1)
    for i,x in enumerate(a[:n+1]):
        for j,y in enumerate(b[:n+1-i]): z[i+j]+=x*y
    return z
def composed(poly,w,a,n):
    ps=[[F(1)]+[F(0)]*n]
    for _ in range(4): ps.append(mul(ps[-1],a,n))
    out=[F(0)]*(n+1)
    for i,j,c in poly:
        d=w-2*i-3*j
        assert d>=0
        for m in range(d,n+1): out[m]+=c*ps[j][m-d]
    return out
def det_bareiss(a):
    a=[r[:] for r in a]; n=len(a); sign=1; prev=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=a[i][j]*p-a[i][k]*a[k][j]
                assert v%prev==0
                a[i][j]=v//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]
def res_at(k,c):
    p=pcoeff(k);q=coeff_at(Q,k);q[-1]-=c
    assert p==coeff_at(P,k) and p[0] and q[0]
    mat=[]
    for v,n in [(p,3),(q,4)]:
        for i in range(n):mat.append([0]*i+v+[0]*(7-i-len(v)))
    return det_bareiss(mat)
def interpolate(values):
    n=len(values);ans=[F(0)]*n;falling=[F(1)]
    for j in range(n):
        for i,x in enumerate(falling):ans[i]+=F(values[0],factorial(j))*x
        values=[b-a for a,b in zip(values,values[1:])]
        new=[F(0)]*(len(falling)+1)
        for i,x in enumerate(falling):new[i]-=j*x;new[i+1]+=x
        falling=new
    assert all(x.denominator==1 for x in ans)
    return [int(x) for x in ans]
def run():
    assert all(c%9==0 for i,j,c in Q if i or j)
    assert sum(c for i,j,c in Q if not(i or j))%9==5
    assert sorted((j,c) for i,j,c in P if 2*i+3*j==14)==[(0,-3),(2,12)]
    a=[F(1,2)]
    for n in range(1,11):a.append(-composed(P,14,a,n)[n]/12)
    assert composed(P,14,a,10)==[F(0)]*11
    assert composed(Q,9,a,10)==[F(0)]*11
    print('positive branch: exact cancellation through t^10')
    for ix,d in [(3,5),(4,7)]:
        v=interpolate([-pcoeff(2+i)[ix] for i in range(d+1)])
        assert min(v)>=0 and v[0]>0
    # Resultant degree <=3*7+4*4=37. Recover in x=k-K.
    for c in (-4,5):
        coeff=interpolate([res_at(K+i,c) for i in range(38)])
        assert coeff[0]>0 and min(coeff)>=0
        assert max(i for i,v in enumerate(coeff) if v)==12
        print('resultant boundary',c,'degree 12; all shifted coefficients nonnegative')
    def evaluate(a,b):
        z=0
        for c in a:z=z*b+c
        return z
    assert evaluate(pcoeff(2),2)<0<evaluate(pcoeff(2),3)
    print('PASS: no positive integer root for k=2 or k>=4,000,000,000')
if __name__=='__main__':run()
