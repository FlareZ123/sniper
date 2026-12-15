"""Exact short-row group diagnostics for the uniform subcritical theorem."""
from fractions import Fraction as Q
from itertools import product
from math import factorial
from CriticalCoefficient3 import coeffs, PERMS, q

def mul(a,b,K):
    z=[0]*min(K+1,len(a)+len(b)-1)
    for i,x in enumerate(a[:K+1]):
        if x:
            for j,y in enumerate(b[:len(z)-i]): z[i+j]+=x*y
    return z

def groups(m,d,K):
    N=4*m; C=m; fac=factorial(N); rows={}
    for i,j in product(range(4),repeat=2):
        l=i-j; L=m+d*(q[i]-q[j]); n=L-l
        if n<0:continue
        a=[1]
        for h in range(l,L):a=mul(a,[h,C-h],K)
        rows[i,j]=(a,factorial(n))
    out=[[0]*(K+1) for _ in range(3)]
    for p,s in PERMS:
        if any((i,p[i]) not in rows for i in range(4)):continue
        short=sum(q[i]-q[p[i]]==-1 for i in range(4))
        a=[1]; den=1
        for i in range(4):
            b,f=rows[i,p[i]]; a=mul(a,b,K);den*=f
        mult,rem=divmod(fac,den);assert not rem
        for j,v in enumerate(a):out[short][j]+=s*mult*v
    return out

def leading():
    sums=[Q(0)]*3; minimum=[4,3,2]; table=[]
    for p,s in PERMS:
        D=[q[i]-q[p[i]] for i in range(4)]; l=[i-p[i] for i in range(4)]
        if -2 in D:continue
        short=[i for i in range(4) if D[i]==-1]; n=len(short)
        off=sum(l[i]-1 for i in short); zeros=sum(v<=0 for v in l)
        assert off>=0 and zeros>=minimum[n]-1
        v=Q(s)
        for i in range(4):
            if i not in short:v*=Q(1+D[i])**(l[i]-1)
            if l[i]<=0:v*=(-1)**(-l[i])*factorial(-l[i])
            else:v/=factorial(l[i]-1)
        if off==0 and zeros==minimum[n]-1:
            sums[n]+=v;table.append((p,n,v))
    assert sums==[Q(1),Q(1,2),Q(2,27)]
    assert len(table)==4
    print('Leading constants:',sums,'from',table)

def main():
    leading(); count=0; group_leads=0; compares=0; high=0; low=0
    for d in (26,32,50,80,128,200,300):
        for r in sorted(set([1,2,3,int(d**.5),d//4,d-1,d])):
            m=d+r; N=4*m; K=min(40,N)
            g=groups(m,d,K)
            assert all(g[i][j]==0 for i in range(3) for j in range(3-i))
            assert all(g[i][3-i]>0 for i in range(3))
            group_leads+=3
            a=[sum(g[i][j] for i in range(3)) for j in range(K+1)]
            assert a[0]==0 and min(a[1:])>=N*(m-1)*m**N
            high+=K
            b=coeffs(m,d,m,K)
            assert b[0]==0 and min(b[1:])>=N*(m-1)*m**N
            low+=K
            if d in (26,32):
                f=coeffs(m,d,m);assert list(reversed(f))[:K+1]==a and f[:K+1]==b
                assert f[0]==f[-1]==0 and min(f[1:-1])>=N*(m-1)*m**N
                compares+=1
            count+=1
    for d in range(2,100):
        for x in range(d+1,2*d+1):
            assert x**3>=2*(x-d)**2*(x+2*d)
    print(f'PASS: {count} endpoint-pair prefixes, {group_leads} group leads, {high+low} positive reserves, {compares} full-vector comparisons')
if __name__=='__main__':main()
