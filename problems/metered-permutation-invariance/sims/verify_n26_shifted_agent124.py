#!/usr/bin/env python3
"""Exact arithmetic gate for n=26, adjacent meters 10,11. No floating point."""
from fractions import Fraction as F
import re,sys
CAP=429473792
PAT=re.compile(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .*')

def on_grid(x):
    m=abs(x)
    return any(13107*(1<<j)<=m<=26213*(1<<j) and m%(1<<j)==0 for j in range(10,15))

def read(path,t,L,sgn,full,total):
    lines=open(path,encoding='utf-8').read().splitlines()
    pars=dict(re.findall(r'(\w+)=(-?\d+)',lines[0]))
    want=dict(n=26,t=t,L=L,K=4,old=2,count=1,sign=sgn,cap=CAP,full=full,total=total)
    for key,v in want.items(): assert int(pars[key])==v,(key,pars.get(key),v)
    assert int(pars.get('B','0'))==int(pars.get('QLOW','0'))==0
    rows=[]
    for line in lines[1:]:
        if line.startswith('#') or not line: continue
        m=PAT.fullmatch(line)
        cols=m.groups() if m else line.split()
        assert len(cols)==7,line
        h,d,mn,mx,e,a,b=map(int,cols)
        if h>56:break
        assert h==len(rows),(path,h)
        assert -CAP<=mn<=e<=mx<=CAP and sgn*mn>0 and sgn*mx>0
        assert all(map(on_grid,(mn,mx,e)))
        assert b>0 and a>=0
        if h==0:
            assert (d,mn,mx,e,a,b)==(0,sgn*CAP,sgn*CAP,sgn*CAP,0,1)
        else:
            _,_,lo,hi,_,_,_=rows[-1]
            assert d==max(1,(26*max(abs(lo),abs(hi))+CAP-1)//CAP)
            assert (a>0)==(h>=16 and (h-1)%5==0)
        rows.append((h,d,mn,mx,e,a,b))
    assert len(rows)==57
    P=1;bounds=[]
    for h,d,mn,mx,e,a,b in rows:
        if h:P*=d
        bounds.append(F(sgn*e*P,CAP))
    return bounds,F(rows[46][-2],rows[46][-1])

def main(lower,upper):
    lo,r=read(lower,10,12,1,617239381,837716891)
    hi,s=read(upper,11,11,-1,730699042,1072422908)
    assert r==F(231331,9135) and s==F(230697,9112)
    assert r>s>0
    q,m=min((lo[m]/hi[m],m) for m in range(24,56))
    assert q==F(25455,24577) and m==24 and q>1
    # Raw rate in row 46 is for seed 45, on full queues only.
    # Its first empty anchor is seed + meter: 55 for lower, 56 for upper.
    anchor=lo[55]*r/hi[56]
    assert anchor==F(1270469852,1205946875) and anchor>1
    print('PASS n=26, t=10->11: all m>=24')
    print('finite 24..55:',q,'at',m,'; tail from 56:',anchor,'; rates:',r,s)
    print('m<=11 equal directly; m=12..23 strict by A34 reverse containment + witness (not a numerical claim).')

if __name__=='__main__':
    assert len(sys.argv)==3
    main(*sys.argv[1:])
