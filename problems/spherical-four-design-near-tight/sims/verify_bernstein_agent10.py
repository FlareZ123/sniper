#!/usr/bin/env python3
"""Independent exact replay of A107 phase rows. Integer Bernstein subdivision.
Uses a different (squared determinant) feasibility test and explicit low-order
moment formulas in the variable a=y_ij, not the author's target routine.
No external libraries, optimizer, floating point, or original checker import.
"""
from collections import Counter
from fractions import Fraction as F
from math import comb, isqrt, lcm
from pathlib import Path
import hashlib, json, sys

# Initial root enclosure on a 2^-24 grid; further bisections use a 2^-64 grid.
D = 1 << 64
D0 = 1 << 24
UNIT = D // D0
N = 37
EXPECTED = '26aa41ff5d4e089c147692d29352f3a6722b2d4d'
KEYS = [(-1,1),(-1,2),(-1,3),(1,6),(1,7),(1,8)]
C4 = tuple(comb(4,k) for k in range(5))
STATS = Counter()


def require(c, detail):
    if not c:
        raise RuntimeError(detail)


def flo(x):
    x=F(x); return x.numerator//x.denominator


def cei(x): return -flo(-x)


def rootfloor(x):
    x=F(x); require(x>=0, ('negative square', x))
    return isqrt((x.numerator * D0**2)//x.denominator)


def y_bounds(s, lo, hi):
    # lo,hi are phase cosines, not integer bin indices.
    a=F(70-36*hi,63); b=F(70-36*lo,63)
    L=rootfloor(a); U=rootfloor(b)
    U += F(U*U,D0*D0) < b
    return (L*UNIT,U*UNIT) if s==1 else (-U*UNIT,-L*UNIT)


def square(a):
    l,h=a
    u=max(l*l,h*h); v=0 if l<=0<=h else min(l*l,h*h)
    return v//D,-(-u//D)


def product(a,b):
    z=[x*y for x in a for y in b];return min(z)//D,-(-max(z)//D)


def difference(a,b):return a[0]-b[1],a[1]-b[0]


def phase_y(y):
    q,r=square(y)
    # h=(70-63y^2)/36. Intersect with physically possible [-1,1].
    return max(-D,(70*D-63*r)//36),min(D,-(-(70*D-63*q)//36))


def phase_interval(lo,hi):return flo(lo*D),cei(hi*D)


def feasible(y,z,H):
    # det Gram=0 is equivalent to (h-uv)^2=(1-u^2)(1-v^2).
    # Reject only when the two outward-enclosed sides are disjoint.
    u,v=phase_y(y),phase_y(z)
    if u[0]>u[1] or v[0]>v[1]:return False
    if H==(-D,D):return True
    lhs=square(difference(H,product(u,v)))
    rhs=product(difference((D,D),square(u)),difference((D,D),square(v)))
    return max(lhs[0],rhs[0])<=min(lhs[1],rhs[1])


def poly(w,s,c,t,e):
    # 12 original coordinates expanded in ordinary powers y^i z^j.
    a,b,d,f,g,h,i,j,k,l,m,n=w
    return {(0,0): a+l*(s+t)+m*(s==t==-1)+n*(q(s,c)+q(t,e)),
            (1,0):b,(0,1):b,(2,0):d,(0,2):d,(1,1):f,
            (3,0):g,(0,3):g,(2,1):h,(1,2):h,
            (4,0):i,(0,4):i,(3,1):j,(1,3):j,(2,2):k}


def q(s,c):return c-(2 if s==-1 else 7)


# Independent explicit target formulas, ascending powers of a=y_ij.
# From E X=0,E X^2=1/7,E XY=t/7,E X^4=1/21,
# E X^3Y=t/21,E X^2Y^2=(1+2t^2)/63; subtract endpoints.
MOMENTS = [
    [35], [18,-2], [F(568,7),0,-2], [F(-74,63),F(193,21)],
    [F(500,21),0,0,-2], [F(740,27),F(-68,63),F(-20,3)],
    [F(720,7),0,0,0,-2], [F(-1480,567),F(5980,189),0,F(-20,3)],
    [F(32560,567),0,F(-734,63)]
]


def target(w,s,c):
    p=[F(0)]*5
    for wi,coeff in zip(w,MOMENTS):
        for k,m in enumerate(coeff):p[k]+=wi*m
    p[0]+=2*w[9]*(8-s)+w[10]*c-2*w[11]*q(s,c)
    scale=lcm(*(x.denominator for x in p))
    return [int(x*scale) for x in p]


def bernstein_1(p,y):
    # Multiply p by D^4 and substitute y=(L+(U-L)r)/D.
    # For r^k, Bernstein coefficients of degree 4 are C(i,k)/C(4,k).
    L,U=y; W=U-L
    a=[sum(p[k]*comb(k,j)*L**(k-j)*W**j*D**(4-k)
           for k in range(j,5)) for j in range(5)]
    return tuple(sum(a[j]*comb(i,j)*(12//C4[j]) for j in range(i+1)) for i in range(5))


def bernstein_2(p,y,z):
    # Tensor degree 4,4 Bernstein coefficients, scaled by positive 144 D^4.
    L,U=y; M,V=z; W=U-L; H=V-M
    # Precompute numerator for y^i Bernstein coefficient at index k;
    # common scale 12, before division by D^i.
    def monomials(l,w):
        return [[sum(comb(i,j)*l**(i-j)*w**j*comb(k,j)*(12//C4[j])
                     for j in range(min(i,k)+1)) for k in range(5)] for i in range(5)]
    Y=monomials(L,W); Z=monomials(M,H)
    p=[(i,j,v*D**(4-i-j)) for (i,j),v in p.items() if v]
    return tuple(tuple(sum(v*Y[i][a]*Z[j][b] for i,j,v in p) for b in range(5)) for a in range(5))


def bisect_1(b):
    # de Casteljau at r=1/2, but retain integer coefficients with common
    # scale 2^4. These child polynomials are exact, not rounded.
    l=[b[0]*16]; r=[b[-1]*16]
    for k in range(1,5):
        b=tuple(x+y for x,y in zip(b,b[1:]));l.append(b[0]<<(4-k));r.append(b[-1]<<(4-k))
    return tuple(l),tuple(reversed(r))


def bisect_2(b,axis):
    if axis==0:
        b=tuple(zip(*b))
    t=[bisect_1(row) for row in b]
    l=tuple(x[0] for x in t);r=tuple(x[1] for x in t)
    return (tuple(zip(*l)),tuple(zip(*r))) if axis==0 else (l,r)


def midpoint(a):
    require((a[0]+a[1])%2==0 and a[1]-a[0]>1, ('grid exhausted',a))
    return (a[0]+a[1])//2


def verify_target(w,s,c,lo,hi):
    y=y_bounds(s,lo,hi)
    stack=[(y,bernstein_1(target(w,s,c),y))]
    while stack:
        y,b=stack.pop();STATS['target']+=1
        if max(b)<0:continue
        require(min(b)<0,('nonnegative target',s,c,lo,hi,y,b))
        m=midpoint(y);l,r=bisect_1(b)
        stack.extend((((y[0],m),l),((m,y[1]),r)))


def verify_domain(w,H,allowed):
    H=phase_interval(*H)
    if w[11]==0:
        # Counts can be forgotten when their coefficient is zero.
        merged=[]
        for s in (-1,1):
            for lo,hi in sorted((l,h) for t,c,l,h in allowed if t==s):
                if merged and merged[-1][0]==s and lo<=merged[-1][3]:
                    a,b,l,h=merged[-1];merged[-1]=(a,b,l,max(h,hi))
                else:merged.append((s,0,lo,hi))
        allowed=merged
    allowed=[(s,c,y_bounds(s,l,h)) for s,c,l,h in allowed]
    for i,(s,c,y) in enumerate(allowed):
        for t,e,z in allowed[i:]:
            p=poly(w,s,c,t,e); stack=[(y,z,bernstein_2(p,y,z))]
            while stack:
                x,v,b=stack.pop();STATS['domain']+=1
                if min(map(min,b))>=0:
                    STATS['positive']+=1;continue
                if not feasible(x,v,H):
                    STATS['infeasible']+=1;continue
                require(max(x[1]-x[0],v[1]-v[0])>=D//(1<<27),('unresolved',s,c,t,e,x,v,H))
                axis=0 if x[1]-x[0]>=v[1]-v[0] else 1
                l,r=bisect_2(b,axis)
                if axis==0:
                    m=midpoint(x);stack.extend((((x[0],m),v,l),((m,x[1]),v,r)))
                else:
                    m=midpoint(v);stack.extend(((x,(v[0],m),l),(x,(m,v[1]),r)))


def bins_run(x):
    out=[]
    for i in sorted(x):
        if out and i==out[-1][1]:out[-1]=(out[-1][0],i+1)
        else:out.append((i,i+1))
    return out


def endpoint(i):return F(i-50,50)


def main(path):
    raw=Path(path).read_bytes()
    require(hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==EXPECTED,'wrong source blob')
    data=json.loads(raw); require(len(data['initial'])==4 and len(data['elimination'])==109,'row counts')
    state={key:set(range(100)) for key in KEYS}
    for row,(s,c,d) in zip(data['initial'],[(-1,0,1),(-1,4,-1),(1,5,1),(1,9,-1)]):
        require(row[:3]==[s,c,d],('initial state',row));w=row[3]
        require(len(w)==12 and all(type(x)==int for x in w) and w[10]==d*100000000 and w[11]==0,'initial weights')
        verify_target(w,s,c,F(-1),F(1));verify_domain(w,(F(-1),F(1)),[(-1,0,F(-1),F(1)),(1,0,F(-1),F(1))])
    print('Initial four PASS',dict(STATS),flush=True)
    for idx,(s,c,lo,hi,w) in enumerate(data['elimination'],1):
        require((s,c) in state and type(lo)==type(hi)==int and 0<=lo<hi<=100,('bad state',idx))
        require(len(w)==12 and all(type(x)==int for x in w),('bad weights',idx))
        deleted=set(range(lo,hi));require(deleted<=state[s,c],('invalid deletion',idx))
        allowed=[(sg,ct,endpoint(l),endpoint(h)) for (sg,ct),bins in state.items() for l,h in bins_run(bins)]
        verify_target(w,s,c,endpoint(lo),endpoint(hi));verify_domain(w,(endpoint(lo),endpoint(hi)),allowed)
        state[s,c]-=deleted
        if idx%10==0 or idx in (106,109):print(idx,[len(state[key]) for key in KEYS],dict(STATS),flush=True)
    require(not any(state.values()),'remaining states')
    print('PASS independent integer Bernstein and squared-Gram replay',dict(STATS),flush=True)

if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('phase-certificates-agent107.json'))
