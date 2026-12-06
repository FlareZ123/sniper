#!/usr/bin/env python3
"""Paired odd-block matching for arbitrary placement of sparse heavy mass."""
from bisect import bisect_left, bisect_right
from random import Random


def paired_tiling(light, k, singleton_slot=0):
    """Tile k^2 cells using radii 0..k-1; return (cell,radius) pairs.

    Positive-radius centers must lie in cells with light=True. For odd k,
    radius zero is a singleton between complementary-pair slots.
    Returns None if this restricted matching family fails, not a proof of
    infeasibility for the original weighted path.
    """
    assert len(light) == k*k
    if k <= 1:
        return [] if k == 0 else [(0,0)]
    m = k//2
    odd = k%2
    L = k+odd
    small = list(range(odd,m+odd))
    assert 0 <= singleton_slot <= m
    starts = [2*L*t + int(bool(odd and t>=singleton_slot)) for t in range(m)]
    adjacency = [[] for _ in range(m)]
    orientation = {}
    for t,start in enumerate(starts):
        for p,r in enumerate(small):
            s = L-1-r
            for a,b in [(r,s),(s,r)]:
                x,y = start+a,start+L+a
                if (a==0 or light[x]) and (b==0 or light[y]):
                    adjacency[t].append(p)
                    orientation[t,p] = [(x,a),(y,b)]
                    break
    owner = [-1]*m
    def augment(t,seen):
        for p in adjacency[t]:
            if p in seen:
                continue
            seen.add(p)
            if owner[p] < 0 or augment(owner[p],seen):
                owner[p] = t
                return True
        return False
    for t in range(m):
        if not augment(t,set()):
            return None
    result = []
    if odd:
        result.append((2*L*singleton_slot,0))
    for p,t in enumerate(owner):
        result.extend(orientation[t,p])
    assert sorted(r for _,r in result) == list(range(k))
    cover = [0]*(k*k)
    for x,r in result:
        assert 0<=x-r<=x+r<len(cover)
        assert r==0 or light[x]
        for y in range(x-r,x+r+1):
            cover[y] += 1
    assert all(v==1 for v in cover)
    return result


def weighted_cover(weights,B,g=1):
    """Return a literal weighted cover using paired tiling groups, or None."""
    assert weights and g>0 and all(w>0 and w%g==0 for w in weights)
    if B>=len(weights):
        return [(i,i) for i in range(len(weights))]
    q,u = divmod(B,g)
    C = (g-u)*q*q+u*(q+1)**2
    if sum(weights)>g*C:
        return None
    assert q>0 # q=0 would imply n<=B
    scaled = [w//g for w in weights]
    cells = []
    light = []
    for i,w in enumerate(scaled):
        cells.extend([i]*w)
        light.extend([w==1]*w)
    # Dummy unit suffix: a center there can be truncated to the last
    # real vertex, which only decreases every relevant outgoing distance.
    light.extend([True]*(C-len(light)))
    cells.extend([len(weights)-1]*(C-len(cells)))
    pos = 0
    result = []
    for c in range(g):
        k = q+int(c<u)
        tile = paired_tiling(light[pos:pos+k*k],k)
        if tile is None and k%2:
            # Additional flexibility beyond the universal count theorem.
            for t in range(1,k//2+1):
                tile = paired_tiling(light[pos:pos+k*k],k,t)
                if tile is not None:
                    break
        if tile is None:
            return None
        result.extend((cells[pos+x],g*r+c) for x,r in tile)
        pos += k*k
    assert pos==C and sorted(r for _,r in result)==list(range(B))
    return result


def literal_check(weights,cover,B):
    if cover is None:
        return False
    n = len(weights)
    assert len({r for _,r in cover})==len(cover)
    prefix=[0]
    for w in weights:
        prefix.append(prefix[-1]+w)
    delta=[0]*(n+1)
    for i,r in cover:
        assert 0<=i<n and 0<=r<B
        # Left target j uses prefix[i+1]-prefix[j+1]. Right target
        # j uses prefix[j]-prefix[i]; these are literal directed costs.
        lo=bisect_left(prefix,prefix[i+1]-r,1,i+2)-1
        hi=bisect_right(prefix,prefix[i]+r,i,n)-1
        assert lo<=i<=hi
        delta[lo]+=1
        delta[hi+1]-=1
    active=0
    for x in delta[:-1]:
        active+=x
        if active==0:
            return False
    return True


def main():
    # The Hall theorem uses arbitrary forbidden cells, not necessarily
    # unions of heavy vertices. Check every allowed mask for k<=4.
    from itertools import combinations
    cnt=0
    for k in range(1,5):
        m=k//2
        for h in range(max(1,2*m)):
            for bad in combinations(range(k*k),h):
                light=[True]*(k*k)
                for x in bad:
                    light[x]=False
                assert paired_tiling(light,k) is not None
                cnt+=1
    print('arbitrary sparse forbidden masks:',cnt)
    rng=Random(4620251205)
    cnt=0
    for _ in range(4000):
        q=rng.randrange(2,51)
        g=rng.randrange(1,6)
        u=rng.randrange(g)
        B=g*q+u
        C=(g-u)*q*q+u*(q+1)**2
        H=rng.randrange(2*(q//2))
        heavy=[]
        while H>=2:
            a=rng.randrange(2,H+1)
            heavy.append(a)
            H-=a
        target=max(sum(heavy)+1,C-rng.randrange(min(C,20)))
        w=heavy+[1]*(target-sum(heavy))
        rng.shuffle(w)
        w=[g*a for a in w]
        assert sum(w)<=g*C
        assert sum(a//g for a in w if a>g)<2*(q//2)
        assert literal_check(w,weighted_cover(w,B,g),B),(B,g,w)
        cnt+=1
    print('mixed-placement/common-divisor checks:',cnt)
    # Beyond the count threshold, the exact matching may still succeed.
    cnt=0
    for k in range(4,21):
        light=[True]*(k*k)
        L=k+k%2
        # Block the low-offset orientation for every pair in every slot.
        # The high-offset orientation remains available.
        m=k//2
        odd=k%2
        for t in range(m):
            start=2*L*t+odd
            for j in range(odd,m+odd):
                light[start+j]=False
                light[start+L+j]=False
        assert sum(not v for v in light)>=2*m
        assert paired_tiling(light,k) is not None
        cnt+=1
    print('explicit distributed-mask cases:',cnt)
    print('PASS')


if __name__=='__main__':
    main()
