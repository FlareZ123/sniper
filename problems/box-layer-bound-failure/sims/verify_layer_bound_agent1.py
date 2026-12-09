"""Exact developed witnesses, standard library only; Agent 1, 2026-12-02."""
from collections import Counter
from itertools import combinations
from math import comb

DATA = {
15: (3, """351302025143445
243504113053425
453025531432401
122033434054551
444152353002351
215344412030355
130553145224304
530245031453124
533451521344002
343003152255144
410353243541025
043315014542253
531321340405245
125143350534240
412034503124535
504531452103324
034435205121543
105255430442313
051514320543234
345412405315302
425541324300513
054252133354410
514210244530533
221443555310430
330404542525131
352430214435150"""),
16: (2, """2304415423513205
4343325505142120
2411452350233405
5110235450243342
4252145013035324
3025205124153434
2235341442500153
0524333051442512
4254310553324012
4253430320552141
1310504542232543
5145212434323500
5534034513210224
5344153022521430
1223140533240455
3140544203152253
1235442204015335"""),
17: (3, """54213240155433210
00114424553301325
43352201150421543
35351254001440321
50242311014432535
30241403253025154
52034501342520143
51451402203451033
13414005035542132
55043021340245311
15201025404343532
50135451440220332
54533125243002410
01105242533532414
35425300452312401
10104552415423323
14235031421230554
02511213245430354
44323255050141132
05220403311341455
31410041324525530
02355115304231440
54103420534320251
10330240525341541
43052340402511352"""),
}

def developed(b):
    shift, s = DATA[b]
    return [tuple((int(x)+t*shift)%6 for x in row)
            for row in s.splitlines() for t in range(6//shift)]

def check(b):
    rows = developed(b)
    expected = {15: 52, 16: 51, 17: 50}[b]
    assert len(rows)==expected
    q,r=divmod(b,6)
    R=(6-r)*comb(q,2)+r*comb(q+1,2)
    seen=set()
    for row in rows:
        assert len(row)==b and all(0<=x<6 for x in row)
        assert sorted(Counter(row).values()) == [q]*(6-r)+[q+1]*r
        for i,j in combinations(range(b),2):
            if row[i]==row[j]:
                k=(i,j,row[i])
                assert k not in seen
                seen.add(k)
    assert len(seen)==expected*R
    assert 6*comb(b,2)//R == (51 if b==17 else expected)
    if b==17:
        assert all(P+T!=51 or P+3*T!=136
                   for P in range(52) for T in range(52))
    for a in (3,4):
        patterns=[tuple((v>>i)&1 for i in range(a))
                  for v in range(1<<a) if v.bit_count() in ({1,2} if a==3 else {2})]
        assert len(patterns)==6
        binary_seen=set()
        for row in rows:
            for i,j in combinations(range(b),2):
                for u,v in combinations(range(a),2):
                    if patterns[row[i]][u]==patterns[row[i]][v]==patterns[row[j]][u]==patterns[row[j]][v]:
                        k=(u,v,i,j,patterns[row[i]][u])
                        assert k not in binary_seen
                        binary_seen.add(k)
        assert len(binary_seen)==(a-2)*len(seen)
    return b, expected, len(seen), 6*comb(b,2)-len(seen)

if __name__=="__main__":
    for b in sorted(DATA):
        print(*check(b))
