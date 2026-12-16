#!/usr/bin/env python3
"""All-scale exact classification with one fixed smallest shifted part m,
or one fixed difference h=e-d between the successive positive gaps.
Uses ray_search_agent4.py's exact polynomial arithmetic.
"""
from ray_search_agent4 import *
import json
Y,H=sp.symbols('Y H')
Pmin=sp.Poly(P.as_expr().subs(d,Y-m),Y,e,m)
Pdiff=sp.Poly(P.as_expr().subs(e,d+H),m,d,H)
MIN_TERMS=[(i,j,k,int(c)) for (i,j,k),c in Pmin.terms()]
DIFF_TERMS=[(i,j,k,int(c)) for (i,j,k),c in Pdiff.terms()]

def specialized(terms,v):
    arr=[[0] for _ in range(6)]
    for i,j,k,c in terms:arr[i]=add(arr[i],[0]*j+[c*v**k])
    return arr

def mod_masks(arr,p):
    cs=[[x%p for x in a] for a in arr]
    mask=[]
    for t0 in range(p):
        c=[evalp(a,t0)%p for a in cs]
        mask.append(any(evalp(c,j)%p==0 for j in range(p)))
    return mask

def exact_strips(arr,lo,hi,minimum):
    # First apply finite periodic necessary conditions for integer roots.
    candidates=list(range(lo,hi))
    for p in PRIMES:
        if not candidates:break
        mask=mod_masks(arr,p)
        candidates=[t for t in candidates if mask[t%p]]
    roots=[]
    for t0 in candidates:
        cs=[evalp(a,t0) for a in arr]
        f=sp.Poly.from_list(list(reversed(cs)),gens=m,domain=sp.ZZ)
        for r in f.ground_roots():
            if r.is_Integer and r>=minimum:
                assert evalp(cs,int(r))==0
                roots.append((t0,int(r)))
    return roots,len(candidates)

