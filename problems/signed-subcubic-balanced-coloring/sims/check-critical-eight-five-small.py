"""Exact critical-class census for the companion signed (8,5) theorem."""
from pathlib import Path
from runpy import run_path
D=run_path(str(Path(__file__).with_name("check-eight-five-small.py")))
globals().update({k:v for k,v in D.items() if not k.startswith("__")})

def cover32(n,allowed):
    good=set(allowed);full=(1<<n)-1
    cuts=tuple(full^m for m in allowed if all((m|(1<<i)) not in good for i in verts(full^m)))
    for a in cuts:
        for b in cuts:
            if a&b:continue
            for c in cuts:
                if not ((a|b)&c):return tuple(full^m for m in (a,b,c))
    return None

def verify32(G,label,sig,cert):
    assert cert is not None and len(cert)==3
    assert all(verify_balanced(G,label,sig,m) for m in cert)
    assert all(sum((m>>v)&1 for m in cert)>=2 for v in range(len(G)))

def census():
    graphs=[(0,)];total=pass32=excluded_count=deletions=0
    exceptions=[];stats=[]
    for n in range(1,10):
        if n>1:graphs=extend_graphs(graphs)
        passed=bad=exc=0
        if n>=3:
            for G in graphs:
                if not bridgeless(G):continue
                chords,label,cs=sign_data(G)
                for sig in range(1<<len(chords)):
                    total+=1
                    al=balanced_masks(n,cs,sig)
                    if excluded(G,label,sig):
                        exc+=1;excluded_count+=1;continue
                    cert=cover32(n,al)
                    if cert is not None:
                        verify32(G,label,sig,cert)
                        passed+=1;pass32+=1
                        continue
                    bad+=1
                    assert n==8 and all(a.bit_count()==3 for a in G)
                    assert max(m.bit_count() for m in al)==5
                    cert85=exact_cover(n,al)
                    assert cert85 is not None and len(cert85)==8
                    assert all(verify_balanced(G,label,sig,m) for m in cert85)
                    assert all(sum((m>>v)&1 for m in cert85)>=5 for v in range(n))
                    E=tuple(edges(G))
                    neg=tuple((u,v) for u,v in E if (label[u][v]&sig).bit_count()%2)
                    exceptions.append((E,neg))
                    for u,v in E:
                        g=list(G);g[u]^=1<<v;g[v]^=1<<u;g=tuple(g)
                        allowed=[m for m in range(1<<n) if verify_balanced(g,label,sig,m)]
                        verify32(g,label,sig,cover32(n,allowed))
                        deletions+=1
        stats.append((n,passed,bad,exc))
    assert stats==[(1,0,0,0),(2,0,0,0),(3,2,0,0),(4,13,0,1),(5,17,0,1),(6,78,0,0),(7,154,0,0),(8,615,3,0),(9,1742,0,0)]
    assert (total,pass32,excluded_count,deletions)==(2626,2621,2,36)
    expected=[
      (((0,1),(0,2),(0,4),(1,3),(1,7),(2,4),(2,6),(3,5),(3,6),(4,7),(5,6),(5,7)),((1,7),(2,4),(3,6))),
      (((0,1),(0,2),(0,4),(1,3),(1,7),(2,4),(2,6),(3,5),(3,7),(4,6),(5,6),(5,7)),((1,3),(1,7),(2,4),(3,7))),
      (((0,1),(0,2),(0,3),(1,4),(1,6),(2,4),(2,7),(3,6),(3,7),(4,5),(5,6),(5,7)),((1,4),(1,6),(2,7),(5,6)))
    ]
    assert sorted(exceptions)==sorted(expected)
    print("order, (3,2) passes, critical, excluded:",stats)
    for E,neg in exceptions:print("edges:",E,"negative:",neg)
    print("PASS:",pass32,"(3,2) classes;",len(exceptions),"critical 8/5 classes;",deletions,"edge deletions.")

if __name__=="__main__":census()
