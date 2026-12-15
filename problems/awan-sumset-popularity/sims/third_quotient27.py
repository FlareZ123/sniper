from math import comb, gcd, isqrt
from fractions import Fraction

def valuation(n, p):
    if n == 0:
        return 10**9
    n = abs(n); v = 0
    while n % p == 0:
        n //= p; v += 1
    return v

def factor(n):
    res = {}
    p = 2
    while p*p <= n:
        if n%p == 0:
            v=valuation(n,p);res[p]=v;n//=p**v
        p = 3 if p==2 else p+2
    if n>1:res[n]=1
    return res

def vp(q,p):
    if not q: return 10**9
    return valuation(q.numerator,p)-valuation(q.denominator,p)

def check(a,b):
    D=comb(a+4,4)+comb(b+4,4); M=12*D+1; L=32*M-25; E=L-25
    x,y=2*a+5,2*b+5; S=x*x+y*y; P=x*y; T=x*x-y*y; C=E+5*S
    A=S-5;s=(S-10)//8;t=T//8
    assert S%8==2 and T%8==0
    assert s*s+t*t==M and A*A-2*P*P==L
    assert C*C-64*M*P*P==L*T*T
    assert C*C+2*E*P*P==L*S*S
    X=Fraction(C*C,P*P);Y=Fraction(L*C*T*S,P**3)
    assert Y*Y==X*(X-64*M)*(X+2*E)
    parity={}; counts=[0,0,0,0,0,0]
    for side,n in [('G',M),('R',L)]:
        for p,e in factor(n).items():
            if p==5 or not (p%4==1 if side=='G' else p%8 in (1,7)):
                continue
            d=min(valuation(s,p),valuation(t,p)) if side=='G' else min(valuation(A,p),valuation(P,p))
            assert 0<=2*d<=e
            node=0 if side=='G' else 64*M%p
            singular=vp(X,p)>=0 and vp(Y,p)>0 and (X.numerator*pow(X.denominator,-1,p))%p==node
            actual=min(vp(Y,p),e) if singular else 0
            expected=2*d if side=='G' else e-2*d
            assert actual==expected,(a,b,side,p,e,d,actual,expected)
            counts[(0 if side=='G' else 3)+(0 if d==0 else 2 if 2*d==e else 1)]+=1
            if e%2==0:
                assert actual%2==0
                assert (actual//2)%2==(d+(e//2 if side=='R' else 0))%2
                parity[side,p]=d%2
    return D,M,L,parity,counts

if __name__=='__main__':
    from time import perf_counter
    start=perf_counter(); counts=[0]*6; total=0
    for a in range(101):
        for b in range(a+1):
            D,M,L,parity,c=check(a,b);total+=1;counts=[x+y for x,y in zip(counts,c)]
    print('Local-model exact checks:',total,'pairs; G(extreme,interior,central), R(extreme,interior,central):',counts,flush=True)
    assert total==5151 and counts==[9820,1,92,11509,2,43]
    seen={}; collisions=0; changed=0
    for a in range(1001):
        for b in range(a+1):
            D=comb(a+4,4)+comb(b+4,4)
            if D in seen:
                collisions+=1
                aa,bb=seen[D]
                _,M,L,p,_=check(a,b); _,_,_,q,_=check(aa,bb)
                flips=sorted(k for k in p if p[k]!=q[k]); 
                if flips:
                    changed+=1
                    if changed<=6: print('actual parity-changing collision:',D,(aa,bb),(a,b),'M nonsquare:',isqrt(M)**2!=M,'flips',flips)
            else: seen[D]=(a,b)
    print('Collision probe:',collisions,'collisions,',changed,'change even-exponent allocation parity; seconds',round(perf_counter()-start,2))
    assert collisions==131 and changed==10
    for D,a,b,c,d,p,side in [(6441120,108,46,109,13,31,'R'),(49362565,166,137,181,82,29,'G')]:
        DD,M,L,v,_=check(a,b); DD2,_,_,w,_=check(c,d)
        assert DD==DD2==D and isqrt(M)**2!=M and v[side,p]!=w[side,p]
        z=0
        while comb(z+4,4)<D:z+=1
        assert comb(z+4,4)>D
    print('Two explicit unlisted rank >=2 obstruction certificates PASS')
