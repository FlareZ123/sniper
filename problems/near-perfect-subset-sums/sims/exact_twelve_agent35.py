#!/usr/bin/env python3
"""Exact arithmetic certificate for r=12; Python 3 standard library only.
See exact-twelve-agent35.md for the analytic reductions and scope.
"""
from math import comb, isqrt
from fractions import Fraction
from itertools import product

R=12
SIZES=[24,28,30,44,45,49,60,63,77,108,110,125,126,140,175,189,220,252,270,300,350,396,462]
Q3=[28,30,45,60,63,108,110,126,140,189,220,252,270,300,396,462]

def check_cutoff():
    a=[1,42]
    for n in range(1,12): a.append((42+n)*a[-1]-84*n*a[-2])
    assert all(x>0 for x in a)
    m,k=468,11
    C=comb(m,k)
    beta=Fraction(4*k,m)+sum(Fraction(4**d*comb(m,2*d-R)*comb(m-2*d,k-d),comb(2*d,2*d-R)*C) for d in range(7,12))
    assert (1-beta)*C>comb(52,11)**2
    print('Fourier cutoff PASS: m < 468',flush=True)

def parity_coeff(m,b):
    t=m-2*b;u,v=1,t
    for k in range(1,R):u,v=v,t*v-k*(m-k+1)*u
    return v

def rough(m):
    for p in (2,3,5,7,11):
        while m%p==0:m//=p
    return m

