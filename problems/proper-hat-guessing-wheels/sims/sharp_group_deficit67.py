#!/usr/bin/env python3
"""Exact arithmetic search for balanced-baseline equally spaced group deficits.

This is a positive construction predicate for paired-forward bridges, not an
exhaustive test for arbitrary games or even arbitrary paired words.
"""
from dataclasses import dataclass
from math import gcd


def ceildiv(a,b):
    assert b>0
    return -(-a//b)


@dataclass(frozen=True)
class Params:
    m:int; h:int; H:int; a:int; b:int; J:int; own:int
    @property
    def A(self): return self.a*self.m-self.h*self.J
    @property
    def B(self): return self.h*self.H-self.b*self.m


def params(s,w,d,D,own):
    m=2*s
    if w%2 or not (m<w<2*m and s<d<D<m) or w*d>m*m or (2*m-1-d)*D>m*m:
        return None
    h=m-d; H=m-D; a=h-(w-m)//2; b=h-H-1; J=(2*m-w)//2
    if not (h>=6 and 1<=a<=h//2 and b>=0 and own in (0,1) and (d%2==0 or own==1)):
        return None
    return Params(m,h,H,a,b,J,own)


def minima(T,C,b,own):
    if own:
        if b==0: return {0:T}
        e=min(T,C-1); r=T-e
        return {0:e,-1:r,1:r}
    if b==0:return {}
    e=min(T,C);return {0:e,-1:T-e}


def predicate(p,ell,P,R):
    m,h,H,a,b,J,own=p.m,p.h,p.H,p.a,p.b,p.J,p.own
    if ell<2 or h//ell<max(a,3) or P<0 or not 0<=R<ell:return None
    N=m+ell*P+R; n=h//ell; C=N//h-1
    if C<own:return None
    if (h-ell*a)*P>p.A+a*R-h*int(R>0) or ell*b*P>p.B-b*R:return None
    if P>n*C-own or (R and P>=n*C):return None
    T=max(0,ceildiv((b+1)*N,h)-H)
    req=minima(T,C,b,own)
    if sum(req.values())>P or any(v<0 or v>C-(own and i==0) for i,v in req.items()):return None
    return ell,P,R,C,req


def restrict(lo,hi,A,B):
    """Intersect integer interval with A*P>=B; A may be signed."""
    if A>0:lo=max(lo,ceildiv(B,A))
    elif A<0:hi=min(hi,B//A)
    elif B>0:return 1,0
    return lo,hi


def find_for(p,ell,R):
    """Exhaustive interval search for this grouped sufficient predicate."""
    m,h,H,a,b,J,own=p.m,p.h,p.H,p.a,p.b,p.J,p.own
    n=h//ell
    if n<max(a,3) or p.A<0 or p.B<0:return None
    # Positive coefficients give an exact finite upper bound. If both
    # vanish, use affine half-line feasibility on residue classes.
    lim=[]
    if h-ell*a:lim.append((p.A+a*R-h*int(R>0))//(h-ell*a))
    elif p.A+a*R-h*int(R>0)<0:return None
    if b:lim.append((p.B-b*R)//(ell*b))
    elif p.B<0:return None
    if not lim:
        return find_residue(p,ell,R)
    top=min(lim)
    if top<0:return None
    for C in range(max(own,(m+R)//h-1),(m+ell*top+R)//h):
        lo=max(0,ceildiv((C+1)*h-m-R,ell))
        hi=min(top,((C+2)*h-1-m-R)//ell,n*C-own,n*C-1 if R else top)
        if lo>hi:continue
        if b==0 and not own:
            cand=predicate(p,ell,lo,R)
            if cand:return cand
            continue
        D0=(b+1)*(m+R)-h*H
        bound=C-1 if b==0 else 2*C-own
        # T<=bound, P>=T
        lo,hi=restrict(lo,hi,-ell*(b+1),D0-h*bound)
        lo,hi=restrict(lo,hi,h-ell*(b+1),D0)
        if lo>hi:continue
        if own and b:
            for eps in (0,1):
                L,U=restrict(lo,hi,h-2*ell*(b+1),2*D0-h*(C-1-eps))
                L+=(eps-(L+C-1))%2
                if L<=U:
                    cert=predicate(p,ell,L,R)
                    assert cert is not None
                    return cert
        else:
            cert=predicate(p,ell,lo,R)
            assert cert is not None
            return cert
    return None


def find_residue(p,ell,R):
    """Exact all-P test on h*2 residue classes (rare zero-coefficient case).

    P=P0+2h*k. Then C and T before max are affine in k; P parity is
    fixed. Each required inequality is linear, so intersect the half-lines.
    """
    m,h,H,a,b,J,own=p.m,p.h,p.H,p.a,p.b,p.J,p.own
    n=h//ell; step=2*h; Cstep=2*ell; Tstep=2*ell*(b+1)
    for P0 in range(step):
        C=(m+ell*P0+R)//h-1
        T=ceildiv((b+1)*(m+ell*P0+R),h)-H
        # k>=0; hi=None means unbounded
        lo=0;hi=None
        inequalities=[(Cstep,own-C),(n*Cstep-step,P0+own-n*C)]
        if R:inequalities.append((n*Cstep-step,P0+1-n*C))
        inequalities.extend((( -(h-ell*a)*step,(h-ell*a)*P0-p.A-a*R+h*int(R>0)),
                             (-ell*b*step,ell*b*P0-p.B+b*R)))
        if b or own:
            bound=C-1 if not b else 2*C-own
            bstep=Cstep if not b else 2*Cstep
            inequalities.extend(((bstep-Tstep,T-bound),(step-Tstep,T-P0)))
            if own and b:inequalities.append((step+Cstep-2*Tstep,2*T-C+1-P0))
        for A,B in inequalities:
            if A>0:lo=max(lo,ceildiv(B,A))
            elif A<0:hi=B//A if hi is None else min(hi,B//A)
            elif B>0:hi=-1;break
        if hi is None or lo<=hi:
            cert=predicate(p,ell,P0+step*lo,R)
            assert cert is not None
            return cert
    return None


def group_kind(s,w,d,D):
    for own in ((1,) if d%2 else (0,1)):
        p=params(s,w,d,D,own)
        if p is None:continue
        # All allowable group sizes; on greedy triples only 2 or 3 occur.
        for ell in range(2,min(p.h//p.a,p.h//3)+1):
            for R in range(ell):
                cert=find_for(p,ell,R)
                if cert is not None:return own,cert
    return None


def group_gaps(s,w,d,D,certificate=None):
    cert=certificate if certificate is not None else group_kind(s,w,d,D)
    if cert is None:return None
    own,(ell,P,R,C,req)=cert
    p=params(s,w,d,D,own);assert p is not None
    assert predicate(p,ell,P,R)==(ell,P,R,C,req)
    m,h,H,a,b,J=p.m,p.h,p.H,p.a,p.b,p.J
    n=h//ell; starts=list(range(-1,n-1)); weights=[req.get(i,0) for i in starts]
    left=P-sum(weights)
    for j,i in enumerate(starts):
        cap=C-(own and i==0)
        add=min(left,cap-weights[j]);weights[j]+=add;left-=add
    assert left==0
    e=[0]*h
    for i,v in zip(starts,weights):
        for j in range(ell):e[(i+j*n)%h]=v
    if R:
        idx=next(i for i,v in zip(starts,weights) if v<C)
        for j in range(1,R+1):e[(idx+j*n)%h]+=1
    N=m+ell*P+R
    gaps=[(i+1)*N//h-i*N//h-e[i] for i in range(h)]
    assert min(gaps)>=1 and sum(gaps)==m and (not own or gaps[0]>=2)
    Q=[0]
    for g in gaps*2:Q.append(Q[-1]+g)
    assert all(Q[i+a]-Q[i]>=J and Q[i+b]-Q[i]<=H for i in range(h))
    for i in range(-b,1 if own else 0):
        j=i%h;assert Q[j+b+1]-Q[j]<=H
    return own,gaps


def group_word(s,w,d,D,certificate=None):
    result=group_gaps(s,w,d,D,certificate)
    if result is None:return None
    own,gaps=result;m=2*s
    word=[1]*m; pos=-1 if own else 0
    for g in gaps:word[pos%m]=0;pos+=g
    assert sum(word)==d and word[0]==own
    Q=[0]
    for v in word*2:Q.append(Q[-1]+v)
    assert all(Q[i+w//2]-Q[i]<=s and Q[i+D]-Q[i]>=2*D-m-int(i==0 or i+D>m) for i in range(m))
    return word

if __name__=='__main__':
    import sys
    for s,w,d,D in [tuple(map(int,sys.argv[i:i+4])) for i in range(1,len(sys.argv),4)]:
        cert=group_kind(s,w,d,D)
        print(s,w,d,D,cert)
        if cert:group_word(s,w,d,D,cert)
