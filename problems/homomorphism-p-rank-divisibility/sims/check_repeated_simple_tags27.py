#!/usr/bin/env python3
"""Exact arithmetic and cocycle-count diagnostics; not a universal proof."""
from itertools import product, permutations
from math import comb, prod


def vp(x, p):
    assert x > 0
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v


def falling(k, j):
    return prod(range(k-j+1, k+1))


def vectors(ks):
    return product(*(range(k+1) for k in ks))


def cost(p, d, ks, weights, js):
    return comb(d, 2)-comb(sum(js), 2)+sum(j*a+vp(falling(k, j), p)
                                           for k, a, j in zip(ks, weights, js))


def Q(p, d, j):
    return p**(d-j+1)-1+(j-1)*(p-1)


def witness(p, d, ks, weights, r):
    n = p**d
    c = comb(d, 2)
    return min([r, r-r//n+c]+[r-(r+Q(p,d,sum(js)))//n+cost(p,d,ks,weights,js)
                                for js in vectors(ks) if sum(js)>=3])


def binary_bound(d, ks, weights, r):
    n=2**d
    vals=[witness(2,d,ks,weights,r)]
    for js in vectors(ks):
        m=sum(j//2 for j in js)
        if m:
            vals.append(r-(r-m)//n+cost(2,d,ks,weights,js)-m)
    return min(vals)


def piecewise(p, d, ks, weights, r):
    n=p**d
    c=comb(d,2)
    L,s=divmod(r,n)
    b,j=min((cost(p,d,ks,weights,js),sum(js)) for js in vectors(ks) if sum(js))
    if b>c:
        return min(r,r-L+c)
    return r if L<b else r-L+b-(s>=n-Q(p,d,j))


def compositions(k):
    if not k:
        yield ()
    else:
        for a in range(1,k+1):
            for b in compositions(k-a):
                yield (a,)+b


def test_costs():
    count=0
    for p,d in [(2,3),(2,4),(2,5),(3,3),(3,4),(5,4)]:
        for ks in compositions(d):
            for weights in product((1,2),repeat=len(ks)):
                for r in range(0,(comb(d,2)+2)*p**d+1,max(1,p**d//7)):
                    assert witness(p,d,ks,weights,r)==piecewise(p,d,ks,weights,r)
                    if p==2 and d==3 and max(ks)>=2:
                        assert binary_bound(d,ks,weights,r)==min(r,r-r//8+3)
                    count+=1
    # The first-saving values in the paper.
    assert all(binary_bound(3,(3,),(1,),r)==r for r in range(32))
    assert binary_bound(3,(3,),(1,),32)==31
    assert all(witness(3,4,(4,),(1,),r)==r for r in range(478))
    assert witness(3,4,(4,),(1,),478)==477
    print('cost/piecewise checks:',count)


def test_label_counts():
    count=0
    # Independent source rows are coordinate covectors. Enumerate ordered
    # independent target labels by literal assignment, including Frobenius reps.
    for p,ks,fs in [(2,(3,),(1,)),(2,(2,1),(1,1)),(3,(3,),(2,)),(5,(2,2),(4,2))]:
        d=sum(ks); offset=0; pools=[]
        for k,f in zip(ks,fs):
            pool=[]
            for i in range(k):
                for a in range(1,f+1):
                    # Only distinct nonzero scalars matter for injection.
                    v=[0]*d; v[offset+i]=a
                    pool.append(tuple(v))
            pools.append(pool); offset+=k
        for js in vectors(ks):
            actual=1
            for pool,j in zip(pools,js):
                actual*=sum(len({next(i for i,x in enumerate(v) if x) for v in rows})==j
                            for rows in permutations(pool,j))
            expected=prod(falling(k,j)*f**j for k,j,f in zip(ks,js,fs))
            assert actual==expected
            count+=1
    print('literal label-assignment checks:',count)


def binary_rref(rows, n):
    rows=[x for x in rows if x]
    piv=[]; t=0
    for i in range(n):
        p=next((k for k in range(t,len(rows)) if rows[k]>>i&1),None)
        if p is None: continue
        rows[t],rows[p]=rows[p],rows[t]
        for k in range(len(rows)):
            if k!=t and rows[k]>>i&1: rows[k]^=rows[t]
        piv.append(i); t+=1
    return rows[:t],piv


def null_basis(rows,n):
    rows,piv=binary_rref(rows,n)
    return [(1<<i)^sum(1<<p for row,p in zip(rows,piv) if row>>i&1)
            for i in range(n) if i not in piv]


def span(xs):
    s={0}
    for x in xs:
        s |= {y^x for y in s}
    return s


def diff(g,m):
    # (prod_{i in g}(1+x_i)-1)*x_m, in F_2[P].
    ans=[]; a=g
    while a:
        if not a&m: ans.append(a|m)
        a=(a-1)&g
    return ans


def cocycles(sigma,mons):
    d=len(sigma); k=len(mons); pos={m:i for i,m in enumerate(mons)}
    rows=[]
    def eq(pairs):
        eqs=[0]*k
        for g,i in pairs:
            for b,m in enumerate(mons):
                for a in diff(g,m): eqs[pos[a]]^=1<<(i*k+b)
        rows.extend(eqs)
    for i in range(d):
        eq([(sigma[i],i)])
        for j in range(i): eq([(sigma[i],j),(sigma[j],i)])
    return null_basis(rows,d*k)


def row_label(v, mons, i, d):
    b=mons.index(1<<i); k=len(mons)
    return sum(((v>>(g*k+b))&1)<<g for g in range(d))


def full_rank(sigma,d):
    return len(span(sigma))==1<<d


def hom_count_binary3(ell, L, top):
    # Target N' ⋊ (M⋊P), N'=(C_ell)^3, all source tags at ell.
    # top: M=R^(L-2) ⊕ m^3 (three 1-dimensional blocks), r=8L+5.
    # regular: M=R^L, r=8L. All 2^9 maps sigma are counted exactly.
    d=3; n=8; mons=list(range(n)); aug=mons[1:]; match={1,2,4}
    faithful=nonfaithful=0
    for sigma in product(range(n),repeat=d):
        z=len(cocycles(sigma,mons))
        labels=[sum(((sigma[g]>>i)&1)<<g for g in range(d)) for i in range(d)]
        if top:
            val=2**(z*(L-2)); cb=cocycles(sigma,aug)
            for i,base in enumerate(labels):
                vals=span(row_label(v,aug,i,d) for v in cb)
                fiber=2**len(cb)//len(vals)
                val*=fiber*sum(ell**((base^x!=0)+(base^x in match)) for x in vals)
        else:
            val=2**(z*L)*prod(ell**((x!=0)+(x in match)) for x in labels)
        if full_rank(sigma,d): faithful+=val
        else: nonfaithful+=val
    r=8*L+(5 if top else 0)
    assert nonfaithful%2**r==0
    total=faithful+nonfaithful
    assert vp(total,2)>=binary_bound(3,(3,),(vp(ell-1,2),),r)
    print('literal cocycle count: ell=%d L=%d top=%s r=%d v2(faithful)=%d v2(total)=%d' %
          (ell,L,top,r,vp(faithful,2),vp(total,2)))
    return total


def test_permutations():
    count=0
    for p in (2,3,5):
        for j in range(1,8):
            for perm in permutations(range(j)):
                if all(perm[i]==i for i in range(j)): continue
                if not all(iterate(perm,i,p)==i for i in range(j)): continue
                # (b-I)^2 on a moved basis vector has distinct b^2,b,I for p odd.
                i=next(i for i in range(j) if perm[i]!=i)
                if p>2: assert len({i,perm[i],perm[perm[i]]})==3
                else: assert perm[perm[i]]==i
                count+=1
    print('nontrivial prime-order permutation checks:',count)


def iterate(perm,i,p):
    for _ in range(p): i=perm[i]
    return i


if __name__=='__main__':
    test_costs()
    test_label_counts()
    test_permutations()
    for ell in (3,7):
        for L,top in ((3,True),(4,False),(4,True)):
            hom_count_binary3(ell,L,top)
