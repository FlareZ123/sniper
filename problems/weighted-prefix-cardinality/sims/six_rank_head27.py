"""Exact scalar predeficit-head invariant, not a census of literal UD codes."""
from random import Random
from math import isqrt

S=16  # quarter-unit mass scale (rank6 is one tick)
# For a possible rank7, use an extra factor of two for selection arithmetic.
COIN=tuple(8*S//(1<<r) for r in range(8))

def mass(a,t,g):
    return 4*a+2*t+g

def check(a,t,g,stock):
    m=mass(a,t,g)
    H=[sum(stock[i]*COIN[i] for i in range(r+1)) for r in range(8)]
    assert m>0 and stock[0]==0 and stock[1]<=1 and stock[2]>=1
    assert stock[7]==0 and H[7]==2*S*m
    sup=[i for i,c in enumerate(stock) if c]
    assert sup==list(range(sup[0],sup[-1]+1))
    assert H[2]>=2*S
    assert H[3]>=2*S*min(m,2)
    assert H[4]>=2*S*min(m,4)
    assert H[5]>=2*S*max(0,4*a+2*t)
    assert H[6]==2*S*m
    return H

def repair(d,g):
    assert d>=1 and 4*g>=d*d and mass(1,-d,g)>0
    stock=(0,max(0,2-d),g-2*max(0,d-2),0,0,0,0,0)
    check(1,-d,g,stock)
    return (1,-d,g,stock)

def step(state,a,t,g):
    A,T,G,old=state
    m=mass(a,t,g); M=mass(A,T,G)
    assert 0<=a<=A<=1 and t<=T+A and 0<=g<=G+T
    assert m>0 and 2*m<=3*M
    ex=[old[i]+(old[i-1] if i else 0) for i in range(8)]
    need=m*2*S; new=[0]*8
    for r in range(1,8):
        c=min(ex[r],need//COIN[r]); new[r]=c; need-=c*COIN[r]
    assert need==0
    if new[1]==1 and new[2]==0 and m==2:
        assert ex[2]>=2
        new[1]=0;new[2]=2
    new=tuple(new)
    oldH=check(A,T,G,old); H=check(a,t,g,new)
    for r in range(2,7):
        assert 2*H[r]==min(4*S*m,2*oldH[r]+oldH[r-1])
    return (a,t,g,new)

def feasible(a,t,g):
    return (g>=0 and mass(a,t,g)>0 and
            (t>=0 or (a==1 and 4*g>=t*t)))

def exhaustive():
    # Only small stocks are censused; the proof is not bounded by these cuts.
    layer={repair(d,g) for d in range(1,7) for g in range(1,13)
           if 4*g>=d*d and mass(1,-d,g)>0}
    total=0; maxrank=0
    for _ in range(8):
        nxt=set()
        for A,T,G,h in sorted(layer):
            for a in range(A+1):
                for g in range(min(12,G+T)+1):
                    lo=-isqrt(4*g) if a else 0
                    for t in range(lo,min(T+A,8)+1):
                        if not feasible(a,t,g):continue
                        z=step((A,T,G,h),a,t,g);total+=1
                        nxt.add(z);maxrank=max(maxrank,max(i for i,c in enumerate(z[3]) if c))
        layer=nxt
        print('layer',_+1,'states',len(layer),'transitions',total,flush=True)
    return total,maxrank

def random_histories():
    rng=Random(2720261215); total=0; maxrank=0; swaps=0
    for j in range(1800):
        d=rng.randint(1,40);g=(d*d+3)//4+rng.randint(2*d+1,8*d+200)
        state=repair(d,g)
        for k in range(250):
            A,T,G,h=state
            if G+T<0:break
            # Long monotone growth, intermittent payments, and pure-axis removal.
            a=A if rng.random()>.004 else 0
            upper=T+A
            if not a and upper<0:a=A
            hi=G+T
            if k%71<55 or rng.random()<.75:g=hi
            else:g=rng.randint(0,hi)
            lo=max(-isqrt(4*g),-g) if a else 0
            if lo>upper:g=hi;lo=max(-isqrt(4*g),-g) if a else 0
            if lo>upper:break
            t=upper if k%71<55 or rng.random()<.8 else rng.randint(lo,upper)
            if not feasible(a,t,g):break
            z=step(state,a,t,g);total+=1
            swaps+=(h[1]==1 and z[3][1]==0 and mass(a,t,g)==2)
            maxrank=max(maxrank,max(i for i,c in enumerate(z[3]) if c))
            state=z
    return total,maxrank,swaps

if __name__=='__main__':
    e,er=exhaustive();r,rr,sw=random_histories()
    print('PASS',e,'exhaustive transitions,',r,'seeded transitions; max retained rank',max(er,rr),'quarter-unit swaps',sw)
