#!/usr/bin/env python3
"""Exact directed finite and mixed-residue tail gate for A13/A30 logs.

Each geometric progression is a separately proved lower or upper count
bound. We may choose different certificate pairs on different residues;
no floating-point diagnostic is used for any gate.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from functools import lru_cache
import argparse, math, re, sys

@dataclass(frozen=True)
class Progression:
    start: int
    period: int
    value: F
    factor: F
    source: str
    def at(self,m):
        if m<self.start or (m-self.start)%self.period:return None
        return self.value*self.factor**((m-self.start)//self.period)

@dataclass
class Certificate:
    n:int
    t:int
    sign:int
    dots:dict
    sequences:list

def fields(line):return dict(re.findall(r'(\w+)=([^\s]+)',line))

def batch(path,lines):
    p=None;dots={};modes={};cycles=[];h=last=0;scale=prod=1;mode=0
    for line in lines:
        x=fields(line)
        if line.startswith('PARAM '):
            assert p is None;p={k:int(v) for k,v in x.items()}
            assert p['sign'] in (-1,1) and p['cap']>0
        elif line.startswith('RESUME30 '):
            # Standalone resumed logs do not establish the old scale/anchor.
            # Join a verified prefix to the continuation, omitting duplicate
            # PARAM and RESUME30 lines, before invoking this parser.
            raise AssertionError('join exact unweighted prefix before continuation')
        elif line.startswith('SWITCH '):
            assert not mode and int(x['h'])==h and h%p['t']==0 and int(x['scale'])==scale
            mode=1
        elif line.startswith('dot '):
            m=int(x['m']);v=int(x['value']);d=int(x['denom']);md=int(x['mode'])
            assert md==mode and int(x['scale'])==scale and p['t']+h<=m<p['t']+h+max(p['t'],1)
            assert p['sign']*v>0 and m not in dots
            want=p['cap']*(65536*(1024 if m>p['t']+h else 1) if md else 1)
            assert d==want
            dots[m]=F(abs(v)*scale,d);modes[m]=md
        elif line.startswith('h='):
            nh=int(x['h']);b=int(x['b']);d=int(x['div'])
            assert nh==h+b and b>0 and d>0 and int(x['mode'])==mode
            assert 0<p['sign']*int(x['min'])<=p['cap']
            assert 0<p['sign']*int(x['max'])<=p['cap']
            h=nh;scale*=d;prod*=d
        elif line.startswith('cycle '):
            assert int(x['h'])==h and h-last==p['t'] and int(x['divprod'])==prod and int(x['mode'])==mode
            r=F(x['ratio'])*prod;assert r>0
            cycles.append((h,r,mode));last=h;prod=1
    assert p is not None and dots
    seq=[];t=p['t']
    for h,r,md in cycles:
        if all(m in dots and modes[m]==md for m in range(h,h+t)):
            seq.extend(Progression(m,t,dots[m],r,f'{path}:cycle{h}') for m in range(h,h+t))
    return Certificate(p['n'],t,p['sign'],dots,seq)

def affine(path,lines):
    p=None;dots={};rates={};scale=1;last=-1
    for line in lines:
        if line.startswith('n='):
            p={k:int(v) for k,v in fields(line).items()};assert p['sign'] in (-1,1) and p['cap']>0
        elif line.startswith('h '):
            vals=line.split();x=dict(zip(vals[::2],vals[1::2]));h=int(x['h']);d=int(x['div'])
            assert h==last+1 and (d==0 if h==0 else d>0)
            if h:scale*=d
            assert 0<p['sign']*int(x['min'])<=p['cap'] and 0<p['sign']*int(x['max'])<=p['cap']
            e=p['sign']*int(x['empty']);assert e>0
            dots[h]=F(e*scale,p['cap']);r=F(x['rate'])
            if r>0:assert h>0;rates[h-1]=r
            last=h
    assert p is not None and dots
    seq=[]
    for h,r in rates.items():
        m=h+p['t']
        if m in dots:seq.append(Progression(m,1,dots[m],r,f'{path}:raw{h}'))
    return Certificate(p['n'],p['t'],p['sign'],dots,seq)

def read(path):
    lines=open(path).read().splitlines()
    return batch(path,lines) if any(s.startswith('PARAM ') for s in lines) else affine(path,lines)

def literal(n,t,H):
    @lru_cache(None)
    def step(q):
        occ=set(q);out={}
        for p in range(n):
            y=next((x for x in range(p,-1,-1) if x not in occ),None)
            if y is not None:
                z=(q+(y,))[-t:];out[z]=out.get(z,0)+1
        return out
    d={():1};a=[1]
    for _ in range(H):
        e={}
        for q,v in d.items():
            for z,k in step(q).items():e[z]=e.get(z,0)+v*k
        d=e;a.append(sum(d.values()))
    return a

def small(paths):
    count=0
    for path in paths:
        c=read(path);assert c.n<=9
        a=literal(c.n,c.t,max(c.dots)+2*c.t)
        for m,v in c.dots.items():assert c.sign*(a[m]-v)>=0,(path,m,v,a[m]);count+=1
        for s in c.sequences:
            for m in range(s.start,len(a),s.period):
                assert c.sign*(a[m]-s.at(m))>=0,(path,m,s);count+=1
    print('SIGNED30_LITERAL_COUNT_AND_TAIL_PASS',count)

def pair(lopaths,hipaths,limit):
    lo=[read(p) for p in lopaths];hi=[read(p) for p in hipaths]
    assert all(c.n==17 and c.t==10 and c.sign==1 for c in lo)
    assert all(c.n==17 and c.t==11 and c.sign==-1 for c in hi)
    ls=[s for c in lo for s in c.sequences];us=[s for c in hi for s in c.sequences]
    period=math.lcm(*(s.period for s in ls+us)) if ls or us else 1
    assert period<=110
    # Earliest individually proved permanent start for each residue.
    starts={};witnesses={}
    for j in range(period):
        for l in ls:
            if (j-l.start)%l.period:continue
            for u in us:
                if (j-u.start)%u.period:continue
                A=l.factor**(period//l.period);B=u.factor**(period//u.period)
                if A<B:continue
                m=max(24,l.start,u.start);m+=(j-m)%period
                a=l.at(m);b=u.at(m);assert a and b
                if a<=b:
                    if A==B or m>limit:continue
                    kmax=(limit-m)//period
                    # Exact monotone search for first strict separation.
                    R=A/B;z=a/b
                    if z*R**kmax<=1:continue
                    low,high=0,kmax
                    while low<high:
                        k=(low+high)//2
                        if z*R**k>1:high=k
                        else:low=k+1
                    m+=low*period
                if m<=limit and (j not in starts or m<starts[j]):
                    starts[j]=m;witnesses[j]=(l.source,u.source)
    def envelope(cs,m,sgn):
        v=[c.dots[m] for c in cs if m in c.dots]
        for c in cs:
            v.extend(x for s in c.sequences if (x:=s.at(m)) is not None)
        return (max(v) if sgn>0 else min(v)) if v else None
    end=max(starts.values())-1 if len(starts)==period else min(limit,max(max(c.dots) for c in lo+hi)+2*period)
    passed=[];missing=[]
    for m in range(24,end+1):
        if m%period in starts and m>=starts[m%period]:passed.append(m);continue
        a=envelope(lo,m,1);b=envelope(hi,m,-1)
        if a is not None and b is not None and a>b:passed.append(m)
        else:missing.append(m)
    def intervals(vals):
        out=[]
        for m in vals:
            if out and m==out[-1][1]+1:out[-1][1]=m
            else:out.append([m,m])
        return out
    print('PERIOD',period,'PERMANENT_RESIDUES',len(starts),'OF',period,'LAST_TAIL_START',max(starts.values(),default=None))
    print('FINITE_STRICT_INTERVALS',intervals(passed),'FINITE_UNRESOLVED_INTERVALS',intervals(missing))
    if len(starts)==period and not missing:
        print('ALL_LENGTH_PASS', 'finite_end',end,'tail_start_by_residue',sorted(starts.items()))
        print('TAIL_WITNESSES',sorted(witnesses.items()))
        return True
    print('NO_ALL_LENGTH_CERTIFICATE');return False

if __name__=='__main__':
    parser=argparse.ArgumentParser();sub=parser.add_subparsers(dest='cmd',required=True)
    s=sub.add_parser('small');s.add_argument('paths',nargs='+')
    p=sub.add_parser('pair');p.add_argument('--lower',nargs='+',required=True);p.add_argument('--upper',nargs='+',required=True);p.add_argument('--limit',type=int,default=2000)
    a=parser.parse_args()
    if a.cmd=='small':small(a.paths)
    else:pair(a.lower,a.upper,a.limit)
