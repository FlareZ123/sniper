"""Exact finite checks for the two-surplus mixed (3,2) theorem (Agent 6)."""
from itertools import permutations, combinations

PROFILES = (
    ((1,5),(2,2),(3,1),(3,1),(1,1),(1,1)),
    ((1,3),(2,2),(3,1),(3,3),(1,1),(1,1)),
    ((1,3),(1,3),(2,2),(3,1),(3,1),(1,1)),
)
# Each endpoint labels six literal overlap slots by 0 (odd) or 1 (even).
WITNESSES = (
    (("000011","000101"),("000011","001100"),("001111","010011")),
    (("000011","001001"),("000101","001100"),("001111","010101")),
    (("000011","000110"),("000011","001000"),("001011","001110")),
)

def parity_edges():
    for weights,edges in zip(PROFILES,WITNESSES):
        assert sum(a for a,b in weights)==sum(b for a,b in weights)==11
        nodes={(3+2*i,2+2*(3-i)) for i in range(4)}
        g={v:set() for v in nodes}
        def counts(w,shore):
            assert len(w)==len(weights) and set(w)<=set("01")
            return tuple(sum(weights[i][shore] for i,x in enumerate(w) if x==j) for j in "01")
        for u,v in edges:
            x,y=counts(u,0),counts(v,0)
            assert x in nodes and y in nodes
            assert counts(u,1)==counts(v,1) and min(counts(u,1))>=2
            g[x].add(y);g[y].add(x)
        seen={next(iter(nodes))}
        while True:
            new=seen|set().union(*(g[x] for x in seen))
            if new==seen:break
            seen=new
        assert seen==nodes
    print("extra parity cores: 3 graphs, 9 literal spanning edges PASS")

CASES = (
    (2,5,1,360,4), (2,6,0,2160,4), (2,6,1,2160,4),
    (3,6,2,2160,5), (3,7,1,35280,15), (3,7,2,15120,5),
)

def check(h,d,a,expected_tested,expected_surviving):
    tested=surviving=0
    subsets={t:list(combinations(range(d),t)) for t in (h,h+1,h+2,h+3)}
    qs=[tuple(i for i in range(h) if mask>>i&1) for mask in range(1,1<<h)]
    qs=[q for q in qs if min(q)>=max(0,a-1)]
    for perm in permutations(range(d)):
        rank={v:i for i,v in enumerate(perm)}
        rights={t:[tuple(sorted(s,key=rank.get)) for s in subsets[t]] for t in subsets}
        for q in qs:
            tested+=1
            if any({s[i+t-h] for i in q}!={r[i+t-h] for i in q}
                   for t in (h+2,h+3) for s,r in zip(subsets[t],rights[t])):
                continue
            wqs={tuple(sorted(r.index(s[i]) for i in q)) for s,r in zip(subsets[h],rights[h])}
            if len(wqs)!=1:continue
            hqs={tuple(sorted(r.index(s[i+1]) for i in q)) for s,r in zip(subsets[h+1],rights[h+1])}
            if len(hqs)!=1:continue
            surviving+=1
            assert any(all(s[i]==r[i] for i in q) for s,r in zip(subsets[h],rights[h])), (h,d,a,q,perm)
            assert any(all(s[i+1]==r[i+1] for i in q) for s,r in zip(subsets[h+1],rights[h+1])), (h,d,a,q,perm)
    assert (tested,surviving)==(expected_tested,expected_surviving)
    print("short interval",h,d,a,"tested",tested,"surviving",surviving,"PASS")

if __name__=="__main__":
    parity_edges()
    for c in CASES:check(*c)
