"""Exact directed-arithmetic verifier for controlled edge-weight tree dual.
This standalone script reads rational weight and potential integers from JSON.
Floating-point values only rank proposed actions, never accept an inequality.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
import json, sys, math

S=1<<80; STEPS=32
# For 0<=z<=1/3, the omitted atanh log tail is <=2 z^(2n+1)/((2n+1)(1-z^2)).
# One 2^-80 unit dominates it.
assert 18*S < 8*(2*STEPS+1)*3**(2*STEPS+1)
def ceildiv(a,b):return (a+b-1)//b
@lru_cache(None)
def log_unit(x):
    assert 1<=x<=2
    a=x.numerator-x.denominator;b=x.numerator+x.denominator
    l=a*S//b;h=ceildiv(a*S,b)
    l2=l*l//S;h2=ceildiv(h*h,S)
    pl,ph=l,h;sl=sh=0
    for k in range(STEPS):
        sl+=pl//(2*k+1);sh+=ceildiv(ph,2*k+1)
        pl=pl*l2//S;ph=ceildiv(ph*h2,S)
    return 2*sl,2*sh+1
@lru_cache(None)
def log_bounds(x):
    assert x>=1
    k=0
    while x>2:x/=2;k+=1
    l,h=log_unit(x);l2,h2=log_unit(F(2))
    return F(l+k*l2,S),F(h+k*h2,S)
@lru_cache(None)
def phi_lo(r):return log_bounds(1+r)[0]+r*log_bounds(1+1/r)[0]
@lru_cache(None)
def edge_hi(u,v,r):
    if r>=u/v:return u+v*log_bounds(v*(1+r)/(u+v))[1]
    return r*(v+u*log_bounds(u*(1+r)/((u+v)*r))[1])

def check(data,lam,verbose=True):
    W=[F(x) for x in data['weights']]; N=len(W)
    assert W[0]==0 and len(set(W))==N and all(w>0 for w in W[1:])
    assert max(W)<=2*lam # convex small-R branch for every candidate
    P=[[F(0)]*N for _ in range(N)]
    vals=data['potential_numerators'];den=data['potential_denominator']
    assert len(vals)==N*(N+1)//2 and den>0
    for (i,j),v in zip(((i,j) for i in range(N) for j in range(i,N)),vals):
        P[i][j]=P[j][i]=F(v,den)
    assert P[0][0]==0 and all(x>=0 for row in P for x in row)
    feasible=[tuple(k for k in range(1,N) if i==0 or W[k]*W[i]>=1) for i in range(N)]
    assert all(feasible)
    nend=ntan=nsplit=naccept=ntail=0;minmargin=None;maxdepth=0
    # The complete accepted interval cover and action pair can optionally be saved.
    cover=[];action_set=set()
    r0=F(2**16)
    for i,j in product(range(N),repeat=2):
        actions=[(u,v,W[u],W[v],P[i][v]-P[i][j],P[j][u]-P[i][j]) for u in feasible[j] for v in feasible[i]]
        def fhi(a,r):
            _,_,u,v,x,y=a
            return edge_hi(u,v,r)+x+y*r-lam*phi_lo(r)
        def ffloat(a,r):
            _,_,u,v,x,y=a;u=float(u);v=float(v);x=float(x);y=float(y);r=float(r)
            if r>=u/v:e=u+v*math.log(v*(1+r)/(u+v))
            else:e=r*(v+u*math.log(u*(1+r)/((u+v)*r)))
            phi=math.log1p(r)+r*math.log1p(1/r)
            return e+x+y*r-float(lam)*phi
        def deriv(a,r):
            _,_,u,v,x,y=a
            assert r>=u/v
            l,h=log_bounds(1+1/r);z=v/(1+r)+y
            return z-lam*h,z-lam*l
        def check_action(a,lo,hi):
            nonlocal nend,ntan
            _,_,u,v,x,y=a
            # On the small-R branch the second derivative is nonnegative.
            # On the large branch there is at most one convex-to-concave switch.
            pieces=[];switch=u/v
            if lo<switch:
                end=min(hi,switch);pieces.append((lo,end,False));lo=end
            if lo<hi:
                if v<=lam:pieces.append((lo,hi,False))
                else:
                    inflect=lam/(v-lam)
                    if lo<inflect:
                        end=min(hi,inflect);pieces.append((lo,end,False));lo=end
                    if lo<hi:pieces.append((lo,hi,True))
            if not pieces:pieces=[(lo,hi,False)]
            margins=[]
            for l,r,concave in pieces:
                if not concave:
                    val=max(fhi(a,l),fhi(a,r));nend+=2
                else:
                    # exact monotonicity shortcuts, otherwise upper tangent at midpoint
                    if deriv(a,l)[1]<=0:val=fhi(a,l);nend+=1
                    elif deriv(a,r)[0]>=0:val=fhi(a,r);nend+=1
                    else:
                        m=(l+r)/2;dl,dh=deriv(a,m)
                        val=fhi(a,m)+max(F(0),dl*(l-m),dh*(r-m));ntan+=1
                if val>0:return None
                margins.append(-val)
            return min(margins)
        def accept(a,l,r,margin):
            nonlocal naccept,minmargin
            naccept+=1;minmargin=margin if minmargin is None else min(minmargin,margin)
            cover.append((i,j,str(l),str(r),a[0],a[1]));action_set.add((a[0],a[1]))
        def interval(lo,hi,depth=0):
            nonlocal nsplit,maxdepth
            maxdepth=max(maxdepth,depth)
            mid=(lo+hi)/2
            # Candidate ranking is heuristic. Exact endpoints/tangents certify every accepted interval.
            ranked=sorted(actions,key=lambda a:max(ffloat(a,lo),ffloat(a,mid),ffloat(a,hi)))
            # Try several best candidates; if none proves the entire interval, subdivide.
            for a in ranked[:8]:
                m=check_action(a,lo,hi)
                if m is not None:accept(a,lo,hi,m);return
            if depth>=24:
                raise AssertionError(('interval not certified',i,j,str(lo),str(hi),[(a[:2],ffloat(a,mid)) for a in ranked[:5]]))
            nsplit+=1;interval(lo,mid,depth+1);interval(mid,hi,depth+1)
        # The tail policy also proves the zero-light-mass limit (y<=0).
        tails=[a for a in actions if r0>=a[2]/a[3] and a[5]<=0 and a[5]+max(F(0),a[3]-lam)/(r0+1)<=0]
        tails.sort(key=lambda a:ffloat(a,r0))
        tail=None
        for a in tails:
            val=fhi(a,r0)
            if val<=0:tail=a;accept(a,r0,'inf',-val);ntail+=1;break
        assert tail is not None,('no tail',i,j,[(a[:2],float(a[5]),ffloat(a,r0)) for a in tails[:5]])
        # Try one interval per logarithmic shell.
        for k in range(16):interval(F(2**k),F(2**(k+1)))
        if verbose and i==j and i%3==0:print('state',i,j,'accepted',naccept,'splits',nsplit,flush=True)
    print('PASS controlled directional tree potential')
    print('lambda',lam,'K <=',lam/2,'27 K^2 <=',27*(lam/2)**2)
    print('ordered states',N*N,'positive actions used',len(action_set),'accepted intervals incl tails',naccept,'tails',ntail,'splits',nsplit,'max depth',maxdepth)
    print('endpoint evaluations',nend,'tangent evaluations',ntan,'minimum directed slack (diagnostic)',float(minmargin))
    if len(sys.argv)>3:json.dump(cover,open(sys.argv[3],'w'),separators=(',',':'))
    return cover
if __name__=='__main__':
    data=json.load(open(sys.argv[1]));lam=F(sys.argv[2]) if len(sys.argv)>2 else F(387,500)
    check(data,lam)
