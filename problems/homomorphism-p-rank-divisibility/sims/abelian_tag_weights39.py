"""Exact diagnostics of the abelian Hall-kernel primary-height formulas.

Enumerates all allowed residue matrices for small primary types, using
actual modular Gaussian elimination; checks valuation and height selection
independently over several p,q pairs. Standard library only.
"""
from itertools import product,combinations_with_replacement


def rank(rows,q):
    a=[list(r) for r in rows]
    k=0
    for col in range(len(a[0]) if a else 0):
        pivot=next((i for i in range(k,len(a)) if a[i][col]%q),None)
        if pivot is None: continue
        a[k],a[pivot]=a[pivot],a[k]
        v=pow(a[k][col]%q,-1,q)
        a[k]=[(x*v)%q for x in a[k]]
        for i in range(k+1,len(a)):
            v=a[i][col]%q
            a[i]=[(x-v*y)%q for x,y in zip(a[i],a[k])]
        k+=1
        if k==len(a): break
    return k


def primary_types(maxrank,maxheight):
    for r in range(1,maxrank+1):
        for h in combinations_with_replacement(range(1,maxheight+1),r):
            yield tuple(reversed(h))


def count_residue(q,src,dst):
    m=len(src);k=len(dst)
    slots=[(i,j) for i in range(k) for j in range(m) if src[j]>=dst[i]]
    count=0
    for vals in product(range(q),repeat=len(slots)):
        mat=[[0]*m for _ in dst]
        for (i,j),v in zip(slots,vals): mat[i][j]=v
        count+=rank(mat,q)==k
    expected=1
    for i,h in enumerate(dst):
        expected*=max(0,q**sum(g>=h for g in src)-q**i)
    assert count==expected,(q,src,dst,count,expected)
    return q**len(slots)


def vp(x,p):
    assert x>0
    v=0
    while x%p==0: x//=p;v+=1
    return v


def check_heights(p,q):
    count=0
    for src in primary_types(7,5):
        M=[sum(g>=h for g in src) for h in range(1,max(src)+1)]
        a=min(vp(q**m-1,p) for m in M)
        accum=0;vals=[]
        for m in M:
            accum+=m;vals.append(vp(q**accum-1,p))
        assert min(vals)==a
        first=next(i for i,m in enumerate(M) if vp(q**m-1,p)==a)
        assert vals[first]==a
        count+=1
    return count


if __name__=='__main__':
    count=total=0
    for q in (2,3,5):
        for src in primary_types(3,3):
            for dst in primary_types(2,3):
                total+=count_residue(q,src,dst);count+=1
    print('residue matrix families',count,'matrices',total,'PASS')
    count=sum(check_heights(p,q) for p,q in [(2,3),(2,5),(2,9),(3,4),(3,7),(3,25),(5,11),(7,8)])
    print('height valuation families',count,'PASS')
    # p=2, three independent source chars, two at ell=3 and one at ell=7.
    # Source multiplicities: C3, C3+C9, C7. Target heights 1,2,1.
    leading=((3-1)*(3**3-1)+(3**2-1)*(3-1))*(7-1)
    assert leading//8%2==1 and leading%8==0
    assert 6*(3-1)**3//8%2==0
    print('asymmetric repeated-prime criterion and symmetric obstruction PASS')
