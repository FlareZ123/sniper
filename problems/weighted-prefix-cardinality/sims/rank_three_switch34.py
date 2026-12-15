#!/usr/bin/env python3
"""Independent exact arithmetic replay of A34 rank-three low/high reset proof.
Only standard library. Synthetic scalar profiles are not asserted to be UD.
The analytic uniform norm and all-length rank cap are proved in the manuscript;
finite runs use per-profile exact constants to exercise the invariant.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from random import Random
from math import comb

P, Q = F(2,3), F(1,3)
T = 9
ETA = F(1,128)
RNG = Random(3403)

def val(b): return F(1, 1<<b)
def mass(c): return sum((n*val(b) for b,n in c.items() if n), F(0))
def clean(c): return Counter({b:n for b,n in c.items() if n})
def sub(c,d):
    assert all(c[b]>=n>=0 for b,n in d.items())
    return clean(Counter({b:n-d[b] for b,n in c.items()}))
def add(c,d): return clean(c+d)
def interval(c):
    r=sorted(b for b,n in c.items() if n)
    return not r or r==list(range(r[0],r[-1]+1))
def expand(c):
    z=Counter()
    for b,n in c.items():
        z[b]+=n; z[b+1]+=n
    return clean(z)
def pools(c,t=T):
    return Counter({b:n for b,n in c.items() if b<t}), Counter({b:n for b,n in c.items() if b>=t})
def floor(x): return x.numerator//x.denominator
def ceil(x): return -floor(-x)
def take(c,w):
    """Descending exact dyadic selection, or assertion for nonpayable target."""
    assert F(0)<=w<=mass(c)
    z=Counter()
    for b in sorted(c):
        n=min(c[b],floor(w/val(b)))
        if n: z[b]=n; w-=n*val(b)
    assert w==0, (c,w,z)
    return z
def improve(c,w):
    """Exact local exchange optimum, sufficient for every tail inequality."""
    paid=take(c,w); free=sub(c,paid)
    for b in sorted(c):
        tail=Counter({j:n for j,n in free.items() if j>b})
        n=min(paid[b],floor(mass(tail)/val(b)))
        if n:
            smaller=take(tail,n*val(b))
            paid[b]-=n; paid+=smaller
            free=sub(free,smaller); free[b]+=n
    paid=clean(paid); free=clean(free)
    assert mass(paid)==w and sub(c,paid)==free
    for b in paid:
        assert mass(Counter({j:n for j,n in free.items() if j>b}))<val(b)
    return paid
def protect(c):
    assert c and interval(c)
    m=max(c)
    return Counter({b:1 for b,n in c.items() if b!=m or n>=2})
def choose_protected(c,s,exchange=True):
    """Leave residual s containing a protected interval; c is expanded interval."""
    prot=protect(c)
    assert mass(prot)<=s
    rest=sub(c,prot)
    w=mass(c)-s
    paid=improve(rest,w) if exchange else take(rest,w)
    res=sub(c,paid)
    assert mass(res)==s and interval(res)
    return res
def integer_residual(prev,lo,s):
    """Previous low interval has min<=2<=max, current low expanded/truncated."""
    assert interval(prev) and min(prev)<=2<=max(prev)
    assert interval(lo) and min(lo)<=2 and max(lo)>=3
    assert (4*s).denominator==1 and 0<s<=mass(lo)
    if s>=2:
        res=choose_protected(lo,s)
    elif s==F(1,4):
        res=Counter({2:1})
    else:
        above=Counter({b:n for b,n in lo.items() if b>=2})
        noaxis=Counter({b:n for b,n in lo.items() if b>=1})
        if mass(above)>=s:
            assert s>=F(1,2)
            res=choose_protected(above,s)
        elif s<1:
            assert s==F(3,4)
            res=Counter({1:1,2:1})
        elif mass(noaxis)>=s:
            res=choose_protected(noaxis,s)
        else:
            assert s==F(7,4)
            res=Counter({0:1,1:1,2:1})
    assert mass(res)==s and interval(res) and min(res)<=2<=max(res)
    sub(lo,res)
    return res
def step_generic(stock,w,crossing=True,t=T):
    """No-loss exact high/low payment; retains a high bundle remainder."""
    av=expand(stock); lo,hi=pools(av,t)
    if mass(hi)>=w:
        paid=take(hi,w); free=sub(av,paid)
        return free,paid,F(0),True
    assert lo and interval(lo) and max(lo)>=3
    m=max(lo); unit=val(m)
    if hi: assert m==t-1
    h=mass(hi); hp=unit*floor(h/unit); rem=h-hp
    payhi=take(hi,hp); paylow=w-hp
    assert paylow>=0 and (paylow/unit).denominator==1 and paylow<=mass(lo)
    slow=mass(lo)-paylow
    if not crossing and slow>=2:
        reslo=choose_protected(lo,slow)
        paidlo=sub(lo,reslo)
    else:
        paidlo=take(lo,paylow); reslo=sub(lo,paidlo)
    reshi=sub(hi,payhi); free=add(reslo,reshi); paid=add(paidlo,payhi)
    assert mass(reshi)==rem and 0<=rem<unit
    assert mass(paid)==w and mass(free)==mass(av)-w
    assert interval(reslo)
    if reslo:
        assert max(reslo)>=2
        if reshi: assert max(reslo)==t-1
    return free,paid,rem,False
def lowmass(c,j): return mass(Counter({b:n for b,n in c.items() if b<=j}))

def exhaustive_small():
    n=0
    for a in range(3):
        for m in range(2,7):
            for counts in product(range(1,4),repeat=m-a+1):
                if a==0 and counts[0]!=1: continue
                prev=Counter(dict(zip(range(a,m+1),counts)))
                lo,_=pools(expand(prev))
                for u in range(1,floor(4*mass(lo))+1):
                    s=F(u,4)
                    res=integer_residual(prev,lo,s)
                    paid=sub(lo,res)
                    for j in (3,4):
                        if any(b<=j for b in paid):
                            assert lowmass(res,j)>=s/32
                    n+=1
    print("integer low residual cases",n)
    return n

def generic_random():
    n=highonly=mixed=0
    for _ in range(4000):
        a=RNG.randrange(3); m=RNG.randrange(2,T)
        c=Counter({b:RNG.randrange(1,20) for b in range(a,m+1)})
        if 0 in c: c[0]=1
        if m==T-1:
            for b in range(T,T+RNG.randrange(1,10)):
                if RNG.randrange(3): c[b]=RNG.randrange(1,150)
        av=expand(c); units=floor(8*mass(av))
        w=F(RNG.randrange(units+1),8)
        free,paid,rem,high=step_generic(c,w,crossing=RNG.randrange(2)==0)
        assert mass(paid)==w
        assert mass(free)+w==mass(av)
        low,hi=pools(free)
        if low: assert interval(low) and max(low)>=2
        if hi and low: assert max(low)==T-1
        if high:
            assert not any(b<T for b in paid)
            highonly+=1
        else: mixed+=1
        n+=1
    print("post-integer arbitrary high-gap cases",n,"high-only",highonly,"mixed",mixed)
    return n

def diagonal(v):
    d=Counter({0:1})
    for (k,b),n in v.items():
        a=k-b
        for j in range(b+1): d[a+j]-=n*((-1)**j)*comb(b,j)
    return {i:x for i,x in d.items() if x}
def source(v):
    K=max(k for k,b in v) if v else 0
    g=Counter({0:1}); delta=F(1); out=[(delta,g.copy(),F(0))]
    for k in range(1,K+1):
        # signed expansion, not Counter addition (which deletes negative values)
        z=Counter()
        for b,n in g.items():
            z[b]+=n; z[b+1]+=n
        row=Counter({b:n for (kk,b),n in v.items() if kk==k})
        for b,n in row.items(): z[b]-=n
        g=Counter({b:n for b,n in z.items() if n})
        w=mass(row); delta-=P**k*w
        assert delta>=0 and mass(g)*P**k==delta
        out.append((delta,g.copy(),w))
    d=diagonal(v); e=min(d) if d else None
    if d: assert d[e]>0 and sum((F(x)*P**i for i,x in d.items()),F(0))==delta
    else: assert delta==0
    return out,delta,e

def run(v,t=T):
    out,delta,e=source(v); K=len(out)-1
    # Exact per-profile constants for stress replays, not uniform analytic values.
    ch=cc=F(0)
    if delta:
        for k,(ds,g,w) in enumerate(out):
            z=delta/P**k
            h=sum((n*val(b) for b,n in g.items() if b>=3),F(0))
            ch=max(ch,abs(h)/z)
            cc=max(cc,max(F(0),-g[2]*val(2))/z)
        c=delta/P**e
        A=6*ch+1
        M=max(F(2),2*A+1,F(1,4)+F(8)/c,F(3,4)+2*(ch+cc))
        L=3
        while 2*P**L>c/4: L+=1
    else:
        c=F(1); A=F(1); M=F(2); L=3
        assert all(not any(b>=3 for b in g) and g[2]>=0 for ds,g,w in out)
    stock=Counter({0:1}); disc=F(0)
    escaped=False; switched=False
    nsteps=0; nhigh=0; nreset=0; nneg=0; maxrank=0; maxrun=0; runlen=0
    prevB=0; prevS=F(1); prevZ=delta
    marker=[k for (k,b),n in v.items() if k==b and n]
    assert len(marker)<=1
    for k in range(1,K+1):
        ds,g,w=out[k]
        B=max(0,g[1]); z=delta/P**k
        integer=e is None or k<=e+2
        av=expand(stock)
        desired=(ds-disc)/P**k
        assert mass(av)-w==desired
        if not escaped:
            paid=take(av,w); stock=sub(av,paid)
            if stock and max(stock)>=2:
                escaped=True
                assert interval(stock) and max(stock)==2
                switched=bool(delta and ds<=M*delta)
                if not switched:
                    assert lowmass(stock,3)>=ETA*(B+1)
                    assert lowmass(stock,4)>=ETA*(mass(stock)-A*z)
            if not stock: assert ds==0
        elif switched:
            stock,paid,rem,high=step_generic(stock,w,crossing=True,t=t)
        else:
            old=stock.copy(); prevlo,_=pools(old,t); lo,hi=pools(av,t)
            assert interval(prevlo) and min(prevlo)<=2<=max(prevlo)
            crossing=bool(delta and ds<=M*delta)
            if mass(hi)>=w:
                paid=take(hi,w); stock=sub(av,paid)
                nhigh+=1; runlen+=1; maxrun=max(maxrun,runlen)
            elif integer:
                assert disc==0 and (desired*4).denominator==1
                if desired==0: stock=Counter(); paid=av
                else:
                    res=integer_residual(prevlo,lo,desired)
                    stock=res; paid=sub(av,res)
                nreset+=1; runlen=0
            else:
                stock,paid,rem,high=step_generic(old,w,crossing=crossing,t=t)
                assert not high
                if k>e+L and not crossing:
                    stock,discarded=pools(stock,t)
                    assert mass(discarded)==rem
                    disc+=P**k*rem
                    nreset+=1
                runlen=0
            assert disc<=delta/4
            S=mass(stock)
            assert S*P**k==ds-disc
            if g[1]<0 and integer: nneg+=1
            if not crossing and stock:
                low,hi=pools(stock,t)
                assert interval(low) and min(low)<=2<=max(low)
                if hi: assert max(low)==t-1
                assert lowmass(stock,2)>=F(1,4)
                for j in (3,4):
                    if any(b<=j for b in paid):
                        assert lowmass(stock,j)>=S/32
                    else:
                        assert lowmass(stock,j)==lowmass(old,j)+lowmass(old,j-1)/2
                assert B<=prevB+1
                assert S-prevS <= F(prevB+1,2)+3*ch*prevZ
                assert B+1<=4*S
                assert lowmass(stock,3)>=ETA*(B+1)
                assert lowmass(stock,4)>=ETA*(S-A*z)
                assert lowmass(stock,4)*P**k>=ETA*ds/4
            switched|=crossing
        assert mass(paid)==w
        assert mass(stock)*P**k==ds-disc
        if k in marker: assert paid[k]==1
        if paid: maxrank=max(maxrank,max(paid))
        if stock: maxrank=max(maxrank,max(stock))
        nsteps+=1; prevB=B; prevS=mass(stock); prevZ=z
        if not stock: assert ds==0 and k==K
    assert mass(stock)*P**K==delta-disc
    return nsteps,nhigh,nreset,nneg,maxrank,maxrun,int(switched)

def profile(words):
    return Counter((len(w),w.count("b")) for w in words)
def ud(words):
    words=list(words)
    s={v[len(u):] for u in words for v in words if u!=v and v.startswith(u)}
    seen=set()
    while s:
        if "" in s: return False
        key=frozenset(s)
        if key in seen: return True
        seen.add(key)
        s={v[len(u):] for u in words for v in s if v.startswith(u)} | {u[len(v):] for u in words for v in s if u.startswith(v)}
    return True

def synthetic(h,d,complete):
    # A growing signed rank-one stock, then an arbitrarily early negative
    # overload -d. Nonnegative u2, v3=u2 until the chosen cutoff.
    cut=2*d+3
    assert h>cut+d+1
    v=Counter(); u1=u2=0
    for s in range(h+1):
        u0=int(not complete or s<h)
        v1=0
        if s==0: v1=1  # b marker
        elif s==cut: v1=u1+u0+d
        elif complete and s==h: v1=u1+u0
        u1+=u0-v1
        if v1: v[s+1,1]+=v1
        v2=0
        if complete and s==h: v2=u2+u1
        u2+=u1-v2
        assert u2>=0
        if v2: v[s+2,2]+=v2
        if s<h and u2: v[s+3,3]+=u2
    if complete:
        v[h,0]+=1
        assert not diagonal(v)
    else:
        assert min(diagonal(v))==h
    return v

def prefix_profile(depth):
    c=Counter({0:1}); v=Counter()
    for k in range(1,depth+1):
        av=expand(c); chosen=Counter()
        for b,n in av.items():
            assert b<=3
            # All rank-three branches terminate, plus random complete cuts.
            m=n if b==3 or k==depth else RNG.randrange(n+1)
            if m: chosen[b]=m; v[k,b]+=m
        c=sub(av,chosen)
        if not c: break
    assert not diagonal(v)
    return v

def main():
    exhaustive_small(); generic_random()
    sums=[0]*7; maxima=[0]*7; n=0; neg=0
    def trial(v,threshold=T):
        nonlocal n,neg
        z=run(v,threshold)
        n+=1; neg+=bool(z[3])
        for i,x in enumerate(z): sums[i]+=x; maxima[i]=max(maxima[i],x)
    for d in (1,2,3,5,8,13):
        for h in (3*d+7, 5*d+20, 10*d+40, 100+4*d):
            for complete in (False,True):
                trial(synthetic(h,d,complete))
    for _ in range(250): trial(prefix_profile(RNG.randrange(2,21)))
    words=["".join(w) for k in range(1,9) for w in product("ab",repeat=k) if w.count("b")<=3]
    literal=0
    for _ in range(1800):
        c=RNG.sample(words,RNG.randrange(1,14))
        if ud(c):
            trial(profile(c)); literal+=1
    assert neg>0 and literal>0
    print("profiles",n,"literal UD",literal,"synthetic early-overload cases",neg)
    print("sums [steps, high-only, resets, negative, maxrank, maxrun, switched]",sums)
    print("maxima",maxima)
    print("PASS exact rank-three integer resets, two-level stock induction, and post-integer bundles")
if __name__=="__main__": main()
