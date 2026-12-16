"""Independent exact arithmetic audit of the pinned A40 and Director proofs.
Run Python 3 (stdlib only). It is not required by the new star-gap proof.
"""
from fractions import Fraction
from math import comb


def choose(n,k):
    return comb(n,k) if n>=k else 0


def a40():
    table = [(7,3,2782522),(8,3,2653755),(9,4,3636041),(11,4,3470836),
             (13,5,4410473),(16,6,5333902),(17,7,6352226),(19,7,6285041),
             (23,8,7231831),(25,9,8229950),(27,9,8197353),(29,10,9198954),
             (31,10,9173797),(32,10,9163104)]
    S = 10**6
    for q,d,B in table:
        costs={}
        for c in range(2,q-1):
            a=Fraction(c,q-c)
            prob=a/(q+a)
            cost=0
            for j in range(d+1):
                n=(S*prob.numerator+prob.denominator-1)//prob.denominator
                cost+=(d+1-j)*n
                prob*=Fraction(q-j)/(q-j-1+a)
            costs[c]=cost
        # All compositions through exact attainable weights, rather than a relaxed DP.
        dp=[None]*(q+1)
        dp[0]=0
        for s in range(1,q+1):
            a=[cost+dp[s-c] for c,cost in costs.items() if c<=s and dp[s-c] is not None]
            if a: dp[s]=max(a)
        assert dp[q]==B, (q,dp[q],B)
        assert (q-1)*B<S*choose(d+3,3)
        r,e=q-d+1,d-1
        assert r>=4 and r>e and r>2*e-3
        assert r*choose(r,3)>2*choose(q-1,3)
        if q%2==0:
            assert r>2*e and 2*r>q+1
            assert r*choose(r-1,2)>2*choose(2*q-3-r,2)
    print('A40: 14 finite prime powers, all exact rank and graph guards PASS')


def degree(T):
    return next(d for d in range(1,T+2) if choose(d+3,3)>T)


def cross(q,u,v,a,b,A,B):
    # Directly enumerate all possible in-plane counts; no derived-range dependence.
    return any(s>=2 and t>=2*A-b and s<=a-B+1 and t<=b-A+1 and
               u*s+v*t <= (q-2)*min(u,v) and
               s*max(A-t,0)<=b-t and t*max(B-s,0)<=a-s
               for s in range(2,a) for t in range(b))


def skew_impossible(a,b,E):
    lo,extra=divmod(E,a)
    return (a-extra)*choose(lo,3)+extra*choose(lo+1,3)>2*choose(b,3)


def cases(q,T,r,weighted):
    total=0; exc=[]
    for u in range(3,(q+1)//2):
        v=q-u
        for a in range(r,(T-r*v)//u+1):
            for b in range(r,(T-a*u)//v+1):
                W=T-a*u-b*v
                J=(a-1)//(q//u-1) if q%u==0 else 0
                A=max(r,q-W//3-J) if weighted else r
                B=max(r,q-W//u) if weighted else r
                E=max(a*A,b*B)
                if A>b or B>a or E>q*min(a,b): continue
                total+=1
                if ((cross(q,u,v,a,b,A,B) or not skew_impossible(a,b,E)) and
                    (cross(q,v,u,b,a,B,A) or not skew_impossible(b,a,E))):
                    exc.append((u,a,b))
    return total,exc


def director():
    for q in (16,17,19,23,25,27,29,31,32,37):
        T=q*(q-1); r=q-degree(T)+1
        n,exc=cases(q,T,r,True)
        print(q,r,n,len(exc))
        for u,a,b in exc:
            assert ((q==16 and ((u==3 and b>=12) or (u==4 and b>=11) or (u==5 and b>=12))) or
                    (q%2==1 and u==3 and b>=q-3))
            v=q-u; L=(T-b*v)//u
            assert L<2*q and b*choose(q,3)>2*choose(L,3)
            if u==3: assert 2*v+u*(1+(q+u-1)//u)>(q-2)*u
            if u==4: assert 3*v+u*(1+(q+u-1)//u)==(q-2)*u
            if u==5: assert 2*v+u*(2*q-L)>(q-2)*u
        if q%2: assert q*(q-degree(T-q*r))>T-q*r
    n,exc=cases(32,752,17,False)
    assert not exc
    print('q32 residual',n)
    for n in range(17,63):
        D=max(16,n-30)
        assert D*choose(D-4,2)>2*choose(n-D-1,2)
        assert all(s*(D-s+2)>n for s in range(6,min(14,n)+1))
    vals=((16,128,1,8),(16,64,2,9),(32,480,1,19),(32,176,2,22),
          (32,752,1,17),(32,208,2,22),(32,480,2,18),(32,192,3,21))
    for q,T,k,r in vals: assert q-k-degree(T)+1==r
    for q,T,k in ((16,64,2),(32,176,2),(32,208,2),(32,192,3)):
        assert q*(q-k-degree(T)+2)>2*T
    print('Director: all profiles, exceptional margins and residual guards PASS')


if __name__=='__main__':
    a40()
    director()
