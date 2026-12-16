from pathlib import Path
import base64,zlib
for n,fn in [(32,'n32-agent80-constructive.txt'),(38,'n38-agent80.txt')]:
    w=list(zlib.decompress(base64.b64decode((Path(__file__).parent.parent/'im-results'/fn).read_text().strip())))
    assert len(w)==n*(2*n-1)//3
    p=list(range(2*n,0,-1))
    q=[(i+1)//2 for i in p]
    for j in w:
        assert 1<=j<n
        i=2*j-2
        a,b,c,d=p[i:i+4]
        assert a>c and b>c and b>d
        p[i:i+4]=[c,a,d,b]
        q[i+1],q[i+2]=q[i+2],q[i+1]
        q[i:i+2]=sorted(q[i:i+2])
        q[i+2:i+4]=sorted(q[i+2:i+4])
        assert q==[(v+1)//2 for v in p]
    assert p==list(range(1,2*n+1))
    assert q==[i for i in range(1,n+1) for _ in range(2)]
    print("PASS:",n,len(w),"legal swaps, exact distinct-rank and label replay")
