#!/usr/bin/env python3
"""Independent exact rank-DP and sign-word replay for Agent 27's review.
No external dependencies. Floating-point quadrature is only a check, not a proof.
"""
from fractions import Fraction
from itertools import permutations, product
from math import erf, exp, pi, sqrt, factorial

PATS = tuple(''.join(map(str, p)) for p in permutations((1,2,3)))

def std(values):
    return ''.join(str(1 + sum(y < x for y in values)) for x in values)

def rank_dp(allowed, nmax):
    """Return exact count, totals for each triple at each n >= 2.
    State [i][j] records penultimate and final ranks; index 0 unused.
    Each update uses three prefix-sum intervals for the old penultimate rank.
    """
    allowed = set(allowed)
    a = [[[0]*7 for _ in range(3)] for _ in range(3)]
    a[1][2][0] = a[2][1][0] = 1
    yield 2, (2, [0]*6)
    for n in range(2, nmax):
        pref = [[[0]*7 for _ in range(n+1)] for _ in range(n+1)]
        for j in range(1, n+1):
            for i in range(1, n+1):
                pref[j][i] = [x+y for x,y in zip(pref[j][i-1], a[i][j])]
        b = [[[0]*7 for _ in range(n+2)] for _ in range(n+2)]
        for j in range(1,n+2):
            for k in range(1,n+2):
                if j == k:
                    continue
                if j < k:
                    oldj = j
                    ranges = (('123',1,j-1),('213',j+1,k-1),('312',k,n))
                else:
                    oldj = j-1
                    ranges = (('132',1,k-1),('231',k,j-2),('321',j,n))
                out = b[j][k]
                for p,l,r in ranges:
                    if l > r or p not in allowed:
                        continue
                    z = [x-y for x,y in zip(pref[oldj][r], pref[oldj][l-1])]
                    for q in range(7):
                        out[q] += z[q]
                    out[1+PATS.index(p)] += z[0]
        total = [sum(b[j][k][t] for j in range(1,n+2) for k in range(1,n+2)) for t in range(7)]
        assert sum(total[1:]) == (n-1)*total[0]
        yield n+1, (total[0],total[1:])
        a = b

def brute(allowed,n):
    a = 0
    b = [0]*6
    for p in permutations(range(n)):
        pats = [std(p[i:i+3]) for i in range(n-2)]
        if all(x in allowed for x in pats):
            a += 1
            for x in pats:
                b[PATS.index(x)] += 1
    return a,b

def simpson(f,a,b,N=4096):
    h=(b-a)/N
    return h/3*(f(a)+f(b)+sum((4 if i%2 else 2)*f(a+i*h) for i in range(1,N)))

def singletons():
    a=1/3+pi/(9*sqrt(3))-sqrt(3)/(2*pi)
    b=1/3-pi/(9*sqrt(3))
    c=sqrt(3)/pi-1/3
    avoid123=[0,a,a,b,b,c]
    lo,hi=1.,2.
    for _ in range(60):
        k=(lo+hi)/2
        if sqrt(pi/2)*erf(k/sqrt(2)) < 1:
            lo=k
        else:
            hi=k
    k=(lo+hi)/2
    B=exp(-k*k/2)
    C0,C1=1-B,(1-k*B)/2
    cfun=lambda x:sqrt(pi/2)*(erf(k/sqrt(2))-erf(x/sqrt(2)))
    hfun=lambda x:cfun(x)*exp(x*x/2)
    J=simpson(lambda x:cfun(x)*hfun(x),0,k)
    H=simpson(hfun,0,k)
    N123=C0-J
    N321=B-J
    N312=J-C1
    N231=B-k*C0+C1/2+(k-.5)*J-(.5-B)*H
    N132=N312-N231
    avoid213=[v/(k*B) for v in (N123,N132,0,N231,N312,N321)]
    return avoid123,avoid213

def sign_count(w):
    v=[1]
    for bit in w:
        pre=[0]
        for x in v:
            pre.append(pre[-1]+x)
        n=len(v)
        if bit=='1':
            v=pre
        else:
            v=[pre[n]-x for x in pre]
    return sum(v)

def periodic(i,ell):
    return ''.join('110'[(i+j)%3] for j in range(ell))

SIGN_ALLOWED={'1101','1011','0110','0010','0100','1001','1110'}

def sign_words(ell):
    A=[periodic(i,ell) for i in range(3)]
    B=[''.join('1' if x=='0' else '0' for x in w) for w in A]
    E=['1'+periodic(0,ell-1)]
    return A,B,E

def replay_sign():
    words=0
    for ell in range(4,13):
        A,B,E=sign_words(ell)
        brute_words={''.join(w) for w in product('01',repeat=ell) if all(''.join(w[i:i+4]) in SIGN_ALLOWED for i in range(ell-3))}
        assert set(A+B+E)==brute_words
        words+=len(brute_words)
        if ell<=7:
            cnt=sum(sign_count(w) for w in A+B+E)
            actual=sum(all(''.join('1' if p[j]<p[j+1] else '0' for j in range(i,i+4)) in SIGN_ALLOWED for i in range(ell-3)) for p in permutations(range(ell+1)))
            assert actual==cnt
    print('sign graph:',words,'word matches through length 12; permutations through n=8')
    for ell in (89,90,91,179,180,181):
        A,B,E=sign_words(ell)
        cA=sum(map(sign_count,A));cB=sum(map(sign_count,B));cE=sign_count(E[0])
        assert cA==cB
        asc=sum(sign_count(w)*w[:ell-3].count('1') for w in A+B+E)
        norm=cA+cB+cE
        print('n',ell+1,'residue',ell%3,'B mass',float(Fraction(cB,norm)),'aggregate popularity',float(Fraction(asc,(ell+1)*norm)), 'normalized growth root',float((norm/factorial(ell+1))**(1/(ell+1))))

def main():
    expected=singletons()
    families=[set(PATS)-{'123'},set(PATS)-{'213'},{'213','231','321'},{'132','213','321'}, {'132','213','312','321'},{'123','132','312','321'},{'123','231','312','321'}]
    comparisons=0
    for idx,allow in enumerate(families):
        seq=dict(rank_dp(allow,55))
        for n in range(2,8):
            assert seq[n]==brute(allow,n),(idx,n)
            comparisons+=1
        def means(n):
            c,t=seq[n]
            return [Fraction(x,c) for x in t]
        slopes=[float(x-y) for x,y in zip(means(55),means(54))]
        print('allowed',','.join(sorted(allow)),'n=55 incremental mean',*[round(x,12) for x in slopes])
        if idx<2:
            assert max(abs(x-y) for x,y in zip(slopes,expected[idx])) < 2e-10,(slopes,expected[idx])
    print('exact rank DP:',comparisons,'brute-force comparisons; 2 singleton formula vectors checked at n=55')
    replay_sign()

if __name__=='__main__':
    main()
