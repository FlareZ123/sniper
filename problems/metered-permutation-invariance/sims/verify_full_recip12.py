#!/usr/bin/env python3
"""Exact union of direct, transported, product and reciprocal count witnesses.
The row-generation and prefix proofs are mathematical/native obligations; this
checker independently checks the scalar normalization and finite/infinite gate.
"""
from fractions import Fraction as F
from math import prod,comb,perm
from pathlib import Path
import argparse,re
from chronocensus124 import census
WMAX=1<<27
ROW=re.compile(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .*')
FULL=re.compile(r'# full-only h=(\d+) div=(\d+) minabs=(\d+) maxabs=(\d+) rate=(\d+)/(\d+) approx=.*')
RECIP=re.compile(r'# reciprocal h=(\d+) div=(\d+) minabs=(\d+) maxabs=(\d+) rate=(\d+)/(\d+) approx=.*')
PREFIX=re.compile(r'# reciprocal anchor k=(\d+) D0=(\d+) norm=(\d+) empty=(-?\d+) divs=([\d,]+)')
MOMENT=re.compile(r'# moment anchor k=(\d+) scale=(\d+) numerator=(\d+)')
TAIL=re.compile(r'# tail improvement iter=(\d+) rate=(\d+)/(\d+) min=(\d+) max=(\d+) approx=.*')
OUTER=re.compile(r'# PRODUCT_OUTER seed=(\d+) rate=(\d+)/(\d+) approx=.*')
TAILSIZE=re.compile(r'# ordered-tail states (\d+) hull vertices (\d+) scale (\d+) seed (\d+)')
GRIDS=re.compile(r'# reciprocal grids masks=(\d+) M=(\d+) D=(\d+) hull_vertices=(\d+) wmin=(\d+) wmax=(\d+) norm=(\d+)')

def read(path):
    lines=Path(path).read_text().splitlines();p={k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',lines[0])}
    n,t,L,K,O,sgn,cap=(p[k] for k in ('n','t','L','K','old','sign','cap'))
    assert p['count']==1 and n==20 and t in (10,11) and sgn==(1 if t==10 else -1)
    Q,BS,OCT={429473792:(13107,10,5),536772608:(8191,8,8)}[cap]
    assert census(n,t,L,K,O,p.get('B',0),p.get('QLOW',0),p.get('CHRONO',0))==(p['full'],p['total'])
    def grid(x):return any(Q*(1<<j)<=abs(x)<=(2*Q-1)*(1<<j) and abs(x)%(1<<j)==0 for j in range(BS,BS+OCT))
    finite={};anchors=[];outer=None;ordinary=[];recip=[];prefix={};rprefix={};tail=[];seed=None;norm=None;gridstage=False;fullmode=False
    def append_row(h,d,mn,mx,a,b,rows,rec=False):
        assert h==len(rows) and 0<mn<=mx<=cap and grid(mn) and grid(mx) and b>0 and a>=0
        if h==0:assert d==0 and a==0 and b==1 and (rec or mn==mx==cap)
        else:
            if not rec:assert d==max(1,(n*rows[-1][2]+cap-1)//cap)
            else:assert d>0
            if a and not rec:assert F(a,b)<=n*F(rows[-1][2],rows[-1][1])
        P=(rows[-1][4]*d if h else 1);rows.append((h,mn,mx,F(a,b),P))
    for line in lines[1:]:
        if m:=ROW.fullmatch(line):
            h,d,mn,mx,e,a,b=map(int,m.groups());assert mn<=e<=mx and sgn*mn>0 and sgn*mx>0 and grid(e)
            append_row(h,d,min(abs(mn),abs(mx)),max(abs(mn),abs(mx)),a,b,ordinary)
            finite[h]=F(abs(e)*ordinary[-1][4],cap)
        elif m:=FULL.fullmatch(line):
            fullmode=True;append_row(*map(int,m.groups()),ordinary)
        elif m:=RECIP.fullmatch(line):
            assert gridstage;append_row(*map(int,m.groups()),recip,rec=True)
        elif m:=PREFIX.fullmatch(line):
            k,D0,w,e=map(int,m.groups()[:4]);ds=tuple(map(int,m[5].split(',')))
            assert len(ds)==t and all(d>=1 for d in ds) and D0==WMAX and sgn*e>0 and grid(e)
            rows=recip if gridstage else ordinary;assert k==len(rows)-1 and w==(norm if gridstage else WMAX)
            E=F(abs(e)*rows[k][4]*D0*prod(ds),cap*w)
            if gridstage:
                E*=ordinary[-1][4];m0=len(ordinary)-1+k+t;rprefix[k]=E
            else:
                m0=k+t;prefix[k]=E
            finite[m0]=E
        elif m:=MOMENT.fullmatch(line):
            k,scale,num=map(int,m.groups())
            assert fullmode and not gridstage and k==len(ordinary)-1
            assert scale==65536 and 0<num<=scale*cap*(n+n-L)**t*(65537**t)//(65536**t)
            E=F(num*ordinary[k][4],cap*scale)
            prefix[k]=E
            finite[k+t]=E
        elif m:=TAILSIZE.fullmatch(line):
            count,vertices,D,seed=map(int,m.groups());G=n-L
            assert D==16384 and vertices>0 and count==sum(comb(t,h)*perm(G,h) for h in range(max(0,t-L),min(t,G)+1))
        elif m:=TAIL.fullmatch(line):
            i,a,b,lo,hi=map(int,m.groups());assert seed is not None and 0<lo<=hi<=WMAX and a>0 and b>0
            tail.append((i,F(a,b),F(lo,hi) if sgn==1 else F(hi,lo)))
        elif m:=OUTER.fullmatch(line):
            j,a,b=map(int,m.groups());assert j==seed and a>0 and b>0;outer=F(a,b)
        elif m:=GRIDS.fullmatch(line):
            masks,M,D,vertices,lo,hi,norm=map(int,m.groups());assert masks==1<<t and M==32 and D==1<<17 and vertices>0 and 0<lo<=hi<=WMAX and norm==(hi if sgn==1 else lo);gridstage=True
        elif line.startswith('#') or not line:continue
        else:raise ValueError('incomplete/unrecognized trace: '+line)
    assert ordinary
    c=F(Q,Q+1) if sgn==1 else F(Q+1,Q)
    choose=max if sgn==1 else min
    def transport(rows,direct,offset,label):
        rates={h-1:r for h,mn,mx,r,P in rows if h and r>0};bounds={}
        for h,r in sorted(rates.items()):
            choices=[]
            if h in direct:choices.append((direct[h],(h,)))
            for a,(bound,chain) in bounds.items():choices.append((bound*(c*rates[a])**(h-a),chain+(h,)))
            if choices:bounds[h]=choose(choices,key=lambda z:z[0])
        return [(h+offset,b,rates[h],f'{Path(path).name}:{label}:{chain}') for h,(b,chain) in bounds.items()]
    if not fullmode:prefix={h-t:b for h,b in finite.items() if h>=t and h<len(ordinary)}
    anchors.extend(transport(ordinary,prefix,t,'ordinary'))
    if tail:
        assert seed in prefix
        for i,r,f in tail:anchors.append((seed+t,prefix[seed]*f,r,f'{Path(path).name}:product:{i}'))
    if recip:
        # The interpolated map is only a directed lower/upper bound. Do not
        # assume its monotonicity for normalization transport. Use direct
        # prefix anchors at the exact reciprocal rate seed.
        for h,mn,mx,r,P in recip:
            if h and r>0 and h-1 in rprefix:
                k=h-1;anchors.append((len(ordinary)-1+t+k,rprefix[k],r,f'{Path(path).name}:reciprocal:{k}'))
    return p,finite,anchors,outer

def value(a,m):return a[1]*a[2]**(m-a[0])
def best_permanent(m,la,ua):
    ls=sorted(((a[2],value(a,m),a) for a in la if a[0]<=m),key=lambda z:z[0],reverse=True)
    us=sorted(((b[2],value(b,m),b) for b in ua if b[0]<=m),key=lambda z:z[0],reverse=True)
    i=0;best=None;pair=None
    for rate,v,b in us:
        while i<len(ls) and ls[i][0]>=rate:
            if best is None or ls[i][1]>best[0]:best=(ls[i][1],ls[i][2])
            i+=1
        if best and best[0]>v and (pair is None or best[0]/v>pair[0]):pair=(best[0]/v,best[1],b)
    return pair

def gate(traces,maxextra=300):
    finite={1:{},-1:{}};anchors={1:[],-1:[]};outs={1:[],-1:[]}
    for p,d,a,o in traces:
        s=p['sign'];choose=max if s==1 else min
        for m,v in d.items():finite[s][m]=choose(v,finite[s].get(m,v))
        anchors[s].extend(a)
        if o is not None:outs[s].append(o)
    la,ua=anchors[1],anchors[-1]
    print('best certified lower / upper rates:',max((a[2] for a in la),default=None),min((a[2] for a in ua),default=None))
    if la and ua:print('decimal:',float(max(a[2] for a in la)),float(min(a[2] for a in ua)))
    if outs[1] and outs[-1]:print('fixed-seed outer rates (not universal across boards):',outs)
    H=max([0,*finite[1],*finite[-1],*(a[0] for a in la+ua)]);weak=None
    for m in range(24,H+maxextra+1):
        pair=best_permanent(m,la,ua)
        if pair:
            print('PASS n20 all lengths; equality through 11, strict 12..23 by A34, finite through',m-1,'weakest ratio',weak,'permanent from',m,'ratio',pair[0], 'anchors',pair[1:]);return True
        x=[value(a,m) for a in la if a[0]<=m];y=[value(b,m) for b in ua if b[0]<=m]
        if m in finite[1]:x.append(finite[1][m])
        if m in finite[-1]:y.append(finite[-1][m])
        if not x or not y or max(x)<=min(y):
            print('INCONCLUSIVE first unseparated m',m,'ratio',None if not x or not y else float(max(x)/min(y)),'; finite through',m-1,'weakest',weak);return False
        z=max(x)/min(y)
        if weak is None or z<weak[0]:weak=(z,m)
        if m>=H and la and ua and max(a[2] for a in la)<min(b[2] for b in ua):
            print('INCONCLUSIVE no separated rate pair; strict through',m,'weakest',weak);return False
    print('INCONCLUSIVE guard reached; strict through',H+maxextra,'weakest',weak);return False

def main():
    ap=argparse.ArgumentParser();ap.add_argument('paths',nargs='+');ap.add_argument('--maxextra',type=int,default=300);a=ap.parse_args();traces=[]
    for path in a.paths:
        try:traces.append(read(path))
        except (AssertionError,ValueError,KeyError,IndexError) as e:print('invalid',path,repr(e))
    return 0 if gate(traces,a.maxextra) else 2
if __name__=='__main__':raise SystemExit(main())
