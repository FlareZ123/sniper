"""Independent exact infeasibility checker; Python standard library only."""
from itertools import combinations

# p : required-adjacency pairs (1-based positions within the pattern)
PATTERNS = {
    '34251': ('23','14'), '35241': ('23','14'), '41532': ('24','13'),
    '42351': ('23','13'), '43251': ('24','23'), '43521': ('24','13'),
    '45132': ('24','13'), '45231': ('24','13'), '45312': ('23','14'),
    '45321': ('24','14'), '51342': ('23','14'), '51432': ('23','13'),
    '52341': ('24','14'), '52431': ('24','13'), '53142': ('24','13'),
    '53241': ('14','13'), '53412': ('23','13'), '54231': ('24','14'),
    '54312': ('24','23'), '54321': ('24','13'),
}
MASKS = ('12','13','14','23','24','34')
WORDS = (
    '472893156', '7364521', '673892451', '5364271',
    '263589741', '752419836', '654213', '453162', '564312',
    '28745613', '548613927', '6724351', '687214359', '712548936',
    '62713584', '61278354', '415632', '487216953', '6134572',
    '6174352', '81634527', '614352', '612453',
)
# The explicit RHS is checked rather than trusted.
TARGET = (1,3,11,3,3,1,2,1,4,5,1,5,1,2,0,2,1,2,1,5,4,2,1)
PATS = tuple(PATTERNS)

def count_table(w):
    out = {p: [0]*6 for p in PATS}
    for I in combinations(range(len(w)),5):
        u = [w[i] for i in I]
        p = ''.join(str(1+sum(y<x for y in u)) for x in u)
        if p not in out:
            continue
        adj = {str(j+1) for j in range(4) if I[j+1]==I[j]+1}
        for k,m in enumerate(MASKS):
            if set(m)<=adj:
                out[p][k]+=1
    return tuple(tuple(out[p]) for p in PATS)

rows=[]
for w,t in zip(WORDS,TARGET):
    assert sorted(w)==list(map(str,range(1,len(w)+1)))
    row=count_table(w)
    doubled=sum(row[i][MASKS.index(m)] for i,p in enumerate(PATS) for m in PATTERNS[p])
    assert doubled==2*t, (w,doubled,t)
    rows.append((row,t))

nodes=0
prunes=0
def feasible(domains):
    """Exhaustive branch-and-propagate. No floating-point arithmetic."""
    global nodes,prunes
    nodes+=1
    D=[set(s) for s in domains]
    while True:
        changed=False
        for row,t in rows:
            low=[min(row[i][k] for k in s) for i,s in enumerate(D)]
            high=[max(row[i][k] for k in s) for i,s in enumerate(D)]
            L,H=sum(low),sum(high)
            if not L<=t<=H:
                return False
            for i,s in enumerate(D):
                allowed={k for k in s if L-low[i]+row[i][k]<=t<=H-high[i]+row[i][k]}
                if allowed!=s:
                    prunes+=len(s)-len(allowed)
                    D[i]=allowed;changed=True
                    if not allowed:
                        return False
        if not changed: break
    if all(len(s)==1 for s in D):
        return all(sum(row[i][next(iter(s))] for i,s in enumerate(D))==t for row,t in rows)
    i=min((i for i,s in enumerate(D) if len(s)>1),key=lambda i:(len(D[i]),i))
    for k in sorted(D[i]):
        E=[set(s) for s in D];E[i]={k}
        if feasible(E):return True
    return False

assert not feasible([set(range(6)) for _ in PATS])
print(f'PASS: {len(WORDS)} words, {len(PATS)} choice groups, {nodes} branch nodes, {prunes} eliminated domain choices; no integer representation')
