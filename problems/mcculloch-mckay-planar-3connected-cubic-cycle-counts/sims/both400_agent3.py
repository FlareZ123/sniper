"""Exact two-variable boundary-digit certificate, standard library only."""
import gzip,base64,hashlib
from pathlib import Path
from itertools import product
from two_chain96 import check_map
from density400_agent3 import T,U,L0
PAIR=((70,70),(98,70),(90,76),(70,82),(98,76),(90,78),(98,78),
      (82,82),(86,82),(70,86),(82,86),(66,90),(86,86),(70,90),
      (90,86),(70,92),(98,86),(82,90),(86,90),(90,90),(82,92),
      (86,92),(98,90),(82,94),(102,90),(86,94),(98,92),(90,94),
      (98,94),(82,98),(90,98),(86,99),(98,98),(98,99),(90,102),
      (98,102),(82,106),(98,104),(98,106))
G=61693438
W=25584887940

def main():
    raw=gzip.decompress(base64.b64decode(b''.join(
        Path(__file__).with_name(f'both400-witnesses-{i}.b64').read_bytes()
        for i in (1,2))))
    assert hashlib.sha256(raw).hexdigest()=='7137ea7886df608e94e06fc33bbfe9ba67e46d705f320f8cb71a2345c9008139'
    D={b:{} for b in set(x for p in PAIR for x in p)}
    rows=raw.decode('ascii').splitlines()
    assert len(rows)==486
    for line in rows:
        b,d,g,r,v,p,z,rot=line.split()
        b,d,g,r,v,p,z=map(int,(b,d,g,r,v,p,z))
        assert b in D and 0<=d<=2000 and 0<=g<=500
        assert r!=v and 0<=p<=2 and 0<=z<=2 and len(rot)==72
        assert d not in D[b]
        check_map(400,b,d,g,rot,r,v,p,2-z)
        D[b][d]=g
    for b,c in PAIR:
        v=sorted({9*d+2*e for d,e in product(D[b],D[c])})
        first=0; span=0
        for j in range(1,len(v)):
            if v[j]-v[j-1]>2:first=j
            span=max(span,v[j]-v[first])
        assert span>=830
        print('pair',b,c,'secondary span',span)
    V=[2*b+9*c for b,c in PAIR]
    assert len(V)==39 and V==sorted(set(V))
    assert V[-1]-V[0]==380
    assert min(V[i+1]-V[i] for i in range(len(V)-1))==1
    assert all(66<=x<=106 for p in PAIR for x in p)
    assert 9*U-2*T==14 and 14*399+9*106-2*66<=17*399
    assert G==2*(T+1)+2000*17+9000 and W==830*T-2000*17-9000
    assert G<=9*(L0+1) and W>=400*G
    # h=400^(n-1-first_difference), k=400^n, h<=k/400.
    # 399*DeltaV>=19*h; |Delta t|,|Delta u|<=41*h.
    # Bound errors conservatively by 17*41*k*h and 9*41^2*k*h.
    assert 19*T-399*(17*41+9*41**2)>=399*1000000
    print('PASS 486 literal macros, 39 boundary digit pairs, overlap and separation')
if __name__=='__main__':main()
