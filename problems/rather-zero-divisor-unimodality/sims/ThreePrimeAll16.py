from math import comb,prod,isqrt
from fractions import Fraction as F
from itertools import permutations
from collections import Counter
from functools import cache
from EightFactors99 import moments, gate, early, certify, check
from HighHalf99 import data, prime_sieve

def box_bound(sides):
    sides=sorted(sides,reverse=True)
    while len(sides)<3:sides.append(1)
    # Elementary two-dimensional slice bound.
    a,b,c=sides[:3]; n=prod(sides[3:]); R=comb(a+b,a)**(c*n)
    # chain projection: fix all other coordinates
    r=prod(sides[1:]); return R,r

def orient_bounds(e):
    best=None
    # any order, evaluate by K later; sorted descending for now
    for v in set(permutations(e)):
        R=1;r=0
        for i,x in enumerate(v):
            lens=[(x+1)//2]+[a+1 for a in v[i+1:]]
            q,w=box_bound(lens);R*=q;r+=w
            if x%2:break
        # bound square-zero class count, excludes top
        Q=prod(x//2+1 for x in e)-1
        sig=all(x%2==0 for x in e)
        A=R*(1+sig+10*(Q-sig));
        a=0
        while 27**a<10**a*A:a+=1
        r+=bool(Q)
        # choose best t, K exact gate
        for t in (4,6,8,10,12,16,24,32):
            def gate(K):
                return K>=101 and K+1>r and F(t,t-2)*F(400*(a*a+2*a+2),361*K)+F(r*(r-1),2*(K+1-r))+F(1,1000)<F(9,20) and 1000*K*A <= 1<<(19*(K-1)//(20*t))
            lo=100;hi=max(101,10*(a+r+1)**2)
            while hi-lo>1:
                m=(hi+lo)//2
                if gate(m):hi=m
                else:lo=m
            assert gate(hi)
            if best is None or hi<best[0]:best=(hi,t,a,r,R,Q,v)
    return best

def C_for(K,T,w):
    C=1
    while 1:
        if F(1,1)/(F(99,100)*C*K*2)+F(2*T,1)/(F(99,100)**2*C*K)+F(1,1)/(F(99,100)*C*K*K*2)<F(1,10) and F(300,99)/(F(9,10)**3*F(99,100)**2*C)+F(T*T,1)/(F(9,10)**4*F(99,100)**4*C*C*K)<1:return C
        C+=1

def shapes3(maxomega=67):
    for m in range(9,maxomega):
        for a in range(m-2,0,-1):
            for b in range(min(a,m-a-1),0,-1):
                c=m-a-b
                if c<1 or c>b:continue
                if c==1 and b<=2:continue
                yield a,b,c
def lower(ee):
    a,b,c=ee
    return 2**(a-2)*3**b*5**c if a>=2 else 3**(b-1)*5**c

@cache
def iroot(n,k):
    if n<=0:return 0
    lo=0;hi=1<<((n.bit_length()+k-1)//k)
    while lo<hi:
        m=(lo+hi+1)//2
        if m**k<=n:lo=m
        else:hi=m-1
    return lo

def enumerate_cases(ee,lim):
    a,b,c=ee
    den=2**(a-2)*3**b if a>=2 else 3**(b-1)
    zmax=iroot((lim-1)//den,c)
    if zmax<5:return
    P=prime_sieve(zmax)
    for i,p in enumerate(P):
        if p**(a+b+c-2)>=lim:break
        bound=lim*p*p
        for j in range(i+1,len(P)):
            q=P[j];pre=p**a*q**b
            if pre*q**c>=bound:break
            for z in P[j+1:]:
                n=pre*z**c
                if n>=bound:break
                yield n,(p,q,z)

def main():
    assert 2**65*3**12>=1000*70**12
    assert 2*70**12>=71**12
    assert F(2)*F(400,361)*F(24**2+2*24+2,10*24**2)+F(24**2,2*(10*24**2+1-24))+F(1,1000)<F(9,20)
    ct=Counter();seen=set();byomega=Counter();maxn=maxlit=maxrows=worst=0
    for e in shapes3():
        T=prod(x+1 for x in e);perms=sorted(set(permutations(e)))
        if min(map(lower,perms))>=1000*T**4:continue
        ct['profiles_tested']+=1
        K,t,a,r,R,Q,v=orient_bounds(e);C=C_for(K,T,3);lim=C*K*K
        ee=[x for x in perms if lower(x)<lim]
        if not ee:continue
        ct['profiles_remaining']+=1
        local=Counter()
        for ep in ee:
            for n,p in enumerate_cases(ep,lim):
                assert n not in seen;seen.add(n);maxn=max(maxn,n)
                local['tuples']+=1;byomega[sum(e)]+=1
                N,S1,S2=moments(p,ep);J=early(K,N,S1,S2)
                assert gate(J,N,S1,S2)
                if J==K-1:local['early']+=1;continue
                local['residual']+=1
                fac=tuple(zip(p,ep));pairs,c,D,_=data(n,fac)
                lo=J+1;hi=min(K-1,(D-1)//2)
                bad,count,L=certify(n,fac,D,pairs,c,max(6,lo),hi)
                bad+=list(range(lo,min(hi,5)+1))
                local['intervals']+=count;worst=max(worst,L)
                if bad:
                    local['literal']+=1;local['inequalities']+=len(bad);maxlit=max(maxlit,n)
                    rows,_=check(n,fac,bad);maxrows=max(maxrows,rows)
                else:local['interval_pass']+=1
        ct.update(local)
        print(e,'K',K,'C',C,'t',t,'a',a,'r',r,'R',R,'Q',Q,'lex',v,dict(local),flush=True)
    assert ct['profiles_tested']==1843 and ct['profiles_remaining']==197
    assert ct['tuples']==9106
    print('TOTAL',dict(ct),'by Omega',sorted(byomega.items()),'maxn',maxn,'maxliteral',maxlit,'maxrows',maxrows,'maxLscale',worst,'PASS',flush=True)

if __name__=='__main__':main()
