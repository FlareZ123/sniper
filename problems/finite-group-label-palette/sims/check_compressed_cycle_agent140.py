"""Independent finite regression of the corrected compressed-cycle construction.

The manuscript gives all-order proofs; this program checks finite compressed
parameter choices, not the structural reductions or literal decoration gadgets.
Loop type bits: bit 0 = positive, bit 1 = negative (mixed is 3).
"""
from itertools import product
from random import Random

def shifts(t):
    return (1, 3) if t & 1 else (t & 2,)

def parity(xs):
    return sum(xs) & 1

def xor_solve(n, equations):
    adj = [[] for _ in range(n)]
    for u,v,w in equations:
        adj[u].append((v,w))
        adj[v].append((u,w))
    x = [None]*n
    for v in range(n):
        if x[v] is not None:
            continue
        x[v] = 0
        stack = [v]
        while stack:
            a = stack.pop()
            for b,w in adj[a]:
                if x[b] is None:
                    x[b] = x[a]^w
                    stack.append(b)
                elif x[b] != x[a]^w:
                    return None
    return x

def even_case(loops, links):
    # links = (is_direct_genuine, sign); other links have full target rows.
    m = len(loops)
    F = [t&1 for t in loops]
    N = [t>>1 for t in loops]
    assert parity(F+N) == 1
    assert all(not d or s == 0 for d,s in links)
    equations = [((i-1)%m,(i+1)%m,1^links[(i-1)%m][1]^F[i]^F[(i+1)%m])
                 for i in range(m)]
    active = [i for i,(d,s) in enumerate(links) if d]
    drops = []
    if not any(F):
        active = [i for i in active if N[i] == N[(i+1)%m]]
    else:
        v = F.index(1)
        for p in (0,1):
            ids = [i for i in active if i%2 == p]
            if xor_solve(m,[equations[i] for i in ids]) is None:
                assert len(ids)==m//2
                cut = next(i for i in ids if v in (i,(i+1)%m))
                drops.append(cut)
                active.remove(cut)
    x = xor_solve(m,[equations[i] for i in active])
    assert x is not None, (loops, links, active)
    # The proof needs at most one global flip of each edge-bit parity.
    for flips in product((0,1), repeat=2):
        bits = [x[i]^flips[i%2] for i in range(m)]
        base = [1+(bits[(i-1)%m]^links[(i-1)%m][1])+bits[i]
                for i in range(m)]
        possible = [tuple((base[i]+L)%4 for L in shifts(t))
                    for i,t in enumerate(loops)]
        R = [a[0] for a in possible]
        if len(drops)==1:
            i = drops[0]
            other = (i+1)%m if i==v else i
            R[v] = next(a for a in possible[v] if a!=R[other])
        elif len(drops)==2:
            assert m>=4
            a,b=(v-1)%m,(v+1)%m
            common = set(possible[a]) & set(possible[b])
            if not common:
                continue
            R[a] = R[b] = min(common)
            R[v] = next(z for z in possible[v] if z!=R[a])
        if all(not d or R[i]!=R[(i+1)%m]
               for i,(d,s) in enumerate(links)):
            return
    raise AssertionError((loops,links,drops))

def options(a,b,delta,L,R,lA,lB):
    # Exact literal pair responses, no low/high shortcut in this enumerator.
    ans=set()
    for q,p,u,v in product((0,1),(0,1),shifts(L),shifts(R)):
        x=(1+a+q+p+u)%4
        y=(1+b+q+(p^delta)+v)%4
        if x!=y and x%2==lA and y%2==lB:
            ans.add((x,y))
    return sorted(ans)

