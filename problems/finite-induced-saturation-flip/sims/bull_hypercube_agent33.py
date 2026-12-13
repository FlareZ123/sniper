"""Literal 18-vertex bull-free hypercube component; imports the base certificate."""
from bull_twins_agent33 import *
DUP = {0,1,2,3,4,6,7,9}
labels = [a for a in range(10) for _ in range(1+(a in DUP))]
mods = {a: [i for i,b in enumerate(labels) if b == a] for a in range(10)}
T = certificate()
assert all(w[0]=='D' or w[2] in DUP for w in T.values())
assert mods[5]==[10] and mods[8]==[15]
for s in (False,True):
    assert all(not is_bull(v,lambda a,b: s if pair(a,b)==(5,8) else adj(a,b)) for v in combinations(range(10),5))
allpairs=list(combinations(range(18),2))
fixed={p for p in allpairs if pair(labels[p[0]],labels[p[1]]) in P}
assert len(fixed)==144 and len(set(allpairs)-fixed)==9
assert all(any(((pair(a,c) in B)!=(pair(b,c) in B)) for c in set(range(5))-{a,b}) for a,b in combinations(range(5),2))
count=0
for u,v in sorted(fixed):
    a,b=labels[u],labels[v]
    w=T[a,b]
    for inner in (False,True):
        if w[0]=='D':
            witness=[u if z==a else v if z==b else mods[z][0] for z in w[1]]
        else:
            _,x,y,stable,clique=w
            xx=u if x==a else v
            yy=v if y==b else u
            zz=next(i for i in mods[y] if i!=yy)
            c,d=clique if inner else stable
            witness=[xx,yy,zz,mods[c][0],mods[d][0]]
        assert len(set(witness))==5
        assert all(pair(i,j) in fixed or labels[i]==labels[j] for i,j in combinations(witness,2))
        def post(i,j):
            return (inner if labels[i]==labels[j] else adj(labels[i],labels[j])) ^ (pair(i,j)==(u,v))
        assert is_bull(witness,post),(u,v,inner,witness)
        count+=1
assert count==288
print('PASS: both base graphs (504 five-sets), bull twin obstruction, 144 protected pairs, 9 free pairs, 288 actual flip witnesses; exact component Q9 by the analytic lifting argument.')
