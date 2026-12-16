#!/usr/bin/env python3
"""Independent literal multigraded Koszul test and sharp-family checks.
No external libraries. Tests the C=0 extension as well as C>0 source class.
The unrestricted proof is analytic; this is a finite cross-check.
"""
from collections import defaultdict, Counter
from math import gcd
from heapq import heappush, heappop
from random import Random
import argparse

def heights(p, s, r1, r2, gaps):
    return [[max([0] + [A for A,B,C in gaps if B<=b and C<=c]
                     + [A-r1 for A,B,C in gaps if B+r2<=b])
             for c in range(s)] for b in range(p)]

def minimal(gaps, r1, r2):
    return all(not any((A2>=A and B2<=B and C2<=C) or
                       (A2-r1>=A and B2+r2<=B)
                       for j,(A2,B2,C2) in enumerate(gaps) if j!=i)
               for i,(A,B,C) in enumerate(gaps))

def model(p,q,s,r1,r2,gaps):
    a,v,w=s*p,s*q,r1*p+r2*q
    assert p<q and gcd(p,q)==gcd(s,w)==1
    assert all(0<2*A<q and p<2*B and B<p and 0<=C<s for A,B,C in gaps)
    assert minimal(gaps,r1,r2)
    hs=[-A*a+B*v+C*w for A,B,C in gaps]
    D=heights(p,s,r1,r2,gaps)
    apery={b*v+c*w-D[b][c]*a for b in range(p) for c in range(s)}
    soc=set()
    for b in range(p):
        for c in range(s):
            vkill=b==p-1 or D[b+1][c]>D[b][c]
            wkill=(D[b][c+1]>D[b][c] if c<s-1 else
                   r1+q*((b+r2)//p)+D[(b+r2)%p][0]>D[b][c])
            if vkill and wkill:soc.add(b*v+c*w-D[b][c]*a)
    eta=[]
    for i,(A,B,C) in enumerate(gaps):
        if C==0:
            ok=D[B][s-1]==A>D[B-1][s-1]
        else:
            ok=A>r1 and B+r2<p and D[B+r2][C-1]==A-r1>D[B+r2-1][C-1]
        if ok:eta.append(i)
    return a,v,w,hs,apery,soc,eta

def literal_apery(a, gens):
    d=[None]*a; d[0]=0; pq=[(0,0)]
    while pq:
        x,r=heappop(pq)
        if d[r]!=x:continue
        for g in gens:
            y=x+g; rr=y%a
            if d[rr] is None or y<d[rr]:d[rr]=y;heappush(pq,(y,rr))
    assert None not in d
    return set(d)

def polyadd(*ps):
    out=Counter()
    for p in ps:out.update(p)
    return {k:x for k,x in out.items() if x}

def scale(p,n):return {k:n*x for k,x in p.items() if n*x}
def mul(p,q):
    out=Counter()
    for (i,d),x in p.items():
        for (j,e),y in q.items():out[i+j,d+e]+=x*y
    return {k:x for k,x in out.items() if x}
def shift(p,j,d):return {(i+j,e+d):x for (i,e),x in p.items()}
def ext(hs):
    out={(0,0):1}
    for h in hs:out=polyadd(out,shift(out,1,h))
    return out

def formula(v,w,s,hs,apery,soc,eta):
    one={(0,0):1}; oneT={(0,0):1,(1,0):1}; E=ext(hs)
    En=ext([h for i,h in enumerate(hs) if i not in eta]); sw=s*w
    h=Counter((0,x) for x in hs); S=Counter((0,x) for x in soc)
    H=Counter((0,x) for x in apery)
    K=mul(mul(H,polyadd(one,{(0,v):-1})),polyadd(one,{(0,w):-1}))
    first=mul(mul(oneT,E),polyadd(one,h,shift(S,1,v+w),{(0,sw):-1}))
    second=scale(shift(mul(E,K),1,0),-1)
    third=scale(mul(oneT,shift(polyadd(E,{(0,0):-1}),-1,0)),-1)
    fourth=shift(mul(oneT,En),0,sw)
    P=polyadd(first,second,third,fourth)
    assert all(j>=0 and d>=0 and n>0 for (j,d),n in P.items())
    return P

def rank_sparse(cols, prime):
    piv={}
    for v in cols:
        v={k:x%prime for k,x in v.items() if x%prime}
        while v:
            i=max(v);x=v[i]
            if i not in piv:
                inv=pow(x,-1,prime);piv[i]={k:(y*inv)%prime for k,y in v.items()};break
            for k,y in piv[i].items():
                z=(v.get(k,0)-x*y)%prime
                if z:v[k]=z
                elif k in v:del v[k]
    return len(piv)

def literal_koszul(apery,gs,prime):
    n=len(gs); weights=[0]*(1<<n); basis=defaultdict(list)
    for mask in range(1<<n):
        if mask:
            bit=mask&-mask; weights[mask]=weights[mask-bit]+gs[bit.bit_length()-1]
        k=mask.bit_count()
        for e in apery:basis[e+weights[mask],k].append(mask)
    ranks={}
    for (d,k),cols in basis.items():
        if k==0:continue
        prev={mask:i for i,mask in enumerate(basis.get((d,k-1),()))}
        vectors=[]
        for mask in cols:
            row={};pos=0
            for i in range(n):
                if mask>>i&1:
                    target=mask^(1<<i)
                    if target in prev:row[prev[target]]=(-1)**pos
                    pos+=1
            vectors.append(row)
        ranks[d,k]=rank_sparse(vectors,prime)
    out={}
    for (d,k),bs in basis.items():
        h=len(bs)-ranks.get((d,k),0)-ranks.get((d,k+1),0)
        assert h>=0
        if h:out[k,d]=h
    return out

def check(params, primes):
    p,q,s,r1,r2,gaps=params
    a,v,w,hs,apery,soc,eta=model(*params)
    actual=literal_apery(a,[v,w]+hs)
    assert actual==apery,(params,'apery')
    actualsoc={e for e in actual if all(e+g not in actual for g in [v,w]+hs)}
    assert soc==actualsoc,(params,'socle')
    if all(C>0 for A,B,C in gaps):assert len(soc)<=2*len(gaps)+2
    pred=formula(v,w,s,hs,apery,soc,eta)
    for ell in primes:
        act=literal_koszul(actual,[v,w]+hs,ell)
        assert pred==act,(params,ell,'betti',pred,act)
    return len(soc),len(eta)

def sharp(m,zero_eta):
    assert m>=1 and (m>=2 or not zero_eta)
    if zero_eta:
        p=4*m+12;q=p+1;r1=2;r2=m+3
        gaps=[(4,2*m+8,2),(3,2*m+9,1)]+[(i+2,3*m+9+i,i) for i in range(3,m+1)]
    else:
        p=4*m+10;q=p+1;r1=1;r2=m+2
        gaps=[(2,2*m+7,1)]+[(i+1,3*m+8+i,i) for i in range(2,m+1)]
    s=m+1;w=r1*p+r2*q
    while gcd(s,w)!=1:s+=1
    assert all(2*(A-1)<=q-4 and 2*(p-B-1)<=p-4 and 0<=s-C-1<=s-2 for A,B,C in gaps)
    return p,q,s,r1,r2,gaps

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=1200);ap.add_argument('--sharp',type=int,default=60);args=ap.parse_args()
    rng=Random(43722); tested=closed=ties=0; shapes=set()
    for _ in range(args.trials):
        p=rng.randrange(3,14);q=rng.randrange(p+1,29);s=rng.randrange(2,9);r1=rng.randrange(1,6);r2=rng.randrange(1,7)
        if gcd(p,q)!=1 or gcd(s,r1*p+r2*q)!=1:continue
        gaps=list(set((rng.randrange(1,(q+1)//2),rng.randrange(p//2+1,p),rng.randrange(s)) for _ in range(rng.randrange(7))))
        gaps=[g for i,g in enumerate(gaps) if not any((A>=g[0] and B<=g[1] and C<=g[2]) or (A-r1>=g[0] and B+r2<=g[1]) for j,(A,B,C) in enumerate(gaps) if j!=i)]
        t,e=check((p,q,s,r1,r2,gaps),(2,3));tested+=1
        closed+=any(C==0 for A,B,C in gaps);ties+=any(A==r1 and B+r2<p for A,B,C in gaps)
        shapes.add((len(gaps),t,e))
    sharp_count=0
    for m in range(1,args.sharp+1):
        for zero_eta in ([False] if m==1 else [False,True]):
            params=sharp(m,zero_eta);p,q,s,r1,r2,gaps=params
            a,v,w,hs,apery,soc,eta=model(*params)
            assert len(soc)==2*m+2 and len(eta)==(0 if zero_eta else 1)
            assert literal_apery(a,[v,w]+hs)==apery
            assert {e for e in apery if all(e+g not in apery for g in [v,w]+hs)}==soc
            if m<=3:check(params,(2,3))
            sharp_count+=1
    print(f'PASS {tested} random complete multigraded tables per prime (F2,F3), {closed} C=0 profiles, {ties} tie profiles, {len(shapes)} (m,type,eta) triples; {sharp_count} sharp literal Apéry instances')

if __name__=='__main__':main()
