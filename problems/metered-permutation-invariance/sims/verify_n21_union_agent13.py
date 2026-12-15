#!/usr/bin/env python3
"""Exact union of old direct n21 and chronology-refined delayed certificates.
Native signed row theorem is an explicit hypothesis, not replayed by this gate.
A124 transport works for any Q in the accepted shifted grid.
"""
from fractions import Fraction as F
from pathlib import Path
import argparse,re
from chronocensus124 import census
ROW=re.compile(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .*')
ROOT=Path(__file__).resolve().parents[1]
def read(path,sgn):
    lines=Path(path).read_text().splitlines()
    cfg=next(x for x in lines if x.startswith('n='))
    p={k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',cfg)}
    n,t,L,K,cap=(p[k] for k in ('n','t','L','K','cap'))
    assert (n,t,p['sign'],p['count'])==(21,10 if sgn==1 else 11,sgn,1)
    shifted='gridQ' in p
    if shifted:
        Q,BS,E=(p[k] for k in ('gridQ','gridBS','gridE'))
        assert Q>1 and BS>=1 and E>=0 and Q*(E+1)<=65535
        assert cap==(2*Q-1)*(1<<(BS+E))
        assert '# mode fullonly=1 shifted-grid=1' in lines
        def grid(v):
            m=abs(v)
            return any(Q*(1<<j)<=m<2*Q*(1<<j) and m%(1<<j)==0
                       for j in range(BS,BS+E+1))
        O,B,QL,C=(p[k] for k in ('old','B','QLOW','CHRONO'))
    else:
        assert cap in (32760,1048448)
        assert p['B']==p['K1']==0 and 'board=2,' in cfg and 'young=0,' in cfg
        O,B,QL,C=2,0,0,0
        def grid(v):
            m=abs(v)
            if cap==32760:return m<=cap
            return m<=cap and (m<8192 or m%(1<<max(0,m.bit_length()-14))==0)
    assert 1<=t<n and 1<=L<=n and 0<=K<=t and 0<=O<=t and 0<=QL<=B<=L and 0<=C<=t
    assert census(n,t,L,K,O,B,QL,C)==(p['full'],p['total']),p
    rows=[];P=1;dots=[];rates={}
    for line in lines:
        if not line.startswith('h '):continue
        row=ROW.fullmatch(line);assert row,line
        h,d,mn,mx,e,a,b=map(int,row.groups())
        assert h==len(rows) and -cap<=mn<=e<=mx<=cap and sgn*mn>0 and sgn*mx>0
        assert b>0 and a>=0 and grid(e)
        # A83 companded reporter initializes min/max at +/-32767. Its
        # biased extrema are conservative and do not enter the rate scan.
        assert (grid(mn) or (not shifted and cap==1048448 and sgn==1 and mn==32767))
        assert (grid(mx) or (not shifted and cap==1048448 and sgn==-1 and mx==-32767))
        if h==0:
            assert (d,e,a,b)==(0,sgn*cap,0,1)
            assert (mx if sgn==1 else mn)==sgn*cap
            if shifted or cap==32760:assert mn==mx==e
        else:
            _,_,lo,hi,_,_,_=rows[-1]
            assert d==max(1,(n*max(abs(lo),abs(hi))+cap-1)//cap)
            if a:
                if not shifted:assert F(a,b)<=n
                else:assert F(a,b)<=n*F(max(abs(lo),abs(hi)),min(abs(lo),abs(hi)))
                rates[h-1]=F(a,b)
            P*=d
        rows.append((h,d,mn,mx,e,a,b));dots.append(F(sgn*e*P,cap))
    assert rows and rates
    if not shifted:
        anchors=[(a,dots[a],rate,a,(a,),str(path)) for a,rate in rates.items()]
    else:
        # Positive-homogeneous transport: c+ = Q/(Q+1), c- = (Q+1)/Q.
        c=F(Q,Q+1) if sgn==1 else F(Q+1,Q)
        bound={}
        for h,rate in sorted(rates.items()):
            v=[]
            if h+t<len(dots):v.append((dots[h+t],(h,)))
            for a,(x,chain) in bound.items():
                v.append((x*(c*rates[a])**(h-a),chain+(h,)))
            if v:bound[h]=(max if sgn==1 else min)(v,key=lambda x:x[0])
        anchors=[(a+t,x,rates[a],a,chain,str(path)) for a,(x,chain) in bound.items()]
    print('trace:',Path(path).name,'rows',len(rows),'full/total',p['full'],p['total'],
          'raw rates:',(max if sgn==1 else min)(rates.values()),'anchored:',len(anchors))
    return dots,anchors
def envelope(T,m,sgn):
    v=[]
    for dots,A in T:
        if m<len(dots):v.append(dots[m])
        v.extend(x*r**(m-h) for h,x,r,*_ in A if h<=m)
    return (max if sgn==1 else min)(v)
def main():
    ap=argparse.ArgumentParser()
    default=ROOT/'im-results'/'count21-agent83'
    extra=ROOT/'im-results'/'count21-agent13'
    ap.add_argument('--lower',nargs='+',type=Path,default=[default/'lower.log',extra/'companded-lower.log'])
    ap.add_argument('--upper',nargs='+',type=Path,default=[default/'upper.log',extra/'companded-upper.log'])
    ap.add_argument('--limit',type=int,default=800)
    ap.add_argument('--expect-prefix',type=int)
    args=ap.parse_args()
    L=[read(p,1) for p in args.lower];U=[read(p,-1) for p in args.upper]
    la=[a for _,A in L for a in A];ua=[a for _,A in U for a in A]
    assert la and ua
    minimum=None;first=12
    # Early strictness 12..23 also proved analytically by A34, but check
    # all of them here, just as the old exact finite union did.
    for m in range(first,args.limit+1):
        for a,x,r,seed,chain,path in la:
            if a>m:continue
            for b,y,s,seed2,chain2,path2 in ua:
                if b<=m and r>=s:
                    R=x*r**(m-a)/(y*s**(m-b))
                    if R>1:
                        print('PERMANENT PASS from',m,'rates',r,s,'ratio>=',R.numerator*10**9//R.denominator,'/10^9')
                        print('anchors',a,seed,chain,path,b,seed2,chain2,path2)
                        assert args.expect_prefix is None or m-1>=args.expect_prefix
                        return 0
        q=envelope(L,m,1)/envelope(U,m,-1)
        if q<=1:
            print('first unseparated',m,'ratio floor(10^9 ratio)',q.numerator*10**9//q.denominator)
            print('strict',first,'..',m-1,'weakest',minimum[1],minimum[0].numerator*10**9//minimum[0].denominator)
            if args.expect_prefix is not None:
                assert m-1==args.expect_prefix
                return 0
            return 2
        if minimum is None or q<minimum[0]:minimum=q,m
    print('strict through limit',args.limit,'no permanent pair')
    assert args.expect_prefix is None or args.expect_prefix<=args.limit
    return 2 if args.expect_prefix is None else 0
if __name__=='__main__':raise SystemExit(main())
