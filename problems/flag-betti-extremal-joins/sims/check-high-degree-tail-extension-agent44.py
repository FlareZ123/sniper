"""Independent F2 high-side profiles and n=3p+1 exact witnesses."""
from math import comb
from random import Random
from pathlib import Path
import runpy
core=runpy.run_path(str(Path(__file__).with_name('check-high-degree-profile-agent44.py')))
betti=core['betti']

def M(p,z):
    if z<0:return 0
    if p==0:return int(z==0)
    a,b=divmod(z,p)
    return (a+1)**(p-b)*(a+2)**b

def peak(p,j):
    a,b=divmod(j,p)
    return (p-b)*comb(a+2,2)+b*comb(a+3,2)

def Q(p,s,j):
    return (s-j)*(2*p+s)-comb(s-j+1,2)+peak(p,j)

def U(p,s,q):
    if q<=peak(p,s):return M(p,s)
    if q>Q(p,s,0):return 0
    for j in range(1,s+1):
        a=q-Q(p,s,j)
        if a>0 and q<=Q(p,s,j-1):
            return M(p,j-1)+M(p-1,j-(j>p)-1-a)
    raise AssertionError((p,s,q))

def B_one(p,q):
    s=p+1
    if q>=3*p+3:return U(p,s,q)
    if q==3*p+2:return 2**p
    if q==3*p+1:return 2**(p-1)
    return 2**(q-2*p-1) if q>=2*p+1 else 0

def edge(a,b):return tuple(sorted((a,b)))

def witness(p,s):
    n=2*p+s
    parts=[[2*i,2*i+1] for i in range(p)]
    E={tuple(z) for z in parts}|{(i,j) for i in range(n) for j in range(max(i+1,2*p),n)}
    yield E.copy(),[x.copy() for x in parts]
    for x in range(2*p,n):
        i=min(range(p),key=lambda j:len(parts[j]))
        others=[j for j in range(p) if j!=i]
        for a in range(4):
            for j in others:
                if a<len(parts[j]):
                    E.remove(edge(x,parts[j][a]));yield E.copy(),None
        parts[i].append(x)
    yield E.copy(),[x.copy() for x in parts]

def subcubic(p,r,rng):
    n=3*p+r
    sizes=[4]*r+[3]*(p-r)
    E=set();start=0
    for size in sizes:
        E|={(i,j) for i in range(start,start+size) for j in range(i+1,start+size)}
        start+=size
    deg=[sum(i in e for e in E) for i in range(n)]
    for _ in range(rng.randrange(1,p+2)):
        C=[(i,j) for i in range(n) for j in range(i+1,n) if deg[i]<3 and deg[j]<3 and (i,j) not in E]
        if not C:break
        a,b=rng.choice(C);E.add((a,b));deg[a]+=1;deg[b]+=1
    for _ in range(rng.randrange(0,4*p+1)):
        e,f=rng.sample(sorted(E),2);a,b=e;c,d=f
        if len({a,b,c,d})<4:continue
        g,h=edge(a,c),edge(b,d)
        if g in E or h in E:continue
        E.remove(e);E.remove(f);E.add(g);E.add(h)
    return E

if __name__=='__main__':
    count=0;full=0
    for p in range(2,6):
        for s in range(p+1,2*p+1):
            n=2*p+s
            seq=list(witness(p,s))
            for E,_ in seq[:-1]:
                assert betti(n,E,p)==U(p,s,len(E)),(p,s,len(E))
                count+=1
            E,parts=seq[-1]
            assert betti(n,E,p)==U(p,s,len(E));count+=1
            if s==p+1:
                total=sum(B_one(p,len(H)) for H,_ in seq[:-1])
                K=next(x for x in parts if len(x)==4)
                for a,b in [(K[0],K[1]),(K[0],K[2]),(K[1],K[2])]+[(x[0],x[1]) for x in parts if len(x)==3]:
                    E.remove(edge(a,b));beta=betti(n,E,p)
                    assert beta==B_one(p,len(E)),(p,len(E),beta)
                    total+=beta;full+=1
                assert total==(12*p-3)*2**(p-1)-3*p+1,(p,total)
    rng=Random(4412);sub=0
    for p in range(3,6):
        for r in range(2,p):
            for _ in range(40):
                E=subcubic(p,r,rng)
                if len(E)<=peak(p,p+r):continue
                assert betti(3*p+r,E,p)<=U(p,p+r,len(E)),(p,r,len(E))
                sub+=1
    print('high-side witness stages:',count,'additional one-surplus low stages:',full,'subcubic inequalities:',sub)
