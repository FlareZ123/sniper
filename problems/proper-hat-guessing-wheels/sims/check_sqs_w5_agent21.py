#!/usr/bin/env python3
"""Exact W5 SQS-high exclusion and single-hub diagnostic, no solver dependencies."""
from itertools import combinations, permutations, product

Q = tuple(range(8))
TRIPLES = tuple(combinations(Q, 3))
INDEX = {t: i for i,t in enumerate(TRIPLES)}
VIEWS = tuple(tuple(map(int,s)) for s in (
 '13476','70261','15367','32071','30417','13057','42653','57013',
 '31702','13246','16435','45210','71436','13542','02541','34562',
 '04625','15327','74362','72514','65217','64752','27406','42067','24561'))
COUNTS = [536544,327264,192684,117012,71108,40940,25638,16164,10150,
          6663,4610,3056,1950,1279,835,488,314,183,110,58,29,13,6,2,1]

def xor_system(p):
    inv = [p.index(x) for x in Q]
    return tuple(p[inv[a]^inv[b]^inv[c]] for a,b,c in TRIPLES)

def complete(t,a,b,c):
    return t[INDEX[tuple(sorted((a,b,c)))]]

def main():
    systems = sorted({xor_system(p) for p in permutations(Q)})
    assert len(systems)==30 and systems[0]==xor_system(Q)
    for t in systems:
        for a,b,c in TRIPLES:
            d=complete(t,a,b,c)
            assert d not in (a,b,c)
            assert complete(t,a,b,d)==c and complete(t,a,c,d)==b and complete(t,b,c,d)==a
    candidates = list(product(range(30),repeat=4))
    for w,expected in zip(VIEWS,COUNTS):
        missing=set(Q)-set(w)
        masks = []
        for i in range(5):
            v=[complete(t,w[(i-1)%5],w[i],w[(i+1)%5]) for t in systems]
            masks.append([1<<x if x in missing else 0 for x in v])
        m0,m1,m2,m3,m4=masks
        nxt=[]
        for a,b,c,d in candidates:
            m=m0[0]|m1[a]|m2[b]|m3[c]|m4[d]
            if m & (m-1):nxt.append((a,b,c,d))
        candidates=nxt
        assert len(candidates)==expected, (w,len(candidates),expected)
    assert candidates==[(0,0,0,0)]
    print('30 systems, 810000 tuples, 25 literal views, only common system survives')
    views=set()
    high=0; low_context_counts={}
    for s in range(5):
        for a,b,c in permutations(Q,3):
            w=[a,b,a,b,c];w=tuple(w[s:]+w[:s]);assert w not in views;views.add(w)
            H=set();low=0
            for i in range(5):
                x,y=w[(i-1)%5],w[(i+1)%5]
                if x!=y:H.add(complete(systems[0],x,w[i],y))
                else:
                    low+=1
                    for h in set(Q)-set(w):
                        r=low_context_counts.setdefault((i,h,x),[0]*8)
                        r[w[i]]+=1
            assert low==2 and len(H)==1 and H.isdisjoint(w)
            high+=len(H)
    low_bound=sum(max(v) for v in low_context_counts.values())
    assert (len(views),high,low_bound)==(1680,1680,2800)
    assert high+low_bound<4*len(views)
    print('1680 three-color views; high cover 1680, arbitrary low cover <=2800 <6720 required')
    tables = [
      '3232323443636430060654414114501611542141145202025',
      '3655563366036346600645615511525552242143114214012',
      '2215511403033040303302255512221551166116114030340',
      '4445542444004044455431660060166216116601601252533',
      '1215215523523350450051214200363663310166103044003']
    t=[[int(c) for c in s] for s in tables]
    for row in t:
        assert len(row)==49
        for a,b in product(range(7),repeat=2):
            assert row[7*a+b] not in (a,b)
    total=[0]*6; bad=[0]*6
    for w in product(range(7),repeat=5):
        if any(w[i]==w[(i+1)%5] for i in range(5)):continue
        d=len(set(w));total[d]+=1
        if all(t[i][7*w[(i-1)%5]+w[(i+1)%5]]!=w[i] for i in range(5)):bad[d]+=1
    assert total[3:]==[1050,4200,2520] and bad[3:]==[244,940,504]
    assert sum(bad)==1688
    print('fixed-hub density counterexample: 7770 proper views, 1688 misses')

if __name__=='__main__':main()
