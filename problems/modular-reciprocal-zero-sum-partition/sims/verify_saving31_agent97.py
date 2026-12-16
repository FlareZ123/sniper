"""Exact replay of the two remaining saving-31 cases (Python stdlib only).
Run with the short.txt and seven-all.txt from A52's census artifact, or
regenerate that census with identical order. Certificate uses that order.
"""
from pathlib import Path
from hashlib import sha256
from collections import Counter
import sys, base64, zlib, struct
N, BASE, M, D = 629, 3697, 10567**3, 10000
CASES = [
    ((0,5,6,7,8,9,13,15,21,23,27,33,34,35,38,39,40,43,45,49,54,58,61,62,65,66,67,69,71,72), 534, 576),
    ((5,7,8,9,13,15,21,23,24,29,30,33,34,35,38,39,40,43,45,47,54,58,61,62,64,68,69,71,72,73), 4940, 245),
]
HASHES = ('6779230175bad88ea05e7d6c8acaf3722f70b36d006356e2a5207dfdd708d64f',
          '15f0ce4bc36b49417700dee1dc46b30502b5b7e7f1197b71e3f854bed5467df2')
def read(path,h):
    data=Path(path).read_bytes(); assert sha256(data).hexdigest()==h
    out=[]
    for line in data.decode().splitlines():
        k,*a=map(int,line.split())
        assert len(a)==k and len(set(a))==k and all(BASE<=x<BASE+N for x in a)
        assert sum(pow(x,-1,M) for x in a)%M==0
        out.append(frozenset(x-BASE for x in a))
    assert len(set(out))==len(out)
    return out

def main():
    S=read(sys.argv[1] if len(sys.argv)>1 else 'short.txt', HASHES[0])
    E=read(sys.argv[2] if len(sys.argv)>2 else 'seven-all.txt', HASHES[1])
    assert Counter(map(len,S))=={5:1,6:76} and len(E)==6304 and all(len(e)==7 for e in E)
    p=Path(__file__).with_name('saving31-weights-agent97.b64')
    raw=zlib.decompress(base64.b64decode(p.read_text())); assert len(raw)==2*6*N
    w=struct.unpack('<'+'H'*(6*N),raw)
    for j,(A,i,k) in enumerate(CASES):
        used=frozenset().union(*(S[a] for a in A)); assert len(used)==sum(len(S[a]) for a in A)
        assert sum(7-len(S[a]) for a in A)==31 and len(A)==30
        ids={a for a,e in enumerate(E) if not used&e}; assert i in ids and k in ids and i!=k
        # All matchings either contain i or omit i. In the latter case,
        # they either contain k or omit k. Inclusion deletes every intersecting edge.
        sub=(ids-{i,k}, {a for a in ids-{i} if not E[a]&E[k]}, {a for a in ids if not E[a]&E[i]})
        needs=(62,61,61)
        for h,(J,n) in enumerate(zip(sub,needs)):
            y=w[(3*j+h)*N:(3*j+h+1)*N]
            assert all(sum(y[v] for v in E[a])>=D for a in J)
            assert sum(y)<D*n
            print(f'case {j+1}, leaf {h+1}: {len(J)} edges, sum {sum(y)}/{D} < {n}')
    print('PASS: all six integer cover leaves; both exceptional short packings excluded')
if __name__=='__main__':main()
