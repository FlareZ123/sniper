#!/usr/bin/env python3
"""Finite nonintegral-strip extension certificates.
Requires agent54_arity.py and agent54_arity_fast.py. No floating point.
"""
import agent54_arity as b
import agent54_arity_fast as f
from fractions import Fraction as F
from math import lcm
import sys,time

f.install()

def maxgap(red):
    # Positive increments red-b. Find a run of min(red) consecutive
    # generated offsets; all later offsets follow by adding min(red).
    if not red:return None
    d=min(red);reach=[True];run=1
    if d==1:return 0
    for h in range(1,401):
        reach.append(any(x<=h and reach[h-x] for x in red))
        run=run+1 if reach[-1] else 0
        if run>=d:return h-d+1
    return None

def force_grid(ell,a,bb,lo,hi):
    W=tuple(range(1,bb));Hhi=b.Hvalue(hi,ell,bb);Nlo=lo*ell*a
    red=[];witnesses=[]
    for h in range(1,13):
        x=bb+h
        if x>Nlo:continue
        # All W blue; assumption x blue is contradicted by a low-only
        # reciprocal solution, or an integral high mean in [Hhi,Nlo].
        seeds=f.arbitrary_seeds(ell,W+(x,),Hhi,Nlo)
        if seeds is None or seeds:
            red.append(h);witnesses.append((x,'all-small' if seeds is None else seeds[0]))
            c=maxgap(red)
            if c is not None and c<=20 and c<=lo:
                return c,red,witnesses
    return None,red,witnesses

def pair_witness(t,rho):
    """Best smaller denominator over two-block exact partition witnesses."""
    r,D=rho.numerator,rho.denominator;M=F(t*D,r)
    if M.denominator==1:return (int(M),int(M),((t,int(M)),))
    ds=set(b.divisors(D));best=None
    for u in ds:
        v=r-u
        if v not in ds or u>v:continue
        for m in range(1,t):
            x=m*(D//u);y=(t-m)*(D//v)
            if best is None or min(x,y)>best[0] or (min(x,y)==best[0] and max(x,y)<best[1]):
                assert F(m,x)+F(t-m,y)==rho
                best=(min(x,y),max(x,y),((m,x),(t-m,y)))
    return best

def extension_cert(ell,a,bb,lo,hi,verbose=True):
    """For every k in interval, avoidance on [1,kell*a] implies f>=kell*bb.
    Some branches are actually impossible. A False return is not a counterexample.
    """
    assert 3<=a<bb<=ell<lo<=hi
    c,red,forced=force_grid(ell,a,bb,lo,hi)
    if c is None:
        print('GRID FAIL',ell,a,bb,lo,hi,forced,flush=True);return False
    W=tuple(range(1,bb))+tuple(bb+h for h in range(1,c) if h not in red)
    Qlo=lo*bb;Nlo=lo*ell*a;threshold=1-F(bb,ell*a)
    L=lcm(*W);rmax=ell*L//Qlo
    if rmax>5000000:
        print('SCAN CAP',ell,a,bb,lo,hi,c,W,rmax,flush=True);return False
    tested=0;bad=[];witnesses=[];largest_safe=F(-1)
    for rr in range(1,rmax+1):
        bits=f.possible(W,rr)
        for j in b.bitinds(bits):
            t=ell-j
            if t<=0:continue
            rho=F(rr,L);delta=t-Qlo*rho
            if delta<0:continue
            tested+=1
            if delta<=threshold:
                largest_safe=max(largest_safe,delta);continue
            w=pair_witness(t,rho)
            # If delta(k)>threshold then Q < (t-threshold)/rho.
            # A fixed exact completion at min>=that+conductor and max<=Nlo
            # contradicts the original forced blue interval. Otherwise the
            # deficit bound ensures every high input stays within N.
            if w is None or w[1]>Nlo or w[0]<c+(t-threshold)/rho:
                bad.append((t,rho,delta,w));continue
            witnesses.append((t,rho,w))
    print('EXTENSION',ell,a,bb,lo,hi,'conductor',c,'forced',forced,'W extras',[x for x in W if x>=bb],'rmax',rmax,'pairs',tested,'safe max',largest_safe,'rounding witnesses',witnesses,'bad',bad,flush=True)
    return not bad

def verify_row(ell):
    start=time.monotonic();bands=b.bands(ell,b.maxima(ell));left=0;total=0;bad=[];repairs={};extensions=[]
    for lo,hi,a in bands:
        if hi is None:continue
        for bb in range(a+1,ell+1):
            total+=hi-lo+1;ss=f.fullseeds(ell,bb)
            aps,num,_=b.symbolic(ell,a,bb,lo,hi,ss)
            if num>100000:
                L=min(x[0] for x in aps);U=max(x[1] for x in aps)
                ok=extension_cert(ell,a,bb,L,U)
                if ok:extensions.append((L,U,a,bb,num));continue
                bad.append((L,U,a,bb,'extension failed'));continue
            left+=num
            for L,U,m in aps:
                for k in range(L,U+1,m):
                    ok,why=b.boundary(k,ell,a,bb)
                    if ok:continue
                    N=k*ell*a;Q=k*bb;g=max(x for x in ss if x<=N)-Q
                    if 0<g<=20 and g<=k:
                        ok,cert=f.gap_upper(k,ell,a,bb,g)
                        if ok:
                            print('GAP UPPER',k,ell,a,bb,g,cert,flush=True);continue
                        for G in b.semigaps(g):
                            ok,cert=b.repair(k,ell,bb,G)
                            if ok:
                                assert G in b.semigaps(max(G));repairs[k]=max(repairs.get(k,a),bb)
                                print('LOWER REPAIR',k,ell,bb,G,cert,flush=True);break
                        if ok:continue
                    # An isolated extension also suffices for divisibility.
                    if extension_cert(ell,a,bb,k,k):
                        extensions.append((k,k,a,bb,1));continue
                    bad.append((k,k,a,bb,why));print('UNRESOLVED',bad[-1],flush=True)
    bad=[x for x in bad if x[0]!=x[1] or x[3]>repairs.get(x[0],x[2])]
    print('ROW',ell,'canonical',bands,'repairs',repairs,'extensions',extensions,'branches',total,'boundary',left,'unresolved',bad,'seconds',round(time.monotonic()-start,2),flush=True)
    assert not bad

if __name__=='__main__':
    if sys.argv[1:2]==['strip']:
        ell,a,bb,lo,hi=map(int,sys.argv[2:]);assert extension_cert(ell,a,bb,lo,hi)
    else:
        for ell in map(int,sys.argv[1:] or ['39']):verify_row(ell)
