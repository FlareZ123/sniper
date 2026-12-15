"""Independent exact debt replay and compact outward-rounded DP certificate.
Run with --emit FILE to emit a Lean source from GridDebt133Header.lean.
No external libraries. Decimal displays are not used in comparisons.
"""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache
from pathlib import Path
import argparse

M = 10**12

@lru_cache(None)
def p(n):
    return Q(n**n*100000**n, factorial(n)*271828**n)

@lru_cache(None)
def edge(u,v):
    return Q(v*comb(u+v,u)*u**u*v**v, (u+v)**(u+v+1))

def upper(u,v,tail):
    return p(u) if v == tail else edge(u,v)

def S(r):
    return (3**r-(-1)**r)//2

def ceil(n,d):
    assert d>0
    return (n+d-1)//d


def scalar():
    assert sum(Q(1,factorial(i)) for i in range(10))>Q(271828,100000)
    c=[None,Q(1,2),Q(3,8),Q(5,16),Q(9,32),Q(1,4)]
    for u in range(1,6):
        for v in range(1,6):
            x=upper(u,v,5)
            if (u,v)==(1,1): assert x==Q(1,4)
            else: assert x<=Q(983,1000)*c[u]*(1-c[v])
    assert Q(401,400)*Q(983,1000)<Q(79,80)
    assert Q(181,180)*Q(983,1000)<Q(89,90)
    assert Q(321,320)*Q(983,1000)<Q(79,80)
    assert Q(49280,32383)<Q(8,5)
    assert 2*Q(201,200)*p(1)<Q(4,5)
    assert 2*Q(81,80)*p(1)<Q(7,8)


def exhaustive(infl,cap,terminal,tailcap):
    maxima={};counts={}
    def walk(r,last,prefix,z0,z1,rho):
        assert z1>0
        if r>=2:
            R=rho*S(r)/z1
            assert R<cap
            if r==9:assert R<terminal
            maxima[r]=max(maxima.get(r,0),R)
            counts[r]=counts.get(r,0)+1
        if r==9:return
        for v in (1,2,3):
            walk(r+1,v,prefix+v,z1,z1-infl*upper(last,v,3)*z0,
                 rho*infl*upper(prefix,v,3))
    for u in (1,2,3):walk(0,u,u,Q(1),Q(1),Q(1))
    assert sum(counts.values())==88560
    prod=Q(1)
    for n in range(10,25):
        prod*=Q(301,25)*infl*p(n)
        assert prod<tailcap
    assert Q(301,25)*infl*p(25)<1
    print('EXHAUSTIVE',infl,'profiles',sum(counts.values()),'maximum',float(max(maxima.values())), 'r9',float(maxima[9]))


def grid(infl,cap):
    d={(u,u):(M,M) for u in (1,2,3)}
    states=3;transitions=0;layers=[]
    for r in range(1,11):
        nxt={}
        for (s,u),(z,w) in d.items():
            for v in (1,2,3):
                transitions+=1;e=infl*upper(u,v,3);p0=infl*upper(s,v,3)
                zz=M-ceil(e.numerator*M*M,e.denominator*z)
                assert zz>0
                ww=ceil(w*p0.numerator*M,p0.denominator*zz)
                key=(s+v,v)
                if key in nxt:nxt[key]=min(nxt[key][0],zz),max(nxt[key][1],ww)
                else:nxt[key]=zz,ww
        d=nxt;states+=len(d);assert len(d)==6*r+3
        maxR=Q(max(w for z,w in d.values())*S(r),M)
        if r>=2:assert maxR<cap
        if r==10:assert maxR<Q(1,20)
        layers.append([d.get((i//3,i%3+1),(0,0)) for i in range(105)])
        print('GRID',infl,'r',r,'states',len(d),'upper',float(maxR))
    assert (states,transitions)==(363,900)
    prod=Q(1)
    for n in range(11,25):
        prod*=Q(301,25)*infl*p(n);assert prod<10
    assert Q(301,25)*infl*p(25)<1
    print('GRID PASS',infl,'states',states,'transitions',transitions)
    return layers


def emit(path,certificates):
    header=Path(__file__).with_name('GridDebt133Header.lean').read_text()
    lines=[header]
    for tag,infl,cap,layers in certificates:
        previous='initial'
        for r,layer in enumerate(layers,1):
            name=f'{tag}{r}'
            data=','.join(f'({a},{b})' for a,b in layer)
            lines.append(f'def {name} : Table := #[{data}]')
            lines.append(f'theorem {name}_checked : verifyLayer ({infl.numerator},{infl.denominator}) ({cap.numerator},{cap.denominator}) {r} {previous} {name} = true := by decide')
            lines.append(f'#print axioms {name}_checked')
            previous=name
    lines.append('end GridDebt133')
    Path(path).write_text('\n'.join(lines)+'\n')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--emit')
    args=parser.parse_args();scalar()
    specs=[('original',Q(401,400),Q(4,5),Q(1,39),13),
           ('stronger',Q(181,180),Q(7,8),Q(1,30),15)]
    certs=[]
    for tag,infl,cap,term,tailcap in specs:
        exhaustive(infl,cap,term,tailcap)
        certs.append((tag,infl,cap,grid(infl,cap)))
    if args.emit:emit(args.emit,certs)