def classify_min(v):
    assert v>=2
    arr=specialized(MIN_TERMS,v)
    lead=F(-v*(v-1)*(3*v-14),8)
    direction=1 if lead>0 else -1
    beta=F(v*(v-1),4); M=lcm(2,beta.denominator)
    # e(e-1)/2 is integral, so only beta.denominator matters for the grid.
    N=[int(beta*M),-M//2,M//2]
    # If beta is integral the interval can have length 1; else 1/2.
    delta=direction*(M//beta.denominator)
    q0=substitution(arr,N,[M]); q1=substitution(arr,add(N,[delta]),[M]);
    assert len(q0)==7 and F(q0[-1],M**5)==lead
    assert len(q1)==9 and F(q1[-1],M**5)==-F(delta,2*M)
    w=mshift(arr,v);assert w[5]==[-8]
    polys=w[:5]+[scale(q0,direction),scale(q1,-direction),add(N,[-v*M]),add(N,[delta-v*M])]
    cutoff=positive_cutoff(polys,1)
    roots,factors=exact_strips(arr,0,cutoff,v)
    return dict(fixed=v,cutoff=cutoff,exceptional_factorizations=factors,roots=roots)

def classify_diff(h):
    arr=specialized(DIFF_TERMS,h)
    lead=F(-(28*h**3+441*h**2-1884*h+1591),12)
    assert lead!=0
    direction=1 if lead>0 else -1
    beta=F(4*h*h+17*h-23,12); M=beta.denominator
    N=[int(beta*M),(h-1)*M,M]
    q0=substitution(arr,N,[M]);q1=substitution(arr,add(N,[direction]),[M])
    assert len(q0)==7 and F(q0[-1],M**5)==lead
    assert len(q1)==9 and F(q1[-1],M**5)==-F(12*direction,M)
    w=mshift(arr,2);assert w[5]==[-12]
    polys=w[:5]+[scale(q0,direction),scale(q1,-direction),add(N,[-2*M]),add(N,[direction-2*M])]
    lo=max(1,1-h)
    cutoff=positive_cutoff(polys,lo)
    roots,factors=exact_strips(arr,lo,cutoff,2)
    return dict(fixed=h,lo=lo,cutoff=cutoff,exceptional_factorizations=factors,roots=roots)

LOW_TERMS=[(i,k,j,c) for i,j,k,c in TERMS]
UP_M_TERMS=TERMS
UP_D_TERMS=[(j,i,k,c) for i,j,k,c in TERMS]

def classify_low(k):
    arr=specialized(LOW_TERMS,k)
    lead=F(219-14*k*k,27);direction=1 if lead>0 else -1
    beta=F(4*k*k-k-72,12);alpha=F(2*k+5,6);M=lcm(3,alpha.denominator,beta.denominator)
    N=[int(beta*M),int(alpha*M),M//3]
    q0=substitution(arr,N,[M]);q1=substitution(arr,add(N,[direction]),[M]);
    assert len(q0)==8 and F(q0[-1],M**5)==lead
    assert len(q1)==9 and F(q1[-1],M**5)==-F(4*direction,27*M)
    w=mshift(arr,2);assert w[5]==[-12]
    polys=w[:5]+[scale(q0,direction),scale(q1,-direction),add(N,[-2*M]),add(N,[direction-2*M])]
    cutoff=positive_cutoff(polys,1)
    roots,factors=exact_strips(arr,1,cutoff,2)
    return dict(fixed=k,lo=1,cutoff=cutoff,exceptional_factorizations=factors,roots=roots)

def classify_up(k):
    # large m branch, d is the scale
    arr=specialized(UP_M_TERMS,k)
    lead=F(14*k*k-219,27);direction=1 if lead>0 else -1
    beta=F(4*k*k-11*k-72,12);alpha=F(2*k-11,6);M=lcm(3,alpha.denominator,beta.denominator)
    N=[int(beta*M),int(alpha*M),M//3]
    q0=substitution(arr,N,[M]);q1=substitution(arr,add(N,[direction]),[M]);
    assert len(q0)==8 and F(q0[-1],M**5)==lead
    assert len(q1)==9 and F(q1[-1],M**5)==-F(4*direction,27*M)
    assert arr[5]==[-12]
    diag=substitution(arr,[0,1],[1]);
    polys=[scale(arr[0],-1),scale(arr[1],-1)]+arr[2:5]+[diag,scale(q0,direction),scale(q1,-direction),add(N,[0,-M]),add(N,[direction,-M])]
    T=positive_cutoff(polys,1)
    roots,factors=exact_strips(arr,1,T,2)
    roots=[(d0,m0) for d0,m0 in roots]
    # large d branch, m is the scale; m^1 coefficient of d polynomial may
    # have either sign but cannot create extra sign variations.
    arr=specialized(UP_D_TERMS,k)
    lead=F(3*k*k-55,32);direction=1 if lead>0 else -1
    beta=F(k*k-k-7,2);alpha=F(-11,4);M=lcm(4,alpha.denominator,beta.denominator)
    N=[int(beta*M),int(alpha*M),M//4]
    q0=substitution(arr,N,[M]);q1=substitution(arr,add(N,[direction]),[M]);
    assert len(q0)==8 and F(q0[-1],M**5)==lead
    assert len(q1)==9 and F(q1[-1],M**5)==-F(direction,32*M)
    assert arr[5]==[-8]
    diag=substitution(arr,[0,1],[1]);
    polys=[scale(arr[0],-1)]+arr[2:5]+[diag,scale(q0,direction),scale(q1,-direction),add(N,[0,-M]),add(N,[direction,-M])]
    U=positive_cutoff(polys,2)
    rr,ff=exact_strips(arr,2,U,1)
    roots=sorted(set(roots+[(d0,m0) for m0,d0 in rr]))
    return dict(fixed=k,lo=1,cutoff=T+U-2,cutoffs=[T,U],exceptional_factorizations=factors+ff,roots=roots)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('mode',choices=['min','diff','low','up']);ap.add_argument('--lo',type=int,required=True);ap.add_argument('--hi',type=int,required=True);ap.add_argument('--json');args=ap.parse_args()
    start=time.monotonic();rs=[]
    for j in range(args.lo,args.hi+1):
        r={'min':classify_min,'diff':classify_diff,'low':classify_low,'up':classify_up}[args.mode](j);rs.append(r)
        if r['roots']:print('ROOT',r,flush=True)
    if args.json:
        with open(args.json,'w') as f:json.dump(rs,f,indent=2)
    print('PASS',args.mode,len(rs),'fixed parameters;',sum(r['cutoff']-r.get('lo',0) for r in rs),'unbounded integer-root strips;',sum(r['exceptional_factorizations'] for r in rs),'exact polynomial factorizations; max cutoff',max(r['cutoff'] for r in rs),'seconds',round(time.monotonic()-start,2),flush=True)
