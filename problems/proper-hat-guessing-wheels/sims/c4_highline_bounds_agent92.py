"""Additional exact high-line count obstruction."""
from c4_adjacent_bounds_agent92 import bip,adj,stability
def highline(q,s):
    n=q-1; A=n-1-s; B=n-2*s-2; k0=n*(n-1-2*s); mu=s*q
    if B<=0: return True
    I=(n-s)**2+n*(n-1-s)**2
    L0=max(0,-(-(I-s*n*n)//(n-s)))
    if 10000*L0<2809*n*n: return True
    return 30600*(2*A*mu-n*k0)>=B*(10600*mu-2491*n*n)
if __name__=="__main__":
    for s,target in [(2,8),(3,11),(5,18),(40,137),(52,177),(100,339),(1000,3381),(10000,33791)]:
        assert not bip(4*s+1,s)
        u=max(q for q in range(2,4*s+1) if bip(q,s) and adj(q,s) and stability(q,s) and highline(q,s))
        assert u==target
        print(s,u)

from math import isqrt
def highline_rational(q,s,d=100000):
    n=q-1; A=n-1-s; B=n-2*s-2; k0=n*(n-1-2*s); mu=s*q
    if B<=0: return True
    I=(n-s)**2+n*(n-1-s)**2
    L0=max(0,-(-(I-s*n*n)//(n-s)))
    slack=2*A*mu-n*k0
    if L0>mu or L0>n*n or slack<0: return False
    p=isqrt(d*d*L0)//n
    return not p or 2*d*(d+p)*slack>=B*p*(2*d*mu-(d-p)*n*n)
if __name__=="__main__":
    for s,target in [(1000,3380),(10000,33783)]:
        u=max(q for q in range(2,4*s+1) if bip(q,s) and adj(q,s) and highline_rational(q,s))
        assert u==target
        print("rational",s,u)
