"""Literal rank-band partition and shallow-level diagnostics; Python 3, stdlib."""
from itertools import product, permutations
from collections import Counter, defaultdict
import random


def trace(M):
    p, q = len(M[0]), len(M)
    # Top ranks first. Sort lexicographically descending, then stably by bit.
    a = sorted(range(q), key=lambda i: tuple(M[i]), reverse=True)
    snapshots, swaps = [], []
    for j in range(p):
        target = sorted(a, key=lambda i: M[i][j], reverse=True)
        for k, u in enumerate(target):
            at = a.index(u)
            while at > k:
                swaps.append((j, at))  # between zero-based at-1, at; depth at
                a[at-1], a[at] = a[at], a[at-1]
                at -= 1
        assert a == target
        snapshots.append(tuple(a))
    return snapshots, swaps


def alternations(M):
    A = 0
    for u in range(len(M)):
        for v in range(u):
            z = [a-b for a,b in zip(M[u], M[v]) if a != b]
            A += sum(a != b for a,b in zip(z,z[1:]))
    return A


def forbidden(M):
    p,q=len(M[0]),len(M)
    for i in range(q):
        for j in range(i+1,q):
            seen=False
            for a,b in zip(M[i],M[j]):
                if a>b: seen=True
                if a<b and seen: return True
    return False


def prefix_decomp(items, coord, threshold, branching, depth):
    """Tagged disjoint prefix nodes in the sorted object tree."""
    order=sorted(items,key=lambda z:(coord(z),z))
    out=[]
    def walk(S,h,tag):
        if not S or coord(S[0])>threshold: return
        if coord(S[-1])<=threshold:
            out.append((tag,tuple(S))); return
        assert h>0
        cap=branching**(h-1)
        for k,i in enumerate(range(0,len(S),cap)):
            walk(S[i:i+cap],h-1,tag+(k,))
    walk(order,depth,())
    return out


def partition(M, width, shift, localized=True, d=3, exact=()):
    q,p=len(M),len(M[0]); perm,swaps=trace(M)
    A=len(swaps); assert A==alternations(M)
    ks=[sum(M[i][j] for i in range(q)) for j in range(p)]
    assert 0<=shift<width
    grid=[h for h in range(1,q) if h%width==shift]
    pred=[max([0]+[h for h in grid if h<=k]+([q] if k==q else [])) for k in ks]
    bounds=sorted(set([0,q]+(pred if localized else grid)+list(exact)))
    cut=[max(h for h in bounds if h<=k) for k in ks]
    level={h:next(b for b in bounds if b>=h) for h in range(1,q+1)}
    # Run objects (label, start, end, lower depth endpoint), inclusive times.
    active={i:(0,level[h]) for h,i in enumerate(perm[0],1)}
    runs=[]
    for j,a in enumerate(perm[1:],1):
        for h,i in enumerate(a,1):
            st,old=active[i]; new=level[h]
            if old!=new:
                runs.append((i,st,j-1,old)); active[i]=(j,new)
    runs += [(i,st,p-1,a) for i,(st,a) in active.items()]
    R=len(runs); C=sum(h in bounds for _,h in swaps)
    assert R<=q+2*C
    assert all(0<=k-h<width or k==h for k,h in zip(ks,cut))
    # Three nested range trees with object IDs as stable tags.
    b=2
    while b**d<R: b+=1
    rec=defaultdict(set)
    for j,h in enumerate(cut):
        for t1,S1 in prefix_decomp(range(R),lambda z:runs[z][1],j,b,d):
            for t2,S2 in prefix_decomp(S1,lambda z:-runs[z][2],-j,b,d):
                for t3,S3 in prefix_decomp(S2,lambda z:runs[z][3],h,b,d):
                    # Prefix nodes tagged by all three paths; S3 is intrinsic.
                    rec[t1,t2,t3,tuple(S3)].add(j)
    rectangles=[]
    for (*_,S),J in rec.items():
        I={runs[z][0] for z in S}
        assert len(I)==len(S)
        rectangles.append((I,J))
    U=sum(len(I) for I,J in rectangles); V=sum(len(J) for I,J in rectangles)
    assert U<=(d+1)**3*R
    assert V<=p*(d*(b-1)+1)**3
    for j,(k,h) in enumerate(zip(ks,cut)):
        I=set(perm[j][h:k]);
        if I: rectangles.append((I,{j}))
    got=Counter((i,j) for I,J in rectangles for i in I for j in J)
    assert got==Counter((i,j) for i in range(q) for j in range(p) if M[i][j])
    # The grid-only selected boundary event count over all shifts is <= occupied mass.
    occ={h for k in ks for h in range(max(1,k-width+1),min(q-1,k)+1) if k!=q}
    if localized and not exact:
        assert C==sum(h in bounds and h not in (0,q) for _,h in swaps)
        assert all(h in occ for h in bounds if h not in (0,q))
    return C


def shallow_diagnostic(M):
    a,swaps=trace(M)
    q=len(M)
    if forbidden(M): return
    # Every wire-pair switches at most once in the trace, so top envelope
    # of each restricted trace has <= |S|-1 changes.
    assert len(swaps)<=q*(q-1)//2
    perm=sorted(range(q),key=lambda i:tuple(M[i]),reverse=True)
    states=[tuple(perm)]
    for _,h in swaps:
        perm[h-1],perm[h]=perm[h],perm[h-1]
        states.append(tuple(perm))
    for mask in range(1,1<<q):
        env=[next(i for i in s if mask>>i&1) for s in states]
        assert sum(u!=v for u,v in zip(env,env[1:]))<=mask.bit_count()-1


def main():
    rng=random.Random(29); nm=np=ns=0
    matrices=[]
    for q in range(1,4):
        for p in range(1,4):
            for z in product((0,1),repeat=p*q):
                matrices.append([list(z[i*p:(i+1)*p]) for i in range(q)])
    for _ in range(300):
        p,q=rng.randint(1,12),rng.randint(1,12)
        matrices.append([[rng.randrange(2) for _ in range(p)] for _ in range(q)])
    for _ in range(200):
        p,q=rng.randint(1,14),rng.randint(1,10)
        xs=sorted(rng.sample(range(100),p)); slopes=sorted(rng.sample(range(30),q),reverse=True)
        bs=[rng.randrange(300) for _ in slopes]; ys=[rng.randrange(3000) for _ in xs]
        matrices.append([[int(a*x+b>=y) for x,y in zip(xs,ys)] for a,b in zip(slopes,bs)])
    for M in matrices:
        p,q=len(M[0]),len(M); ks=[sum(M[i][j] for i in range(q)) for j in range(p)]
        _,swaps=trace(M); nm+=1
        for width in range(1,min(q,5)+1):
            Csum=0
            for shift in range(width):
                Csum+=partition(M,width,shift); np+=1
            occ={h for k in ks if k!=q for h in range(max(1,k-width+1),min(q-1,k)+1)}
            assert Csum<=sum(h in occ for _,h in swaps)
        partition(M,max(1,q),0,True,exact=tuple(set(ks))); np+=1
        if not forbidden(M) and q<=10:
            shallow_diagnostic(M); ns+=1
    print(f'PASS matrices={nm} literal_partitions={np} shallow_envelope_instances={ns}')

if __name__=='__main__': main()
