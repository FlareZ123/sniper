"""Exact PSL2(64) mixed-torus trace-slice certificate; Python stdlib."""
from pathlib import Path
import runpy
V=runpy.run_path(str(Path(__file__).with_name('verify-dual-fold-agent21.py')))
globals().update({k:V[k] for k in ['q','N','m','pack','unpack','mul','det','T']})

def trace(x):
    z=0
    for _ in range(6):
        z^=x;x=m[x][x]
    assert z in (0,1)
    return z

def verify_trace(C):
    h,k=C['h'],C['k'];H=T[::63//h];K=T[::63//k]
    hp={};kp={}
    for r in H:
        a=unpack(r)[0]
        for s in K:
            b=unpack(s)[0];hp[m[a][b]]=a;kp[m[a][b]]=b
    X=C['X'];A={mul(a,x) for a in H for x in X};B=set()
    for y,lam,bit in C['Y']:
        a,b,c,d=unpack(y);kc=kp[c or a];sj=m[kc][kc]
        W=[w for w in range(q) if trace(m[m[lam][sj]][w])==bit];assert len(W)==32
        B.update(mul(mul(y,pack(1,w,0,1)),v) for w in W for v in K)
    assert len(A)==h*len(X) and len(B)==k*32*len(C['Y']) and len(A)*len(B)==N
    seen={mul(a,b) for a in A for b in B};assert len(seen)==N and all(det(x)==1 for x in seen)
    print(len(A),len(B),len(seen),'exact products verified',flush=True)
    return A,B

CERT={"h":7,"k":9,"X":[262145,266241,319489,323585,352257,356353,360449,364545,80320,1189568],"Y":[[263105,14,0],[1313323,1,0],[1313323,1,1],[2360677,29,0],[789502,1,0],[789502,1,1],[1052529,13,0],[525921,60,0],[789630,60,1],[524705,46,0],[2362149,13,0],[1312363,46,1],[233984,14,1]]}
if __name__=='__main__':
    A,B=verify_trace(CERT)
    assert len(A)==70 and len(B)==3744
