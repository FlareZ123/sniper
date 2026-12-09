#!/usr/bin/env python3
"""Exact r=9 classification. Python 3 standard library + C++17 compiler.
Run from any directory; the three exact_nine_*_agent13.cpp companions must be beside this file.
All arithmetic exact; modular filters are only necessary conditions, followed by exact DP.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, gcd
from pathlib import Path
from subprocess import check_output, run
from tempfile import TemporaryDirectory
from collections import Counter
R=9

def factor(n):
    z={};p=2
    while p*p<=n:
        while n%p==0:z[p]=z.get(p,0)+1;n//=p
        p+=1
    if n>1:z[n]=1
    return z

def order(a,p):
    x=a%p;k=1
    while x!=1:x=x*a%p;k+=1
    return k

def kraw(m,b):return sum((-1)**j*comb(b,j)*comb(m-b,R-j) for j in range(R+1))
def roots2(m):return [b for b in range(m//2+1) if kraw(m,b)==0]
def roots_total(m,p):return [k for k in range(1,p) if sum((-1)**(a-1)*pow(a,k-1,p)*comb(m,R-a) for a in range(1,R+1))%p==0]
def roots_mix(m,p,q):
    assert m%q==0 and R%q and p>R and q!=p
    return [k for k in range(1,p) if sum((-1)**(a-1+(q+1)*((R-a)//q))*pow(a,k-1,p)*comb(m//q,(R-a)//q) for a in range(1,R+1) if (R-a)%q==0)%p==0]
def nr(m,p):
    c,j=divmod(m,p)
    return 1<=j<R and roots_total(m,p)==list(range(1,j+1))
def beta(m,k):
    return F(4*k,m)+sum(F(4**d*comb(m,2*d-R)*comb(m-2*d,k-d),comb(2*d,2*d-R)*comb(m,k)) for d in range(R//2+1,k+1))
def large_prime_ok(m):
    h=1
    for p,e in factor(m).items():
        if p>R:h*=p**e
    return h==1 or (m//h>R//2 and all(max(factor(m-j))<=R for j in range(1,R)))

def one_split(m,p):
    c,j=divmod(m,p)
    if j!=1:return False
    l=order(R*pow(R-1,-1,p),p);d=(p-1)//l
    return 1<=c<=p-2 and (d==1 or (l>=d>=2 and 2*(d-1)*m<d*l*(l-d+1))) and l>=3 and 2*c<=R

def mix_exclusion(m,p,q):
    c,j=divmod(m,p)
    # q-colour counts congruent mod p; the virtual root value bound is q times stronger.
    return (nr(m,p) and 1<=c<p and c+j<p and not roots_mix(m,p,q)
            and (j==1 or 2*j*m<q*p*(p-j))
            and q*(p-j)*(c*pow(q,-1,p)%p)>m)

def signed_polynomial_exclusion(m,p):
    c,j=divmod(m,p)
    rs=roots_mix(m,p,2)
    return (c==1 and nr(m,p) and (j==1 or 2*j*m<p*(p-j))
            and p>j+1 and rs and 2*(p-1-min(rs))<p-j and p-j>m-(p-j))

def count_projection(n,p=None,r=R):
    if p is None:p=len(n)
    dp=[[0]*p for _ in range(r+1)];dp[0][0]=1
    for x,c in enumerate(n):
        for k in range(r,-1,-1):
            for j in range(1,min(c,k)+1):
                z=comb(c,j);a=dp[k-j];b=dp[k]
                for y in range(p):b[(y+j*x)%p]+=z*a[y]
    return dp[r]
def incidence(n,r=R):
    p=len(n);D=[[0]*p for _ in range(p)]
    for x,c in enumerate(n):
        if c==0:continue
        n1=list(n);n1[x]-=1;v=count_projection(n1,p,r-1)
        for y in range(p):D[y][x]=v[(y-x)%p]
    return D
def kernel(M,q):
    M=[list(x%q for x in row) for row in M];n=len(M[0]);i=0;piv=[]
    for j in range(n):
        k=next((k for k in range(i,len(M)) if M[k][j]),None)
        if k is None:continue
        M[k],M[i]=M[i],M[k];v=pow(M[i][j],-1,q);M[i]=[x*v%q for x in M[i]]
        for k in range(len(M)):
            if k==i or not M[k][j]:continue
            v=M[k][j];M[k]=[(x-v*y)%q for x,y in zip(M[k],M[i])]
        piv.append(j);i+=1
        if i==len(M):break
    free=[j for j in range(n) if j not in piv];basis=[]
    for j in free:
        a=[0]*n;a[j]=1
        for i,k in enumerate(piv):a[k]=-M[i][j]%q
        basis.append(a)
    return basis

def canon(n):
    p=len(n)
    return min(tuple(n[(a*i+b)%p] for i in range(p)) for a in range(1,p) if gcd(a,p)==1 for b in range(p))
def uniform(n):return len(set(count_projection(n)))==1

def proj3(m):
    C=[[comb(n,j) for j in range(R+1)] for n in range(m+1)]
    sols=[]
    for c in range(m//3+1):
        for b in range(c,(m-c)//2+1):
            a=m-b-c;counts=[0]*3
            # Factor c complete triples: (1+z^3)^c at a nontrivial third root.
            # Equal coefficient counts iff the nontrivial character sum is zero.
            A=C[a-c];B=C[b-c]
            for k in range(min(c,R//3)+1):
                z=R-3*k
                for j in range(z+1):counts[j%3]+=A[z-j]*B[j]*C[c][k]
            if counts[0]==counts[1]==counts[2]:sols.append((a,b,c))
    return sols

def virtual3(p,c):
    m=3+c*p;patterns=set();polys=vectors=0
    for a,b in product(range(p),repeat=2):
        V=[3,0,-2*a%p]
        for k in range(3,p):V.append((-a*V[k-2]-b*V[k-3])%p)
        V[-1]=(V[-1]-c)%p
        n=[(m-V[-1])%p]+[(-sum(V[k]*pow(x,p-1-k,p) for k in range(1,p)))%p for x in range(1,p)]
        rem=m-sum(n)
        if rem<0 or rem%p:continue
        polys+=1
        def lifts(i,t,v):
            nonlocal vectors
            if i==p:
                if t:return
                vectors+=1
                if uniform(v):patterns.add(canon(v))
                return
            for d in range(t+1):lifts(i+1,t-d,v+[n[i]+d*p])
        lifts(0,rem//p,[])
    print('virtual3',p,c,'polys',polys,'lifts',vectors,'patterns',len(patterns))
    return sorted(patterns)
def triples(p,c):
    patterns={(0,0,0)}
    for a in range(p):
        e=(0,1,a)
        patterns.add(min(tuple(sorted(((x-y)*t)%p for x in e)) for y in set(e) for t in (pow((z-y)%p,-1,p) for z in set(e) if z!=y)))
    out=[]
    for e in sorted(patterns):
        n=[c]*p
        for x in e:n[x]+=1
        out.append(n)
    return out

def p2_patterns(n):
    p=len(n);N=comb(sum(n),R);D=incidence(n);assert N%(2*p)==0
    K=kernel([[v-u for v,u in zip(row,D[0])] for row in D[1:]],2)
    for coeff in product(range(2),repeat=len(K)):
        par=[sum(a*b[x] for a,b in zip(coeff,K))%2 for x in range(p)]
        if sum(a*b for a,b in zip(D[0],par))%2 != N//(2*p)%2:continue
        for b in product(*(range(v,c+1,2) for v,c in zip(par,n))):
            if sum(b)<=sum(n)//2 and not kraw(sum(n),sum(b)):yield b

def signed_count(n,b):
    p=len(n);dp=[[0]*p for _ in range(R+1)];dp[0][0]=1
    for x,(a,z) in enumerate(zip(n,b)):
        coeff=[sum((-1)**j*comb(z,j)*comb(a-z,k-j) for j in range(k+1)) for k in range(min(a,R)+1)]
        for k in range(R,-1,-1):
            for j in range(1,min(a,k)+1):
                v=coeff[j];a0=dp[k-j];a1=dp[k]
                if v:
                    for y in range(p):a1[(y+j*x)%p]+=v*a0[y]
    return dp[R]

def main():
    # Power-stable Newton ratio certificate at T=28.
    cf=[F(1)]
    for n in range(1,R+1):cf.append(28*(cf[-1]-sum(cf[:-1]))/n)
    assert min(cf)>0
    print('Newton coefficients:',cf)
    s0=[m for m in range(2*R,110*R) if all((1-beta(m,k))*comb(m,k)<=comb(28+k-1,k)**2 for k in range(1,R) if m>=4*k)]
    s1=[m for m in s0 if large_prime_ok(m)]
    s2=[m for m in s1 if comb(m,R)%2 or roots2(m)]
    assert len(s0)==261 and max(s0)==278 and len(s1)==64 and len(s2)==55
    s3=[]
    for m in s2:
        ps=[p for p in factor(comb(m,R)) if p>R]
        if any(one_split(m,p) for p in ps):continue
        if comb(m,R)%2==0 and roots2(m)==[m//2] and any(mix_exclusion(m,p,2) for p in ps):continue
        s3.append(m)
    # Enhanced q-colour bound can eliminate at least as many as the original parity test.
    old_s3=[18,25,28,30,32,42,63,64,105,120,125,126,144,175,192,196]
    assert set(s3)<=set(old_s3)
    print('sieve counts',len(s0),len(s1),len(s2),len(s3),s3)
    s4=[m for m in s3 if comb(m,R)%3 or proj3(m)]
    assert set(s4)<=set([18,25,28,42,63,64,105,120,125,126,144,175])
    print('after order3',s4)
    # Check all subsequent named cases even if the earlier enhanced sieve already removed one.
    here=Path(__file__).resolve().parent
    with TemporaryDirectory() as td:
        ex={}
        for name in ('projection','signed','lift4'):
            ex[name]=Path(td)/name
            run(['g++','-O3','-std=c++17',str(here/f'exact_nine_{name}_agent13.cpp'),'-o',str(ex[name])],check=True)
        def projection(m,p):
            out=check_output([str(ex['projection']),str(m),str(p)],text=True).splitlines()
            print(out[-1]);return sorted(set(canon(tuple(map(int,l.split(':')[1].split()))) for l in out if l.startswith('sol ')))
        # q=5 balanced marginals for the five mixed-character exclusions.
        for m,p in [(25,23),(105,13),(120,59),(125,61),(175,19)]:
            assert comb(m,R)%5==0 and comb(m,R)%p==0 and projection(m,5)==[tuple([m//5]*5)]
            assert mix_exclusion(m,p,5);print('mixed5 exclusion',m,p)
        for m,p in [(28,23),(144,137)]:
            assert comb(m,R)%2==0 and roots2(m)==[m//2] and signed_polynomial_exclusion(m,p);print('signed polynomial exclusion',m,p)
        for m,p,c in [(42,13,3),(64,61,1),(126,41,3)]:
            assert nr(m,p) and roots2(m)==[m//2] and comb(m,R)%2==0
            if m==42:ns=virtual3(p,c);assert len(ns)==5
            else:
                assert 2*3*m<p*(p-3) and c+3<p
                ns=triples(p,c);assert len(ns)==(13 if m==64 else 9)
            out=check_output([str(ex['signed']),str(p)],input=''.join(' '.join(map(str,n))+'\n' for n in ns),text=True)
            print(out.strip());assert out.strip().endswith('integer_lifts 0 joint_pass 0')
        # m=63: uniform seven-colour marginal, no mixed resonance at p=11.
        assert projection(63,7)==[(9,)*7] and not roots_mix(63,11,7)
        tested=0
        for a in range(1,10):
            def rec(v,rem):
                nonlocal tested
                if len(v)==10:
                    if rem>a:return
                    tested+=1;assert not uniform([7*x for x in v+[rem]]);return
                for x in range(min(a,rem)+1):rec(v+[x],rem-x)
            rec([0,a],9-a)
        assert tested==6904;print('m=63 repeated-column projections excluded',tested)
        # m=18: C2^2 is impossible since every nontrivial order-two character has odd sign count.
        assert factor(comb(18,R))[2]==2 and roots2(18)==[1,3,5,7,9]
        q4=set()
        for a in range(19):
            for b in range(19-a):
                for c in range(19-a-b):
                    n=(a,b,c,18-a-b-c)
                    if n==canon(n) and not kraw(18,b+n[3]) and uniform(n):q4.add(n)
        assert q4=={(1,7,2,8),(3,5,4,6)};print('m=18 C4 marginal orbits',sorted(q4))
        ns=projection(18,13);assert len(ns)==45
        tested=0;parity=[]
        for n in ns:
            for b in p2_patterns(n):
                tested+=1
                if not any(signed_count(n,b)) and sum(b) in (3,7):parity.append((n,b))
        assert tested==17854 and len(parity)==526;print('m=18 parity patterns',tested,len(parity))
        out=check_output([str(ex['lift4'])],input=''.join(' '.join(map(str,(*n,*b)))+'\n' for n,b in parity),text=True).splitlines()
        print(out[-1]);assert out[-1].endswith('modpass 34 exactpass 28')
        ps=set()
        for line in out:
            if not line.startswith('EXACT PASS:'):continue
            n,b,e,o=[list(map(int,x.split())) for x in line.split(':')[1].split(';')];nn=[0]*52
            for x in range(13):
                for y,k in enumerate([n[x]-b[x]-e[x],b[x]-o[x],e[x],o[x]]):nn[next(t for t in range(x,52,13) if t%4==y)]=k
            assert uniform(nn);ps.add(canon(nn))
        assert len(ps)==5
        assert max(max(n) for n in projection(18,5))==6
        for n in sorted(ps):
            D=incidence(n);inds=[i for i in range(52) if n[i]]
            K=kernel([[row[i] for i in inds] for row in D],5)
            assert len(K)==1 and sum(x==1 for x in n)>=16
            assert all(sum(row[i]*n[i] for i in inds)%5==0 for row in D)
        print('m=18 C52 orbits, each rank-one C5 incidence kernel:',len(ps))
    print('PASS: no perfect exact-nine basis of size m>=18.')
if __name__=='__main__':main()
