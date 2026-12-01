"""Exact certificate for arbitrary small-profile mixtures, all Catalan symmetries.
Uses only the companion length-four-rationality-agent1.py and SymPy 1.14.0.
All arithmetic exact; the dual certificate is hardcoded and checked, not fitted.
"""
from pathlib import Path
import runpy,time
from collections import defaultdict,Counter
from math import gcd,lcm
from sympy.polys.matrices import DomainMatrix

ns=runpy.run_path(str(Path(__file__).with_name('length-four-rationality-agent1.py')))
F,t,x,zero,QQ=(ns[k] for k in ('F','t','x','zero','QQ'))
states,root_in_field,sqrt_field,at,sep,B=(ns[k] for k in ('states','root_in_field','sqrt_field','at','sep','B'))


def normalized_discriminant(disc):
    n,d=disc.numer,disc.denom
    _,nf=n.sqf_list();_,df=d.sqf_list()
    r=n.ring.one
    for p,e in nf+df:
        if e%2:r*=p
    s=F(r)/r.evaluate(t.numer,QQ(0))
    h=sqrt_field(disc/s);assert h is not None
    if at(h,QQ(0))==-1:h=-h
    assert at(h,QQ(0))==1 and h*h*s==disc
    return h,s


def base_series():
    G={}
    for mask in range(256):
        if not mask:
            h,d=normalized_discriminant(1-6*x+x*x)
            G[mask]=((1-x)/2,str(d),-h/2)
        else:
            k,q,_=states(mask);y=root_in_field(q)
            if y is not None:G[mask]=(k+y,None,zero)
            else:
                c,b,a=q
                h,d=normalized_discriminant(b*b-4*a*c)
                G[mask]=(k-b/(2*a),str(d),h/(2*a))
                assert d!=1 and G[mask][2]
        if mask%32==31:print('cumulative series',mask+1,flush=True)
    assert len(G)==256 and sum(bool(d) for a,d,b in G.values())==34
    assert len({d for a,d,b in G.values() if d})==15
    return G


def transform(p,j):
    if j&1:p=p[::-1]
    if j&2:p=tuple(len(p)+1-u for u in p)
    return p


def all_profiles(G):
    Pat=[p for n in range(1,5) for p in sep(n)]
    bits={p:1<<i for i,p in enumerate(Pat)}
    assert len(Pat)==31
    full=(1<<len(Pat))-1
    U={};cat=[]
    for j in range(4):
        bad=[transform(p,j) for p in B];sigma=transform((2,3,1),j)
        cp=full^(bits[sigma]|sum(bits[p] for p in bad));cat.append(cp)
        U[cp]=(t/(1-t),None,zero)
        for mask in range(256):
            p=full^sum(bits[bad[i]] for i in range(8) if mask>>i&1)
            z=G[mask]
            if p in U:assert U[p]==z,(j,mask,p)
            U[p]=z
    profiles=sorted(U,key=lambda p:(p.bit_count(),p))
    assert len(profiles)==1007
    low=[[j for j,q in enumerate(profiles[:i]) if q&p==q] for i,p in enumerate(profiles)]
    assert sum(map(len,low))==26214
    return U,cat,profiles,low


def rows(g,profiles,low):
    common=t.numer.ring.one
    for v in g.values():
        if v:common=common.lcm(v.denom)
    polys={p:v.numer*(common.exquo(v.denom)) for p,v in g.items() if v}
    deg=max(p.degree() for p in polys.values())
    out=[]
    for j in range(deg+1):
        row={p:v.get((j,),QQ.zero) for p,v in polys.items()}
        if not any(row.values()):continue
        w=[row.get(p,QQ.zero) for p in profiles]
        for i,ls in enumerate(low):w[i]-=sum(w[k] for k in ls)
        d=lcm(*(int(x.denominator) for x in w));w=[int(x*d) for x in w]
        if not any(w):continue
        g0=gcd(*w);w=[x//g0 for x in w]
        out.append(w)
    return out


def bar(f):
    return F(f.numer.compose(t.numer,1-t.numer))/F(f.denom.compose(t.numer,1-t.numer))


def equations(U,profiles,low):
    rad=defaultdict(dict)
    for p,(a,d,b) in U.items():
        if d:rad[d][p]=b
    M=[]
    for g in rad.values():M+=rows(g,profiles,low)
    print('radical rows',len(M),flush=True);assert len(M)==17
    M+=rows({p:a-bar(a) for p,(a,d,b) in U.items()},profiles,low)
    print('all rows',len(M),flush=True);assert len(M)==144
    return M


def run():
    start=time.time();G=base_series()
    U,cat,profiles,low=all_profiles(G)
    M=equations(U,profiles,low)
    r,piv=DomainMatrix.from_list(M,QQ).rref();rr=r.to_list()[:len(piv)]
    assert len(piv)==43
    w=[rr[0][j]+rr[1][j]/11+QQ(21,44)*rr[24][j] for j in range(len(profiles))]
    assert all(v>=0 for v in w)
    assert all(w[profiles.index(p)]==1 for p in cat)
    assert sum(bool(v) for v in w)==156
    print('CERTIFIED positive Catalan coefficients; nonzero weights',sum(bool(v) for v in w),flush=True)
    print('weight census',Counter(map(str,w)),flush=True)
    # Same-Catalan variant: the eight-bit profile poset.
    U={255^m:z for m,z in G.items()};profiles=list(range(256))
    low=[[q for q in range(p) if q&p==q] for p in profiles]
    M=equations(U,profiles,low)
    r,piv=DomainMatrix.from_list([row[1:]+[row[0]] for row in M],QQ).rref()
    assert len(piv)==43
    target=[QQ.zero]*256
    for p,v in [(3,1),(189,1),(190,1),(237,QQ(1,2)),(246,QQ(1,2))]:target[p-1]=QQ(v)
    target[-1]=QQ.one
    assert target in r.to_list()
    print('Same Catalan: a[0]+a[3]+a[189]+a[190]+(a[237]+a[246])/2=0 is necessary',flush=True)
    print('No nonnegative mixture with a positive full Catalan profile is rational. Elapsed',time.time()-start,flush=True)

if __name__=='__main__':run()
