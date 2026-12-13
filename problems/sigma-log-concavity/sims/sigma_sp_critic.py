"""Exact TTSP profile diagnostic, not a substitute for the unbounded proof."""
from collections import defaultdict

# profile: parity 0=same, 1=opposite, then A3,B3,A4,B4.
def series(p,q):
    parity, a,b,c,d=p
    parity2, e,f,g,h=q
    return (parity^parity2,a*e+2*b*f,a*f+b*e+b*f,c*g+3*d*h,c*h+d*g+2*d*h)

def parallel(p,q):
    assert p[0]==q[0]
    return (p[0],*(p[i]*q[i] for i in range(1,5)))

def check(p):
    parity,a,b,c,d=p
    if parity==0:
        assert 0<b<=a and 0<d<=c
        assert c**3<=a**5*b
        assert d<=a*b
    else:
        assert 0<=a<=b and 0<=c<=d and b>0 and d>0
        assert c*c<=b**3*a
        assert d<=b*b
        if a:
            assert 5*d<=4*b*b
        else:
            assert c==0

def profiles(max_edges=13):
    dp=[set() for _ in range(max_edges+1)]
    dp[1].add((1,0,1,0,1))
    for n in range(1,max_edges+1):
        for k in range(1,n//2+1):
            for p in dp[k]:
                for q in dp[n-k]:
                    dp[n].add(series(p,q))
                    if p[0]==q[0]:
                        dp[n].add(parallel(p,q))
        for p in dp[n]:
            check(p)
        print(n,len(dp[n]))
    print('PASS total profiles (with repeated edge-count occurrences)',sum(map(len,dp)))

if __name__=='__main__':
    profiles()
