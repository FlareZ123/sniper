from math import comb, prod
from itertools import combinations, product
from fractions import Fraction

def residual(d, ms):
    if not ms:
        return [1]
    ranges = [range(0,ms[0]+1)]+[range(a+1,b+1) for a,b in zip(ms,ms[1:])]
    lo = sum(r.start for r in ranges)
    hi = sum(r.stop-1 for r in ranges)
    out = [0]*(hi-lo+1)
    for a in product(*ranges):
        c=prod(comb(d,x) for x in a)*prod(y-x for x,y in combinations(a,2))
        out[sum(a)-lo] += c
    assert out[0] and out[-1]
    return out

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def gcd(a,b,mod=None):
    a,b=list(a),list(b)
    if mod:
        a,b=trim([x%mod for x in a]),trim([x%mod for x in b])
    else:
        a,b=[Fraction(x) for x in a],[Fraction(x) for x in b]
        trim(a);trim(b)
    while b:
        inv=pow(b[-1],-1,mod) if mod else 1/b[-1]
        while len(a)>=len(b):
            c=a[-1]*inv
            if mod: c%=mod
            i=len(a)-len(b)
            for j,v in enumerate(b):
                a[i+j]-=c*v
                if mod:a[i+j]%=mod
            trim(a)
        a,b=b,a
    return a

def test_small():
    total=0
    for d in range(2,9):
        hits=[];possible=0
        for k in range(1,d+1):
            for ms in combinations(range(d),k):
                q=residual(d,ms)
                r=residual(d,ms[:-1])
                assert q[0] and sum((-1)**i*v for i,v in enumerate(q))
                p=1009
                assert q[-1]%p and r[-1]%p
                total+=1
                if len(gcd(q,r,p))>1:
                    possible+=1
                    g=gcd(q,r)
                    if len(g)>1: hits.append((ms,[str(x/g[-1]) for x in g]))
        print(f'd={d} prefixes={2**d-1}, mod candidates={possible}, exact hits={hits}')
        if d<8:assert not hits
        else: assert hits==[((1,2,3,4,6), ['1/2','1'])]
    print('total',total)
if __name__=='__main__':test_small()
