"""Exact integer checks for generic-lower-agent5.md."""
from itertools import combinations
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def det(a,b): return a[0]*b[1]-a[1]*b[0]
def area(p): return sum(det(p[i],p[(i+1)%len(p)]) for i in range(len(p)))
def convex(p):
    n=len(p)
    return all(det(sub(p[(i+1)%n],p[i]),sub(p[j],p[i]))>0
               for i in range(n) for j in range(n) if j not in (i,(i+1)%n))
def cyclic(p):
    a,b,c=(sub(x,p[0]) for x in p[1:])
    return dot(a,a)*det(b,c)-dot(b,b)*det(a,c)+dot(c,c)*det(a,b)==0
def generic(p):
    n=len(p); e=[sub(p[(i+1)%n],p[i]) for i in range(n)]
    z=[(dot(e[i-1],e[i]),det(e[i-1],e[i])) for i in range(n)]
    for mask in range(1,(1<<n)-1):
        x,y=1,0
        for i,(a,b) in enumerate(z):
            if mask>>i&1: x,y=x*a-y*b,x*b+y*a
        if y==0: return False
    return True
p=[(0,0),(4,0),(6,3),(3,6),(-1,4)]
e=[sub(p[(i+1)%5],p[i]) for i in range(5)]
assert convex(p) and generic(p)
assert all(dot(e[i-1],e[i])>0 for i in range(5))
assert not any(cyclic(q) for q in combinations(p,4))
print('obtuse pentagon: angle-generic, all 5 quadruples noncyclic')
p=[(0,0),(0,-1135),(828,-1687),(970,-1545),(1230,-1155),
   (1177,-996),(724,-543),(700,-735),(735,-840)]
t=[[7,8,5,6],[6,0,1,7],[7,1,2,3],[8,3,4,5]]
assert convex(p[:7]) and generic(p[:7])
assert all(convex([p[i] for i in a]) and cyclic([p[i] for i in a]) for a in t)
assert det(sub(p[8],p[7]),sub(p[3],p[7]))==0
assert dot(sub(p[8],p[7]),sub(p[3],p[8]))>0
assert all(det(sub(p[(i+1)%7],p[i]),sub(p[j],p[i]))>0
           for i in range(7) for j in (7,8))
assert area(p[:7])==sum(area([p[i] for i in a]) for a in t)==2293258
edges=[(i,(i+1)%7) for i in range(7)]+[(7,6),(7,1),(7,8),(8,3),(8,5)]
def orient(a,b,c):return det(sub(b,a),sub(c,a))
def on(a,b,c):return orient(a,b,c)==0 and dot(sub(c,a),sub(c,b))<=0
for (i,j),(k,l) in combinations(edges,2):
    a,b,c,d=p[i],p[j],p[k],p[l]
    if len({i,j,k,l})==3:
        m=({i,j}&{k,l}).pop();u=({i,j}-{m}).pop();v=({k,l}-{m}).pop()
        assert not on(p[m],p[u],p[v]) and not on(p[m],p[v],p[u])
    else:
        assert not (on(a,b,c) or on(a,b,d) or on(c,d,a) or on(c,d,b))
        assert not (orient(a,b,c)*orient(a,b,d)<0 and orient(c,d,a)*orient(c,d,b)<0)
print('heptagon: 126 angle-subset tests, 4 cyclic tiles, exact partition')
