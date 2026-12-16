"""Exact scalar and literal-subset tests for the mixed target-collapse theorem."""
from functools import lru_cache
from math import comb, gcd


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


@lru_cache(None)
def divisors(n):
    return tuple(d for d in range(1, n + 1) if n % d == 0)


@lru_cache(None)
def phi(n):
    return sum(gcd(i, n) == 1 for i in range(1, n + 1))


@lru_cache(None)
def B(F, m, j, s):
    if s < 0:
        return 0
    M = F*m
    num = sum(phi(d)*sum((-1)**(s-d*h)*C(M//d,h)*C(s-d*h+j-1,j-1)
                         for h in range(s//d+1)) for d in divisors(F))
    assert num % F == 0
    return num//F


def literal(F, m, j, cap):
    dp = [[0]*F for _ in range(cap+1)]
    dp[0][0] = 1
    seen = 0
    for y in range(F):
        for _ in range(m-j if y == 0 else m):
            seen += 1
            for s in range(min(cap,seen),0,-1):
                for z in range(F):
                    dp[s][z] += dp[s-1][(z-y)%F]
    return [row[0] for row in dp]


def raw_V(F,m,L,k,R):
    v = [0,0,0]
    q = R*L
    for d in divisors(F):
        for h in range(k//(q*d)+1):
            T = k//R-h*L*d
            w = phi(d)*(-1)**h*C(F*m//d,h)
            v[0] += w
            v[1] += w*T
            v[2] += w*T*(T+1)//2
    return v


def formula_V(F,m,L,k,R):
    s = k//(R*L)
    J = k//R-L*s
    b,x,c = B(F,m,1,s),B(F,m,2,s-1),B(F,m,3,s-1)
    v = [b,J*b-L*x,-L*L*c-L*(2*J+1-L)*x//2+J*(J+1)*b//2]
    return [F*(-1)**s*z for z in v]


def raw_row(F,m,L,k,R,r):
    q = R*L
    return sum(phi(d)*sum((-1)**h*C(F*m//d,h)*sum(k-h*q*d-i+1
               for i in range(r,k-h*q*d+1,R)) for h in range(k//(q*d)+1))
               for d in divisors(F))


def tests():
    literal_checks = profiles = rows = lifts = 0
    for F in range(1,26,2):
        for m in (3,5,7):
            if m == 3 and gcd(F,3) != 1:
                continue
            M = F*m
            for j in (1,2,3):
                seq = literal(F,m,j,(M-1)//2)
                for s,x in enumerate(seq):
                    assert x == B(F,m,j,s)
                    literal_checks += 1
                if j == 3:
                    assert all(seq[r]>=seq[r-1] for r in range(1,(M-3)//2+1)
                               if m>=5 or r!=1)
            for s in range(1,(M-1)//2+1):
                b,x,y,c = B(F,m,1,s),B(F,m,2,s-1),B(F,m,2,s),B(F,m,3,s-1)
                assert b==x+y and x>0 and y>0 and 2*b*c!=x*y
    for R,L in ((3,1),(3,3),(3,9),(5,1),(5,5),(15,1),(15,3),(21,1),(35,1)):
        for F in range(1,18,2):
            if gcd(R,F)!=1:
                continue
            for m in (3,5,7):
                if m==3 and gcd(F,3)!=1:
                    continue
                q=R*L
                for k in range(2,(q*F*m-3)//2+1):
                    v=raw_V(F,m,L,k,R)
                    assert v==formula_V(F,m,L,k,R)
                    a=k%R+1
                    vals=[R*v[2]+(a-r)*v[1]+max(a-r,0)*v[0]
                          for r in range(1,R) if gcd(r,R)==1]
                    assert any(vals)
                    profiles+=1
                    if k%23==0:
                        for r,y in zip((r for r in range(1,R) if gcd(r,R)==1),vals):
                            assert y==raw_row(F,m,L,k,R,r)
                            rows+=1
    # Root cohort identity: every b lift is a unit; exact geometric residue sums.
    # The projected exponent survives iff divisible by q/rad(q).
    for q,R in ((3,3),(9,3),(27,3),(15,15),(45,15),(75,15),(225,15)):
        for f in (1,3,5,9,15):
            if any(f%p==0 and q%p!=0 for p in (3,5)):
                continue
            N=q*f
            for z in range(N):
                if gcd(z,q)!=q//R:
                    continue
                for v in range(1,q):
                    if gcd(v,q)!=1:
                        continue
                    b=pow(v,-1,q)
                    exps=[(-z*(b+q*t))%N for t in range(f)]
                    assert all(gcd(b+q*t,N)==1 for t in range(f))
                    if z%f==0:
                        assert len(set(exps))==1
                        ex=(-b*(z//f))%q
                        assert exps[0]==f*ex
                        assert (ex%(q//R)==0)==(f==1)
                    else:
                        order=f//gcd(f,z)
                        assert order>1 and len(set(exps))==order
                        assert len(exps)==f
                    lifts+=1
    print(f'PASS {literal_checks} literal/character counts; {profiles} aggregate profiles; '
          f'{rows} raw rows; {lifts} exact root cohorts')


if __name__=='__main__':
    tests()
