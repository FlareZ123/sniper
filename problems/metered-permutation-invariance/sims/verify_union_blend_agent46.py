#!/usr/bin/env python3
"""Independent exact endpoint census, normalization, and union-anchor calibration."""
import argparse,re
from fractions import Fraction as F
from verify_two_step_saturated_agent46 import CAP,census,choose,pattern,ongrid

def endpoints(u,G,hidden):
    if u==G:return 2 if hidden else 1
    return 4*u if hidden else 2*(u+1)

def endpoint_count(n,t,L,K,O):
    G=n-L;p=t-2;out=0
    for b in range(max(0,p-G),min(p,L)+1):
        h=p-b;v=L-b
        z=v*(v-1)*endpoints(h,G,False)
        if h+1<=G:z+=v*(endpoints(h+1,G,False)+endpoints(h+1,G,True))
        if h+2<=G:z+=endpoints(h+2,G,True)
        out+=choose(p,b)*choose(L,b)*pattern(b,min(b,K),O)*z
    return out

def read(path):
    it=iter(open(path))
    def take(p):
        line=next(it).strip();m=re.fullmatch(p,line);assert m,(p,line)
        return tuple(map(int,m.groups()))
    n,t,L,sign,h=take(r'BLEND n=(\d+) t=(\d+) L=(\d+) sign=(-?\d+) h=(\d+)')
    assert 2<=t<n<=30 and 1<=L<=18 and L<n and sign in (-1,1)
    seeds=[]
    for j in range(2):
        K,O,full,frozen=take(r'SEED K=(\d+) O=(\d+) full=(\d+) frozen=(\d+)')
        assert full==census(n,t,L,K,O,0,0) and frozen==census(n,t-2,L,K,O,0,0)
        P=1;prev=None
        for k in range(h+1):
            ix,d,mn,mx=take(r'seed (\d+) div (\d+) min (-?\d+) max (-?\d+)')
            assert ix==k and mn<=mx and sign*mn>0 and sign*mx>0 and ongrid(mn) and ongrid(mx)
            if k==0:assert d==0 and mn==mx==sign*CAP
            else:assert d==(n*n*prev+CAP-1)//CAP;P*=d
            prev=max(abs(mn),abs(mx));z=min(abs(mn),abs(mx))
        e,o,a,b=take(r'SEEDEND even (-?\d+) odd (-?\d+) rate (\d+)/(\d+)')
        assert sign*e>0 and sign*o>0 and abs(e)<=n**t*prev and abs(o)<=n**(t+1)*prev
        assert ongrid(b) and z<=b<=prev and F((n-t)**2*z,prev)<=F(a,b)<=F(n*n*prev,z)
        seeds.append((K,O,F(P,CAP),e,o,F(a,b)))
    K,O,full,frozen=take(r'UNION K=(\d+) O=(\d+) full=(\d+) frozen=(\d+) no union vector')
    assert K==max(x[0] for x in seeds) and O==max(x[1] for x in seeds)
    assert full==census(n,t,L,K,O,0,0) and frozen==census(n,t-2,L,K,O,0,0)
    p,q,c,ln,ld,hn,hd,finite,bad,ok=take(r'INTERVAL target (\d+)/(\d+) constraints (\d+) lower (\d+)/(\d+) upper (\d+)/(\d+) finite (\d+) bad (\d+) feasible (\d+)')
    assert c==endpoint_count(n,t,L,K,O) and c>0
    lo=F(ln,ld);hi=F(hn,hd) if finite else None;assert finite in (0,1) and bad in (0,1) and ok in (0,1)
    assert (not finite or hi>0) and bool(ok)==(not bad and (hi is None or lo<=hi))
    rate=F(p,q);A=[]
    for j,(_,_,S,e,o,r) in enumerate(seeds):
        A.extend([(t+2*h,S*sign*e,r,f'component{j}',2),(t+2*h+1,S*sign*o,r,f'component{j}',2)])
    if ok:
        ratio=lo if lo>0 else min(F(1),hi/2) if hi is not None else F(1)
        assert ratio>0 and ratio>=lo and (hi is None or ratio<=hi)
        _,_,S1,e1,o1,r1=seeds[0];_,_,S2,e2,o2,r2=seeds[1]
        scale=1/(ratio/S1+1/S2)
        assert scale*ratio/S1+scale/S2==1
        A.extend([(t+2*h,scale*sign*(ratio*e1+e2),rate,'union',2),(t+2*h+1,scale*sign*(ratio*o1+o2),rate,'union',2)])
        print('UNION CERTIFIED',path,'rate2',rate,'ratio',ratio,'scale',scale,'component rates',r1,r2,'strict improvement',sign*(rate-(max if sign>0 else min)(r1,r2))>0)
    else:print('FIXED-SEED TARGET INFEASIBLE',path,'target',rate,'bad',bad,'interval',lo,hi)
    print('ENDPOINT CENSUS PASS',c,'union states',full)
    return dict(n=n,t=t,sign=sign),A,bool(ok)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('paths',nargs='+');a=p.parse_args()
    for path in a.paths:read(path)
