"""Exact scalar tables and an independent ambient-monomial sample for three-row reserve."""
from fractions import Fraction as F
from itertools import permutations, product, combinations
from math import prod, comb
from functools import lru_cache

Y=list(sorted(set(permutations((-1,-1,1,1,1)))))
NEG=[{j for j,t in enumerate(y) if t==-1} for y in Y]

def esym(y,k):return sum(prod(v) for v in combinations(y,k))
def vals(y):
    a,b,c=esym(y,2),esym(y,4),prod(y)
    return [1,a,a*a,b,c,a**3,a*b]
def vec(k,a,b):return ([a+b,-a+b,-a+b,a-b,a-b], [a+b,a+b,-a-b,-a+b,a-b], [a+b,a+b,a+b,-a-b,-a-b])[k]
def table():
    for a,b in product(range(7),repeat=2):
        x,y,z=[vals(vec(k,a,b)) for k in range(3)]
        delta=[u-2*v+w for u,v,w in zip(x,y,z)]
        assert delta==[0,0,32*a*a*b*b,16*a*a*b*b,16*a*a*b*b*(a+b),-192*a*a*b*b*(a*a+b*b),-64*a*a*b*b*(a*a+b*b)]
    def ep(i,d,z):return (1+z)**(6-d)*sum(w*vals(vec(k,1,z))[i] for k,w in enumerate((3,6,1)))
    co=[-F(49,36),F(3,2),-F(3,20),F(1,90)]
    out=[]
    for i,d in enumerate((0,2,4,4,5,6,6)):
        out.append(sum(co[k]*F(ep(i,d,k)+ep(i,d,-k),2*150) for k in range(4)))
    assert out==list(map(F,['1','-18/25','4/5','1/25','1/25','-104/25','-18/25']))
    assert F(5,8)+2*F(5,32)==F(15,16)
    assert F(5,8)*(F(9,29)+2*F(10,19))<F(15,16)
    assert F(16)/(1+F(1,15))==15

def comps(k,n):
    if n==1:yield (k,)
    else:
        for i in range(k+1):
            for b in comps(k-i,n-1):yield (i,)+b
def sample():
    # Row coefficients are cubes of rational g_i, so squared pair amplitudes are rational.
    g=[F(1),F(1),F(5,4)];b=[v**3 for v in g];t=[F(1,2),F(1,3),F(1)]
    n=sum(v*v for v in b);reserve=n/15;u=[b[i]*t[i]**2 for i in range(3)]
    c={(0,1):F(0),(0,2):F(3,10)*u[0]/u[2],(1,2):F(3,10)*u[1]/u[2]}
    assert all(0<=v<=F(1,10)for v in c.values())
    D=[-sum(c[tuple(sorted((i,j)))]*u[j]/u[i] for j in range(3) if j!=i)for i in range(3)]
    K=[(n+reserve)/b[i]**2-1 for i in range(3)]
    assert all(-F(3,10)<=D[i]<=0 and K[i]+16*D[i]<=F(3,5) for i in range(3))
    masses=[[F(8,25)-16*D[i]/15,F(16,25)+32*D[i]/15,F(1,25)-K[i]/15-16*D[i]/15]for i in range(3)]
    assert all(m>=0 for row in masses for m in row)
    U=sum(b[i]*t[i]**6*(F(16,5)-32*D[i]/5) for i in range(3))
    V=sum(b[i]*t[i]**6*(F(16,25)-32*D[i]/15) for i in range(3))
    assert U>=4*V>=0
    # Cache sign parity averages; conditional overlap law, no floating point.
    sig=[[prod(y[j] for j in range(5) if mask>>j&1)for mask in range(32)]for y in Y]
    def mask(a):return sum((a[j]%2)<<j for j in range(5))
    @lru_cache(None)
    def pure(i,a):
        if any(a[j] for j in range(3)if j!=i):return F(0)
        return t[i]**sum(a[3:])*F(sum(row[mask(a[3:])]for row in sig),10)
    @lru_cache(None)
    def joint(i,j,a,d):
        if any(a[h]for h in range(3)if h!=i)or any(d[h]for h in range(3)if h!=j):return F(0)
        p,q=mask(a[3:]),mask(d[3:]);kk=[0]*3
        for k,l in product(range(10),repeat=2):kk[len(NEG[k]&NEG[l])]+=sig[k][p]*sig[l][q]
        cv=c[(i,j)];law=[F(3,10)-cv,F(6,10)+2*cv,F(1,10)-cv]
        return t[i]**sum(a[3:])*t[j]**sum(d[3:])*sum(F(kk[k],10*count)*law[k]for k,count in enumerate((3,6,1)))
    def mixed(i,j,a):
        z=F(0)
        for k,l in product(range(8),repeat=2):
            mult=a[k]*(a[l]-(k==l))
            if mult:
                h=list(a);h[k]-=1;h[l]-=1;d=[0]*8;d[k]+=1;d[l]+=1
                z+=mult*pure(i,tuple(h))*pure(j,tuple(d))/30
        return z
    def pair(i,j,a):
        x2=g[j]**2/g[i];y2=g[i]**2/g[j];z=F(0)
        for beta in product(*(range(v+1)for v in a)):
            k=sum(beta)
            if k%2:continue
            alpha=tuple(v-w for v,w in zip(a,beta))
            z+=prod(comb(v,w)for v,w in zip(a,beta))*x2**((6-k)//2)*y2**(k//2)*joint(i,j,alpha,beta)/15
        return z
    def orb(a,y):
        vv=set(permutations(y));return F(sum(prod(x**k for x,k in zip(v,a))for v in vv),len(vv))
    pureR=[(1,0,0,0,0),(1,1,-1,0,0),(1,1,1,-1,-1)]
    count=0
    for a in comps(6,8):
        if a[3:]!=tuple(sorted(a[3:])):continue
        target=sum(b[j]*mixed(i,j,a)for i,j in product(range(3),repeat=2))-reserve/15*sum(pure(i,a)/b[i]for i in range(3))
        got=sum(pair(i,j,a)for i,j in combinations(range(3),2))
        for i in range(3):
            if any(a[j]for j in range(3)if j!=i):continue
            got+=b[i]*t[i]**sum(a[3:])*sum(w*orb(a[3:],y)for w,y in zip(masses[i],pureR))
        if not any(a[:3]):got+=(U-4*V)*orb(a[3:],(1,-1,0,0,0))+V/2*orb(a[3:],(1,1,-1,-1,0))
        assert target==got,(a,target,got)
        count+=1
    return count

if __name__=='__main__':
    table();n=sample();print(f'PASS: 49 overlap polynomial evaluations, 7 diagonal moments, {n} exact ambient sample moments, reserve cost 15')
