"""Integer-only replay. Run C++ census with args 1 6, capture stdout/stderr;
python palette_replay_agent35.py census.out census.err. Triple test is independent."""
import itertools as it
import re
import sys
from collections import Counter

A = range(3)
B = range(3,8)
edges = [(sum(1<<j for j in c),4) for c in it.combinations(B,3)]
edges += [((1<<a)+sum(1<<j for j in c),3) for a in A for c in it.combinations(B,2)]
edges += [(7+(1<<b),3) for b in B]
assert len(edges)==45 and sum(w for _,w in edges)==145
m4 = sum((w==4)<<i for i,(_,w) in enumerate(edges))
def W(m): return 3*m.bit_count()+(m&m4).bit_count()
M = [sum((e&s==0 or e&s==e)<<i for i,(e,w) in enumerate(edges)) for s in range(128)]
assert min(map(W,M))==19
hist=Counter(W(x|y|z)+W(x&y&z) for x,y,z in it.combinations(M,3))
assert sum(hist.values())==341376 and min(hist)==38 and hist[38]==30
print('all cut triples:',sum(hist.values()),'min union+intersection:',min(hist),'equality:',hist[38])

def orientable(a,b,c):
    for i,j,k in it.product([0,255],repeat=3):
        x,y,z=a^i,b^j,c^k
        if (((x&~y&z)|(~x&y&~z))&255)==0: return True
    return False

exception5=(15,23,39,71,120)
assert not any(orientable(*t) for t in it.combinations(exception5,3))
certs = {
 (15,23,27,39,71,120): [(3,[1,34,4,8,16]),(4,[7,8,16,32]),(4,[9,18,4,32]),(3,[17,2,4,8,32]),(1,[17,34,4,8]),(4,[33,10,4,16])],
 (15,23,31,39,71,120): [(3,[5,34,8,16]),(4,[7,8,16,32]),(3,[9,6,16,32]),(1,[9,34,4,16]),(4,[17,10,4,32]),(4,[33,18,4,8])],
}
for cuts, groups in certs.items():
    split={24:(8,16),40:(8,32),48:(16,32)}
    count=Counter()
    for e,w in edges:
        sig=sum((e&s==0 or e&s==e)<<i for i,s in enumerate(cuts))
        if sig in split:
            assert all(not orientable(cuts[i],cuts[j],cuts[h]) for i in range(6) if sig>>i&1 for j in range(i+1,6) if sig>>j&1 for h in range(6) if not sig>>h&1)
        if sig:
            for t in split.get(sig,(sig,)): count[t]+=w
    used=Counter()
    assert sum(n for n,_ in groups)==19
    for n,ss in groups:
        full=0
        for s in ss:
            assert not full&s
            full|=s
            used[s]+=n
        assert full==63
    assert used==count, (cuts,used,count)
    print('split certificate PASS',cuts)

if len(sys.argv)==3:
    records=[tuple(map(int,re.findall(r'=(\d+)',l))) for l in open(sys.argv[1]) if l.startswith('k=')]
    expected=[(1,45,3,0),(2,990,15,0),(3,14190,83,0),(4,148995,483,0),(5,1221759,2750,1),(6,8145060,14950,2)]
    assert [(r[0],r[1],r[2],r[-1]) for r in records]==expected,records
    failures=[]
    for line in open(sys.argv[2]):
        if line.startswith('FAIL'):
            failures.append(tuple(map(int,re.search(r'cuts=([0-9,]+)',line)[1].strip(',').split(','))))
    assert Counter(failures)==Counter([exception5,*certs])
    print('minimum-cut palette census and all exceptions PASS')
else:
    print('optional full census log check skipped')
