#!/usr/bin/env python3
"""Independent exact one-Z singly-private-3 necessary-profile enumeration.

Uses spectral owner shell deviations (not radial digit variables), exact
rational vertex search, and two-loop interval elimination for the 3-coatom
cube. No exponent or layer-size cutoff: the valuation bound compresses
constant unordered-pair tails. See review for mathematical justification.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt

PAIRS = ('AA','AB','AC','BB','BC','CC')

def vp(x,p):
    assert x
    x=abs(x); i=0
    while x%p==0: i+=1; x//=p
    return i

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

def cube_possible(a,b,c):
    # a=x0-y01-y02+z, b=x1-y01-y12+z, c=x2-y02-y12+z.
    # Fix z,y01; independent integer intervals for y02,y12, then test sum.
    for z,u in product(range(-8,9),repeat=2):
        l=max(-8,z-a-u-8); h=min(8,z-a-u+8)
        L=max(-8,z-b-u-8); H=min(8,z-b-u+8)
        if l<=h and L<=H and max(l+L,z-c-8)<=min(h+H,z-c+8):
            return True
    return False

def solve_equalities(rows,n):
    m=[list(map(F,r)) for r in rows]
    for j in range(n):
        k=next((k for k in range(j,n) if m[k][j]),None)
        if k is None: return None
        m[j],m[k]=m[k],m[j]
        d=m[j][j]; m[j]=[x/d for x in m[j]]
        for k in range(n):
            if k!=j and m[k][j]:
                d=m[k][j]; m[k]=[x-d*y for x,y in zip(m[k],m[j])]
    return [r[-1] for r in m]

def owner_feasible(T, seq, digits):
    # v_i is the averaged owner H_oo-B; only BC has a free variable.
    # w is the convex weighted terminal spectral deviation, same interval.
    ranges={'AA':None,'AB':(105,105),'AC':(105,105),'BB':(0,0),
            'BC':(min(0,3*T),max(0,3*T)),'CC':(3*T,3*T)}
    bounds=[ranges[z] for z in (*seq,seq[-1])]
    if None in bounds: return False
    n=sum(lo!=hi for lo,hi in bounds)
    rows=[]
    def interval(v,lo,hi):
        rows.extend([tuple(v[:-1])+(F(hi)-v[-1],),tuple(-x for x in v[:-1])+(v[-1]-F(lo),)])
    expr=[(F(0),)*(n+1)]
    j=0
    for lo,hi in bounds:
        v=[F(0)]*(n+1)
        if lo==hi: v[-1]=F(lo)
        else:
            v[j]=1;j+=1;interval(v,lo,hi)
        expr.append(tuple(v))
    S=len(seq)
    # alpha_{S+1}=(w-v_S)/3^{S+1}. Then alpha_i-alpha_{i+1}=(v_i-v_{i-1})/3^i.
    a=tuple((x-y)/F(3**(S+1)) for x,y in zip(expr[S+1],expr[S]))
    interval(a,-16,16)
    for i in range(S,0,-1):
        a=tuple(x+(y-z)/F(3**i) for x,y,z in zip(a,expr[i],expr[i-1]))
        d=digits[i-1];interval(a,max(-16,d-16),min(16,d+16))
    rows=list(set(rows))
    if any(not any(r[:-1]) and r[-1]<0 for r in rows):return False
    rows=[r for r in rows if any(r[:-1])]
    if n==0:return True
    # Variables are bounded; any nonempty feasible polytope has an extreme
    # point whose active normal vectors span R^n, even if it is lower dimensional.
    for active in combinations(rows,n):
        v=solve_equalities(active,n)
        if v is not None and all(sum(x*y for x,y in zip(r[:-1],v))<=r[-1] for r in rows):return True
    return False

def all_profiles():
    result=[]
    for T in range(-64,65):
        if T in (0,35) or T%3!=2 or T%5==0 or T%7==0:continue
        k=[k for k in range(11,100) if prime(k) and (35-T)%k==0]
        if not k:continue
        assert len(k)==1
        value={'A':35,'B':0,'C':T}
        trace={s:sum(value[x] for x in s) for s in PAIRS}
        S=1+max(vp(x-y,3) for x in trace.values() for y in trace.values() if x!=y)
        for first,group in [('BC',('AB','BC')),('CC',('AA','AC','CC'))]:
            # first AA/AC exceeds 96 individual jump; BB impossible;
            # first AB also impossible in singly-private case (A on one sheet).
            for tail in product(group,repeat=S-1):
                seq=(first,)+tail
                if not any('A' in s for s in seq) or 'AA' in seq:continue
                tv=(0,)+tuple(trace[s] for s in seq)
                d=0;rev=[]
                for i in range(S,0,-1):
                    q,r=divmod(tv[i]-tv[i-1],3**(i-1))
                    if r:break
                    d+=q
                    if abs(d)>32:break
                    rev.append(d)
                else:
                    digits=tuple(reversed(rev))
                    if not owner_feasible(T,seq,digits):continue
                    for seven in (15,30):
                        if cube_possible(digits[0],21,seven):result.append((T,k[0],seq,digits,seven))
    return sorted(result)

def main():
    actual=all_profiles()
    expected=[]
    # Full row check, not just the set of six T values. Pad to valuation S.
    for t,k,first,d,seven in [(-34,23,'BC',-11,15),(-31,11,'BC',-9,15),(-22,19,'BC',-3,15),(-16,17,'BC',1,15)]+[(t,k,first,d,seven) for t,k,bc,cc in [(-4,13,9,5),(2,11,13,15)] for first,d in [('BC',bc),('CC',cc)] for seven in (15,30)]:
        values={0,35,70,t,35+t,2*t}
        S=1+max(vp(x-y,3) for x in values for y in values if x!=y)
        # In both cases the tail A-C transition has gap 35-T, with normalized 3 denominator.
        expected.append((t,k,(first,)+(('AB' if first=='BC' else 'AC'),)*(S-1),(d,(35-t)//3)+(0,)*(S-2),seven))
    assert actual==sorted(expected),(actual,sorted(expected))
    for row in actual:print(row)
    print('PASS: independently reproduced all',len(actual),'exact profile/7-tail rows')
if __name__=='__main__':main()
