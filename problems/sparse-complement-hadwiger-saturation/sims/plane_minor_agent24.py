"""Verify explicit clique-minor witnesses in PG(2,q) for primes and binary fields."""
from itertools import product, combinations

def plane(q):
    if q in (4,8,16):
        mod = {4:7,8:11,16:19}[q]
        def mul(a,b):
            c=0
            while b:
                if b&1: c ^= a
                b >>= 1; a <<= 1
                if a&q: a ^= mod
            return c
        add = lambda a,b: a^b
    else:
        assert q>=2 and all(q%d for d in range(2,int(q**.5)+1))
        mul = lambda a,b: a*b%q
        add = lambda a,b: (a+b)%q
    vectors = [(1,a,b) for a,b in product(range(q),repeat=2)] + [(0,1,a) for a in range(q)] + [(0,0,1)]
    m=len(vectors)
    incident = [set(j for j,y in enumerate(vectors) if add(add(mul(x[0],y[0]),mul(x[1],y[1])),mul(x[2],y[2]))==0) for x in vectors]
    assert all(len(s)==q+1 for s in incident)
    assert all(len(a&b)==1 for a,b in combinations(incident,2))
    assert all(len(set(i for i,s in enumerate(incident) if j in s))==q+1 for j in range(m))
    return incident

def pair(xs):
    assert len(xs)%2==0
    return list(zip(xs[::2],xs[1::2]))

def witness(I,q):
    m=len(I)
    def line(l): return m+l
    if q%2:
        p=0; through=sorted(I[p]); groups=[[x for x in range(m) if x!=p and l in I[x]] for l in through]
        assert all(len(g)==q for g in groups)
        blocks=[(p,)]+[(line(l),) for l in range(m) if l not in I[p]]
        for j,g in enumerate(groups):
            blocks.append((g[0],line(through[(j+1)%len(through)])))
            blocks+=pair(g[1:])
    else:
        l=0; on=sorted(x for x in range(m) if l in I[x]); groups=[[j for j in sorted(I[x]) if j!=l] for x in on]
        assert all(len(g)==q for g in groups)
        blocks=[(x,) for x in range(m) if x not in on]
        a,b=groups[0][:2]
        blocks += [(line(l),line(a)),(on[1],line(b))]
        blocks += pair([x for x in on if x!=on[1]])
        blocks += pair([line(j) for j in groups[0][2:]])
        for g in groups[1:]: blocks+=pair([line(j) for j in g])
    return blocks

def check(I,blocks):
    m=len(I)
    def edge(u,v):
        if u==v:return False
        if (u<m)==(v<m):return True
        if u>=m:u,v=v,u
        return v-m not in I[u]
    flat=[v for b in blocks for v in b]
    assert len(flat)==len(set(flat)) and all(0<=v<2*m for v in flat)
    assert all(len(b)==1 or len(b)==2 and edge(*b) for b in blocks)
    assert all(any(edge(u,v) for u in a for v in b) for a,b in combinations(blocks,2))

if __name__=='__main__':
    for q in (2,3,4,5,7,8,11,13,16,17):
        I=plane(q); B=witness(I,q); check(I,B)
        m=len(I); assert len(B)==(3*m-q)//2
        print(q,m,len(B),'PASS')
