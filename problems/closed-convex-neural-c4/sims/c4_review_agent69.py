from itertools import combinations
from collections import deque, Counter
W=lambda s:frozenset(map(int,s))
base=set(map(W, ['2345','123','134','145','13','14','23','34','45','3','4','']))
facets=set(map(W,['2345','123','134','145']))
def powers(s):
    s=sorted(s)
    return {frozenset(c) for i in range(len(s)+1) for c in combinations(s,i)}
faces=set().union(*(powers(f) for f in facets))
opt=tuple(map(W,['1','2','12','24','234','5','15','25','35','235','245','345']))
assert set(opt)==faces-base
def collapsible(K):
    K=frozenset(K); seen={K}; todo=[K]
    while todo:
        T=todo.pop()
        if len(T)==2:return True
        maximal=[f for f in T if not any(f<g for g in T)]
        for f in T:
            if not f: continue
            supers=[g for g in maximal if f<=g]
            if len(supers)==1 and len(supers[0])-len(f)==1:
                R=T-{f,supers[0]}
                if R not in seen:seen.add(R);todo.append(R)
    return False
for s in opt:
    assert collapsible({f-s for f in faces if s<=f}),s
for s in base-facets-{frozenset()}:
    link={f-s for f in faces if s<=f}
    assert sum((-1)**(len(f)-1) for f in link)!=0,s
def code(words):return frozenset(base|set(words))
allcodes={code(s) for s in powers(opt)}
reflect={1:1,2:5,3:4,4:3,5:2}
def mirror(C):return frozenset(frozenset(reflect[i] for i in w) for w in C)
def left(C):
    has=lambda s: W(s) in C
    return not has('2') and ((has('24') and has('25') and not(has('235') or has('245'))) or (has('24') and has('235') and not has('245')) or (has('12') and has('24') and not has('245')) or (has('12') and has('25') and not(has('235') or has('245'))))
def negative(C):
    has=lambda s: W(s) in C
    return not any(has(s) for s in ['1','234','345']) and ( (has('25') and not any(has(s) for s in ['2','5','235','245'])) or left(C) or left(mirror(C)))
seeds=[(((0,0),(0,1),(1,1),(2,0)),0,4,[]),(((0,1),(0,2),(2,1),(3,0)),0,6,['12']),(((0,-1),(0,1),(1,7),(2,0)),0,4,[]),(((0,1),(0,2),(2,2),(3,1)),0,7,['12','15']),(((0,-1),(0,1),(1,7),(2,1)),0,5,['15']),(((8,8),(0,1),(1,1),(2,-1)),0,4,[]),(((8,8),(0,1),(1,1),(2,-1)),21,4,[]),(((1,-1),(0,2),(2,7),(0,-1)),1,16,[])]
def realization(sh,a,b,lifts):
    def contains(j,s,l):
        d=(j-2*s)%32
        return d in (0,16) if l==-1 else d<=2*l
    label=lambda j:frozenset(i for i,(s,l) in enumerate(sh,2) if contains(j,s,l))
    assert (b-a)%32<16
    arc=[j for j in range(32) if (j-a)%32<=(b-a)%32]
    assert all(label(j) for j in arc)
    C={W(''),W('2345')}|{label(j) for j in range(32)}|{label(j)|{1} for j in arc}
    for w in map(W,lifts):
        assert any(j%2 and w<=label(j)|{1} and label(j)|{1} in facets for j in arc)
        C.add(w)
    return frozenset(C)
residual={C for C in allcodes if not any(W(s) in C for s in ['1','234','345','235','245'])}
seen={realization(*s) for s in seeds};seen|={mirror(C) for C in seen};todo=deque(seen)
assert seen<=residual
while todo:
    C=todo.popleft()
    for a in powers(range(1,6)):
        D=C|{s&a for s in C}
        for E in [D,D|{a}]:
            if E in residual and E not in seen:seen.add(E);todo.append(E)
assert seen=={C for C in residual if not negative(C)} and len(seen)==73
neg={C for C in allcodes if negative(C)}
assert len(neg)==119
cross={C for C in allcodes if not any(W(s) in C for s in ['1','234','345']) and any(W(s) in C for s in ['235','245'])}
assert len(cross)==384
assert {C for C in cross if negative(C)}=={C for C in cross if (W('24') in C and W('245') not in C and W('2') not in C) or (W('35') in C and W('235') not in C and W('5') not in C)}
fail=Counter();repair=Counter()
for C in allcodes:
    for w in set(opt)-C:
        D=C|{w}
        if C not in neg and D in neg:fail[''.join(map(str,sorted(w)))]+=1
        if C in neg and D not in neg:repair[''.join(map(str,sorted(w)))]+=1
assert sum(fail.values())==147 and sum(repair.values())==591
print('PASS: 12 optional collapsible links, 7 nonempty nonfacet mandatory links, 73 cone-closure positives, 119 negatives, 3977 positives')
print('positive to negative edges:',dict(sorted(fail.items())),sum(fail.values()))
print('negative to positive edges:',dict(sorted(repair.items())),sum(repair.values()))
# Planar angular caps at separated angular directions realize all lifted seed labels in dimension two.
# Parallel restrictions for one/two masks cost one coordinate; larger families cost two.
planardim={X:2 for sh,a,b,lifts in seeds for X in (realization(sh,a,b,lifts),mirror(realization(sh,a,b,lifts)))}
for C in sorted(residual,key=len):
    if C not in planardim:continue
    d=planardim[C]
    projs={frozenset(s&a for s in C) for a in powers(range(1,6))}
    for E in seen:
        if not C<E:continue
        ps={P for P in projs if P<=E and P-C}
        if not ps or C.union(*ps)!=E:continue
        cost=1 if any(C|P==E for P in ps) or any(C|P|Q==E for P,Q in combinations(ps,2)) else 2
        planardim[E]=min(planardim.get(E,99),d+cost)
    for a in powers(range(1,6)):
        E=C|{s&a for s in C}|{a}
        if E in residual and C<E:planardim[E]=min(planardim.get(E,99),d+1)
assert set(planardim)==seen
assert Counter(planardim.values())=={2:13,3:59,4:1}
print('planar seeds and simultaneous product cap bounds:',dict(sorted(Counter(planardim.values()).items())))
for C,d in planardim.items():
    if d==4:print('only residual cost 4:',sorted(''.join(map(str,sorted(w))) for w in C-base))
