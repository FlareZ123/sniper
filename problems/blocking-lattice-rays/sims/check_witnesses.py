from collections import Counter
from pathlib import Path
from math import gcd
import json

def verify(n, oriented, segments):
    grid={(x,y) for x in range(n) for y in range(n)}
    out=Counter(); inc=Counter(); deg=Counter(); seen=set(); interior=set()
    for p,q in segments:
        p,q=tuple(p),tuple(q)
        assert p in grid and q in grid and p!=q
        dx,dy=q[0]-p[0],q[1]-p[1]
        g=gcd(dx,dy); a,b=dx//g,dy//g
        if not oriented and (a<0 or a==0 and b<0):
            a,b=-a,-b
        assert (a,b) not in seen
        seen.add((a,b))
        out[p]+=1; inc[q]+=1; deg[p]+=1; deg[q]+=1
        interior.update((p[0]+j*dx//g,p[1]+j*dy//g) for j in range(1,g))
    lights=set(deg)
    assert not (lights & interior) and lights|interior==grid
    if oriented:
        assert set(out)==set(inc)==lights
        assert all(out[v]==inc[v]==1 for v in lights)
    else:
        assert all(deg[v]==2 for v in lights)
    assert len(lights)==len(segments)
    return len(lights)

if __name__=="__main__":
    for w in json.loads(Path(__file__).with_name("witnesses.json").read_text()):
        print(w["n"],w["oriented"],verify(**w))