def size_sieve():
    out=[]
    for m in range(24,468):
        h=rough(m)
        if h>1 and (m//h<=6 or any(rough(m-j)>1 for j in range(1,12))):continue
        if comb(m,R)%2==0 and not any(parity_coeff(m,b)==0 for b in range(m//2+1)):continue
        out.append(m)
    assert out==SIZES
    assert [m for m in out if comb(m,R)%3==0]==Q3
    print('size sieve PASS:',out,flush=True)

def mul(u,v):
    a,b=u;c,d=v
    return a*c-b*d,a*d+b*c-b*d

def e3(a,b,c):
    ps=[None,(a-c,b-c),(a-b,c-b),(a+b+c,0)];e=[(1,0)]
    for k in range(1,R+1):
        x=y=0
        for j in range(1,k+1):
            u,v=mul(e[k-j],ps[(j-1)%3+1]);sg=(-1)**(j-1);x+=sg*u;y+=sg*v
        assert x%k==0 and y%k==0
        e.append((x//k,y//k))
    return e[-1]

def root_filter(q,ell,z):
    assert ell>R and all(ell%d for d in range(2,isqrt(ell)+1))
    assert z!=1 and pow(z,q,ell)==1
    pows=[[pow(z,j*x,ell) for x in range(q)] for j in range(q)]
    inv=[0]+[pow(i,-1,ell) for i in range(1,R+1)]
    def zero(c,u=1):
        ps=[sum(a*b for a,b in zip(c,pows[(u*j)%q]))%ell for j in range(R+1)]
        E=[1]
        for k in range(1,R+1):
            E.append(sum((-1)**(j-1)*ps[j]*E[k-j] for j in range(1,k+1))*inv[k]%ell)
        return E[-1]==0
    return zero

def check_q3():
    z13=root_filter(3,13,3)
    total=0
    for m in Q3:
        for a in range(m//3+1):
            for b in range(a,(m-a)//2+1):
                c=m-a-b;total+=1
                if z13((a,b,c)) and z13((a,b,c),2):assert e3(a,b,c)!=(0,0),(m,a,b,c)
    print('C3 PASS: 16 sizes;',total,'sorted multiplicity triples',flush=True)

def order(g,p):
    for L in range(1,p):
        if pow(g,L,p)==1:return L
    raise AssertionError('not a unit')

def check_resonance():
    for m,p,c,L,d in [(44,43,1,42,1),(125,31,4,15,2),(175,29,6,14,2),(350,349,1,348,1)]:
        assert p>R and all(p%a for a in range(2,p)) and m==c*p+1
        assert order(R*pow(R-1,-1,p)%p,p)==L and d*L==p-1
        assert 1<=c<=p-2 and 2*c<=R and L>=3
        assert d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))
    print('large-prime resonance PASS: 44,125,175,350',flush=True)

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for v in compositions(n-a,k-1):yield (a,)+v

def polys(c,mod=None):
    q=len(c);dp=[[0]*q for _ in range(R+1)];dp[0][0]=1
    for x,n in enumerate(c):
        for k in range(R,0,-1):
            for a in range(1,min(k,n)+1):
                z=comb(n,a)
                for y,v in enumerate(dp[k-a]):dp[k][(y+a*x)%q]+=z*v
            if mod:dp[k]=[v%mod for v in dp[k]]
    return dp

def uniform(c):
    m=sum(c);q=len(c);N=comb(m,R)
    return N%q==0 and all(v==N//q for v in polys(c)[R])

def canonical(c):
    p=len(c)
    return min(tuple(c[(a*x+b)%p] for x in range(p)) for a in range(1,p) for b in range(p))

def check_q5():
    m,q=77,5;N=comb(m,R)//q;out=[]
    assert comb(m,R)%q==0
    for c in product(range(q),repeat=q):
        if sum(c)>m or (m-sum(c))%q:continue
        B=(m-sum(c))//q;dp=polys(c,q)
        row=[sum(comb(B,j)*dp[R-q*j][x] for j in range(min(B,R//q)+1))%q for x in range(q)]
        if all(v==N%q for v in row):out.append(c)
    reps=sorted({canonical(c) for c in out})
    assert len(out)==25 and reps==[(0,0,2,3,2),(0,0,4,4,4),(1,4,4,4,4)],reps
    z1021=root_filter(5,1021,589);total=0
    for a in reps:
        for b in compositions((m-sum(a))//q,q):
            c=tuple(x+q*y for x,y in zip(a,b));total+=1
            assert not all(z1021(c,u) for u in range(1,q)),c
    print('C5 PASS: m=77;',len(out),'residue vectors;',total,'complete lifts of affine reps',flush=True)

def scalar(m,p):
    inv=[0]+[pow(i,-1,p) for i in range(1,p)]
    fac=[1]*p
    for i in range(1,p):fac[i]=fac[i-1]*i%p
    P=[[pow(a,k,p) for k in range(p)] for a in range(R+1)]
    L=[[0]+[sum((-1)**(a-1)*P[a][k-1]*comb(m,j-a) for a in range(1,j+1))%p for k in range(1,p)] for j in range(R+1)]
    assert [k for k in range(1,p) if L[R][k]==0]==[1,2]
    E=[0]*p;E[0]=m%p;F=[[0]*p for j in range(R+1)]
    for j in range(R+1):F[j][0]=comb(m,j)%p
    I=[[fac[k]*((int(k==0)-int(k==p-1)) if x==0 else (0 if k==0 else -pow(x,-k,p)))%p for k in range(p)] for x in range(p)]
    target=[0]*p;target[-1]=(-(comb(m,R)//p)*inv[fac[-1]])%p
    good=set();stats=[0,0]
    def rec(k):
        stats[0]+=1
        if k==p:
            stats[1]+=1
            c=tuple(sum(a*b for a,b in zip(row,E))%p for row in I);rem=m-sum(c)
            if rem<0 or rem%p:return
            for v in compositions(rem//p,p):
                cc=tuple(x+p*y for x,y in zip(c,v))
                if uniform(cc):good.add(cc)
            return
        E[k]=0;K=[0]*(R+1)
        for j in range(1,R+1):
            K[j]=sum((-1)**(a-1)*(E[0]*K[j-a]+sum(P[a][h]*E[h]*F[j-a][k-h] for h in range(1,k))) for a in range(1,j+1))*inv[j]%p
        b=(target[k]-K[R])%p;l=L[R][k]
        if l:opts=(b*inv[l]%p,)
        elif b:return
        else:opts=range(p)
        if k==1:opts=(0,) if 0 in opts else () # centering, since p does not divide m
        for e in opts:
            E[k]=e
            for j in range(1,R+1):F[j][k]=(K[j]+L[j][k]*e)%p
            rec(k+1)
    rec(1)
    return good,stats

def rank(A,q):
    A=[[x%q for x in row] for row in A];i=0
    for j in range(len(A[0])):
        v=next((v for v in range(i,len(A)) if A[v][j]),None)
        if v is None:continue
        A[i],A[v]=A[v],A[i];f=pow(A[i][j],-1,q);A[i]=[x*f%q for x in A[i]]
        for v in range(i+1,len(A)):
            if A[v][j]:
                f=A[v][j];A[v]=[(x-f*y)%q for x,y in zip(A[v],A[i])]
        i+=1
    return i

def check_49():
    m,p=49,47;good,stats=scalar(m,p)
    expected={tuple(1+int(x==a)+int(x==(-a)%p) for x in range(p)) for a in range((p+1)//2)}
    assert good==expected and stats==[2117,47],(len(good),stats)
    assert comb(m,R)==2**2*7**2*13*19*23*41*43*47
    for a in (0,1):
        A=[]
        for y in range(p):
            row=[0]*p
            for b,t,s in [(0,12,1),(-a,11,-1),(a,11,-1),(0,10,1)]:row[(y+b)*pow(t,-1,p)%p]+=s
            A.append(row)
        exc={a,(-a)%p};cols=[x for x in range(p) if x not in exc];cols=cols[1:]
        assert all(sum(row)==0 and all(row[x]==0 for x in exc) for row in A)
        B=[[row[x] for x in cols] for row in A]
        for q in (2,7,13,19,23,41,43):
            assert all(q%d for d in range(2,q))
            assert rank(B,q)==len(cols),(a,q)
    print('m=49 PASS: 24 centered vectors, 2 affine types, 14 full-column-rank tests',flush=True)

def main():
    check_cutoff();size_sieve();check_q3();check_resonance();check_q5();check_49()
    assert set(SIZES)=={24,49,77,44,125,175,350}|set(Q3)
    assert 12%2==0 and (12).bit_count()>1
    print('All r=12 finite obligations PASS (m=24 by analytic half-size theorem).',flush=True)

if __name__=='__main__':main()
