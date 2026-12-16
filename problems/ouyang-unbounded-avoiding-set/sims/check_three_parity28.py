"""Check actual cyclic matching witnesses, independently of local reward in Lean."""
from pathlib import Path
import re
def verify(a,b,w,expected):
    n=len(w)
    A={i for i,c in enumerate(w) if c=="1"}
    F=[0,a,b]
    V=set()
    pri={}
    for i in range(n):
        hits=[(i+f)%n for f in F if (i+f)%n in A]
        if len(hits)==0:
            V.add(i)
        elif len(hits)==1:
            pri.setdefault(hits[0],i)
    V.update(pri.values())
    E=[(x,v) for x in A for v in V if (x-v)%n in F]
    assert len({x for x,v in E})==len(E)==len({v for x,v in E})
    assert len(A)+len(V)==expected,(n,len(A)+len(V),expected)
    return A,V
def main():
    source=Path(__file__).with_name("ThreeParity28.lean").read_text()
    rows=[]
    for a,b,st,n,score,w in re.findall(r': cert (\d+) (\d+) (\d+) (\d+) (\d+) "([01]+)"',source):
        a,b,st,n,score=map(int,(a,b,st,n,score))
        assert len(w)==n
        verify(a,b,w,score)
        rows.append((a,b,st,n,score,w))
        print("PASS",a,b,n,score)
    assert len(rows)==11
    periods={(a,b,st):(n,score,w) for a,b,st,n,score,w in rows if 9*n==8*score}
    for a,b,st,n,score,w in rows:
        L,V,P=periods[a,b,st]
        for j in range(5):
            verify(a,b,w+P*j,score+V*j)
    print("PASS all 55 concatenation witnesses")
if __name__=="__main__":
    main()
