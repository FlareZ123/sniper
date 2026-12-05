"""Exact finite certificate for an UNBOUNDED exponent theorem.
No dependencies outside Python stdlib (optional independent local crosscheck).
Subspaces represented as masks of their binary vectors; ambient masks mark coordinates.
"""
from functools import lru_cache
from itertools import product

@lru_cache(None)
def spaces(mask):
    vectors=[v for v in range(mask+1) if not v&~mask]
    seen={1}; queue=[1]
    for U in queue:
        for v in vectors:
            if U>>v&1: continue
            W=U
            for u in vectors:
                if U>>u&1: W|=1<<(u^v)
            if W not in seen: seen.add(W);queue.append(W)
    return tuple(sorted(queue,key=lambda u:(dim(u),u)))

def dim(U): return U.bit_count().bit_length()-1
def parity(v): return v.bit_count()%2
def ell(U,a,b,z):
    return sum(all(not parity(w&v) for v in range(U.bit_length()) if U>>v&1) for w in (a,b,a^b^z))

def coeffs(r,a,b,z):
    S=spaces((1<<r)-1); A={}; B={}
    for U in S:
        m=dim(U); l=ell(U,a,b,z)
        A[U]=2-l*(1<<m)
        B[U]=3*l*(1<<m)+(2*(1<<(2*m)) if l==3 else 0)
    return A,B

@lru_cache(None)
def mat(mask):
    S=spaces(mask);r=mask.bit_count()
    return tuple(tuple((j,1<<(dim(V)*(r-dim(U)))) for j,U in enumerate(S) if U&V==V) for V in S)

def step(row,mask):
    return tuple(sum(row[j]*v for j,v in col) for col in mat(mask))

@lru_cache(None)
def idx(mask,sub):
    d={U:i for i,U in enumerate(spaces(mask))}
    return tuple(d[U] for U in spaces(sub))

def restrict(row,mask,sub):return tuple(row[i] for i in idx(mask,sub))

def split(a,b,mask,short,nextmask):
    a=restrict(step(a,mask),mask,nextmask)
    b=restrict(step(restrict(b,mask,short),short),short,nextmask)
    return tuple(x+y for x,y in zip(a,b))

def primitive_table():
    from collections import Counter
    mask=15;short=14
    assert len(spaces(mask))==67 and len(spaces(short))==16
    expected=[(338,{222:7},{82:7},-6),(850,{574:7},{242:7},26),
              (2,{-34:4,-2:3},{-46:6,-14:1},-38),
              (258,{142:4,174:3},{34:6,66:1},-22),
              (90,{38:1,70:6},{10:3,58:4},18)]
    for i,(a,b) in enumerate([(0,0),(1,1),(0,2),(1,2),(2,4)]):
        A,B=coeffs(4,a,b,1)
        g=split(tuple(A[U] for U in spaces(mask)),tuple(B[U] for U in spaces(mask)),mask,short,short)
        v=[Counter(x for U,x in zip(spaces(short),g) if dim(U)==d) for d in range(4)]
        got=(g[0],dict(v[1]),dict(v[2]),g[-1])
        assert got==expected[i],(a,b,got)
        print('primitive',a,b,got)

def comps(n):
    if n==0:yield ()
    else:
        for i in range(1,n+1):
            for c in comps(n-i):yield (i,)+c

def maps(r):
    yield 0,0
    for a in range(1,1<<r):yield 0,a
    for U in spaces((1<<r)-1):
        if dim(U)==2:
            nz=[u for u in range(1,1<<r) if U>>u&1];yield nz[0],nz[1]

def newton(rows,mask):
    r=mask.bit_count()
    lams=sorted(1<<(d*(r-d)) for d in range(r+1))
    yield rows
    for lam in lams[:-1]:
        rows=tuple(tuple(x-lam*y for x,y in zip(step(row,mask),row)) for row in rows)
        yield rows

