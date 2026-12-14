#!/usr/bin/env python3
"""Exact scalar necessary-condition checker for AG(3,17) coplanar high forms."""
from itertools import combinations, product

def balanced(k,c):
    a,b=divmod(k,c)
    return c*a*(a-1)//2+b*a

def possible(e,h,k):
    t,d=68-e,13-e
    cap=k*(k-1)-balanced(k,17)
    dp={0:h*balanced(k,4)}
    for _ in range(17-h):
        new={}
        for used,val in dp.items():
            for c in range(4,min(k,17)+1):
                j=used+max(1,min(c,(t+c-1)//c)-4)
                if j<=d:
                    new[j]=min(new.get(j,10**9),val+balanced(k,c))
        dp=new
    return min(dp.values(),default=10**9)<=cap

def profiles(k,t,low=1):
    if k==0:
        if t==0: yield ()
        return
    for a in range(max(low,t-17*(k-1)),min(17,t//k)+1):
        for b in profiles(k-1,t-a,a):yield (a,)+b

def paircap(w):
    return sum(2 if a+b<=16 else int(a+b==17) for a,b in combinations(w,2))

def main():
    actual={}
    for e in range(4,14):
        for h in range(e+4,18):
            ks=[k for k in range(8,69-e) if possible(e,h,k)]
            if ks: actual[e,h]=ks
    expected={(4,8):list(range(13,25)),(4,9):list(range(13,20)),
              (4,10):list(range(13,17)),(5,9):list(range(13,20)),
              (5,10):list(range(13,17)),(6,10):list(range(13,17))}
    assert actual==expected
    print('K>=8 collision-deficit survivors:',actual)
    expected_caps=[14,16,18,18,18,18,18,20,20,20]
    for e in range(4,14):
        w=list(profiles(6,68-e)); cap=max(map(paircap,w))
        assert cap==expected_caps[e-4] and cap<2*(e+4)
        print('K=6:',e,len(w),cap,2*(e+4))
    assert not any(possible(e,h,7) for e in range(5,14) for h in range(e+4,18))
    assert 3*8>7*6//2 and 17*7-(4*17+9)==7*6 and 64>7*8
    print('K=7: all e>=5 excluded by scalar relaxation; e=4 analytic')
    squares={x*x%17 for x in range(17)}
    found={}
    for a,b,c,d in product(range(17),repeat=4):
        if all(((((x+a)*x+b)*x+c)*x+d)%17 in squares for x in range(17)):
            found[a,b,c,d]=True
    expected={(2*u%17,(u*u+2*v)%17,2*u*v%17,v*v%17)
              for u,v in product(range(17),repeat=2)}
    assert set(found)==expected and len(found)==289
    print('monic quartics: 83521 checked, all 289 everywhere-square quartics are polynomial squares')
    print('PASS')

if __name__=='__main__':main()
