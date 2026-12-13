"""Exact witnesses for all mixed-parent E-rich special deficiency.
Run from a directory containing mixed_parent_example116.py (previous checkpoint).
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
try:
    from mixed_parent_example116 import STATES
except ImportError:
    from mixed_parent_example import STATES

P11=[(0,5,6),(0,1,5),(0,1,6),(3,4,7),(2,4,8),(3,4,5),(1,2,8),
     (0,3,6),(2,3,8),(2,4,7),(0,1,7)]
P13=[(0,4,5),(0,1,6),(0,1,9),(2,4,7),(2,5,10),(0,3,9),(0,3,6),
     (1,3,7),(1,3,10),(2,3,9),(2,3,10),(4,6,8),(5,7,8)]
COLORS=(1,2,3)
PERMS=tuple(permutations(COLORS))

def check_irred(ports):
    n=len(ports); gs=sorted({g for p in ports for g in p})
    masks={g:sum(1<<i for i,p in enumerate(ports) if g in p) for g in gs}
    count=0
    for k in range(4):
        for deleted in combinations(gs,k):
            rem=(1<<n)-1; best=0
            while rem:
                c=rem&-rem
                while True:
                    old=c
                    for g,m in masks.items():
                        if g not in deleted and m&c:c|=m
                    if c==old:break
                rem&=~c; best=max(best,c.bit_count())
                if best>=n-1:break
            assert best>=n-1,(deleted,best)
            count+=1
    return count

def balance(ports,rows):
    assert len(ports)==len(rows)
    sums=defaultdict(int)
    for p,r in zip(ports,rows):
        assert len(p)==len(r)==3 and all(c in COLORS for c in r)
        for g,c in zip(p,r):sums[g]^=c
    assert not any(sums.values()),sums

def complete_unused(ports,rows,low_groups):
    by=defaultdict(list)
    for i,p in enumerate(ports):
        for j,g in enumerate(p):
            if g in low_groups:by[g].append((i,j))
    for g,occ in by.items():
        fixed=[rows[i][j] for i,j in occ if rows[i][j]]
        if len(occ)==2:
            if fixed:
                for i,j in occ:
                    if not rows[i][j]:rows[i][j]=fixed[0]
            else:
                for i,j in occ:rows[i][j]=1
        else:
            assert len(occ)==3 and len(fixed)==len(set(fixed))
            free=[(i,j) for i,j in occ if not rows[i][j]]
            for (i,j),c in zip(free,sorted(set(COLORS)-set(fixed))):rows[i][j]=c
    balance(ports,rows)
    return rows

def check_route(ports,detached,routes):
    # all example nonparent highs are even; terminal -1 includes detached
    # a-ends and (if present) low preferred parent ends.
    y,z=ports[0][1:]
    def edge(i):
        return tuple(-1 if (g==0 and i in detached) or g in (y,z) else g for g in ports[i][:2])
    n=len(ports)-1 if ports==P11 else 10
    assert sorted(i for rr in routes for i in rr)==list(range(1,n+1))
    paths=[]
    for route in routes:
        a,b=edge(route[0])
        for start in (a,b):
            p=[start]
            for i in route:
                x,y_=edge(i)
                if p[-1]==x:p.append(y_)
                elif p[-1]==y_:p.append(x)
                else:break
            else:
                if p[-1]==p[0] and -1 not in p[1:-1]:
                    paths.append(p);break
        else:raise AssertionError(route)
    return paths

def witness11(parent):
    a,b,c=parent; x,y=sorted(set(COLORS)-{a})
    rows=[list(parent)]+[[1,1,0] for _ in range(10)]
    rows[1][:2]=[x,x];rows[10][:2]=[y,x];rows[10][2]=x
    return complete_unused(P11,rows,range(5,9))

def witness13_D():
    rows=[list((1,2,3))]+[[1,1,0] for _ in range(10)]+[list((3,1,2)),list((1,3,2))]
    rows[1]=[2,3,2];rows[2]=[3,3,0];rows[3]=[2,1,2];rows[4]=[2,2,0]
    return complete_unused(P13,rows,range(4,11))

def witness13_good(parent):
    # A children designate inequality at slots 1,2. Search only their low
    # variables and the two free-stub orientations; all other pairs fixed.
    a,b,c=parent; xs=set(COLORS)-{a}
    for x,y in permutations(xs):
        for ey,ez in product(COLORS,repeat=2):
            if ey==b or ez==c:continue
            ay=6-b-ey;az=6-c-ez
            for u,v,g in product(COLORS,repeat=3):
                if u==g or v==g:continue
                if len({ay,u,g})==3 or len({az,v,g})==3:continue
                for su,sv in product(COLORS,repeat=2):
                    if su==u or sv==v:continue
                    rows=[list(parent)]+[[1,1,0] for _ in range(10)]+[[ay,u,g],[az,v,g]]
                    rows[1]=[x,y,su];rows[2]=[y,y,0]
                    rows[3]=[ez,ey,sv];rows[4]=[ez,ez,0]
                    return complete_unused(P13,rows,range(4,11))
    raise AssertionError(parent)

def subspace(mask):
    return [(x%4,x//4,(x%4)^(x//4)) for x in range(16) if mask>>x&1]

def state_checks():
    # Each D state has a promise injecting at unused and any prescribed
    # preferred coordinate simultaneously. Repeated promises already full-support.
    count=0
    for s in STATES:
        for h in (0,1):
            assert any(all(len(set(row[j] for row in subspace(m)))==len(subspace(m)) for j in (2,h)) for m in s[4])
            count+=1
        for k,r in ((2,0),(3,1),(2,2),(3,2)):
            vals=set()
            for m in s[k]:
                rows=subspace(m)
                if len(rows)==2 and all(rows[1]):vals.add(rows[1][r])
            assert len(vals)>=2
            count+=1
    return count

def boundary_count_checks():
    # Boundary values sum zero. For four nonzero distinct boundary slots,
    # all labels are equal or two pairs; count exact path budgets h_i.
    count=0
    pairs=((1,2),(1,3),(2,3))
    for t in product(COLORS,repeat=4):
        if t[0]^t[1]^t[2]^t[3]:continue
        h=tuple(sum(c in p for c in t)//2 for p in pairs)
        assert sum(h)==4
        if len(set(t))==1:assert sorted(h)==[0,2,2]
        else:assert sorted(h)==[1,1,2]
        for n in range(5,25):assert sum((n+j)//2 for j in h)<2*n
        count+=1
    return count

def main():
    print('11-port irreducibility deletions',check_irred(P11),'degrees',Counter(g for p in P11 for g in p))
    print('bad detachment',check_route(P11,{1,2},[[1,2],[3,5],[4,9],[10,6,8,7]]))
    print('valid detachment',check_route(P11,{1,10},[[1,10],[3,5],[4,9],[2,6,8,7]]))
    for p in ((1,2,3),(1,2,1),(1,2,2)):
        w=witness11(p);assert [i for i,r in enumerate(w[1:],1) if r[0]!=r[1]]==[10]
        print('11-port',p,':',' '.join(''.join(map(str,r)) for r in w))
    print('13-port irreducibility deletions',check_irred(P13),'degrees',Counter(g for p in P13 for g in p))
    print('13-port routing',check_route(P13,{1,2},[[1,2],[3,4],[5,6],[7,8],[9,10]]))
    w=witness13_D();print('13-port D:', ' '.join(''.join(map(str,r)) for r in w))
    assert w[11]==[3,1,2] and w[12]==[1,3,2]
    assert {g for p in P13[11:] for g in p if g!=8}=={4,5,6,7}
    # With all BC labels fixed, each of y,z,u,v has exactly one A occurrence;
    # g=8 pair must equal, and its label must differ from both u=1 and v=3.
    assert [g for g in COLORS if g!=w[11][1] and g!=w[12][1]]==[2]
    for p in ((1,2,1),(1,2,2)):
        w=witness13_good(p);print('13-port',p,':',' '.join(''.join(map(str,r)) for r in w))
    print('state property checks',state_checks())
    print('four-boundary xor-zero tuples',boundary_count_checks())

if __name__=='__main__':main()
