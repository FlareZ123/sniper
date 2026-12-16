"""Exact rank-three bilinear flat-form census. All arithmetic in F2."""
from itertools import product, permutations, combinations_with_replacement
from collections import Counter

def rank(xs):
    p=[0]*3
    for x in xs:
        while x:
            j=x.bit_length()-1
            if p[j]:x^=p[j]
            else:p[j]=x;break
    return sum(bool(x) for x in p)

def dot(x,y):return (x&y).bit_count()%2

def forms(s):
    pairs=list(combinations_with_replacement(range(s),2)); index={p:i for i,p in enumerate(pairs)}
    def idx(i,j):return index[tuple(sorted((i,j)))]
    tests=[]
    for i,j,k,l in combinations_with_replacement(range(s),4):
        a=(idx(i,j),idx(k,l)); b=(idx(i,k),idx(j,l)); c=(idx(i,l),idx(j,k))
        tests.extend((a,z) for z in (b,c) if sorted(z)!=sorted(a))
    tests=list(dict.fromkeys(tests))
    maps=[]
    for vals in product(range(8),repeat=len(pairs)):
        if any(dot(vals[a],vals[b])!=dot(vals[c],vals[d]) for (a,b),(c,d) in tests):continue
        if rank(vals)!=3:continue
        # All values span the target. Reject common-kernel vectors.
        if any(all(not xorall(vals[idx(i,j)] for i in range(s) if (x>>i)&1) for j in range(s)) for x in range(1,1<<s)):continue
        maps.append(vals)
    return pairs,maps

def xorall(xs):
    a=0
    for x in xs:a^=x
    return a

def evalF(vals,pairs,x,y):
    return xorall(v for v,(i,j) in zip(vals,pairs) if ((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1) if i!=j else 0))

def orbits(s,pairs,raw):
    gl=[b for b in permutations(range(1,1<<s),s) if rank(b)==s]
    orth=[]
    for perm in permutations(range(3)):
        orth.append(tuple(sum((x>>i&1)<<perm[i] for i in range(3)) for x in range(8)))
    unseen=set(raw);out=[]
    while unseen:
        v=min(unseen);orb=set()
        for b in gl:
            q=[evalF(v,pairs,b[i],b[j]) for i,j in pairs]
            orb.update(tuple(t[x] for x in q) for t in orth)
        assert orb<=set(raw)
        out.append((v,len(orb)))
        unseen-=orb
    return out

if __name__=='__main__':
    for s in (2,3):
        p,r=forms(s);o=orbits(s,p,r)
        print('dimension',s,'raw',len(r),'orbits',len(o),'orbit sizes',Counter(z for v,z in o),flush=True)
        for v,z in o:print('FORM',s,*v,z,flush=True)
