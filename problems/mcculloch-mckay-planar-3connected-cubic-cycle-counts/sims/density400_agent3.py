"""Exact boundary-digit certificate (standard library).
Each compressed ASCII row is beta delta gamma root slot small_input
omitted_output rotation; omitted_output is a neighbor INDEX, not pair index.
"""
import base64, gzip, hashlib
from pathlib import Path
from itertools import product
from three_chain96 import decode, counts, SEEDS
from two_chain96 import PREP, check_map

T=30825218
U=6850050
B=(66,70,82,86,90,98,102)
G=61655210
W=25584926168
L0=6863060

def load():
    raw=gzip.decompress(base64.b64decode(Path(__file__).with_name(
        'density400-witnesses.txt.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()=='c1ac090abb8945d10e5e1cf0f2aa1b35a654938ef8f59f7e8efca5b51a3ca4b9'
    rows=raw.decode('ascii').splitlines()
    assert len(rows)==180
    D={b:{} for b in B}
    for line in rows:
        b,d,g,r,v,p,z,rot=line.split()
        b,d,g,r,v,p,z=map(int,(b,d,g,r,v,p,z))
        assert b in B and 810<=d<=998 and 137<=g<=235
        assert r!=v and 0<=p<=2 and 0<=z<=2 and len(rot)==72
        assert d not in D[b]
        check_map(400,b,d,g,rot,r,v,p,2-z)
        D[b][d]=g
    return D

def main():
    D=load()
    for b in B:
        vals={9*d+2*e:(d,e) for d,e in product(D[b],D[90])}
        v=sorted(vals)
        blocks=[[v[0]]]
        for x in v[1:]:
            if x-blocks[-1][-1]>2:
                blocks.append([])
            blocks[-1].append(x)
        best=max(blocks,key=lambda x:x[-1]-x[0])
        assert best[-1]-best[0]>=830
        print('beta',b,'left choices',len(D[b]),'right',len(D[90]),
              'block',best[0],best[-1],'span',best[-1]-best[0])
    for row in PREP:
        check_map(*row)
    for t,d,s,r in SEEDS[:2]:
        a=counts(decode(s),r)
        assert sorted(b for c,b in a[:3])==[t,2*t,2*t] and a[3]==(0,d)
    pre={a:b for a,b,*_ in PREP}
    def seed(t,steps):
        for a in steps:
            t=a*t+pre[a]
        return t
    assert (seed(7,[9,9,8,9,9,9,9]),seed(4,[8,5,5,5,8,5,5,8]))==(T,U)
    assert 9*U-2*T==14
    assert max(B)<399 and min(B)>=0
    assert 0<=810-2*max(B)<=810-2*min(B)<=678
    assert 14*399+678<=16*399
    assert G==2*(T+1)+188*16+1764
    assert W==830*T-188*16-1764
    assert G<=9*(L0+1) and W>=400*G
    assert 5796*40**3-510>=39*L0
    print('PASS 180 literal 24-vertex macros, seven digit fibers, seed preparation, overlap constants')
if __name__=='__main__':main()
