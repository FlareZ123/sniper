"""Exact checks for membership-independent pooled-order window switching."""
from fractions import Fraction as F
from itertools import combinations
from random import Random
from check_inverse_rank129 import tournament, gf_rank


def windows(k,d,off):
    return [(i,i+d) for i in range(off,k-d,d+1)]


def selected_consecutive(mask,k):
    p=[i for i in range(k) if mask>>i&1]
    return set(zip(p,p[1:]))


def expected_pairs(mask,k):
    adj=selected_consecutive(mask,k)
    z=F(0)
    for d in range(1,5):
        for off in range(d+1):
            z+=F(5-d,30)*sum(e in adj for e in windows(k,d,off))
    return z


def image(B,x):
    return sum(((row&x).bit_count()%2)<<i for i,row in enumerate(B))


def parity(A,x,k):
    return sum(((row&x).bit_count()%2)<<i for i,row in enumerate(A))&x


def switches(A,B,x,target,k,d,off):
    """Use full pooled geometry, then legitimate parity/profile reveals."""
    G=image(B,x)
    free=[]
    for a,b in windows(k,d,off):
        e=(1<<a)|(1<<b)
        if (x&e).bit_count()%2 or any(x>>i&1 for i in range(a+1,b)):
            continue
        free.append((a,b,e))
    # Each free interval contributes an even count to all later positions.
    active=[]
    fixed=x
    for a,b,e in free:
        pos=(x&((1<<a)-1)).bit_count()%2
        ca=(target>>a&1)^(G>>a&1)^(B[a]>>a&1)
        cb=(target>>b&1)^(G>>b&1)^(B[b]>>b&1)
        if ca==pos and cb==1-pos:
            active.append(e);fixed&=~e
        else:
            # In a successful assignment an invalid even candidate is empty.
            assert x&e==0
    # The actual selected consecutive candidates must all be active.
    assert sum(e in active for a,b,e in free if x&e==e)==sum((a,b) in selected_consecutive(x,k) for a,b in windows(k,d,off))
    # Every assignment preserving G is precisely a successful one within the
    # revealed cell (the G condition itself is part of the reveal).
    for y in range(1<<len(active)):
        z=fixed
        for i,e in enumerate(active):
            if y>>i&1:z|=e
        if image(B,z)==G:
            assert parity(A,z,k)==(target&z)
    return len(active)


def check():
    ncases=0;cells=0;toggles=0
    for k in range(1,13):
        for x in range(1<<k):
            p=selected_consecutive(x,k)
            z=expected_pairs(x,k)
            assert z==sum((F(max(5-(b-a),0),30) for a,b in p),F(0))
            assert z>=F(5*x.bit_count()-k-4,30)
            ncases+=1
    rng=Random(1295081)
    for k in range(2,11):
        for _ in range(30):
            mat=tournament(k,rng)
            # Incoming matrix, reference earlier->later, arbitrary fixed order.
            A=[sum(mat[j][i]<<j for j in range(k)) for i in range(k)]
            B=[row^((1<<i)-1) for i,row in enumerate(A)]
            assert all((B[i]>>j&1)==(B[j]>>i&1) for i,j in combinations(range(k),2))
            for _ in range(10):
                x=rng.randrange(1<<k)
                target=parity(A,x,k)|(rng.randrange(1<<k)&~x)
                for d in range(1,5):
                    for off in range(d+1):
                        h=switches(A,B,x,target,k,d,off)
                        cells+=1;toggles+=1<<h
    print('PASS window-patterns=%d reveal-cells=%d switch-assignments=%d'%(ncases,cells,toggles))

if __name__=='__main__':check()
