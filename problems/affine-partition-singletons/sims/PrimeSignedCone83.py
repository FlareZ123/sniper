from itertools import product
def ev(v,m,p):
    return v[0]**m[0]*v[1]**m[1]*v[2]**m[2]%p
def mons(d):
    return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]
def rank(rows,p):
    rows=[list(r) for r in rows]; n=len(rows); r=0
    for j in range(len(rows[0])):
        i=next((i for i in range(r,n) if rows[i][j]%p),None)
        if i is None: continue
        rows[r],rows[i]=rows[i],rows[r]
        t=pow(rows[r][j],-1,p)
        rows[r]=[a*t%p for a in rows[r]]
        for i in range(r+1,n):
            t=rows[i][j]
            if t: rows[i]=[(a-t*b)%p for a,b in zip(rows[i],rows[r])]
        r+=1
        if r==n: break
    return r
for p in (11,13,17,19,23,29,31):
    h=(p-1)//2; s=h//2
    def chi(z):
        a=pow(z%p,h,p)
        return -1 if a==p-1 else a
    rays=[((1,t,z),e) for t in range(1,p) if chi(t)==1 for z,e in ((0,1),(1,-1))]
    for z in range(p):
        a=int(z==0)-int(z==1)+chi(z)+chi(z-1)
        assert a in (-2,0,2)
        if a: rays.append(((1,0,z),a//2))
    rays.append(((0,0,1),1))
    R=p+2*s
    assert len(rays)==len(set(v for v,e in rays))==R
    assert all(sum(e*ev(v,m,p) for v,e in rays)%p==0 for m in mons(h))
    rr=[rank([[ev(v,m,p) for m in mons(d)] for v,e in rays],p) for d in (h,h+1)]
    assert rr==[R-1,R]
    lines=[(1,a,b) for a,b in product(range(p),repeat=2)]+[(0,1,b) for b in range(p)]+[(0,0,1)]
    assert max(sum(sum(a*b for a,b in zip(l,v))%p==0 for v,e in rays) for l in lines)<=2*s+1
    print(p,h,s,R,*rr)
print("PASS")