def all_values(r,comp,zblock,a,b):
    masks=[];start=0
    for n in comp:
        masks.append(((1<<r)-1)^((1<<start)-1));start+=n
    masks.append(0);zc=r-masks[zblock].bit_count()
    A,B=coeffs(r,a,b,0)
    rows=(tuple(A[U] for U in spaces(masks[0])),tuple(B[U] for U in spaces(masks[0])))
    def rec(i,rows,js):
        if i==len(comp):
            assert len(rows)==1 and len(rows[0])==1
            yield rows[0][0],js;return
        mask,nxt=masks[i:i+2]
        # ordinary blocks >=1 transfer; distinguished common duration >=0,
        # except first block >=1 because z is divisible by 2.
        if i!=zblock or zblock==0:
            rows=tuple(step(row,mask) for row in rows)
        for j,rr in enumerate(newton(rows,mask)):
            if i==zblock:rr=(split(*rr,mask,mask^(1<<zc),nxt),)
            else:rr=tuple(restrict(row,mask,nxt) for row in rr)
            yield from rec(i+1,rr,js+(j,))
    yield from rec(0,rows,())

def nonsplit_certificate():
    total=skip=ncoef=0;minimum=None;minconst=None
    for comp in comps(4):
        for zblock in range(len(comp)):
            vals=[];const=[];n=sk=0
            for a,b in maps(4):
                if zblock==0 and comp[0]==1 and a==0 and b:
                    sk+=1;continue # explicit forbidden section, theorem section 4
                n+=1
                for v,js in all_values(4,comp,zblock,a,b):
                    assert v>0,(comp,zblock,a,b,v,js)
                    vals.append(v)
                    if not any(js):const.append(v)
            print('nonsplit',''.join(map(str,comp)),zblock+1,n,len(vals),min(vals),min(const))
            total+=n;skip+=sk;ncoef+=len(vals)
            minimum=min(vals) if minimum is None else min(minimum,min(vals))
            minconst=min(const) if minconst is None else min(minconst,min(const))
    assert (total,skip,ncoef,minimum,minconst)==(960,60,45615,246,360)
    print('certificate PASS',total,skip,ncoef,minimum,minconst)

def f_socle(exps):
    f={1:1}
    for i in reversed(range(max(exps,default=0))):
        mask=sum(1<<j for j,x in enumerate(exps) if x>i)
        r=mask.bit_count()
        f={U:sum(v*(1<<(dim(W)*(r-dim(U)))) for W,v in f.items() if U&W==W) for U in spaces(mask)}
    return f

def margin(exps,zc,a,b):
    r=len(exps);z=(1<<zc) if exps[zc]==1 else 0
    A,B=coeffs(r,a,b,z);f=f_socle(exps);e=list(exps);e[zc]-=1;g=f_socle(e)
    v=sum(A[U]*v for U,v in f.items())+sum(B[U]*v for U,v in g.items())
    assert v%2==0
    return v//2

def crosscheck():
    from indexfour_center_agent19 import formula
    count=0
    for exps in [(1,1),(1,2),(2,2),(1,1,1),(1,1,2),(1,2,2),(2,2,2),(1,1,1,1),(1,1,1,2),(1,1,2,2)]:
        r=len(exps)
        for zc in range(r):
            f=f_socle(exps); e=list(exps);e[zc]-=1;g=f_socle(e)
            for a,b in product(range(1<<r),repeat=2):
                A,B=coeffs(r,a,b,(1<<zc) if exps[zc]==1 else 0)
                v=sum(A[U]*v for U,v in f.items())+sum(B[U]*v for U,v in g.items())
                ta=tuple(a>>j&1 for j in range(r));tb=tuple(b>>j&1 for j in range(r))
                k,l,_=formula(exps,zc,ta,tb)
                assert v==2*(3*k-2*l),(exps,zc,a,b,v,k,l)
                count+=1
    print('independent central-intersection comparisons PASS',count)

if __name__=='__main__':
    primitive_table()
    nonsplit_certificate()
    crosscheck()
