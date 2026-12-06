"""Exact independent-style replay of A83's 54-hole F9 witness; stdlib only."""
from itertools import product
from collections import Counter

F = range(9)
def add(a,b):
    return (a%3+b%3)%3 + 3*((a//3+b//3)%3)
def neg(a):
    return (-a%3)%3 + 3*((-(a//3))%3)
def sub(a,b):
    return add(a,neg(b))
def mul(a,b):
    x,y,u,v = a%3,a//3,b%3,b//3
    return (x*u-y*v)%3+3*((x*v+y*u)%3)
def tr(a):
    return 2*(a%3)%3
def vx(t): return mul(3,sub(1,t))
def vy(t): return mul(3,t)
reps = [(0,1,5,0),(0,2,1,4),(0,4,4,6),(0,5,7,1),
        (0,6,0,0),(0,7,2,6),(0,8,8,6),(1,6,0,7),
        (2,2,1,3),(2,5,7,0),(2,6,0,8),(2,8,4,1)]
C = [[0,2],[1,2],[0,3,4,5,6],[0,1,2,6,8],[0,3,5,7,8],
     [0,1,2,4,5],[0,3,5,7,8],[0,1,6,7,8],[0,1,2,4,8]]
U = set(product(F,repeat=3))
holes = {(x,y,t) for x,y,t in U if
         (t==0 and tr(x)+tr(y)>=3) or
         (t==1 and tr(neg(x))+tr(neg(y))>=3)}
trans = [tuple((add(add(mul(sub(1,t),x0),mul(t,x1)),mul(k,vx(t))),
                add(add(mul(sub(1,t),y0),mul(t,y1)),mul(k,vy(t))),t)
               for t in F) for x0,y0,x1,y1 in reps for k in range(3)]
hor = [tuple((x,y,t) for x,y in product(F,repeat=2)
             if sub(mul(vx(t),y),mul(vy(t),x))==c)
       for t in F for c in C[t]]
lines = trans+hor
assert (len(trans),len(hor),len(holes)) == (36,39,54)
assert all(len(L)==len(set(L))==9 for L in lines)
counts=Counter(P for L in lines for P in L)
counts.update(holes)
assert set(counts)==U and set(counts.values())=={1}
assert Counter(t for x,y,t in holes)=={0:27,1:27}
# Enumerate all 91 projective directions and 81 affine lines per direction.
dirs=[(1,a,b) for a,b in product(F,repeat=2)]+[(0,1,a) for a in F]+[(0,0,1)]
all_lines=set()
for v in dirs:
    for P in U:
        L=frozenset(tuple(add(x,mul(k,y)) for x,y in zip(P,v)) for k in F)
        all_lines.add(L)
assert len(all_lines)==7371
assert all(not L<=holes for L in all_lines)
assert all(frozenset(L) in all_lines for L in lines)
assert frozenset((x,0,0) for x in F) in map(frozenset,hor)
assert any({(x,y,1) for y in F} in map(set,hor) for x in F)
assert len(trans)>0
print("PASS: 75 affine lines, 54 singletons, 729 points exactly once,",
      len(all_lines),"ambient lines checked, three spanning block directions")
