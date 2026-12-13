# Whole-set replay; does not use the Lean local-completion enumerator.
from itertools import product
D=((1,0),(-1,0),(0,1),(0,-1))
def adj(a,b):return abs(a[0]-b[0])+abs(a[1]-b[1])==1
def orient(a,b):return a[0]==b[0]
def blocks(s):
    return {p for p in s if all((p[0]+i,p[1]+j) in s for i,j in product((0,1),repeat=2))}
def extend(s,h,prev,lasto):
    legal=[]
    for i,j in D:
        x=h[0]+i,h[1]+j
        if x in s:continue
        for k,l in D:
            y=x[0]+k,x[1]+l
            if y in s:continue
            c=blocks(s|{x,y})-blocks(s)
            if c:
                if prev and any(not any(p[0]!=q[0] and p[1]!=q[1] for q in prev) for p in c):continue
            elif orient(x,y)==lasto:continue
            legal.append((x,y,c))
    if any(c for x,y,c in legal):return [m for m in legal if m[2]]
    return legal
w=[tuple(map(int,l.split())) for l in """3 6 3 7
4 7 4 6
4 5 5 5
5 6 6 6
7 6 7 7
8 7 8 6
8 5 9 5
9 4 8 4
7 4 7 3
8 3 8 2
8 1 7 1
6 1 6 0
5 0 5 1
5 2 4 2
4 1 3 1
2 1 2 0
1 0 1 1
1 2 0 2
0 3 1 3
1 4 1 5
2 5 3 5
3 4 2 4
2 3 2 2
3 2 3 3
4 3 4 4
5 4 5 3""".splitlines()]
S=set(); P=set(); h=None; o=None
for n,(r,c,u,v) in enumerate(w,1):
    x,y=(r,c),(u,v)
    assert adj(x,y) and x not in S and y not in S and x!=y
    C=blocks(S|{x,y})-blocks(S)
    if n>1:
        assert adj(h,x)
        opts=extend(S,h,P,o)
        assert (x,y,C) in opts,(n,opts,x,y,C)
    else: opts=[(x,y,C)]
    S.update((x,y));h=y;o=orient(x,y)
    if C:P=C
    print(n,x,y,'C=',sorted(C),'legal=',len(opts))
assert len(S)==52
assert all((1+i,1+j) in S for i,j in product(range(5),repeat=2))
print('Verified: 26 legal turns; 5x5 square at (1,1)')
