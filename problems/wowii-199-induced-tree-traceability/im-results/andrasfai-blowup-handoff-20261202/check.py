from itertools import product
from random import Random

def base(r):
    n = 3*r-1
    return [sum(1<<j for j in range(n) if r <= (j-i)%n <= 2*r-1) for i in range(n)]

def bits(mask):
    while mask:
        v = mask & -mask
        yield v.bit_length()-1
        mask ^= v

def trees(adj):
    for mask in range(1,1<<len(adj)):
        size = mask.bit_count()
        deg = [(i,(adj[i]&mask).bit_count()) for i in bits(mask)]
        if sum(d for _,d in deg) != 2*(size-1):
            continue
        reached = frontier = mask & -mask
        while frontier:
            nbr = 0
            for i in bits(frontier):
                nbr |= adj[i]
            frontier = nbr & mask & ~reached
            reached |= frontier
        if reached == mask:
            yield size,tuple(i for i,d in deg if d==1)

def window(w,r):
    return max(sum(w[(i+j)%len(w)] for j in range(r)) for i in range(len(w)))

def support_max(w,ts):
    ans = 1
    for size,leaves in ts:
        if size == 2:
            ans = max(ans,1+max(w[i] for i in leaves))
        elif size >= 3:
            ans = max(ans,size-len(leaves)+sum(w[i] for i in leaves))
    return ans

def blowup(adj,w):
    labels = [i for i,wi in enumerate(w) for _ in range(wi)]
    return [sum(1<<j for j,b in enumerate(labels) if adj[a]>>b&1) for a in labels]

def main():
    rng = Random(199)
    count = direct = 0
    for r in range(2,7):
        adj = base(r)
        ts = list(trees(adj))
        assert max(s for s,_ in ts)==r+2
        assert max(len(l) for s,l in ts if s>=3)==r
        weights = product(range(1,4),repeat=len(adj)) if r<=3 else ([rng.randint(1,7) for _ in adj] for _ in range(250))
        c=0
        for w in weights:
            assert support_max(w,ts)==window(w,r)+2, (r,w)
            c+=1
        count+=c
        print(f'r={r}: {len(ts)} induced-tree supports, {c} weighted cases PASS')
    for r in (2,3):
        adj=base(r)
        weights = product((1,2),repeat=len(adj)) if r==2 else ([rng.randint(1,2) for _ in adj] for _ in range(20))
        for w in weights:
            assert max(s for s,_ in trees(blowup(adj,w)))==window(w,r)+2
            direct+=1
    print(f'PASS: {count} weighted support checks; {direct} direct blow-up enumerations')

if __name__ == '__main__':
    main()
