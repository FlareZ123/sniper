#!/usr/bin/env python3
"""Exact directed port-type extension of golden_subdivision_agent30.py."""
from golden_subdivision_agent30 import F,B,S,mul,exp,polygon,check
import base64,zlib,json,sys
from pathlib import Path

def verify(row):
    N=[tuple(n) for n in row['normals']]; assert len(set(N))==len(N)
    assert all(n in N for n in [(-1,0),(1,0),(0,-1),(0,1)])
    s=row['scale'];assert s>0
    d,a,D,b=(row[k] for k in ('d','a','D','b'));assert d>0 and 0<=a<=d and (D==0 or D>=b>=0) and b>=0
    caps=(d,D);bcaps=(a,b);active=[(X,Y) for X in range(2) for Y in range(2) if X+Y<2 or b>0]
    def data(k):return {(X,Y):[F(c,s) for c in row[k][str(X)+str(Y)]] for X,Y in active}
    P,H=data('P'),data('H');zero=[F(0)]*len(N)
    for h in list(P.values())+list(H.values()):assert len(h)==len(N);polygon(N,h)
    def plus(A,C):return [a+c for a,c in zip(A,C)]
    def mix(Y,u,v):return [u*x+v*y for x,y in zip(P[Y,0],P.get((Y,1),zero))]
    checks=[]
    def C(tag,h,o):checks.append((tag,check(N,h,o)))
    # Directed port child: its other original endpoint may already be absent.
    for X,Y in active:
        C(('leaf P',X,Y),zero,P[X,Y]);C(('port',X,Y),H[Y,X],P[X,Y])
    # Directed and root U inputs. For D=0 a common finite cutoff plus tail covers every B class.
    K=0
    if D==0:
        delta=-P[1,0][N.index((-1,0))];assert delta>0
        extra=min(F(0),-P[1,1][N.index((-1,0))])*b if b else F(0)
        rad=min(c/(abs(x)+abs(y)) for k,h in H.items() if k[0]==1 for c,(x,y) in zip(h,N));assert rad>0
        for K in range(1,1000):
            t=F(mul(B,exp(-K*delta-extra))[1],S)
            if 0<t<1 and t/(1-t)<rad:break
        else:raise AssertionError('tail cutoff not found')
    for Y,X in active:
        maxb=bcaps[Y]-(X==1)
        if maxb<0:continue # impossible original incoming type
        limit=caps[Y]-1
        for u in range(K if Y==1 and D==0 else limit+1):
            for v in range(maxb+1):
                if Y==1 and D==0 or u+v<=limit:C(('U child',Y,X,u,v),mix(Y,u,v),H[Y,X])
    for Y in range(2):
        for u in range(K if Y==1 and D==0 else caps[Y]+1):
            for v in range(bcaps[Y]+1):
                if Y==1 and D==0 or u+v<=caps[Y]:C(('U root',Y,u,v),mix(Y,u,v),None)
    C('W zero',zero,None)
    for Y,X in active:
        C(('W single',Y,X),H[Y,X],None)
        if Y<=X:C(('W pair',Y,X),plus(H[Y,X],H[X,Y]),None)
    print('EXACT PASS',d,a,D,b,'K',K,'checks',len(checks),'boundary leaves',sum(n for _,n in checks),flush=True)

if __name__=='__main__':
    data=json.loads(zlib.decompress(base64.b64decode(Path(sys.argv[1]).read_text())))
    for i in (list(map(int,sys.argv[2:])) if len(sys.argv)>2 else range(len(data))):verify(data[i])
