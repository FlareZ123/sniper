#!/usr/bin/env python3
"""Exact signed full-only shifted-grid certificates, including adaptive/saturated boards.
The arithmetic gate assumes each native row is the proved common-completion minimum.
It checks the independent state census, all scalar trace fields, and a permanent pair.
"""
from fractions import Fraction as F
from math import comb,perm
import argparse,re
Q=6553;BS=6;E=9;CAP=(2*Q-1)<<(BS+E)
PAT=re.compile(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .*')

def on_grid(x):
    m=abs(x)
    return any(Q*(1<<j)<=m<=(2*Q-1)*(1<<j) and m%(1<<j)==0 for j in range(BS,BS+E+1))

def census(n,t,L,K,O,B,QLOW):
    G=n-L;N=1<<L;bits=[m.bit_count() for m in range(N)]
    d=[min(b,K+int(B>0 and (m&((1<<B)-1)).bit_count()>=K+1 and m&((1<<QLOW)-1)==(1<<QLOW)-1)) if b<=t else 0 for m,b in enumerate(bits)]
    for z in sorted(range(N),key=bits.__getitem__,reverse=True):
        if bits[z]>t:continue
        a=z
        while a:
            y=a&-a;a-=y;m=z^y;r=(m&(y-1)).bit_count()
            d[m]=max(d[m],d[z]-int(r<d[z]))
    def falling(a,j):return perm(a,j) if 0<=j<=a else 0
    full=total=0
    for m,b in enumerate(bits):
        if b>t:continue
        k=d[m];o=min(b,O)
        p=sum(comb(k,j)*falling(o,j)*falling(b-o,k-j)*falling(b-k,o-j) for j in range(min(k,o)+1))
        if t-b<=G:full+=comb(t,b)*p
        total+=sum(comb(q,b) for q in range(b,min(t,b+G)+1))*p
    return full,total

def read(path):
    lines=open(path,encoding='utf-8').read().splitlines();p={k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',lines[0])}
    n,t,L,K,O,sgn=(p[k] for k in ('n','t','L','K','old','sign'))
    B,QLOW=p.get('B',0),p.get('QLOW',0)
    assert p['count']==1 and p['cap']==CAP and sgn in (-1,1)
    assert 1<=t<n and 1<=L<=n and 0<=QLOW<=B<=L and 0<=K<=t and 0<=O<=t
    assert census(n,t,L,K,O,B,QLOW)==(p['full'],p['total']),p
    rows=[]
    for line in lines[1:]:
        if line.startswith('#') or not line:continue
        m=PAT.fullmatch(line);cols=m.groups() if m else line.split();assert len(cols)==7,line
        h,d,mn,mx,e,a,b=map(int,cols);assert h==len(rows)
        assert -CAP<=mn<=e<=mx<=CAP and sgn*mn>0 and sgn*mx>0 and all(map(on_grid,(mn,mx,e)))
        assert b>0 and a>=0
        if h==0:assert (d,mn,mx,e,a,b)==(0,sgn*CAP,sgn*CAP,sgn*CAP,0,1)
        else:
            _,_,lo,hi,_,_,_=rows[-1];assert d==max(1,(n*max(abs(lo),abs(hi))+CAP-1)//CAP)
        rows.append((h,d,mn,mx,e,a,b))
    P=1;finite=[]
    for h,d,mn,mx,e,a,b in rows:
        if h:P*=d
        finite.append(F(sgn*e*P,CAP))
    anchors=[(h-1+t,finite[h-1+t],F(a,b),h-1) for h,d,mn,mx,e,a,b in rows if h>0 and a>0 and h-1+t<len(finite)]
    return p,finite,anchors

def main():
    ap=argparse.ArgumentParser();ap.add_argument('lower');ap.add_argument('upper');ap.add_argument('--lower-seed',type=int);ap.add_argument('--upper-seed',type=int);args=ap.parse_args()
    lp,l,la=read(args.lower);up,u,ua=read(args.upper)
    n,t,s=lp['n'],lp['t'],up['t'];assert up['n']==n and lp['sign']==1 and up['sign']==-1 and s==t+1 and n>s
    start=t+s+3;H=min(len(l),len(u))-1
    if args.lower_seed is not None:la=[x for x in la if x[3]==args.lower_seed]
    if args.upper_seed is not None:ua=[x for x in ua if x[3]==args.upper_seed]
    assert la and ua,'no admissible delayed anchor'
    print('best admissible lower/upper rates:',max(x[2] for x in la),min(x[2] for x in ua))
    for m in range(start,H+1):
        pairs=[(a*r**(m-h)/(b*q**(m-k)),h,k,r,q,hs,ks) for h,a,r,hs in la for k,b,q,ks in ua if h<=m and k<=m and r>=q]
        if pairs:
            ratio,h,k,r,q,hs,ks=max(pairs)
            if ratio>1:
                finite=min((l[j]/u[j],j) for j in range(start,m)) if m>start else None
                print(f'PASS n={n}, {t}->{s}; equal m<= {t+1}, strict m={t+2}..{start-1} by A34')
                print(f'finite {start}..{m-1}:',finite,'; permanent from',m,':',ratio)
                print('lower seed/anchor/rate:',hs,h,r,'; upper:',ks,k,q)
                return 0
        if l[m]<=u[m]:
            print('INCONCLUSIVE direct finite bridge at',m,':',l[m]/u[m]);return 2
    print('INCONCLUSIVE no separated permanent pair through',H);return 2

if __name__=='__main__':raise SystemExit(main())
