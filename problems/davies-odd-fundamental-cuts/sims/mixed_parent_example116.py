"""Exact witnesses and finite rank check for one-low-parent deficient routing.
Run with Python 3; no dependencies beyond the standard library.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product

PORTS = [(0,1,8),(0,2,8),(0,2,9),(1,3,8),(1,3,9),(2,4,9),(2,4,10),(2,6,11),
         (4,5,13),(4,5,10),(4,5,14),(4,5,12),(0,1,11),(0,3,12),(0,3,11),(0,3,14),
         (1,3,13),(6,7,14),(6,7,13),(6,7,10),(6,7,12)]
ORDER = [7,12,14,6,9,19,5,2,4,1,3,11,13,20,8,16,18,10,15,17]
DETACHED = {0:{1,2},1:{3,4},2:{5,6,7},6:{7,19,20}}
ROUTES = [[1,2],[3,4],[5,6],[19,20],[7],[8,9],[10,11],[12,16,13],[14,15],[17,18]]
TERMINALS = {-1,-2,-6}
STATES = (
 ((1,), (1,), (65,129), (65,16385), (513,)),
 ((1,), (1,), (65,513,16385), (65,129,513), (17025,33345)),
 ((1,), (1,), (65,513,2049), (65,513,8193), (2565,8721)),
 ((1,), (1,), (65,129,513), (65,513,16385), (17025,33345)),
 ((1,), (1,), (65,513,8193), (65,513,2049), (2565,8721,33345)),
)
COLORS=(1,2,3)
PERMS=tuple(permutations(COLORS))
PAIRS=tuple((a,b) for a in COLORS for b in COLORS if a!=b)

def projections(s,a,b,c,o):
    shape=2 if c==a else 3 if c==b else 4
    relabel=(0,a,b,6-a-b)
    out=[]
    for mask in STATES[s][shape]:
        rows=[(relabel[i%4],relabel[i//4],relabel[(i%4)^(i//4)])
              for i in range(16) if mask>>i&1]
        proj=frozenset(r[2]+4*(r[o] if o>=0 else 0) for r in rows)
        if len(proj)==len(rows):out.append(proj)
    return out

P={(s,a,b,c,o):projections(s,a,b,c,o) for s in range(5) for a,b in PAIRS for c in COLORS for o in (-1,0,1)}

def solve(states,prefs,orient):
    for labels in PERMS:
        if any(labels[i] not in prefs[i] for i in (0,1)):continue
        ss=[P[(s,a,b,c,o)] for s,(a,b),c,o in zip(states,prefs,labels,orient)]
        for p,q in product(*ss[:2]):
            if p&q!={0}:continue
            pq=frozenset(x^y for x in p for y in q)
            for r in ss[2]:
                if pq&r=={0}:return labels,p,q,r
    return None

def rank_check():
    n=0
    for o1,o2 in product((-1,0,1),repeat=2):
        for states in product(range(5),repeat=3):
            for a,b in product(PAIRS,repeat=2):
                if o1>=0 and o2>=0 and set(a)==set(b):continue
                assert solve(states,(a,b,(1,2)),(o1,o2,0)) is not None, (states,a,b,o1,o2)
                n+=1
    assert n==34500
    return n

def routed_edge(i):
    a,b,_=PORTS[i]
    def endpoint(g):
        return (-1 if g in (0,1) else -g) if i in DETACHED.get(g,set()) else g
    return endpoint(a),endpoint(b)

def walk(route):
    a,b=routed_edge(route[0])
    for start in (a,b):
        path=[start]
        for i in route:
            x,y=routed_edge(i)
            if path[-1]==x:path.append(y)
            elif path[-1]==y:path.append(x)
            else:break
        else:return path
    raise AssertionError(route)

def verify_routes():
    assert sorted(i for rr in ROUTES for i in rr)==list(range(1,len(PORTS)))
    assert len(ORDER)==len(set(ORDER))==len(PORTS)-1
    for g in (2,6):
        assert set([i for i in ORDER if g in PORTS[i][:2]][:3])==DETACHED[g]
    blocks=[PORTS[i][2] for i in ORDER]
    starts=[x for i,x in enumerate(blocks) if i==0 or x!=blocks[i-1]]
    assert len(starts)==len(set(starts))
    paths=[]
    for i,rr in enumerate(ROUTES):
        pp=walk(rr)
        assert not any(v in TERMINALS for v in pp[1:-1])
        if i<4:
            assert pp[0]==pp[-1] and pp[0] in TERMINALS
        elif i==4:assert pp[0] in TERMINALS and pp[-1] in TERMINALS and pp[0]!=pp[-1]
        else:assert pp[0]==pp[-1] and pp[0] not in TERMINALS
        paths.append(pp)
    # The only terminal-to-other-terminal edge crossing the three displayed
    # connected components is port 7, directly joining detached h*,j*.
    edges={i:routed_edge(i) for i in range(1,len(PORTS))}
    assert edges[7]==(-2,-6)
    comps=[{-1,2,3,0,1}, {-2,4,5}, {-6,6,7}]
    for i,(a,b) in edges.items():
        if i!=7:assert any(a in c and b in c for c in comps)
    # s has isolating cut zero; the other two terminals have cut one, so
    # the single distinct-terminal route achieves the endpoint upper bound.
    return paths

def verify_irreducible():
    n=len(PORTS); gs=range(15); masks={g:sum(1<<i for i,p in enumerate(PORTS) if g in p) for g in gs}
    total=0
    for k in range(4):
        for deleted in combinations(gs,k):
            rem=(1<<n)-1; best=0
            while rem:
                c=rem&-rem
                while True:
                    old=c
                    for g,m in masks.items():
                        if g not in deleted and m&c:c|=m
                    if old==c:break
                rem&=~c; best=max(best,c.bit_count())
                if best>=n-1:break
            assert best>=n-1,deleted
            total+=1
    assert total==576
    return total

def witness(parent):
    assert parent in ((1,2,3),(1,2,1),(1,2,2))
    pref={1:(2,2),2:(3,2),3:(1,1),4:(3,1),5:(1,2),6:(2,2),7:(3,3),19:(1,2),20:(2,2)}
    for i in range(1,len(PORTS)):
        pref.setdefault(i,(1,1))
    labs=[list(parent)]+[list(pref[i])+[0] for i in range(1,len(PORTS))]
    by=defaultdict(list)
    for i,p in enumerate(PORTS):
        for j,g in enumerate(p):
            if g>=8:by[g].append((i,j))
    # z=9: the two special exceptions 2,4 and ordinary high exception 5.
    for i,c in zip((2,4,5),(2,1,3)):labs[i][2]=c
    for g,occ in by.items():
        fixed={labs[i][j] for i,j in occ if labs[i][j]}
        free=[(i,j) for i,j in occ if not labs[i][j]]
        for (i,j),c in zip(free,sorted(set(COLORS)-fixed)):labs[i][j]=c
    sums=defaultdict(int)
    for p,row in zip(PORTS,labs):
        assert all(x in COLORS for x in row)
        for g,c in zip(p,row):sums[g]^=c
    assert not any(sums.values()),sums
    assert {i for i in range(1,len(PORTS)) if labs[i][0]!=labs[i][1]}=={2,4,5,19}
    return labs

def main():
    assert Counter(g for p in PORTS for g in p)=={0:7,1:5,2:5,3:6,4:6,5:4,6:5,7:4,**{g:3 for g in range(8,15)}}
    print('irreducibility deletion checks:',verify_irreducible())
    print('routes:',verify_routes())
    for parent in ((1,2,3),(1,2,1),(1,2,2)):
        print('parent',parent,':',' '.join(''.join(map(str,row)) for row in witness(parent)))
    print('allowed exact rank cases:',rank_check())
    print('example state B block:',solve((1,1,1),((3,2),(3,1),(1,2)),(1,-1,0)))

if __name__=='__main__':main()
