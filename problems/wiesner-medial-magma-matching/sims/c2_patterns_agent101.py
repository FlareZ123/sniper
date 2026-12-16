"""Exact no-rescue mixed patterns with excess C=2. Input: A9 census309."""
import itertools as it
from collections import Counter
import sys, hashlib, json

def bipartitions(a, minimum):
    a=tuple(a)
    for r in range(minimum,len(a)-minimum+1):
        for b in it.combinations(a,r):
            c=tuple(x for x in a if x not in b)
            if len(b)>len(c) or (len(b)==len(c) and b>c):continue
            if min(len(b),len(c))!=minimum:continue
            yield (sum(1<<x for x in b),sum(1<<x for x in c))

def group_families(s):
    incoming=[tuple(b for b in range(8) if b!=z and s[b]>>z&1) for z in range(8)]
    active=[z for z in range(8) if incoming[z]]
    full={z:sum(1<<b for b in incoming[z]) for z in active}
    # One split colour of minimum group mass two.
    for z in active:
        for a,b in bipartitions(incoming[z],2):
            groups=[(w,full[w]) for w in active if w!=z]+[(z,a),(z,b)]
            if len(groups)>=8:yield tuple(sorted(groups))
    # Two split colours, each of minimum group mass one.
    for z,w in it.combinations(active,2):
        for (a,b),(c,d) in it.product(bipartitions(incoming[z],1),bipartitions(incoming[w],1)):
            groups=[(v,full[v]) for v in active if v not in (z,w)]+[(z,a),(z,b),(w,c),(w,d)]
            if len(groups)>=8:yield tuple(sorted(groups))

def legal_merge(G):
    targets=0;sources=0
    for z,m in G:
        if targets>>z&1 or sources&m:return False
        targets|=1<<z;sources|=m
    return not targets&sources

def row_partitions(groups):
    """All set partitions with >=8 blocks, from at most10 group vertices."""
    n=len(groups)
    yield tuple((g,) for g in groups)
    if n>=9:
        for i,j in it.combinations(range(n),2):
            G=(groups[i],groups[j])
            if legal_merge(G):
                yield tuple((groups[k],) for k in range(n) if k not in (i,j))+(G,)
    if n==10:
        for tri in it.combinations(range(n),3):
            G=tuple(groups[k] for k in tri)
            if legal_merge(G):
                yield tuple((groups[k],) for k in range(n) if k not in tri)+(G,)
        for quad in it.combinations(range(n),4):
            a,b,c,d=quad
            for i,j,k,l in ((a,b,c,d),(a,c,b,d),(a,d,b,c)):
                G=(groups[i],groups[j]);H=(groups[k],groups[l])
                if legal_merge(G) and legal_merge(H):
                    yield tuple((groups[t],) for t in range(n) if t not in quad)+(G,H)

def mixed_u(pattern):
    out=[]
    for G in pattern:
        row=[1]*8
        for z,m in G:
            for b in range(8):
                if m>>b&1:row[b]-=1;row[z]+=1
        assert min(row)>=0 and sum(row)==8
        out.append(tuple(row))
    return tuple(sorted(out+[(1,)*8]*(11-len(out))))

def patterns(s):
    return {mixed_u(p) for g in group_families(s) for p in row_partitions(g)}

def check(s,u):
    h=[12-x.bit_count() for x in s]
    assert len(u)==11 and all(sum(x)==8 for x in u)
    assert sum(all(x==1 for x in row) for row in u)<=3
    for z in range(8):
        assert sum(row[z] for row in u)==h[z]+sum(b!=z and bool(s[b]>>z&1) for b in range(8))
        assert sum(row[z]>0 for row in u)==h[z]
    K=sum(min(u[i][z],u[j][z]) for i in range(11) for j in range(i) for z in range(8))
    assert K==311

if __name__=='__main__':
    hist=Counter();digest=hashlib.sha256();total=0
    for i,line in enumerate(open(sys.argv[1])):
        s=tuple(map(int,line.split()))
        for u in sorted(patterns(s)):
            check(s,u);D=sum(row==(1,)*8 for row in u);hist[D]+=1;total+=1
            b=(' '.join(map(str,(i,*s,*it.chain.from_iterable(u))))+'\n').encode();digest.update(b)
            if '--emit' in sys.argv:sys.stdout.buffer.write(b)
        if i%100==0:print('at',i,'patterns',total,file=sys.stderr,flush=True)
    print(json.dumps({'patterns':total,'by_default_count':dict(hist),'sha256':digest.hexdigest()},sort_keys=True),file=sys.stderr)
