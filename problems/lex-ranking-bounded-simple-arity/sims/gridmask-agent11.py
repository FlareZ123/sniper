"""Construct an anchored 321-avoiding matching mask from a grid 2-CSP.
Grid variables are bits. Edge relations are subsets of {00,01,10,11}.
Only horizontal equality and NAND are needed for the hardness proof,
but the compiler handles every binary relation by excluding one pair at a time.
Each unused grid site may simply be regarded as a free bit.
"""
from itertools import product, combinations
from random import Random

ALL = set(product(range(2),repeat=2))
EQ = {(0,0),(1,1)}
NAND = ALL-{(1,1)}
M1 = ('1000','0110','0001','0010')
M2 = ('1000','0101','0000','0010')

def blockdiag(m, groups):
    M = [[0]*(2*m) for _ in range(2*m)]
    for first, mat in groups:
        for i,row in enumerate(mat):
            for j,x in enumerate(row):
                M[2*first+i][2*first+j] = int(x)
    return M

def unary(m, relations):
    # right bit = 1 - current left bit, next left bit = next state
    return blockdiag(m,[(k,[[int((1-a,b) in rel) for b in range(2)]
                               for a in range(2)]) for k,rel in enumerate(relations)])

def guard(m): return unary(m,[EQ]*m)

def exclusion(m,k,excluded):
    """Preserve the bits, rejecting exactly the specified pair on wires k,k+1.
    Surrounding split guards also ensure intermediate uniqueness.
    """
    flip=[EQ]*m
    for w,b in zip((k,k+1),excluded):
        if b==0: flip[w]={(0,1),(1,0)}
    F=unary(m,flip)
    def local(mat):
        return blockdiag(m,[(i,('01','10')) for i in range(m) if i not in (k,k+1)]+[(k,mat)])
    G=guard(m)
    # Identity or flip transition on valid split states; explicit guards
    # enforce pair split at both NAND gadget boundaries.
    return [G,F,G,local(M1),local(M2),G,F,G]

def compile_grid(h,m,H,V):
    """H[(r,k)] relates row r wires k,k+1; V[(r,k)] relates rows r,r+1.
    Absent edges impose ALL. Returns transitions between 2m-element blocks.
    """
    assert h>=1 and m>=1
    ts=[guard(m)]
    for r in range(h):
        for k in range(m-1):
            for p in sorted(ALL-set(H.get((r,k),ALL))):
                ts.extend(exclusion(m,k,p))
        if r<h-1:
            ts.extend([guard(m), unary(m,[V.get((r,k),ALL) for k in range(m)]), guard(m)])
    if len(ts)%2: ts.append(guard(m))
    return ts

def anchored_mask(m, ts):
    """Endpoint blocks have m data and one anchor, interior 2m data and two.
    All matrices are in path direction; for a column-to-row edge transpose.
    """
    L=len(ts)+2
    assert L%2==0
    rows=cols=0; data=[]; anchors=[]
    for j in range(L+1):
        nd=m if j in (0,L) else 2*m
        count=nd+(1 if j in (0,L) else 2)
        off=rows if j%2==0 else cols
        if j%2==0: rows+=count
        else: cols+=count
        if j==0:
            d=list(range(off,off+nd));a={1:off+nd}
        elif j==L:
            d=list(range(off+1,off+count));a={L:off}
        else:
            d=list(range(off+1,off+count-1))
            # Odd edges use last anchor at both ends; even use first.
            a={j:off+count-1,j+1:off} if j%2 else {j:off,j+1:off+count-1}
        data.append(d);anchors.append(a)
    assert rows==cols==L*(m+1)
    A=[set() for _ in range(rows)]
    def put(j,a,b):
        r,c=(a,b) if j%2 else (b,a)
        A[r].add(c)
    for j in range(1,L+1):
        put(j,anchors[j-1][j],anchors[j][j])
        if j==1:
            mat=[[int(b//2==a) for b in range(2*m)] for a in range(m)]
        elif j==L:
            mat=[[int(a//2==b) for b in range(m)] for a in range(2*m)]
        else:mat=ts[j-2]
        for a,row in enumerate(mat):
            for b,x in enumerate(row):
                if x: put(j,data[j-1][a],data[j][b])
    return A

def brute_mask(A):
    """Independent row-by-row 321 checking; never assumes block structure."""
    n=len(A)
    def dfs(i,used,mx,dec):
        if i==n:return 1
        count=0
        for x in A[i]-used:
            # dec is largest possible last value of a decreasing pair
            if x<dec:continue
            count+=dfs(i+1,used|{x},max(mx,x),max(dec,x if mx>x else -1))
        return count
    return dfs(0,set(),-1,-1)

def state_count(m, ts):
    states=list(combinations(range(2*m),m))
    stateset=[set(s) for s in states]
    splits=[all(len(a&{2*k,2*k+1})==1 for k in range(m)) for a in stateset]
    complements=[tuple(sorted(set(range(2*m))-a)) for a in stateset]
    dp=[int(b) for b in splits]
    for M in ts:
        dp=[sum(x for x,c in zip(dp,complements) if x and all(M[i][j] for i,j in zip(c,s))) for s in states]
    return sum(x for x,b in zip(dp,splits) if b)

def brute_grid(h,m,H,V):
    total=0
    for s in product(range(2),repeat=h*m):
        if all((s[r*m+k],s[r*m+k+1]) in R for (r,k),R in H.items()) and all((s[r*m+k],s[(r+1)*m+k]) in R for (r,k),R in V.items()):total+=1
    return total

if __name__=='__main__':
    import sys
    sys.setrecursionlimit(10000)
    rng=Random(513002)
    # Full bit relation family, all 16 relations on adjacent pair.
    tested=0
    for mask in range(16):
        H={(0,0):{p for j,p in enumerate(sorted(ALL)) if mask>>j&1}}
        ts=compile_grid(1,2,H,{})
        A=anchored_mask(2,ts)
        expected=brute_grid(1,2,H,{})
        assert state_count(2,ts)==expected
        assert brute_mask(A)==expected,(mask,len(A))
        tested+=1
    print('16 full-mask independent brute checks passed',flush=True)
    # Further small grid CSPs; state DP versus exhaustive bit assignments.
    for m in range(1,5):
      for h in range(1,4):
        for _ in range(8):
          H={(r,k):{p for p in ALL if rng.randrange(2)} for r in range(h) for k in range(m-1) if rng.randrange(2)}
          V={(r,k):{p for p in ALL if rng.randrange(2)} for r in range(h-1) for k in range(m) if rng.randrange(2)}
          ts=compile_grid(h,m,H,V)
          expected=brute_grid(h,m,H,V)
          assert state_count(m,ts)==expected,(h,m,H,V)
          if m<=2 and h<=2:
              assert brute_mask(anchored_mask(m,ts))==expected
              tested+=1
    print('96 grid-state checks and',tested,'full-mask checks passed')
