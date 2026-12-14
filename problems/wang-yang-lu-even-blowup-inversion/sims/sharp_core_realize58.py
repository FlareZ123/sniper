#!/usr/bin/env python3
"""Construct rank n+6 triangle blow-up matrices from sharp nine-slot cores.
Uses the ten literal core templates and exact GF(2) elimination. No SAT.
The base matrix B may have rank less than 8, but must vanish on ker L x ker L.
"""
from itertools import product
from random import Random
from residual_removal58 import rank, mx, bil, gram, parity, nullspace

PATTERNS = (((1,3),(2,4),(5,7),(6,8)),
            ((1,7),(2,8),(3,5),(4,6)),
            ((1,7),(2,4),(3,5),(6,8)))
# First representative of each of the ten specs, from the 21-core table.
# Columns: pattern, special slots, chronological special word, flag mask,
#          marked-cycle mask, chronological gap components, final macro order.
# Macro labels 0..m-1 are specials; dummy labels m..8 are assigned to allowed
# gaps in chronological order. Macro order computed by the literal surgeries.
TEMPLATES = [
    (0, (3, 7), 'AAABBB', 63, 15, (0, 1, 2, 0, 3, 4, 0), (2, 3, 4, 0, 5, 6, 7, 1, 8)),
    (1, (5, 7), 'AABBBA', 63, 15, (0, 1, 2, 3, 4, 2, 0), (2, 3, 7, 5, 6, 1, 4, 0, 8)),
    (2, (4, 7), 'ABBBAA', 63, 15, (0, 1, 2, 3, 1, 4, 0), (2, 3, 4, 5, 1, 6, 7, 0, 8)),
    (0, (3, 6, 7), 'AAABCBCCB', 431, 19, (0, 1, 2, 0, 3, 4, 3, 5, 4, 0), (3, 4, 5, 0, 6, 7, 2, 1, 8)),
    (1, (4, 5, 7), 'AABCBCCBA', 431, 19, (0, 1, 2, 3, 4, 3, 5, 4, 2, 0), (3, 4, 5, 6, 2, 1, 7, 0, 8)),
    (0, (2, 3, 7), 'ABABBACCC', 501, 28, (0, 1, 2, 1, 3, 2, 0, 4, 5, 0), (3, 4, 1, 0, 5, 6, 7, 2, 8)),
    (2, (4, 6, 7), 'ABABCCCBA', 501, 28, (0, 1, 2, 1, 3, 4, 5, 3, 2, 0), (3, 7, 5, 6, 2, 4, 1, 0, 8)),
    (2, (3, 4, 7), 'ABCBCCBAA', 431, 25, (0, 1, 2, 3, 2, 4, 3, 1, 5, 0), (3, 4, 5, 2, 1, 6, 7, 0, 8)),
    (0, (2, 3, 6, 7), 'ABABBACDCDDC', 3445, 36, (0, 1, 2, 1, 3, 2, 0, 4, 5, 4, 6, 5, 0), (4, 5, 1, 0, 6, 7, 3, 2, 8)),
    (2, (3, 4, 6, 7), 'ABABCDCDDCBA', 3445, 36, (0, 1, 2, 1, 3, 4, 5, 4, 6, 5, 3, 2, 0), (4, 5, 6, 3, 2, 7, 1, 0, 8)),
]

def cols(pattern,lengths):
    n=sum(lengths); pos=[0]
    for t in lengths:pos.append(pos[-1]+t)
    return [((1<<pos[b])-(1<<pos[a])) for a,b in PATTERNS[pattern]]

def equation_solve(rows,n):
    """Rows are n coefficients with RHS at bit n. Return a solution or None."""
    piv={}
    for row in rows:
        while row&((1<<n)-1):
            h=(row&((1<<n)-1)).bit_length()-1
            if h in piv:row^=piv[h]
            else:piv[h]=row;break
        else:
            if row>>n:return None
    t=0
    for h,row in sorted(piv.items()):
        if ((row&t).bit_count()^(row>>n))&1:t|=1<<h
    return t

def blowup(B,order,flags):
    """Events labeled 3*i+j with j in local chronological order; t initially 0."""
    n=len(B);pos={v:k for k,v in enumerate(order)};M=[0]*(3*n)
    for a in range(3*n):
        i,j=divmod(a,3)
        M[a]|=((flags[i]>>j)&1)<<a
        for b in range(a+1,3*n):
            k,l=divmod(b,3)
            if i==k:x=int(l-j==2) # 0,1,2 chronological, forward short arcs
            else:x=((B[i]>>k)&1)^int(pos[a]>pos[b])
            if x:M[a]|=1<<b;M[b]|=1<<a
    return M

