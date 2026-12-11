"""Exact cubic residual at p=23 and independent explicit witness at p=19."""
from itertools import combinations, permutations
from math import comb, prod

def rec(values, k, target, start=0):
    if k == 0:
        if target == 0:
            yield ()
        return
    if start == len(values) or k*values[start] > target or k*values[-1] < target:
        return
    for i in range(start,len(values)):
        v=values[i]
        if k*v>target: break
        for tail in rec(values,k-1,target-v,i):
            yield (v,)+tail

def profiles23():
    p=23
    data=[{} for _ in range(12)]
    for d in (1,2,3):
        powers={pow(s,d,p) for s in range(1,p)}
        rem=set(range(1,p))
        reps=[]
        while rem:
            a=min(rem);reps.append(a)
            rem-={a*x%p for x in powers}
        for a in reps:
            for b in (range(p) if d==3 else [0]):
                for c in range(p):
                    vals=[(a*pow(t,d,p)+b*t+c)%p for t in range(p)]
                    assert sum(vals)%p==0
                    n=sum(vals)//p
                    if 1<=n<=p//2:
                        V=sum((x-n)**2 for x in vals)
                        assert V%p==0
                        data[n].setdefault(V//p,[]).append((d,a,b,c))
    solutions={}
    for n in range(1,p//2+1):
        poss=list(rec(sorted(data[n]),6,n*(p-n)))
        if poss: solutions[n]=poss
    assert solutions=={11:[(22,)*6]}
    assert data[11][22]==[(3,1,6,11)]
    return solutions

def form(t,p):
    return (0,1) if t==p else (1,t)

def orbit_reps(p):
    def det(v,w):return (v[0]*w[1]-v[1]*w[0])%p
    def trans(v,a,b,c):
        ta,tb=det(v,a),det(v,b)
        return p if ta==0 else tb*det(c,a)*pow(ta*det(c,b)%p,-1,p)%p
    seen=set()
    for extra in combinations(range(2,p),3):
        if extra in seen:continue
        dirs=(p,0,1)+extra
        vectors=tuple(form(t,p) for t in dirs)
        yield dirs
        for a,b,c in permutations(vectors,3):
            new=tuple(sorted(t for v in vectors if (t:=trans(v,a,b,c)) not in (p,0,1)))
            assert len(new)==3
            seen.add(new)
    assert len(seen)==comb(p-2,3)

def invmat(A,p):
    n=len(A)
    A=[[x%p for x in r]+[int(i==j) for j in range(n)] for i,r in enumerate(A)]
    for j in range(n):
        k=next(k for k in range(j,n) if A[k][j])
        A[k],A[j]=A[j],A[k]
        v=pow(A[j][j],-1,p)
        A[j]=[(x*v)%p for x in A[j]]
        for k in range(n):
            if k!=j:
                v=A[k][j]
                A[k]=[(x-v*y)%p for x,y in zip(A[k],A[j])]
    return [r[n:] for r in A]

def matvec(A,b,p):
    return [sum(x*y for x,y in zip(r,b))%p for r in A]

def powercols(dirs,p,d):
    return [[pow(u,d-r,p)*pow(v,r,p)%p for u,v in [form(t,p) for t in dirs]]
            for r in range(d+1)]

def exclude_cubics23():
    profiles23()
    p=23;n=11
    cubes={pow(s,3,p):s for s in range(1,p)}
    count=leading=linear=orbit_count=0
    for dirs in orbit_reps(p):
        orbit_count+=1
        C=powercols(dirs,p,3)
        I=invmat([r[2:] for r in C],p)
        Q=powercols(dirs,p,2)
        J=invmat([r[3:] for r in Q],p)
        for a1 in range(1,p):
            a=[1,a1]+matvec(I,[-r[0]-a1*r[1] for r in C],p)
            if not all(a):continue
            leading+=1
            b=[6*cubes[x]%p for x in a]
            for q2 in range(p):
                q=[0,0,q2]+matvec(J,[-q2*r[2] for r in Q],p)
                h=[z*pow(x,-1,p)%p for z,x in zip(q,a)]
                count+=1
                c=[(3*x*t*t+y)%p for x,y,t in zip(a,b,h)]
                if any(sum(z*uv[j] for z,uv in zip(c,[form(t,p) for t in dirs]))%p for j in (0,1)):
                    continue
                linear+=1
                assert sum(x*t**3+y*t for x,y,t in zip(a,b,h))%p!=n
    assert (orbit_count,leading,count,linear)==(22,396,9108,89)
    print("PASS p=23 cubic: 22 orbits, 396 leading vectors, 9108 center vectors, 89 linear survivors, 0 constant survivors.")

def witness19():
    p=19;n=6
    dirs=(19,0,1,3,4,9)
    a=(18,3,17,9,6,3)
    b=(9,17,3,8,12,17)
    d=(6,6,4,4,4,6)
    def value(x,y):
        return sum((ai*t**4+bi*t*t+di)%p
                   for ai,bi,di,t in zip(a,b,d,[y if k==p else x+k*y for k in dirs]))
    pts=set()
    for x in range(p):
        for y in range(p):
            w=value(x,y)
            assert w in (5*n,5*n+p)
            if w==5*n+p:pts.add((x,y))
    assert len(pts)==p*n
    special=[]
    for k in range(p+1):
        proj=[0]*p
        for x,y in pts:proj[(y if k==p else x+k*y)%p]+=1
        if proj!=[n]*p:special.append(k)
    assert special==sorted(dirs)
    print("PASS p=19 independent direct point census:",len(pts),"points, special",special)

if __name__=="__main__":
    exclude_cubics23()
    witness19()
