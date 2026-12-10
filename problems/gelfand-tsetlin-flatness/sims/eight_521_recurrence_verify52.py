#!/usr/bin/env python3
"""Replay the eight-mark (5,2,1) moving-pivot relation exactly.
Requires nonhook8_verify52.py and NumPy; all certificate sums use Python ints.
"""
import collections as co, math
import numpy as np
from nonhook8_verify52 import character_rows, full_groups, localpart

CERTS = [
 (86993760,[(0,2173864),(1,-42765518),(2,-23316391),(3,23609824),(5,-48971743),(6,-7359210),(8,88502820),(11,75550500),(14,37074315),(15,47253160),(21,-97498205),(30,21627840),(38,-27047240),(45,44123240),(2469,-240512160),(2815,-81876480),(3356,1073016000),(19445,-297588480),(21678,55863360),(26174,1069491360)]),
 (224577256560,[(0,-688122223),(366,8403600564),(998,41384942484),(4097,-80513971596),(6471,-50893175220),(9428,30082042800),(12758,-3942165360),(14298,-99746436144),(15250,-80010805584),(15984,20357034280),(16411,-30625125036),(18374,-28410884352),(18842,53950349328),(19593,-65807753088),(22719,-94992168504),(26219,84334410300),(31110,26026485606),(32143,53162617536),(32808,24864617280),(35991,123404033064)])
]

def main():
    one=(1,0,0)
    arcs=[one]*5+[(2,0,0),(1,1,0),(1,0,1)]
    def gx(i):return tuple(sorted([one]*4+[(1+i,1,0),(4-i,0,1)]))
    def gc(i):return tuple(sorted([one]*4+[(i,0,0),(5-i,1,1)]))
    target={gx(0):1,gx(1):-2,gx(2):1,gc(3):-1,gc(2):2}
    rows=character_rows((5,2,1),{t for d,c in CERTS for t,w in c})
    keys,ids=full_groups(arcs)
    assert all(v in keys for v in target)
    for den,cert in CERTS:
        out=co.Counter()
        for t,w in cert:
            r=np.zeros(len(keys),np.int64);np.add.at(r,ids,rows[t])
            for i,a in enumerate(r):
                if a:out[keys[i]]+=int(a)*w
        kept={v:c for v,c in out.items() if c and len(v)>=6 and not(len(v)==6 and v.count(one)>=5)}
        assert kept=={v:c*den for v,c in target.items()}
        print('PASS projected integer identity',den,'weighted rows',len(cert),'discarded terms',sum(c!=0 for c in out.values())-len(kept))
    g=math.gcd(*(d for d,c in CERTS));assert localpart(g)==1
    print('PASS localized gcd',g)

# Exact integer row witnesses for the alternating relation. Each row is
# ((eight affine arcs, unmarked affine parts, tau index), integer weight).
ODD_DATA = (
    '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'
    '3/8Glg6i4iozAAA='
)

def alternating():
    import base64,gzip,json
    certs=json.loads(gzip.decompress(base64.b64decode(ODD_DATA)))
    one=(1,0,0);two=(2,0,0)
    target={tuple(sorted([two]*3+[(1,1,0),(3,0,1)])):1,
            tuple(sorted([two]*3+[(2,1,0),(2,0,1)])):1,
            tuple(sorted([two]*4+[(2,1,1)])):-1}
    rows=character_rows((5,2,1),{t for den,cert in certs for (ar,rho,t),w in cert})
    for den,cert in certs:
        out=co.Counter()
        for (ar,rho,t),w in cert:
            ar=tuple(map(tuple,ar));rho=tuple(map(tuple,rho))
            assert len(ar)==8 and all(a[0]>=1 and min(a)>=0 and len(a)==3 for a in ar+rho)
            assert tuple(map(sum,zip(*(ar+rho))))==(10,1,1)
            keys,ids=full_groups(ar)
            r=np.zeros(len(keys),np.int64);np.add.at(r,ids,rows[t])
            for i,a in enumerate(r):
                if a:out[tuple(sorted(keys[i]+rho))]+=int(a)*w
        kept={v:c for v,c in out.items() if c and len(v)>=5 and not(len(v)==5 and one in v)}
        assert kept=={v:c*den for v,c in target.items()}
        print('PASS alternating integer identity',den,'weighted rows',len(cert),'discarded terms',sum(c!=0 for c in out.values())-len(kept))
    g=math.gcd(*(d for d,c in certs));assert localpart(g)==1
    print('PASS localized alternating gcd',g)

if __name__=='__main__':
    main();alternating()
