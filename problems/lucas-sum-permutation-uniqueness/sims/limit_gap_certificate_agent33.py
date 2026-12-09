#!/usr/bin/env python3
"""Conservative rational interval exclusion of infinite greedy uniqueness languages.

Every bound is outward-rounded to the grid 1/S. All computations are integers.
This is a finite certificate checker; False means rigorous exclusion, True means
not excluded by the current bounded test (never evidence of existence).
"""
from collections import Counter
from functools import lru_cache
from time import perf_counter
from fractions import Fraction
S=10**14


def ceildiv(a,b):
    return -(-a//b)


def mul(a,b):
    assert a[0]>=0 and b[0]>=0
    return a[0]*b[0]//S,ceildiv(a[1]*b[1],S)


def inv(a):
    assert a[0]>0
    return S*S//a[1],ceildiv(S*S,a[0])


def add(a,b):
    return a[0]+b[0],a[1]+b[1]


def sub1(a):
    return S-a[1],S-a[0]


def remove_open(I,a,b):
    if a>=b:return I
    out=[]
    for l,u in I:
        if u<=a or l>=b:out.append((l,u));continue
        if l<=a:out.append((l,a))
        if u>=b:out.append((b,u))
    return out


def gap_exclusion(rlo,rhi,depth=20,cap=40,budget=20000):
    """Return (excluded?, node count, maximum depth). Input endpoints on grid."""
    assert 8*S//5<=rlo<=rhi<=46*S//25  # <=1.84; all high gaps <=3
    r=(rlo,rhi);ri=inv(r);alpha=ri[0];beta=2*S-2*ri[0]
    pows=[(S,S)]
    for _ in range(3):pows.append(mul(pows[-1],r))
    # Any original predecessor is guaranteed <= unique size. Keeping only eight
    # of them is allowed (discarding valid artificial sums weakens the test).
    orig=[];v=(S,S)
    for i in range(1,9):
        v=mul(v,ri)
        if v[1]>S-beta:orig.append(v)
    visited=maxdepth=0
    @lru_cache(maxsize=40000)
    def dfs(L,U,Q,h):
        nonlocal visited,maxdepth
        visited+=1;maxdepth=max(maxdepth,h)
        if visited>budget:return False  # no exclusion certificate
        I=[(L,U)]
        for ql,qh in Q:
            # If x strictly between q/2 and q, a forbidden/artificial top
            # reflection exists. Keep both limiting boundaries.
            I=remove_open(I,ceildiv(qh,2),ql)
            if not I:return True
        if h>=depth:return not I
        for l,u in I:
            for g in range(1,4):
                p=pows[g]
                ll=max(l,S-ceildiv(beta*S,p[0]))
                uu=min(u,S-alpha*S//p[1])
                if ll>uu:continue
                # An artificial q strictly below twice every possible x must
                # in fact be <= the actual size: otherwise it is a fatal
                # top reflection. This includes limiting q=x boundaries.
                T=orig+[q for q in Q if 0<q[0] and q[1]<2*ll and q[1]>S-uu]
                D=sorted(set(sub1(t) for t in T if t[1]<S))
                Qn=set(Q)
                if D:
                    # Discard deficits impossible to pair using these enclosures.
                    dmin=min(d[0] for d in D)
                    D=[d for d in D if d[0]+dmin<S]
                    # Cap is conservative: only actual certified targets retained.
                    D=D[:24]
                    sums=set(D)
                    for length in range(2,17):
                        sums={add(a,b) for a in sums for b in D if a[1]+b[1]<S}
                        if not sums:break
                        if len(sums)>3000:sums=set(sorted(sums)[:3000])
                        Qn.update(sub1(x) for x in sums)
                nlo=max(alpha,p[0]*(S-uu)//S)
                nhi=min(beta,ceildiv(p[1]*(S-ll),S))
                if nlo>nhi:continue
                nxt=set()
                for q in Qn:
                    if q[0]<=0:continue
                    z=mul(p,q)
                    # Dropping irrelevant or weak constraints is always safe.
                    if z[0]>0 and z[0]<=2*nhi:nxt.add(z)
                nxt=tuple(sorted(nxt,reverse=True)[:cap])
                if not dfs(nlo,nhi,nxt,h+1):return False
        return True
    ans=dfs(alpha,beta,(),0)
    return ans,visited,maxdepth


def grid_decimal(s):
    x=Fraction(s)*S
    assert x.denominator==1
    return int(x)


def explore(a,b,base_step='0.0001',min_step='0.00000001',depth=20):
    depth=int(depth)
    lo,hi=grid_decimal(a),grid_decimal(b)
    step,mn=grid_decimal(base_step),grid_decimal(min_step)
    stack=[(x,min(x+step,hi)) for x in range(lo,hi,step)][::-1]
    accepted=[];unresolved=[];nodes=0;deep=0;calls=0
    start=perf_counter()
    while stack:
        l,u=stack.pop();ans,n,d=gap_exclusion(l,u,depth=depth)
        nodes+=n;deep=max(deep,d);calls+=1
        if ans:accepted.append((l,u))
        elif u-l<=mn:unresolved.append((l,u))
        else:
            mid=(l+u)//2
            stack.extend([(mid,u),(l,mid)])
        if calls%1000==0:print('progress',calls,len(stack),len(accepted),len(unresolved),round(perf_counter()-start,2),flush=True)
    def merge(xs):
        out=[]
        for l,u in sorted(xs):
            if out and l<=out[-1][1]:out[-1]=(out[-1][0],max(out[-1][1],u))
            else:out.append((l,u))
        return out
    print('calls',calls,'accepted',len(accepted),'unresolved',len(unresolved),'nodes',nodes,'depth',deep,'seconds',round(perf_counter()-start,2),flush=True)
    print('excluded:',[(l/S,u/S) for l,u in merge(accepted)],flush=True)
    print('unresolved:',[(l/S,u/S) for l,u in merge(unresolved)],flush=True)
    return accepted,unresolved

def replay():
    r=Fraction(43,25)
    assert (2-r)*r**3-2*(r-1)<0
    assert -r**4+r**3+r*r+r-1>0
    r=Fraction(46,25)
    assert (2-r)*r**4-2*(r-1)==Fraction(1503574,9765625)>0
    r=Fraction('1.71660')
    assert (2-r)*r**3-2*(r-1)>0
    lo,hi,step=map(grid_decimal,('1.71660','1.82515','0.00005'))
    assert (hi-lo)%step==0 and (hi-lo)//step==2171
    count=nodes=deep=0
    for a in range(lo,hi,step):
        excluded,n,d=gap_exclusion(a,a+step,depth=24,cap=40,budget=20000)
        assert excluded,(a,a+step,n,d)
        count+=1;nodes+=n;deep=max(deep,d)
    assert count==2171
    print('PASS 2171 contiguous exact ratio boxes [1.71660,1.82515]')
    print(f'PASS {nodes} visited states; maximum reached depth {deep}')

if __name__=='__main__':
    import sys
    if len(sys.argv)>1:explore(*sys.argv[1:])
    else:replay()
