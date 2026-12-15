"""Exact local feedback inequalities for saturated q=9, overlap extension.
Standard-library only; all arithmetic integer or Fraction.
Author-level theorem: see q9_feedback48.md.
"""
from functools import lru_cache
from fractions import Fraction as F
from itertools import product
from math import comb

P,T,D=41,159,200
p,t=F(P,D),F(T,D)
types=list(product(range(3,7),repeat=2))
@lru_cache(None)
def weights(n):
    return tuple(comb(n,k)*P**k*T**(n-k) for k in range(n+1))

def select2(a,b,x,y):
    # Twice the selection probability, conditional on all seed bits.
    if x==0:return 2
    if x>=2 or y==0:return 0
    if y>=2:return 2
    return 2 if a>b else 1 if a==b else 0

@lru_cache(None)
def port(a,b,r,s,k,x,y):
    """Integer P(F=0), P(F=1) for F=(# own-overlap seeds)+I.
    r,s = number of common own and mate support bits across pairs;
    x,y = their realized counts; k = own-support bits in N_H(v).
    Denominator = 2*D^(a-2-r+b-1-s).
    """
    u=a-2-r-k
    v=b-1-s
    assert min(u,v)>=0
    f0=f1=0
    for w,ww in enumerate(weights(k)):
        if w>=2:break
        for i,wi in enumerate(weights(u)):
            for j,wj in enumerate(weights(v)):
                q=select2(a,b,x+i+w,y+j)
                c=ww*wi*wj
                if w==0:
                    f0+=c*(2-q)
                    f1+=c*q
                else:
                    f1+=c*(2-q)
    return f0,f1

@lru_cache(None)
def joint01(a,b,c,e,r,s,z,q,k,h):
    """Crossed overlaps r=own1/mate2, s=mate1/own2;
    aligned overlaps z=mate1/mate2, q=own1/own2.
    All q bits are in N_H(v); k,h are private own-neighbor overlaps.
    Returns P(F1+F2+W_q=0/1) numerator, denominator.
    """
    f0=f1=0
    for i,wi in enumerate(weights(r)):
        for j,wj in enumerate(weights(s)):
            for l,wl in enumerate(weights(z)):
                for w,ww in enumerate(weights(q)):
                    if w>=2:break
                    u0,u1=port(a,b,r+q,s+z,k,i+w,j+l)
                    v0,v1=port(c,e,s+q,r+z,h,j+w,i+l)
                    wt=wi*wj*wl*ww
                    if w==0:
                        f0+=wt*u0*v0
                        f1+=wt*(u0*v1+u1*v0)
                    else:
                        f1+=wt*u0*v0
    return f0,f1,4*D**(a+b+c+e-6-r-s-z-q)

def repair(d,k,h,law):
    # unconditional chance high v is repaired.
    f0,f1,den=law
    f=d-2-k-h
    assert f>=0
    w=weights(f)
    return F(T*((f0+f1)*w[0]+(f0*w[1] if f else 0)),D**(f+1)*den)

Ls=[816919883,825780239,878501705,993968742]
Ps=[59037516,65095687,59317846,57894586,
    66505182,68490255,73692416,69842402,
    83060658,75753573,79122622,88893220,
    101172256,96074083,88301918,96161234]
Hs=[39056456,100,-33188021,-54949685,-73044592,-84653779,-94190102]
# Alternate dual for aligned mate overlaps (Agent48 sibling match)
Lm=[758590919+30,745827665+30,774137777+30,869722805+30]
Pm=[29873085,31925911,30404348,28791492,42524587,41839431,47316776,53441356,
    56844234,49456228,53031666,71927749,76298554,65075049,56152362,71312067]
Hm=[91687438+1,54083264+1,21630743+1,0+1,-18128481+1,-29818050+1,-35007704+1]
U=lambda a:1-t**(a-1)-(a-1)*p*t**(a-2)
def dual_low(L,PP):
    for i,(a,b) in enumerate(types):
        j=types.index((b,a))
        val=1-U(a)*U(b)+t**(a+b-2)
        assert val <= F(L[a-3]+L[b-3]-(a-1)*PP[i]-(b-1)*PP[j],10**9)
def dual_total(L,PP,H):
    dual_low(L,PP)
    val=24*p+sum(t**(d+1)+d*p*t**d for d in range(14,31))+F(sum(L)+sum(H),10**9)
    assert val<9
    return val

def main():
    count=[0,0]; min_slack=[F(1),F(1)]
    for i,(a,b) in enumerate(types):
      for j,(c,e) in enumerate(types):
        for r in range(min(a-2,e-1)+1):
          for s in range(min(b-1,c-2)+1):
            for z in range(min(b-1-s,e-1-r)+1):
              for q in range(min(a-2-r,c-2-s)+1):
                for k in range(a-2-r-q+1):
                  for h in range(c-2-s-q+1):
                    law=joint01(a,b,c,e,r,s,z,q,k,h)
                    for d in range(max(7,k+h+q+2),14):
                      val=repair(d,k+q,h,law)
                      # Compare exact costs against relevant frozen duals.
                      for j0,PP,HH in ((0,Ps,Hs),(1,Pm,Hm)):
                        if j0==0 and z:continue
                        delta=val-F(PP[i]+PP[j]+HH[d-7],10**9)
                        count[j0]+=1
                        assert delta<0,(j0,a,b,c,e,r,s,z,q,k,h,d,delta)
                        min_slack[j0]=min(min_slack[j0],-delta)
    assert count==[176198,510995]
    print("PASS local inequalities",count,"minimum slacks",*[str(x) for x in min_slack])
    print("dual totals",*[str(x) for x in (dual_total(Ls,Ps,Hs),dual_total(Lm,Pm,Hm))])

if __name__=="__main__":main()
