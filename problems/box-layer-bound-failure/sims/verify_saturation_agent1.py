"""Exact width-18 and Fano certificates; Agent 1, 2026-12-02."""
from collections import Counter
from itertools import combinations
from math import comb

BASE18 = """005544113355224433
440055551133332244
554400335511443322
502343204245101351
231014420501353245
320154231340452150
540514024202315313
013110232504345254
132132514050244053
251053231445200413
402143423001531552
230342155423105104
515203342301154042
324101420553024531
055132044312032514
451532302403524101
025143145123403052
141232045215503430
120332431045150524
343532500140154212
311550243142043502
413254123504510320
133023042424515105
231021313054055442
305351424124215003"""

def check_binary(layers, a, b):
    seen=set()
    for lay in layers:
        assert len(lay)==a and all(len(row)==b for row in lay)
        for u,v in combinations(range(a),2):
            for i,j in combinations(range(b),2):
                e=lay[u][i]
                if e==lay[v][i]==lay[u][j]==lay[v][j]:
                    key=(u,v,i,j,e)
                    assert key not in seen
                    seen.add(key)
    return len(seen)

def check18():
    rows=[tuple((int(x)+t)%6 for x in row) for row in BASE18.splitlines() for t in (0,3)]
    assert len(rows)==50
    seen=set()
    sizes=[Counter() for _ in range(6)]
    for row in rows:
        assert len(row)==18 and set(row)==set(range(6))
        c=Counter(row)
        for x,n in c.items():sizes[x][n]+=1
        for i,j in combinations(range(18),2):
            if row[i]==row[j]:
                k=(i,j,row[i])
                assert k not in seen
                seen.add(k)
    assert len(seen)==6*comb(18,2)==918
    assert all(c=={2:3,3:44,4:3} for c in sizes)
    for a in (3,4):
        bits=[tuple(x>>i&1 for i in range(a)) for x in range(1<<a) if x.bit_count() in ({1,2} if a==3 else {2})]
        lays=[[[bits[c][i] for c in row] for i in range(a)] for row in rows]
        assert check_binary(lays,a,18)==(a-2)*918
    print("width18",len(rows),len(seen),"PASS")

def check77():
    D={0,1,3}
    lays=[]
    for u in (1,2,4):
        for t in range(7):
            A=[[int(((pow(u,-1,7)*(j-t)-i)%7) in D) for j in range(7)] for i in range(7)]
            lays.append(A)
            lays.append([[1-x for x in row] for row in A])
    assert len(lays)==42
    assert check_binary(lays,7,7)==882
    print("7x7",len(lays),882,"PASS")

def check59_510():
    C={tuple(sorted((i,(i+1)%5))) for i in range(5)}
    pairs=list(combinations(range(5),2))
    cols=[tuple(int((i in e)==(e in C)) for i in range(5)) for e in pairs]
    for b in (9,10):
        counts=[sum(cols[j][u]==cols[j][v]==e for j in range(b)) for u,v in pairs for e in (0,1)]
        assert sum(comb(n,2) for n in counts)=={9:16,10:20}[b]
    print("5x9 and 5x10 rectangle minima PASS")

if __name__=="__main__":
    check18()
    check77()
    check59_510()
