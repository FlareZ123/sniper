"""Multiplicative starter lift, with an explicit reserve-pair invariant.
Only nonsingleton starters are stored. A unit outside these is a singleton.
"""
from collections import Counter, defaultdict
from math import gcd
from itertools import product
import random
from carousel_a24 import pat, check, fillpat, prime

def rep(x,m):
    x%=m
    return min(x,m-x)

def freepairs(m,blocks):
    used={d for B in blocks for d in B}
    F={d for d in range(1,(m+1)//2) if gcd(d,m)==1 and d not in used}
    return [(u,rep(2*u,m)) for u in sorted(F) if rep(2*u,m) in F and rep(2*u,m)!=u]

def pair_for(m,blocks,b):
    pairs=freepairs(m,blocks); inv=pow(b,-1,m)
    for u,v in pairs:
        a=(u*inv)%m
        if 2*a>m:a=m-a;u=m-u
        if 25*a<7*m or 50*a>21*m:continue
        P={rep(u,m),v}
        spare=next((x for x in pairs if not P.intersection(x)),None)
        if spare:return u,spare
    raise ValueError(('no suitable pair',m,b,pairs[:20],len(pairs)))

def pairs_with_angle(m,blocks,b):
    pairs=freepairs(m,blocks);inv=pow(b,-1,m)
    return [(u,v) for u,v in pairs if 7*m<=25*rep(u*inv,m) and 50*rep(u*inv,m)<=21*m]

def arrange_rows(rows,r,R):
    """All rows same length; residue multiplicities <=R; len>=2R+1.
    Switch two entries of penultimate row to break forbidden-residue concentration.
    Then use a perfect matching for last row; grouped augmenting paths.
    """
    t=len(rows[0]); k=len(rows)
    assert k>=2 and all(len(row)==t for row in rows) and t>=2*R+1
    assert all(max(Counter(d%r for d in row).values(),default=0)<=R for row in rows)
    xs=[sum(row[i] for row in rows[:-2])%r for i in range(t)]
    Y=rows[-2][:]; Z=rows[-1][:]
    sums=[(x+y)%r for x,y in zip(xs,Y)]; counts=Counter(sums)
    bad=next((z for z,c in counts.items() if c>t-R),None)
    if bad is not None:
        group=[i for i in range(t) if sums[i]==bad]
        while counts[bad]>t-R:
            i=group.pop();
            j=next(j for j in group if (Y[i]-Y[j])%r)
            group.remove(j)
            Y[i],Y[j]=Y[j],Y[i]
            for i0 in (i,j):
                counts[bad]-=1;sums[i0]=(xs[i0]+Y[i0])%r;counts[sums[i0]]+=1
    assert max(counts.values())<=t-R
    # Hall matching in graph of complete bipartite graph minus forbidden residue groups.
    # Assign greedily except when only one residue remains; repair by a swap.
    avail=defaultdict(list)
    for z in Z:avail[z%r].append(z)
    out=[None]*t
    for i,x in enumerate(sums):
        z=next((z for z,V in avail.items() if V and (x+z)%r),None)
        if z is not None:out[i]=avail[z].pop();continue
        # All remaining entries have forbidden residue -x. Hall ensures an earlier
        # position with a different forbidden residue received an allowed residue != -x.
        z=(-x)%r
        assert avail[z]
        j=next(j for j in range(i) if out[j]%r!=z and (sums[j]+z)%r)
        out[i]=out[j];out[j]=avail[z].pop()
    assert all((sums[i]+out[i])%r for i in range(t))
    return list(map(list,zip(*(rows[:-2]+[Y,out]))))

def next_reserve(m,b,r,v,next_b):
    n=m*b;inv=pow(next_b,-1,n)
    for z in range(v%m,n,m):
        if gcd(z,n)!=1:continue
        a=z*inv%n
        if 2*a>n:a=n-a;z=-z%n
        if 7*n<=25*a and 50*a<=21*n:
            return z,{rep(z,n),rep(2*z,n)}
    raise ValueError(('no next reserve',m,b,v,next_b))

def lift(m,blocks,b,r,u=None,spare=None,next_b=None):
    n=m*b;h=(b-1)//2;R=(b//r+1)//2
    assert m>=7 and r>=7 and b>=11 and gcd(m,b)==1
    power=b
    while power%r==0:power//=r
    assert power==1
    check(m,blocks)
    if m==7 and not blocks:
        u=2*b%m;spare=(rep(2*u,m),rep(4*u,m))
    elif u is None:u,spare=pair_for(m,blocks,b)
    x=u*pow(b,-1,m)%m
    assert 7*m<=25*x and 50*x<=21*m
    assert 2*b*x+2*m<b*m
    # The initial m=7 lift may use one pair only. Its alternate spare uses
    # the scaling class and the third class, both untouched by B.
    skip=set();next_u=None
    if next_b is not None:
        assert spare is not None
        next_u,skip=next_reserve(m,b,r,spare[0],next_b)
    if m!=7:
        assert spare is not None and not {rep(u,m),rep(2*u,m)}.intersection(spare)
    c=2*u%m
    used=set()
    # B: zero row + balanced signs in the singleton row pair +/-u.
    Bvals=[m*j for j in range(1,h+1)]
    plus=b//4+(b%4==3)
    J=list(range(1,h));allowed_plus=[j for j in J if m*j<b*x]
    forced_plus=[j for j in J if 2*m*j<b*(m-2*x)]
    assert set(forced_plus)<=set(allowed_plus) and len(forced_plus)<=plus<=len(allowed_plus)
    P=set(forced_plus)
    P.update([j for j in allowed_plus if j not in P][:plus-len(P)])
    for j in J:
        d=(-m*j+(b*x if j in P else -b*x))%n
        assert 1<=d<=(n-1)//2 and d%m in (u%m,-u%m)
        Bvals.append(d)
    for j,sgn in [(1,1),(h,-1)]:
        d=(m*j+sgn*b*x)%n
        assert 1<=d<=(n-1)//2
        Bvals.append(d)
    B=fillpat(pat(b,m),Bvals,b)
    assert gcd(sum(B),n)==b
    used.update(B)
    # R m-starters. Choose scale orientation so omitted row is low demand.
    S={r*j%m for j in range(1,(m+1)//2)}
    hm=(m-1)//2
    if (-c*hm)%m in S:c=(-c)%m
    assert (-c*hm)%m not in S
    sc=[v for _ in range(R//2) for v in (c,(-c)%m)] + ([c] if R%2 else [])
    patterns=[pat(m,v) for v in sc];counts=[Counter(P) for P in patterns]
    des=defaultdict(list)
    for i,v in enumerate(sc):des[v].append(i)
    rows=defaultdict(list)
    for d in range(1,(n+1)//2):
        if d not in used and d not in skip:rows[d%m].append(d)
    Avals=[[] for _ in sc];opts={}
    for y in range(1,m):
        L=rows[y];mandatory=[d for d in L if d%r==0]
        if des[y]:
            groups=defaultdict(list)
            for d in L:
                if d%r:groups[d%r].append(d)
            good=[z for z,V in groups.items() if len(V)>=len(des[y])]
            assert len(good)>=2,(m,b,y,len(des[y]),groups)
            for i in des[y]:
                opts[i]=[groups[z].pop() for z in good[:2]]
            reserved={d for i in des[y] for d in opts[i]}
        else:reserved=set()
        slots=[i for i,C in enumerate(counts) for _ in range(C[y]-(sc[i]==y))]
        assert len(mandatory)<=len(slots)<=len(L)-len(reserved),(m,b,y,len(mandatory),len(slots),len(L),len(reserved))
        remaining=mandatory+[d for d in L if d%r and d not in reserved]
        for i,d in zip(slots,remaining):Avals[i].append(d)
    A=[]
    for i,V in enumerate(Avals):
        V.append(next(d for d in opts[i] if (sum(V)+d)%r))
        T=fillpat(patterns[i],V,m);assert gcd(sum(T),n)==m
        A.append(T);used.update(T)
    # For each old nonsingleton starter, positive and negative signed row copies.
    C=[]
    for T in blocks:
        for sign,t in [(1,h+1-R),(-1,h-R)]:
            L=[[d for d in rows[sign*x%m] if d not in used] for x in T]
            assert all(len(V)==t and all(d%r for d in V) for V in L)
            new=arrange_rows(L,r,R)
            for T0 in new:assert gcd(sum(T0),n)==len(T0)
            C+=new
    new=[B]+A+C
    check(n,new)
    if next_b is not None:
        assert not skip.intersection(d for T in new for d in T)
        assert rep(next_u,n) in skip and rep(2*next_u,n) in skip
        pairs=freepairs(n,new)
        P={rep(next_u,n),rep(2*next_u,n)}
        next_spare=next((x for x in pairs if not P.intersection(x)),None)
        assert next_spare is not None
        return new,next_u,next_spare
    return new

def build(factors,base=None):
    """factors: list of (prime,exponent), one exponent must equal 1 if no base.
    For all-repeated cases pass a valid two-factor base (m,blocks).
    """
    factors=list(factors)
    if base is None:
        p=min(p for p,e in factors if e==1);m=p;blocks=[]
        factors.remove((p,1))
    else:m,blocks=base
    factors.sort();u=spare=None
    for i,(r,e) in enumerate(factors):
        b=r**e
        next_b=factors[i+1][0]**factors[i+1][1] if i+1<len(factors) else None
        if next_b is None:blocks=lift(m,blocks,b,r,u,spare)
        else:blocks,u,spare=lift(m,blocks,b,r,u,spare,next_b)
        m*=b
    return m,blocks

if __name__=='__main__':
    import itertools
    ps=[7,11,13,17,19,23,29,31,37,41,43]
    rng=random.Random(24624);cnt=0;mx=0
    for k in (2,3,4,5):
        for P in itertools.combinations(ps,k):
            for E in itertools.product((1,2),repeat=k):
                if 1 not in E:continue
                if k>=4 and rng.random()>.25:continue
                n=__import__('math').prod(p**e for p,e in zip(P,E))
                if n>300000:continue
                m,B=build(zip(P,E));assert m==n
                cnt+=1;mx=max(mx,n)
                if cnt%100==0:print('checked',cnt,flush=True)
    print('PASS',cnt,'max',mx,flush=True)
