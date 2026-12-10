"""Exact rational feasibility of the all-even endpoint prefix obstruction.
Variables (a,b,z,c) normalized by g; a=2r-B/g, b=2r-B1/g,
z=right endpoint/g, c=central mass/g. An affine form is an integer tuple
(a0,a1,a2,a3,const), and a constraint (form,strict) means form >= 0
(or > 0 if strict). Fourier-Motzkin elimination is exact over Q/R.
"""
from functools import lru_cache
from math import gcd
from collections import Counter
from itertools import product

V=4
Z=(0,)*V+(0,)
A=(1,0,0,0,0); B=(0,1,0,0,0); ZR=(0,0,1,0,0); C=(0,0,0,1,0)
def con(n):return (0,)*V+(n,)
def add(*ps):return tuple(map(sum,zip(*ps))) if ps else Z
def mul(k,p):return tuple(k*x for x in p)
def sub(p,q):return add(p,mul(-1,q))
def norm(p):
    g=gcd(*p)
    return tuple(x//g for x in p) if g>1 else p

def clean(rows):
    out={}
    for p,s in rows:
        if not any(p[:-1]):
            if p[-1]<0 or p[-1]==0 and s: return None
            continue
        p=norm(p)
        out[p]=out.get(p,False) or s
    return tuple(sorted(out.items()))

@lru_cache(maxsize=500000)
def feasible(rows):
    # constraints are canonical; variable count falls with each elimination
    if not rows:return True
    k=len(rows[0][0])-1
    if not k:return True
    # Prefer eliminating a variable constrained by an exact equality.
    forms={p:s for p,s in rows}
    for p,s in rows:
        if s or mul(-1,p) not in forms or forms[mul(-1,p)]:continue
        j=next(i for i,v in enumerate(p[:-1]) if v)
        if p[j]<0:p=mul(-1,p)
        nextrows=[]
        for q,t in rows:
            h=sub(mul(p[j],q),mul(q[j],p))
            nextrows.append((h[:j]+h[j+1:],t))
        nxt=clean(nextrows)
        return nxt is not None and feasible(nxt)
    # Otherwise eliminate a variable minimizing pair product.
    j=min(range(k),key=lambda j:sum(p[j]>0 for p,s in rows)*sum(p[j]<0 for p,s in rows))
    pos=[(p,s) for p,s in rows if p[j]>0]
    neg=[(p,s) for p,s in rows if p[j]<0]
    nxt=[(p[:j]+p[j+1:],s) for p,s in rows if not p[j]]
    for p,s in pos:
        for q,t in neg:
            h=add(mul(-q[j],p),mul(p[j],q))
            nxt.append((h[:j]+h[j+1:],s or t))
    nxt=clean(nxt)
    return nxt is not None and feasible(nxt)

def check(rows):
    x=clean(rows)
    return x if x is not None and feasible(x) else None

def poly_xor(*ps):
    z=set()
    for p in ps:z.symmetric_difference_update(p)
    return z

def poly_prod(p,q):
    z=set()
    for i in p:
        for j in q:z.symmetric_difference_update([i+j])
    return z

def h2(p):
    z=set(); p=sorted(p)
    for i,j in enumerate(p):
        for k in p[i:]: z.symmetric_difference_update([j+k])
    return z

def base_params(r,f,left_long):
    S=add(con(3*r),mul(-1,A),mul(-1,B))
    M=add(con(5*r),mul(-2,A),mul(-1,B),C)
    h=add(M,con(f),mul(-f,S))
    delta=sub(B,A)
    u,v=(r-1,1) if left_long else (1,r-1)
    rows=[(add(A,con(1)),False),(delta,True),(sub(con(r),B),True),
          (sub(ZR,con(u)),True),(sub(add(con(2*r-v),mul(-1,B)),ZR),True),
          (C,True),(sub(M,con(f*r)),True),(add(h,con(f)),False)]
    return S,M,h,delta,rows

def pairing_search(rows,mon,cutoff,inclusive=True):
    # remove identically cancelling exponents at the outset
    forms={}
    for name,p in mon:
        if p in forms: del forms[p]
        else:forms[p]=name
    mon=[(n,p) for p,n in forms.items()]
    stats=Counter(); solutions=[]
    initial=check(rows)
    def search(remaining, rows, pairs, omits):
        stats['nodes']+=1
        if not remaining:
            solutions.append((pairs,omits,rows));return
        # First remove all terms forced outside (can be many at the far end).
        rem=[];inside=[]; drops={};retains={}
        for i in remaining:
            name,p=mon[i]
            retain=check(rows+((sub(cutoff,p),not inclusive),))
            if retain is None:
                omits+=(name,);continue
            retains[i]=retain
            drop=check(rows+((sub(p,cutoff),inclusive),))
            drops[i]=drop
            if drop is None:inside.append(i)
            rem.append(i)
        if not rem:
            solutions.append((pairs,omits,rows));return
        i=inside[0] if inside else rem[0]
        if inside:
            # Select the forced-visible term with fewest feasible partners.
            best=None
            for i0 in inside:
                p=mon[i0][1];opts=[]
                for j0 in rem:
                    if j0==i0:continue
                    q=mon[j0][1]; diff=sub(p,q)
                    nxt=check(rows+((diff,False),(mul(-1,diff),False)))
                    if nxt is not None:opts.append((j0,nxt))
                if best is None or len(opts)<len(best[1]):best=(i0,opts)
                if not opts:return
                if len(opts)==1:break
            i,opts=best
            name=mon[i][0]
            for j,nxt in opts:
                search(tuple(k for k in rem if k not in (i,j)),nxt,pairs+((name,mon[j][0]),),omits)
            return
        name,p=mon[i]; rem=tuple(k for k in rem if k!=i)
        drop=drops[i]
        if drop is not None:
            search(rem,drop,pairs,omits+(name,))
        retain=retains[i]
        for j in rem:
            name2,q=mon[j];diff=sub(p,q)
            nxt=check(retain+((diff,False),(mul(-1,diff),False)))
            if nxt is not None:
                search(tuple(k for k in rem if k!=j),nxt,pairs+((name,name2),),omits)
    if initial is not None:search(tuple(range(len(mon))),initial,(),())
    return stats,solutions

def deep_solve(r,f,left_long,branch):
    S,M,h,delta,rows=base_params(r,f,left_long)
    rows.append((sub(A,con(1)),False)) # B <= 2H-g
    bmass=add(con(2*r),mul(-1,A))
    c0=add(bmass,C,mul(-1,ZR));d0=add(C,ZR)
    U=set(range(r if left_long else 2));V=set(range(2 if left_long else r))
    U2=h2(U);V2=h2(V)
    mon=[]
    def cluster(name,offset,pol):
        mon.extend((name+str(i),mul(f,add(offset,con(i)))) for i in sorted(pol))
    cluster('base',Z,poly_xor({0},poly_prod(U2,V2)))
    cluster('C',c0,poly_prod(U2,V))
    Dpol=poly_xor(V,poly_prod(U,V2))
    cluster('D0',d0,Dpol);cluster('D1',add(d0,delta),Dpol)
    cluster('P0',A,{0});cluster('P1',B,{0});cluster('P2',add(con(2*r),A,mul(-1,B)),{0})
    cluster('J0',con(r),{0});cluster('J1',add(con(r),c0),U)
    mon.extend((f'h{i}',add(h,con(f*i))) for i in range(r))
    cut1=mul(f,bmass);cut2=add(h,con(f*r))
    if branch==0:
        rows.append((sub(cut2,cut1),False));cutoff=cut1
    else:
        rows.append((sub(cut1,cut2),False));cutoff=cut2
    return pairing_search(rows,mon,cutoff)


def prefix_solve(r,f,left_long,a_lt_one=False):
    S,M,h,delta,rows=base_params(r,f,left_long)
    if a_lt_one:rows.append((sub(con(1),A),True))
    cutoff=con(f*(r-1))
    mon=[('base',con(3*f))]
    for j in range(4):
        mon += [(f'a{j}',mul(f,add(A,con(j)))),(f'b{j}',mul(f,add(B,con(j))))]
    if left_long:
        c0=add(con(2*r),mul(-1,A),C,mul(-1,ZR))
        mon += [(f'C{j}',mul(f,add(c0,con(j)))) for j in range(2)]
    else:
        d0=add(C,ZR,con(1))
        mon += [(f'D{i}{j}',mul(f,add(d0,mul(i,delta),con(j)))) for i,j in product(range(2),repeat=2)]
    # (1+y)^3 times the required finite digit string is
    # x^h(1+y^2)(1+y^r). The h+r+2 term is strictly beyond cutoff.
    mon += [('h0',h),('h2',add(h,con(2*f))),('tail',add(h,con(r*f)))]
    return pairing_search(rows,mon,cutoff)


def expected_equalities(r,f,left_long):
    if f==1 and not left_long and r==4:
        return [sub(A,con(3)),sub(mul(2,B),con(7)),sub(mul(4,ZR),con(5)),sub(mul(4,C),con(5))]
    if f==1 and not left_long and r in (5,6):
        return [sub(A,con(3)),sub(B,con(4)),sub(add(ZR,C),con(2*r-5))]
    if f==2 and r in (5,6):
        return [sub(A,con(3)),sub(B,con(4)),sub(C,con(5*r-14))]
    return None


def main():
    # For 2<=r<=15, A53 removes f>=5; ord_17(2)=8 removes f=4.
    # The A53 4f cutoff handles r+4<=4f for f<=3.
    counts=Counter(); survivors=[]
    for r in range(2,16):
        for f in range(1,4):
            if r+4<=4*f:continue
            for L in (True,False):
                # For r>=10 use the inclusive universal prefix; for r<10,
                # this prefix first excludes a<1, then use the deeper window.
                st,sol=prefix_solve(r,f,L,a_lt_one=(r<10))
                counts['prefix_calls']+=1;counts['nodes']+=st['nodes']
                assert not sol, ('prefix survivor',r,f,L,sol)
                if r>=10:continue
                eqs=expected_equalities(r,f,L)
                for branch in (0,1):
                    st,sol=deep_solve(r,f,L,branch)
                    counts['deep_calls']+=1;counts['nodes']+=st['nodes']
                    if not sol:continue
                    assert eqs is not None, ('unexpected family',r,f,L,branch,sol)
                    for pairs,omits,rows in sol:
                        # Every remaining feasible cell must imply every stated equality.
                        for p in eqs:
                            assert check(rows+((p,True),)) is None
                            assert check(rows+((mul(-1,p),True),)) is None
                    counts['surviving_cells']+=len(sol)
                    survivors.append((r,f,'L' if L else 'R',branch,len(sol)))
    expect={(4,1,'R'),(5,1,'R'),(6,1,'R'),(5,2,'L'),(5,2,'R'),(6,2,'L'),(6,2,'R')}
    assert {(r,f,L) for r,f,L,b,n in survivors}==expect
    print('PASS exact affine pairing certificate:',dict(counts))
    print('remaining cells (r,f,long arm,window branch,count):',survivors)

if __name__=='__main__':main()
