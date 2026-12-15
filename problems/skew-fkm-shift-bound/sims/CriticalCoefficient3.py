"""Exact scalar and finite endpoint diagnostics for the critical window proof.
The continuum/saddle proof is analytic; these tests do not establish its asymptotic threshold.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod, comb
q=(2,1,1,0)
PERMS=[(p,(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4)))
       for p in permutations(range(4))]

def coeffs(m,d,C,K=None):
    """Independent literal N! P coefficient numerator; truncate only if requested."""
    N=4*m
    if K is None:K=N
    rows={}
    for i in range(4):
        for j in range(4):
            l=i-j;L=m+d*(q[i]-q[j]);n=L-l
            if n<0:continue
            a=[1]+[0]*K;deg=0
            for h in range(l,L):
                deg=min(K,deg+1)
                for z in range(deg,0,-1):a[z]=a[z]*(C-h)+a[z-1]*h
                a[0]*=C-h
            rows[i,j]=(a[:min(K,n)+1],factorial(n))
    f=[0]*(K+1);fac=factorial(N)
    for p,s in PERMS:
        if any((i,p[i])not in rows for i in range(4)):continue
        a=[1];den=1
        for i in range(4):
            b,nf=rows[i,p[i]];den*=nf
            c=[0]*min(K+1,len(a)+len(b)-1)
            for v,av in enumerate(a):
                if not av:continue
                for j,bv in enumerate(b[:len(c)-v]):c[v+j]+=av*bv
            a=c
        mult,rem=divmod(fac,den);assert not rem
        for j,v in enumerate(a):f[j]+=s*mult*v
    return f

def gen_binom(n,k):
    if k<0:return 0
    if n>=0:return comb(n,k) if k<=n else 0
    return (-1)**k*comb(k-n-1,k)

def omega(m,d,t):
    M=[[gen_binom(m+d*(q[i]-q[j])+t-1,m+d*(q[i]-q[j])-i+j)
        for j in range(4)]for i in range(4)]
    return sum(s*prod(M[i][p[i]]for i in range(4))for p,s in PERMS)

def carry_quotient(f,C):
    """Factor x*z (two zero endpoint coordinates) and reconstruct exact carry."""
    N=len(f)-1;M=N-2
    assert f[0]==f[-1]==0 and all(v%C**2==0 for v in f[1:-1])
    a=[v//C**2 for v in f[1:-1]];D=C**M
    row=[]
    for b in range(M+1):
        num=sum(a[j]*comb(j,b)*(1-C)**(j-b) for j in range(b,M+1))*C**b
        v,r=divmod(num,D);assert not r
        row.append(v)
    cells=[[0]*(M+1-b) for b in range(M+1)]
    for b,v in enumerate(row):cells[b][0]=v
    for b in range(M,0,-1):
        for c,n in enumerate(cells[b]):
            a0,r=divmod(n,C);cells[b][c]=r
            cells[b-1][c]+=(C-1)*a0;cells[b-1][c+1]+=a0
    recon=[v*D for v in cells[0]]
    for b in range(1,M+1):
        factor=C**(M-b)
        for c,r in enumerate(cells[b]):
            for k in range(b+1):recon[c+k]+=r*comb(b,k)*(C-1)**(b-k)*factor
    assert recon==a and min(cells[0])>=0

def scalar_checks():
    weights=[]
    for p,s in PERMS:
        D=[q[i]-q[p[i]]for i in range(4)];l=[i-p[i]for i in range(4)]
        if sorted(D)==[-1,-1,0,2]:weights.append(s*prod(Q(2+u)**v for u,v in zip(D,l)))
    assert sorted(weights)==[Q(-1,32),Q(-1,128),Q(1,64),Q(1,64)]
    assert sum(weights)==Q(-1,128)
    n=0
    for t0 in range(1,7):
        t=Q(t0)
        for a0 in range(17):
            u=Q(16+a0,32)
            def entry(i,j):
                h=i-j;base=1+u*(q[i]-q[j])
                if base<=0:return Q(0)
                ratio=Q(1,prod(t+v for v in range(h))) if h>=0 else prod(t-v for v in range(1,-h+1))
                return ratio*base**(t0+h-1)
            mat=[[entry(i,j) for j in range(4)]for i in range(4)]
            det=sum(s*prod(mat[i][p[i]]for i in range(4))for p,s in PERMS)
            D=(t*t*u*u-t*u*u+3*t*u+t+2)/((t+1)*(u+1))
            U=-(t*t*u*u-t*u*u+2*t*u-t+4)/(u+1)**2
            L=-(t*t*u*u-t*u*u+4*t*u-t+1)/(t+1)**2
            Q0=t*(2*t*u-u+3)**2/((t+1)**2*(u+1)**2)
            assert Q0==D*D-U*L
            p=(t-1)*(1+u)**(t0-2);qv=(1-u)**t0/t
            z=(t-1)*(t-2)*(t-3)*(1+2*u)**(t0-4);A=p*qv
            T=1-2*D*A+Q0*A*A+L*z*qv*qv
            assert T==t*det and T>0
            n+=1
    print('PASS: dangerous permutation constant -1/128; truncated Schur exact comparisons',n)

def finite_checks():
    total=0;reserve=0;carry=0;evals=0
    for d in range(1,26):
        for m in range(d+1,2*d+1):
            N=4*m;f=coeffs(m,d,m)
            assert f[0]==f[-1]==0 and min(f[1:-1])>0
            if min(f[1:-1])>=N*(m-1)*m**N:reserve+=1
            else:carry_quotient(f,m);carry+=1
            if d<=8 or m in (d+1,2*d):
                for t in (1,2,-m,-m-1):
                    assert sum(v*t**(N-j)*(t+m)**j for j,v in enumerate(f))==m**N*factorial(N)*omega(m,d,t)
                    evals+=1
            total+=1
    print('PASS: subcritical/critical-line finite caps',total,'uniform reserve',reserve,'explicit carry',carry,'literal evaluations',evals)
    cases=[(100,10,[]),(100,14,[5]),(200,13,[]),(200,15,[5]),(500,13,[]),(500,17,[5,6])]
    for d,ell,negative in cases:
        m=2*d+ell;f=coeffs(m,d,m,14)
        assert f[0]==0
        assert [j for j,v in enumerate(f) if v<0]==negative
    print('PASS: six critical logarithmic prefix examples (not full caps for positive prefixes)')

if __name__=='__main__':
    scalar_checks();finite_checks()