def repair(B,order,flags,Z):
    n=len(B);M=blowup(B,order,flags)
    E=[3<<(3*i) for i in range(n)]+[6<<(3*i) for i in range(n)]
    em=[mx(M,x) for x in E];r=rank(gram(M,E));s=rank(em)-r
    assert r==n-2 and s==4,(r,s,n)
    H=[];lifts=[]
    for x in nullspace(em,3*n):
        p=parity(x,n)
        if rank(H+[p])>len(H):H.append(p);lifts.append(x)
    assert len(H)==n-4
    assert all(not ((z&h).bit_count()&1) for z in Z for h in H)
    eq=[(x&y)|(bil(M,u,v)<<n) for x,u in zip(H,lifts) for y,v in zip(H,lifts)]
    t=equation_solve(eq,n)
    if t is None:return None
    M=[a^((7<<(3*(i//3))) if t>>(i//3)&1 else 0) for i,a in enumerate(M)]
    assert rank(M)==n+6
    # Nonalternating via block-even vector in each contiguous regular block.
    if n>4:assert any((a>>i)&1 for i,a in enumerate(M))
    # Independently check all arc reversals: internal triangle orientation t_i,
    # base tournament given by B with reference order 0,...,n-1.
    pos={v:k for k,v in enumerate(order)}
    for a in range(3*n):
        i,j=divmod(a,3)
        for b in range(a+1,3*n):
            k,l=divmod(b,3)
            if i==k:forward=int(l-j==1)^((t>>i)&1)
            else:forward=1^((B[i]>>k)&1)
            assert ((M[a]>>b)&1)==(forward^(pos[a]<pos[b]))
    return order,t,M

def realize(template,lengths,B):
    pattern,spec,word,db,J,co,p=template
    n=sum(lengths);m=len(spec)
    assert len(B)==n and len(lengths)==9 and all(lengths[i]==1 for i in spec)
    Z=cols(pattern,lengths);assert rank(Z)==4
    K=nullspace(Z,n);assert not any(gram(B,K))
    groups={};a=0
    for i,k in enumerate(p):groups[k]=list(range(a,a+lengths[i]));a+=lengths[i]
    flags=[5]*n
    for i in range(m):flags[groups[i][0]]=(db>>(3*i))&7
    gaps={};d=m
    for g,c in enumerate(co):
        if c==0 or J>>(c-1)&1:gaps[g]=d;d+=1
    assert d==9
    # At most seven group-orientation bits; correct directions are guaranteed
    # by the expansion of a valid macro surgery. Empty/singleton groups need
    # not branch. Solve t_i over F2 rather than searching local orientations.
    nontrivial=[d for d in gaps.values() if len(groups[d])>1]
    for bits in range(1<<len(nontrivial)):
        rev={d for j,d in enumerate(nontrivial) if bits>>j&1}
        order=[];seen=[0]*m
        for g in range(len(word)+1):
            if g in gaps:
                d=gaps[g];vs=groups[d][::-1] if d in rev else groups[d]
                for i in vs:order.extend((3*i,3*i+1,3*i+2))
            if g<len(word):
                k=ord(word[g])-65;i=groups[k][0]
                order.append(3*i+seen[k]);seen[k]+=1
        assert sorted(order)==list(range(3*n))
        out=repair(B,order,flags,Z)
        if out is not None:return out
    raise AssertionError('no orientation/diagonal repair')

def diagnostic(seed=58,trials=50):
    rng=Random(seed);count=0
    for template in TEMPLATES:
        pattern,spec,*_=template
        for _ in range(trials):
            lengths=[1 if i in spec else rng.randrange(4) for i in range(9)]
            Z=cols(pattern,lengths);n=sum(lengths)
            if rank(Z)<4:continue
            U=[rng.getrandbits(n) for _ in range(4)]
            B=[0]*n
            for i in range(n):
                for z,u in zip(Z,U):
                    if z>>i&1:B[i]^=u
                    if u>>i&1:B[i]^=z
                # independent diagonal C terms suffice; arbitrary symmetric C
                # is already represented by adjusting the U and diagonal terms.
            for z in Z:
                if rng.randrange(2):
                    for i in range(n):
                        if z>>i&1:B[i]^=z
            assert rank(B)<=8
            realize(template,lengths,B);count+=1
    print('PASS',count,'literal blow-up constructions across',len(TEMPLATES),'templates')

if __name__=='__main__':diagnostic()