def odd_case(loops, deltas, links, colors):
    # Each link is (free, sign). A nonfree link has sign zero and the
    # sufficient phase/high condition for a direct or homogeneous path.
    k=len(deltas)
    F=[t&1 for t in loops]
    N=[t>>1 for t in loops]
    assert len(loops)==2*k and len(links)==k
    assert parity(N+F)==1
    assert parity([k]+list(deltas)+[s for free,s in links]+F)==1
    assert all(free or s==0 for free,s in links)
    special=next(i for i in range(k) if deltas[i] or F[2*i] or F[2*i+1]
                 or N[2*i]!=N[2*i+1])
    bits=[]
    last=0
    for i in range(k):
        a=last^links[(i-1)%k][1]
        b=a^deltas[i]^F[2*i]^F[2*i+1]^int(i!=special)
        bits.append((a,b))
        last=b
    assert last==0
    defect=next((i for i,(free,s) in enumerate(links) if free),special)
    for init in (0,1):
        phase=[]
        left=init
        for i in range(k):
            right=left^int(i==special)
            phase += [left,right]
            left=right^int(i==defect)
        assert left==init
        lows=[phase[j]^colors[j] for j in range(2*k)]
        opts=[options(*bits[i],deltas[i],*loops[2*i:2*i+2],
                      *lows[2*i:2*i+2]) for i in range(k)]
        assert all(opts), (loops,deltas,links,colors,lows)
        out=[o[0] for o in opts]
        if not links[defect][0]:
            j=(defect+1)%k
            assert defect==special
            if j!=special:
                required=(out[special][1]//2)^colors[2*special+1]^colors[2*j]
                choices=[o for o in opts[j] if o[0]//2==required]
                if not choices:
                    continue
                out[j]=choices[0]
        for i,(free,s) in enumerate(links):
            j=(i+1)%k
            x,y=out[i][1],out[j][0]
            c=colors[2*i+1]^colors[2*j]
            assert free or (x%2^y%2)==c or (x//2^y//2)==c
        return
    raise AssertionError((loops,deltas,links,colors))

def main():
    ev=od=0
    # Check every compatible loop parity and compressed link type for
    # small even cycles. Two direct genuine copies on m=2 are excluded.
    for m in (2,4,6):
        for loops in product(range(4),repeat=m):
            if parity([(t&1)^(t>>1) for t in loops])!=1: continue
            # At m=6, use all loop patterns and a bounded link census below.
            if m==6: break
            for links in product(((1,0),(0,0),(0,1)),repeat=m):
                if m==2 and all(d for d,s in links): continue
                even_case(loops,links); ev+=1
    # Exhaustive compressed odd blocks through k=2, all colors and signs.
    for k in (1,2):
        for loops in product(range(4),repeat=2*k):
            F=[t&1 for t in loops]
            if parity(F+[t>>1 for t in loops])!=1: continue
            for ds in product((0,1),repeat=k):
                for links in product(((0,0),(1,0),(1,1)),repeat=k):
                    if parity([k]+list(ds)+[s for f,s in links]+F)!=1: continue
                    for cs in product((0,1),repeat=k):
                        colors=tuple(c for a in cs for c in (a,1-a))
                        odd_case(loops,ds,links,colors); od+=1
    rng=Random(1406076)
    for _ in range(30000):
        m=2*rng.randint(1,20)
        loops=tuple(rng.randrange(4) for _ in range(m))
        if parity([(t&1)^(t>>1) for t in loops])!=1: continue
        links=tuple(rng.choice(((1,0),(0,0),(0,1))) for _ in range(m))
        if m==2 and all(d for d,s in links): continue
        even_case(loops,links); ev+=1
    for _ in range(30000):
        k=rng.randint(1,20)
        loops=tuple(rng.randrange(4) for _ in range(2*k))
        F=[t&1 for t in loops]
        if parity(F+[t>>1 for t in loops])!=1: continue
        ds=tuple(rng.randrange(2) for _ in range(k))
        links=tuple(rng.choice(((0,0),(1,0),(1,1))) for _ in range(k))
        if parity([k]+list(ds)+[s for f,s in links]+F)!=1: continue
        colors=tuple(c for _ in range(k) for a in [rng.randrange(2)]
                     for c in (a,1-a))
        odd_case(loops,ds,links,colors); od+=1
    print(f"PASS compressed even={ev} odd={od}")

if __name__=="__main__":
    main()
