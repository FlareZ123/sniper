"""Exact finite certificate for unique-involution deletion in C2 x C_(p^E).
All arithmetic integer. The infinite reductions and analytic identities are
proved in the accompanying manuscript. Run Python 3, no dependencies.
"""
from math import comb, isqrt

def H(d,k,weighted):
    a=k//d
    return a*(k+1)-d*a*(a+1)//2 if weighted else a

def delta(m,p,s,k,weighted):
    D=p**s; Q=m//D
    val=-(H(D,k,weighted)-H(D*p,k,weighted))*m
    e=Q; a=0
    while e<=k:
        f=p**a
        for i in range(1,k//e+1):
            L=k-i*e
            v=e*(H(f,L,weighted)-H(f*p,L,weighted))
            if a: v-=e//p*(H(f//p,L,weighted)-H(f,L,weighted))
            val+=(-1)**(i+1)*comb((2 if weighted else 1)*m//e,i)*v
        e*=p;a+=1
    assert val%m==0
    return val//m

def isprime(n):
    if n<2:return False
    if n%2==0:return n==2
    return all(n%d for d in range(3,isqrt(n)+1,2))

def Z(p,M,a,r):
    return (M-1)*((2*M-1)*r*(r-1)-2*a*(p-1)*r)-(p-1)*p*a*(M-a)

def cubic_small_primes():
    count=0; found=[]
    # Dominance forces Z_p=0 when p>=13, E=3, k>=p^2.
    for p in range(13,211,2):
        if not isprime(p): continue
        M=p*p
        AA=p*(p-1)
        for r in range(1,p+1):
            count+=1
            BB=-(p-1)*(2*(M-1)*r+p*M)
            CC=(M-1)*(2*M-1)*r*(r-1)
            DD=BB*BB-4*AA*CC
            if DD<0: continue
            root=isqrt(DD)
            if root*root!=DD: continue
            for top in set((-BB-root,-BB+root)):
                if top%(2*AA): continue
                a=top//(2*AA); k=p*a+r-1
                if p*p<=k<p**3-1 and k%2==0:
                    assert Z(p,M,a,r)==0
                    found.append((p,k))
    print('cubic primes 13<=p<211:',count,'quadratics, candidates',found,flush=True)
    assert not found

def add(*ps):
    n=max(map(len,ps));a=[0]*n
    for p in ps:
        for i,v in enumerate(p): a[i]+=v
    while len(a)>1 and a[-1]==0:a.pop()
    return a

def scale(p,c):return [c*x for x in p]

def mul(*ps):
    ans=[1]
    for p in ps:
        q=[0]*(len(ans)+len(p)-1)
        for i,x in enumerate(ans):
            for j,y in enumerate(p):q[i+j]+=x*y
        ans=q
    return ans

def low_coeff(c,z,l):
    # P = l*p; Q=l; A=2*l*a. Cleared Y=Z/(p-1).
    P=[-1,-(2+4*z+8*c),3]; Q=[l]
    A=add(scale(P,2*c+z),[-l,l])
    P2=mul(P,P)
    B=add(mul(add(scale(P2,2),[-l*l]),[0,-1,1]),scale(mul(A,add(P,[-l]),[0,1]),-1))
    poly=add(scale(mul(add(P,Q),B),4*l),scale(mul(P,A,add(scale(P2,2),scale(A,-l))),-1))
    nonzero=[x for x in poly if x]
    assert nonzero, (c,z,l)
    return abs(nonzero[0])

def divisors(n):
    for x in range(1,isqrt(n)+1):
        if n%x==0:
            yield x
            if x*x!=n:yield n//x

def cubic_large_primes():
    count=0; divs=0; integral=0; prime=0; survive=[]; special=0; max_coeff=0
    for c in range(1,20):
        for z in range(2):
            # |l| <=17c+19 from the manuscript; l=0 forces r|1.
            for l in range(-17*c-19,17*c+20):
                if not l:continue
                count+=1
                C=abs((2*c+z+l)*(2+l*(2*c+z+l)))
                if not C:
                    special+=1
                    C=low_coeff(c,z,l)
                max_coeff=max(max_coeff,C)
                for r in divisors(C):
                    if r<2:continue
                    divs+=1
                    L=3*r*r-(2+4*z+8*c)*r-1
                    if L%l:continue
                    p=L//l
                    if p<211 or r>p-2 or p%2==0:continue
                    if (r-1+z*p)%2:continue
                    b=(r-1+z*p)//2
                    if not 0<=b<p:continue
                    a=p*c+b;k=p*a+r-1
                    if k%2 or not p*p<=k<p**3-1:continue
                    integral+=1
                    # No primality test needed: exclude even composite candidates too.
                    if Z(p,p*p,a,r):continue
                    prime+=1
                    survive.append((p,k,c,z,l,r))
    print('cubic p>=211 small top digit:',count,'polynomials;',special,'zero constants;',divs,'divisors;',integral,'integer candidates;',prime,'Z roots;', 'max coefficient',max_coeff,'survivors',survive,flush=True)
    assert not survive

def tiny_primes():
    total=0; allowed=0; bad=[]
    for p in [3,5,7,11]:
        for E in [3,4,5]:
            m=p**E;Q=p**(E-1)
            for k in range(Q+1,m,2):
                T=delta(m,p,1,k,True);R=delta(m,p,1,k//2,False)
                for eps in [-1,1]:
                    total+=1
                    if T+eps*R==0:
                        if k==m-1:allowed+=1
                        else:bad.append((p,E,k,eps))
    print('small-prime E=3..5:',total,'signed bottom comparisons;',allowed,'middle;', 'unexpected',bad,flush=True)
    assert not bad and allowed==24

if __name__=='__main__':
    cubic_small_primes();cubic_large_primes();tiny_primes()

def closed_delta(m,p,s,k,weighted):
    M=p**s;d=m//M;a=k//d;X=k+1 if weighted else k
    S=(-1)**a*comb((2 if weighted else 1)*M-1,a)
    rho=lambda q: X%q
    c=lambda q:rho(q)*(q-rho(q))
    if weighted:
        R=X-a*d;den=(M-1)*(2*M-1)
        Z=(M-1)*((2*M-1)*((p-1)*R*R-c(p))-2*a*(p-1)*d*R)-(p-1)*d*d*a*(M-a)
        num=Z*S
        for v in range(1,s+1):
            h=p**v;z=(p+1)*c(h)-c(h*p)-p*c(h//p)
            av=a//h
            num+=den*z*(-1)**av*comb(2*M//h-1,av)
        den*=2*p*M
    else:
        den=M-1
        num=S*((p-1)*(X*den-d*M*a)+rho(p)*den)
        for v in range(1,s+1):
            h=p**v;z=rho(h*p)+p*rho(h//p)-(p+1)*rho(h)
            av=a//h
            num+=den*z*(-1)**av*comb(M//h-1,av)
        den*=p*M
    assert num%den==0
    return -num//den

def forced_dp(m,u,K,copies):
    # Distinct labeled points; remove one forced copy of u.
    a=[[0]*m for _ in range(K)];a[0][u]=1
    pts=list(range(1,m))*copies;pts.remove(u)
    for v in pts:
        for j in range(K-1,0,-1):
            for t in range(m):a[j][(t+v)%m]+=a[j-1][t]
    return [a[j][0] for j in range(K)]

def cross_checks():
    count=0;direct=0
    for p,E in [(3,3),(3,4),(5,3),(7,3),(11,3),(13,3),(3,5)]:
        m=p**E
        for s in range(1,E):
            for k in range(2,m,2):
                assert delta(m,p,s,k,True)==closed_delta(m,p,s,k,True)
                assert delta(m,p,s,k//2,False)==closed_delta(m,p,s,k//2,False)
                count+=2
    for p,E in [(3,3),(3,4),(5,2)]:
        m=p**E;K=m-1
        T=[forced_dp(m,p**(E-s),K,2) for s in range(1,E+1)]
        R=[forced_dp(m,p**(E-s),K//2,1) for s in range(1,E+1)]
        for s in range(1,E):
            for k in range(2,m,2):
                j=k//2
                assert T[s-1][k-1]-T[s][k-1]==delta(m,p,s,k,True)
                assert (-1)**j*(R[s-1][j-1]-R[s][j-1])==delta(m,p,s,j,False)
                direct+=2
    print('closed formula versus raw Fourier:',count,'cells; literal forced DP:',direct,'cells PASS')

if __name__=='__main__':cross_checks()
