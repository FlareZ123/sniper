"""Exact parametric enumeration of the high two-large-count case."""
from itertools import product
from math import gcd

INF=float("inf")

def ceildiv(a,b):return -((-a)//b)
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def sub(x,y):return (x[0]-y[0],x[1]-y[1])
def neg(x):return (-x[0],-x[1])
def shift(x,c):return (x[0],x[1]+c)
def restrict(lo,hi,x):
    a,b=x
    if a>0:lo=max(lo,ceildiv(-b,a))
    elif a<0:hi=min(hi,b//(-a))
    elif b<0:return None
    if lo>hi:return None
    return lo,hi

def restrict_bounds(lo,hi,L,U):
    for l in L:
        for u in U:
            t=restrict(lo,hi,sub(u,l))
            if t is None:return None
            lo,hi=t
    return lo,hi

def rescale(x,delta,rq):
    # x(q) = A*(delta*Q+rq)+B
    return x[0]*delta,x[0]*rq+x[1]

def divbound(x,delta,rq,rh,lower):
    # Bound for H=(h-rh)/delta if h >= / <= x(q).
    return x[0],(ceildiv if lower else lambda a,b:a//b)(x[0]*rq+x[1]-rh,delta)

def gaps(delta,rq,Coff,MB,MC,rh):
    # q=delta*Q+rq, C=4*q+Coff. h=rh+delta*H.
    # Sort k intervals in increasing k; both endpoints increase with k.
    iv=[]
    c0=4*rq+Coff
    for k in range(-6,7):
        if (k*c0-rh)%delta:continue
        base=(k*c0-rh)//delta
        L=(4*k-delta,base-rq+max(-MB,k-MC))
        U=(4*k+delta,base+rq+min(MB,k+MC))
        iv.append((L,U))
    if not iv:return [(None,None)]
    out=[(None,shift(iv[0][0],-1))]
    for (_,u),(l,_) in zip(iv,iv[1:]):out.append((shift(u,1),shift(l,-1)))
    out.append((shift(iv[-1][1],1),None))
    return out

def allowed(lo,hi,L,U,gg,carry=0):
    # H=variable+carry, variable has bounds L,U.
    out=[]
    for gl,gu in gg:
        l=L+([shift(gl,-carry)] if gl is not None else [])
        u=U+([shift(gu,-carry)] if gu is not None else [])
        r=restrict_bounds(lo,hi,l,u)
        if r is not None:out.append((r,l,u))
    return out

def int_feasible(lo,hi,Lx,Ux,Ly,Uy,Ls,Us,Ld,Ud):
    # Eliminate integer X from X bounds and X+Y,Y-X bounds.
    # X >= Lx, Ls-Y, Y-Ud; X <= Ux, Us-Y, Y-Ld.
    XL=[(x,0) for x in Lx]+[(x,-1) for x in Ls]+[(neg(x),1) for x in Ud]
    XU=[(x,0) for x in Ux]+[(x,-1) for x in Us]+[(neg(x),1) for x in Ld]
    yylo=[(x,1) for x in Ly] # Y>=ceil(affine/divisor)
    yyhi=[(x,1) for x in Uy]
    for l,ly in XL:
        for u,uy in XU:
            af=sub(u,l);b=uy-ly
            if b==0:
                r=restrict(lo,hi,af)
                if r is None:return None
                lo,hi=r
            elif b>0:yylo.append((neg(af),b))
            else:yyhi.append((af,-b))
    # Split Q parity so half-integral ceilings/floors become affine integers.
    for parity in [0,1]:
        low=ceildiv(lo-parity,2);high=INF if hi==INF else (hi-parity)//2
        if low>high:continue
        L=[(2*x[0]//d,ceildiv(x[0]*parity+x[1],d)) for x,d in yylo]
        U=[(2*x[0]//d,(x[0]*parity+x[1])//d) for x,d in yyhi]
        r=restrict_bounds(low,high,L,U)
        if r is None:continue
        Q=2*r[0]+parity
        Y=max(ceildiv(x[0]*Q+x[1],d) for x,d in yylo)
        X=max(x[0]*Q+x[1]+s*Y for x,s in XL)
        assert X<=min(x[0]*Q+x[1]+s*Y for x,s in XU)
        return Q,X,Y
    return None

def run(qmin=48,qmax=INF,verbose=False,low_regression=False):
    stats=[0]*7;found=[]
    for r in (0,2):
      for i,j in product(range(15),range(9)):
        if i==j:continue
        delta=abs(i-j)
        for P in range(-1,1+(r>0)):
          for M in range(P,7):
            # a=4q+r; u=a-i, v=a-j; m=q+M, p=q+P.
            # high sum base = 8q^2+base1*q+base0.
            base1=2*r-i-j+4*(M+P)
            base0=(r-i)*M+(r-j)*P
            # Required E=d+e: n>=a^2/2+a/2, plus strict nondominance.
            diff=(j-i+4*(M-P),(r-i)*M-(r-j)*P)
            first=(2*r+i+j-4*(M+P),r*r//2+1-base0) if low_regression else (2*r+2+i+j-4*(M+P),r*(r+1)//2-base0)
            EL=[first,shift(diff,1),shift(neg(diff),1),(0,3)]
            EU=[(8,2*r-1)]
            bound=restrict_bounds(qmin,qmax,EL,EU)
            if bound is None:continue
            stats[0]+=1
            MB,MC=(M,P) if i<j else (P,M)
            Coff=r-max(i,j)
            Boff=r-min(i,j)
            for rq in range(delta):
              lo=ceildiv(bound[0]-rq,delta);hi=INF if bound[1]==INF else (bound[1]-rq)//delta
              if lo>hi:continue
              g=gcd(4*rq+Coff,delta)
              if g>=5:continue
              if g==4 and Coff//4<=MB and Boff//4<=MC:
                # B=4q+Boff, C=4q+Coff, so offsets divisible by 4.
                assert Coff%4==0 and Boff%4==0
                continue
              stats[1]+=1
              GG=[gaps(delta,rq,Coff,MB,MC,rh) for rh in range(delta)]
              for rd,re in product(range(delta),repeat=2):
                # If neither large weight equals a, larger singleton e=a.
                if min(i,j)>0 and (4*rq+r-re)%delta:continue
                stats[2]+=1
                lx=[(0,ceildiv(1-rd,delta))];ux=[(4,(4*rq+r-rd)//delta)]
                ly=[(0,ceildiv(1-re,delta))];uy=[(4,(4*rq+r-re)//delta)]
                if min(i,j)>0:ly.append(uy[0])
                xx=allowed(lo,hi,lx,ux,GG[rd]);yy=allowed(lo,hi,ly,uy,GG[re])
                if not xx or not yy:continue
                stats[3]+=1
                # S=X+Y, D=Y-X
                rs=(rd+re)%delta;cs=(rd+re)//delta
                rt=(re-rd)%delta;ct=(re-rd)//delta
                ls=[divbound(z,delta,rq,rd+re,True) for z in EL]
                us=[divbound(z,delta,rq,rd+re,False) for z in EU]
                ld=[(0,ceildiv(1-re+rd,delta))]
                ud=[(4,(4*rq+r-1-re+rd)//delta)]
                for (bx,Lx,Ux),(by,Ly,Uy) in product(xx,yy):
                  l0=max(bx[0],by[0]);h0=min(bx[1],by[1])
                  if l0>h0:continue
                  lsum=ls+[add(x,y) for x,y in product(Lx,Ly)]
                  usum=us+[add(x,y) for x,y in product(Ux,Uy)]
                  ss=allowed(l0,h0,lsum,usum,GG[rs],cs)
                  if not ss:continue
                  ldiff=ld+[sub(y,x) for x,y in product(Ux,Ly)]
                  udiff=ud+[sub(y,x) for x,y in product(Lx,Uy)]
                  dd=allowed(l0,h0,ldiff,udiff,GG[rt],ct)
                  if not dd:continue
                  stats[4]+=1
                  for (bs,Ls,Us),(bd,Ld,Ud) in product(ss,dd):
                    l1=max(bs[0],bd[0]);h1=min(bs[1],bd[1])
                    if l1>h1:continue
                    stats[5]+=1
                    # Derived sum and difference bounds are redundant.
                    f=int_feasible(l1,h1,Lx,Ux,Ly,Uy,Ls,Us,Ld,Ud)
                    if f is None:continue
                    stats[6]+=1
                    Q,X,Y=f;q=delta*Q+rq;a=4*q+r;d=delta*X+rd;e=delta*Y+re
                    vals=(a,a-i,a-j,q+M,q+P,d,e)
                    found.append(vals)
                    if verbose:print('FOUND',vals,flush=True)
    return stats,found
if __name__=='__main__':
    stats,found=run()
    assert not found,found
    print('unbounded',stats)
    # Positive-control regression: lower cutoff at a=192 or 194.
    stats,found=run(48,48,low_regression=True)
    assert found
    for a,u,v,m,p,d,e in found:
        w=[u,v,d,e];x=[m,p,1,1]
        n=sum(i*j for i,j in zip(w,x))
        assert len(set(w))==4 and max(w)==a
        assert n>=a*a//2+1 and 2*max(i*j for i,j in zip(w,x))<n
        sums=1
        for i,j in zip(w,x):
            new=0
            for k in range(j+1):
                shift=sums<<(i*k)
                assert not(new&shift)
                new|=shift
            sums=new
    print('positive control',stats,found)
