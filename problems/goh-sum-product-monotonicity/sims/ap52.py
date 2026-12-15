from math import gcd,lcm
from fractions import Fraction
from collections import Counter
from itertools import combinations

def ap_terms(a,d,k):
    assert gcd(a,d)==1 and a>0 and d>0
    A=[a+i*d for i in range(k)]
    b=A[-1]
    C=Counter()
    for r in range(1,k+1):
        s=1 if r%2 else -1
        for S in combinations(A,r):
            L=lcm(*S)
            t=(a*a*pow(L,-1,d))%d
            u=(b*S[0]-L*t)//d
            v=(L*t-a*S[-1])//d
            assert (b*S[0]-L*t)%d==0 and (L*t-a*S[-1])%d==0
            assert u+v>=0
            C[Fraction(u,L)]+=s; C[Fraction(v,L)]+=s
    return {r:c for r,c in C.items() if c}

def ap_card(C,h):
    return 1+sum(c*((r.numerator*h)//r.denominator) for r,c in C.items())

def ap_delta(C,h):
    return ap_card(C,h+1)-ap_card(C,h)

if __name__=='__main__':
    for a in range(1,10):
        for d in range(1,10):
            if gcd(a,d)!=1:continue
            for k in range(2,7):
                C=ap_terms(a,d,k); A=[a+i*d for i in range(k)]
                for h in range(1,10):
                    actual=len({x*(h*a+j*d) for x in A for j in range(h*(k-1)+1)})
                    assert actual==ap_card(C,h),(a,d,k,h,actual,ap_card(C,h))
    print('Direct set tests pass')
    for a,d,k,h,f,g in [
      (7,30,7,4356976298793,179187759084495,179187759084491),
      (7,6,8,4738561306,244953137543,244953137541),
      (301,24,10,924253162587040062998649,82576450023294683720152026,82576450023294683720152019)]:
        C=ap_terms(a,d,k); P=lcm(*[a+i*d for i in range(k)])
        assert (ap_card(C,h),ap_card(C,h+1))==(f,g)
        assert ap_delta(C,h+P)==g-f
        print(a,d,k,h,f,g,'delta',g-f,'period',P)

    ds=[ap_delta(ap_terms(1,1,5),h) for h in range(60)]
    assert Counter(ds)=={13:40,15:20}
    print('Five consecutive terms:',Counter(ds))
