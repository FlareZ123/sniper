#!/usr/bin/env python3
"""Replay the exact n=11..13 extension. Requires Python 3 and a C++17 compiler.
Run without -O or -DNDEBUG. Uses the earlier exact first-stage checker.
"""
from pathlib import Path
import subprocess
import tempfile
from star_finite_agent128 import cases, P, upper


def coupled_upper(p, groups, X, Z, Q):
    sets=[]
    for q,k,lo,hi in groups:
        if not k: continue
        rows=[(a,b,v if q==p+1 else 0,B) for a,b,v,B,R,E in P[p,q]
              if lo<=a<=hi and not(q==p and a>=p-1 and
                                   (R<Q+p-3 or E<Q+p-3))]
        if not rows:return -10**9
        best={}
        for a,b,v,B in rows:best[a,b,v]=max(B,best.get((a,b,v),-10**9))
        sets.append((k,[(a,b,v,B) for (a,b,v),B in best.items()]))
    def val(u,w,lam):
        return u*X+w*Z+p*p*lam+sum(
            k*max(B-u*a-w*b-lam*v for a,b,v,B in rows) for k,rows in sets)
    u=w=lam=0;best=val(u,w,lam)
    for _ in range(8):
        old=best
        best,u=min((val(i,w,lam),i) for i in range(-10,11))
        best,w=min((val(u,i,lam),i) for i in range(-10,11))
        best,lam=min((val(u,w,i),i) for i in range(11))
        if best>=old:break
    return best


def residual(N):
    candidates=list(cases(N));split=checks=0;res=[]
    for p,M,L,S,H,X,A in candidates:
        a=p-1;r=p-2;m=M+p;t=X+a
        assert X>p*p-p+2 and t>a*a
        for S0 in range(S+1):
            K=3*H+2*S0
            if K*t+K*(K+1)//2>H*(2*m+a*a+3)+S0*(m+a*a+2) or K>M-X:
                continue
            for SF in range(S-S0+1):
                SA=S-S0-SF;cap=a*a-p+3
                if SA+SF and 2*X>M+cap:continue
                groups=((a,L,a,a),(p,S0,0,r),(p,SA,a,a),
                        (p,SF,p,p),(p+1,H,0,r))
                lower=A+SF*(SF-1)//2
                if lower>min(upper(p,groups,X,lam) for lam in range(11)):
                    continue
                split+=1
                for Z in range(X,(min(M,M+cap-X) if SA+SF else M)+1):
                    checks+=1
                    if lower<=coupled_upper(p,groups,X,Z,X+Z-M):
                        assert p==4
                        res.append((N,p,M,L,S0,SA,SF,H,X,Z))
    return (len(candidates),split,checks,len(res)),res


if __name__=='__main__':
    expected=[(45,190,1015,151),(30,137,783,96),(22,101,542,29)]
    allres=[]
    for N,want in zip(range(10,13),expected):
        counts,rows=residual(N)
        assert counts==want,(N,counts,want)
        print(N,*counts,flush=True)
        allres.extend(rows)
    with tempfile.TemporaryDirectory() as td:
        td=Path(td);data=td/'residual.txt';exe=td/'star_small'
        data.write_text(''.join(' '.join(map(str,row))+'\n' for row in allres))
        cpp=Path(__file__).with_suffix('.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
        subprocess.run([str(exe),str(data)],check=True)
