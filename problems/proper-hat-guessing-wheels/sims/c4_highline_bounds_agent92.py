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
