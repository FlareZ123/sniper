#!/usr/bin/env python3
"""Exact trace/census gate for signed phase-bucket and wide Ferrers boards.
Assumes the native common-completion minima and logged extrema are correct.
No inference from floating rates; tests finite bounds and exact invariant tails.
"""
from fractions import Fraction as F
from math import comb,perm
from functools import lru_cache
import argparse,re
Q=6553;BS=6;E=9;CAP=(2*Q-1)<<(BS+E)
PAT=re.compile(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .*')

def on_grid(x):
    m=abs(x)
    return any(Q*(1<<j)<=m<=(2*Q-1)*(1<<j) and m%(1<<j)==0 for j in range(BS,BS+E+1))

@lru_cache(None)
def pattern_count(gs,ell,f):
    if not gs:return int(ell==f==0)
    g=gs[0]
    return sum(comb(ell,r)*perm(g,r)*comb(f,s)*pattern_count(gs[1:],ell-r,f-s)
               for r in range(min(g,ell)+1) for s in range(min(g-r,f)+1))

def phase_census(n,t,L,C,B):
    def board(p,first):
        gs=tuple(sum((first+a)//B==q for a in range(p)) for q in sorted({(first+a)//B for a in range(p)}))
        return sum(comb(C,ell)*comb(L-C,f)*pattern_count(gs,ell,f)
                   for ell in range(min(C,p)+1) for f in range(min(L-C,p-ell)+1) if p-ell-f<=n-L)
    end=((t+B-1)//B)*B
    full=sum(board(t,end+r-t) for r in range(B))
    return full,full+sum(board(p,0) for p in range(t))

def ferrers_census(n,t,L,K,O,B,QLOW):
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
    n,t,L,sgn=(p[k] for k in ('n','t','L','sign'))
    assert p['cap']==CAP and sgn in (-1,1) and 1<=t<n and 1<=L<=n
    if p.get('agephase')==1:
        C,B=p['C'],p['B'];assert 0<=C<=L and 1<=B<=6
        census=phase_census(n,t,L,C,B)
    else:
        K,O=p['K'],p['old'];B,QLOW=p.get('B',0),p.get('QLOW',0)
        assert p['count']==1 and 0<=QLOW<=B<=L and 0<=K<=t and 0<=O<=t
        census=ferrers_census(n,t,L,K,O,B,QLOW)
    assert census==(p['full'],p['total']),(p,census)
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
            if a:assert h-1>=15
        rows.append((h,d,mn,mx,e,a,b))
    P=1;finite=[]
    for h,d,mn,mx,e,a,b in rows:
        if h:P*=d
        finite.append(F(sgn*e*P,CAP))
    anchors=[(h-1+t,finite[h-1+t],F(a,b),h-1,path) for h,d,mn,mx,e,a,b in rows if h>0 and a>0 and h-1+t<len(finite)]
    return p,finite,anchors

def gate(paths):
    traces=[read(x) for x in paths];lower=[x for x in traces if x[0]['sign']==1];upper=[x for x in traces if x[0]['sign']==-1]
    assert lower and upper
    n,t=lower[0][0]['n'],lower[0][0]['t'];assert t+1<n
    assert all(x[0]['n']==n and x[0]['t']==t+(x[0]['sign']==-1) for x in traces)
    la=[a for x in lower for a in x[2]];ua=[a for x in upper for a in x[2]]
    print('best admissible lower/upper rates:',max((x[2] for x in la),default=None),min((x[2] for x in ua),default=None))
    start=2*t+4;end=max(len(x[1]) for x in traces)-1;weak=None
    def bounds(m,ss,aa,sgn):
        v=[x[1][m] for x in ss if m<len(x[1])]+[a*r**(m-h) for h,a,r,_,_ in aa if h<=m]
        return (max(v) if sgn==1 else min(v)) if v else None
    for m in range(start,end+1):
        pairs=[(a*r**(m-h)/(b*q**(m-k)),h,k,r,q,hs,ks,lp,up) for h,a,r,hs,lp in la for k,b,q,ks,up in ua if h<=m and k<=m and r>=q]
        if pairs:
            ratio,h,k,r,q,hs,ks,lp,up=max(pairs)
            if ratio>1:
                print(f'PASS n={n}, {t}->{t+1}; equal m<= {t+1}, strict m={t+2}..{start-1} by A34')
                print(f'finite {start}..{m-1}:',weak,'; permanent from',m,':',ratio)
                print('lower seed/anchor/rate:',hs,h,r,lp,'; upper:',ks,k,q,up)
                return 0
        l,u=bounds(m,lower,la,1),bounds(m,upper,ua,-1)
        if l is None or u is None or l<=u:
            print('INCONCLUSIVE finite bridge at',m,':',l/u if l is not None and u is not None else 'missing bound');return 2
        weak=min(weak,(l/u,m)) if weak else (l/u,m)
    print('INCONCLUSIVE no separated permanent pair through',end,'; strict finite range',start,end,weak);return 2

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('traces',nargs='+');args=ap.parse_args();raise SystemExit(gate(args.traces))
