"""Replay the literal certificates without a solver or third-party dependency."""
import base64
import hashlib
from pathlib import Path
import zlib

def verify(n, length, digest, payload):
    w = zlib.decompress(base64.b64decode(payload, validate=True))
    assert hashlib.sha256(w).hexdigest() == digest
    assert 3 * length == n * (2*n-1) and len(w) == length
    assert list(w[:n-1]) == list(range(1,n))
    board = [(i,i) for i in range(n,0,-1)]
    ranks = list(range(2*n,0,-1))
    for j in w:
        assert 1 <= j < n
        a,b = board[j-1]
        c,d = board[j]
        assert a>=c and b>=d and b>c
        assert not (a==b==j or c==d==j+1)
        assert (a!=c or a==j) and (b!=d or b==j+1)
        board[j-1],board[j] = (c,a),(d,b)
        i=2*j-2
        a,b,c,d=ranks[i:i+4]
        assert a>c and b>c and b>d
        ranks[i:i+4]=[c,a,d,b]
    assert board==[(i,i) for i in range(1,n+1)]
    assert ranks==list(range(1,2*n+1))
    print("PASS",n,length,"full sweep prefix, clean moves, rank reversal")
    return n

if __name__=="__main__":
    p=Path(__file__).resolve().parents[1]/"im-results"/"agent80-double-certificates.txt"
    sizes=[]
    for line in p.read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            n,length,digest,payload=line.split()
            sizes.append(verify(int(n),int(length),digest,payload))
    assert sorted(sizes)==[48,60,72,84,96,120]
