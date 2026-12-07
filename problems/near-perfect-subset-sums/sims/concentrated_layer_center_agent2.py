"""Complement-pair refinement and exact t=10 census through p=31."""
from concentrated_layer_agent2 import sieve,layer,patterns
import sys,subprocess

def center_sieve(t,pairs):
    out={}
    for p,rs in pairs.items():
        for r in rs:
            L,W=layer(t,r);T=sum(l*w for l,w in zip(L,W))//p
            idx=[i for i,w in enumerate(W) if w]
            ll=tuple(L[i] for i in idx);ww=tuple(W[i] for i in idx)
            if T%2:continue
            ps=patterns(ll,ww,T)
            even=[a for a in ps if all(x%2==0 for x in a)]
            if not even:continue
            if idx[0]==0:
                zero=[a for a in even if a[0]==2 and a[1]==0]
                nz=[a for a in ps if a[0]==1 and a[1]<=t]
                ec=[a for a in even if a[0]==0 and a[1]<=2*t]
                if not(zero or any(a[1]+b[1]//2<=t for a in nz for b in ec)):continue
            out.setdefault(p,[]).append(r)
    return out

if __name__=='__main__':
    pairs=center_sieve(10,sieve(10))
    print('center pairs',pairs,flush=True)
    assert sum(map(len,pairs.values()))==47
    assert {p:r for p,r in pairs.items() if p>31}=={37:[21],41:[21]}
    if len(sys.argv)>1:
        classes=set()
        for p,rs in pairs.items():
            if p>31:continue
            out=subprocess.check_output([sys.argv[1],'10',str(p),*map(str,rs)],text=True)
            print(out,end='',flush=True)
            for l in out.splitlines():
                if l.startswith('CLASS '):classes.add(tuple(map(int,l.split()[1:])))
        assert len(classes)==18
        print('t=10 classes through p31:',len(classes))
