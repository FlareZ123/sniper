from itertools import product
q=17
H={x*x%q for x in range(1,q)}
N=set(range(1,q))-H
f={(x,y,0):1 for x,y in product(N,repeat=2)}
f[0,0,0]=4
for z in H:
    for x,y in [(0,0)]+[(r,0) for r in H]+[(0,r) for r in H]:
        f[x,y,z]=1
assert sum(f.values())==204
assert sum(w*(w-1) for w in f.values())==12
normals=[(1,b,c) for b,c in product(range(q),repeat=2)]+[(0,1,c) for c in range(q)]+[(0,0,1)]
empty=0;hist={}
for a,b,c in normals:
    v=[0]*q
    for (x,y,z),w in f.items():v[(a*x+b*y+c*z)%q]+=w
    assert len({x%q for x in v})==1,(a,b,c,v)
    empty+=v.count(0)
    for x in v:hist[x]=hist.get(x,0)+1
assert empty>0
# Any full line has a support point and a normalized direction; enumerate these.
S=set(f); maxline=0
for x,y,z in S:
    for a,b,c in normals:
        k=sum(((x+t*a)%q,(y+t*b)%q,(z+t*c)%q) in S for t in range(q))
        maxline=max(maxline,k)
assert maxline<17
print('mass',sum(f.values()),'support',len(f),'J',sum(w*(w-1) for w in f.values()),'normals',len(normals),'empty planes',empty,'max support line',maxline,'plane weights',sorted(hist.items()))
