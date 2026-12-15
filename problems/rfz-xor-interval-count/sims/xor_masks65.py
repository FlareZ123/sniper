from itertools import product

def count(a,b,c):
    return sum((x ^ y) < c for x in range(a) for y in range(b))

def formula(a,b,c):
    z = a ^ b ^ c
    p = 1 << (z.bit_length() - 1) if z else 0
    T = 2*p if p else 1
    A, u = divmod(a,T)
    B, v = divmod(b,T)
    C, w = divmod(c,T)
    # all high bits have even parity; pairwise AND identifies missing bound
    x, y, z = (B & C)*T, (A & C)*T, (A & B)*T
    r = x*y + y*z + z*x + x*u + y*v + z*w
    if not p:
        return r
    U,V,W = u%p,v%p,w%p
    if u>=p and v>=p and w>=p:
        return r+p*p+U*V+V*W+W*U
    if u>=p:
        return r+V*W
    if v>=p:
        return r+U*W
    assert w>=p
    return r+U*V

if __name__ == '__main__':
    # independent prefix histogram, all 274625 triples.
    n=64
    for a in range(n+1):
        for b in range(n+1):
            hist=[0]*n
            for x in range(a):
                for y in range(b): hist[x^y]+=1
            r=0
            for c in range(n+1):
                assert formula(a,b,c)==r,(a,b,c,formula(a,b,c),r)
                if c<n:r+=hist[c]
    print('PASS 274625 literal-prefix cases')
    # test at arbitrarily wider bit widths against independent digit recursion
    import random
    random.seed(65)
    def recursive(a,b,c):
        if min(a,b,c)==0:return 0
        p=1<<(max(a,b,c).bit_length()-1)
        high=[a>=p,b>=p,c>=p]
        lo=[a%p,b%p,c%p]
        k=sum(high)
        if k==1:
            vals=[lo[i] for i in range(3) if not high[i]]
            return vals[0]*vals[1]
        if k==2:
            i=high.index(False)
            return p*lo[i]+recursive(*lo)
        return p*p+lo[0]*lo[1]+lo[0]*lo[2]+lo[1]*lo[2]
    for _ in range(10000):
        a,b,c=(random.getrandbits(random.randrange(1,1000)) for i in range(3))
        assert formula(a,b,c)==recursive(a,b,c)
    print('PASS 10000 random up-to-999-bit cases vs recursive decomposition')
