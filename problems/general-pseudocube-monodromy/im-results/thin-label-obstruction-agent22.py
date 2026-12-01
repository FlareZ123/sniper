from itertools import product
from collections import Counter, defaultdict, deque

V = tuple(product(range(2), repeat=3))
E = tuple((v,w) for v in V for w in V if v < w and sum(a != b for a,b in zip(v,w)) == 1)
F = tuple(product(range(3), range(2)))
flags = tuple((v,e,f) for v in V for e in E if v in e for f in F if all(w[f[0]] == f[1] for w in e))
merged = tuple(((2,2,2) if v in ((0,0,0),(1,1,1)) else v,e,f) for v,e,f in flags)
assert len(flags) == len(set(merged)) == 48

def moves(B):
    out = []
    for i in range(3):
        panels = defaultdict(list)
        for k,b in enumerate(B):
            panels[b[:i]+b[i+1:]].append(k)
        assert set(map(len,panels.values())) == {2}
        p = [None]*len(B)
        for a,b in panels.values():
            p[a],p[b] = b,a
        out.append(tuple(p))
    return out

def closure(gens):
    n=len(gens[0]); ident=tuple(range(n)); seen={ident}; Q=deque([ident])
    while Q:
        x=Q.popleft()
        for s in gens:
            y=tuple(s[a] for a in x)
            if y not in seen:
                seen.add(y); Q.append(y)
    return seen

s=moves(flags); assert moves(merged)==s
M=closure(s)
assert len(M)==len({p[0] for p in M})==48
freq=Counter(v for v,_,_ in merged)
assert sorted(freq.values())==[6]*6+[12]
print('48 words; 24 two-element panels in each direction; neighbor permutations unchanged')
print('monodromy order = orbit size =',len(M))
print('coordinate-1 frequencies:', sorted(freq.values()))
print('PASS: regular monodromy, unequal coordinate-label multiplicities')
