#!/usr/bin/env python3
"""Exact scalar certificate for conditional mixed-threshold feedback, Agent19."""
from fractions import Fraction as Q
from itertools import product
X=Q(253,100); D=X*X
C=Q(177,1000); U=Q(92,1000); W=Q(81,1000); DELTA=Q(3,50)
TH=(Q(1,4),Q(3,10),Q(1,3),Q(2,5)); CAPS=(Q(1,4),Q(3,4),Q(1,2),Q(1))
WEIGHTS=(U,2*W/3,C,W/3)
EPS=Q(1,10000)
N=len(TH)
PARTS=[]
for cuts in product((False,True),repeat=N-1):
    p=[0]+[j+1 for j,take in enumerate(cuts) if take]+[N]
    PARTS.append(tuple(zip(p,p[1:])))

def block_min(a,b,caps):
    """Value and leftmost minimizer of a*x^2 - sum b_i min(x,caps_i)."""
    points=sorted(set((Q(0),Q(1),*caps)))
    best=None
    for lo,hi in zip(points,points[1:]):
        slope=sum(w for w,L in zip(b,caps) if L>lo)
        q=max(lo,min(hi,slope/(2*a))) if a>0 else (hi if slope>0 else lo)
        val=a*q*q-sum(w*min(q,L) for w,L in zip(b,caps))
        item=(val,q)
        if best is None or item<best: best=item
    return best

def ordered_min(a):
    """Exact min of sum a_i q_i^2 - weights_i min(q_i,caps_i), 0<=q0<=...<=1."""
    assert all(v>=0 for v in a)
    blocks={(i,j):block_min(sum(a[i:j]),WEIGHTS[i:j],CAPS[i:j])
            for i in range(N) for j in range(i+1,N+1)}
    best=None
    for part in PARTS:
        vals=[blocks[b] for b in part]
        if any(x[1]>y[1] for x,y in zip(vals,vals[1:])): continue
        val=sum(x[0] for x in vals)
        if best is None or val<best: best=val
    assert best is not None
    return best

def lower(box):
    h0,h1,l0,l1=box
    r0=l0*l0; v0=1/h1; v1=1/h0; s=1-h0; t=s-r0
    assert t>0
    # Full-palette two-shared-colour law and F<=1 exclude these boxes.
    if 2*h0+r0>1 or v0/D+r0>s:return None
    a=tuple(max(Q(0),1/z-max(v1,1/TH[j+1] if j+1<N else v1))
            for j,z in enumerate(TH))
    A=X/(D*D*s*t); B=(1-X+X*r0/s)/(D*t)
    k=2*A*(v0+DELTA)+B
    base=-l1+C/4+U/8+W/4
    vals=[]
    if k>=0:
        vals.append(A*v0*v0+B*v0-A*DELTA*DELTA+base+ordered_min(tuple(k*z for z in a)))
    if h0<Q(1,2):
        k2=(1-X+X*r0/(1-2*h0))/(D*t)
        if k2>=0:
            vals.append(k2*v0+base+ordered_min(tuple(k2*z for z in a)))
    return max(vals) if vals else Q(-1)

def verify():
    assert 4<D and 1-X+4/X>0 and 1-2/X<Q(1,4)
    assert Q(1,6)*Q(5,6)<1/D
    # Mixed coverage tuple test: g=2/3 on (3/10,2/5], 1 above 2/5.
    for high in range(4):
        for low in range(4):
            if high*TH[3]+low*TH[1]>=1:continue
            v=[Q(1)]*high+[Q(2,3)]*low
            if len(v)<2:continue
            S=sum(v); M=max(v); sq=sum(x*x for x in v)
            assert S*S-sq<=2*(S-M)
    todo=[((Q(1,6),Q(1,2),Q(0),Q(1,2)),0)]
    kept=excluded=depth=0; margin=None
    while todo:
        box,k=todo.pop(); v=lower(box); depth=max(depth,k)
        if v is None:
            excluded+=1; continue
        if v>EPS:
            kept+=1; margin=v if margin is None else min(margin,v); continue
        assert k<34,(box,v)
        h0,h1,l0,l1=box
        if h1-h0>=l1-l0:
            m=(h0+h1)/2; b0=(h0,m,l0,l1); b1=(m,h1,l0,l1)
        else:
            m=(l0+l1)/2; b0=(h0,h1,l0,m); b1=(h0,h1,m,l1)
        todo.extend(((b0,k+1),(b1,k+1)))
    print('PASS', 'strict leaves',kept,'excluded',excluded,'depth',depth,'margin',margin, 'decimal',float(margin))
    return kept,excluded,depth,margin
if __name__=='__main__':verify()
