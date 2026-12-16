#!/usr/bin/env python3
"""Exact finite diagnostics for the multiparameter absorber and variance greedy proof.

No floating-point decisions. Exhausts all nontrivial cuts of the 18-vertex core,
checks all singleton/pair projection ranks and seeded larger projections, and
replays the exact one-step degree/energy identities on small literal instances.
The probabilistic and asymptotic statements are proved in the manuscript.
"""
from fractions import Fraction as F
from itertools import combinations
from random import Random

BOTTOM=(0,1,5,3,4,8,6,7,2)
Z=(171,-171,-151,151,178,-178,-1,1,-23,23,265,-265,
   -73,73,-290,290,-76,76,-345,-194,-372,-371,-348,-613,-540,
   -250,-174,-299,-450,-185,-186,-209,-285,-358,-648,-470)

def third(a,b):
    assert a!=b
    return 3-a-b

def graph():
    E=[]
    for i in range(9):
        E.extend(((i,18+i,i%3),(9+i,18+i,(i+1)%3)))
    for i in range(9):
        j=(i+1)%9
        E.append((i,j,third(i%3,j%3)))
    for i,j in zip(BOTTOM,BOTTOM[1:]+BOTTOM[:1]):
        E.append((9+i,9+j,third((i+1)%3,(j+1)%3)))
    C=[(i,9+i) for i in range(9)]+[(u,v) for u,v,_ in E[18:]]
    return E,C

def components(n,edges):
    p=list(range(n))
    def root(a):
        while p[a]!=a:
            p[a]=p[p[a]];a=p[a]
        return a
    for u,v in edges:
        p[root(u)]=root(v)
    return len({root(a) for a in range(n)})

def cycles(n,E):
    """Integral fundamental-cycle columns, with each chord coordinate +1."""
    forest=[];chords=[]
    for i,(u,v,_) in enumerate(E):
        if components(n,[(E[j][0],E[j][1]) for j in forest]+[(u,v)]) < \
           components(n,[(E[j][0],E[j][1]) for j in forest]):
            forest.append(i)
        else:
            chords.append(i)
    adj=[[] for _ in range(n)]
    for i in forest:
        u,v,_=E[i];adj[u].append((v,i,1));adj[v].append((u,i,-1))
    basis=[]
    for i in chords:
        u,v,_=E[i];vec=[0]*len(E);vec[i]=1
        def dfs(a,prev):
            if a==u:return True
            for b,j,s in adj[a]:
                if b!=prev and dfs(b,a):
                    vec[j]=s;return True
            return False
        assert dfs(v,-1)
        basis.append(vec)
    return list(zip(*basis))

def rank(rows):
    a=[list(map(F,row)) for row in rows]
    if not a:return 0
    k=0
    for j in range(len(a[0])):
        pos=next((i for i in range(k,len(a)) if a[i][j]),None)
        if pos is None:continue
        a[k],a[pos]=a[pos],a[k]
        v=a[k][j];a[k]=[x/v for x in a[k]]
        for i in range(k+1,len(a)):
            v=a[i][j]
            if v:a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        k+=1
        if k==len(a):break
    return k

def graph_checks():
    E,C=graph()
    assert len(E)==36 and len(C)==27
    assert [sum(c==i for _,_,c in E) for i in range(3)]==[12]*3
    for i in range(27):
        assert len({c for u,v,c in E if i in (u,v)})==(3 if i<18 else 2)
        assert sum(z*((u==i)-(v==i)) for (u,v,c),z in zip(E,Z))==0
    assert all(Z)
    for c in range(3):
        a=[abs(z) for (_,_,cc),z in zip(E,Z) if cc==c]
        assert len(a)==len(set(a))
    # Fix vertex 17 outside the cut, so each nontrivial cut is checked once.
    hist={}
    for mask in range(1,1<<17):
        s=sum(((mask>>u)&1)!=((mask>>v)&1) for u,v in C)
        hist[s]=hist.get(s,0)+1
    assert min(hist)==3 and sum(hist.values())==(1<<17)-1
    B=cycles(27,E)
    assert len(B)==36 and len(B[0])==10
    for j in range(10):
        for v in range(27):
            assert sum(B[i][j]*((u==v)-(w==v)) for i,(u,w,c) in enumerate(E))==0
    assert all(any(row) for row in B)
    # First 18 rows form nine series pairs. The other 18 are distinct core edges.
    ce=lambda i:i//2 if i<18 else i-9
    for i in range(9):assert tuple(-v for v in B[2*i])==B[2*i+1]
    rng=Random(73)
    sets=[(i,) for i in range(36)]+list(combinations(range(36),2))
    sets+= [tuple(sorted(rng.sample(range(36),rng.randrange(1,37)))) for _ in range(300)]
    series=[]
    for S in sets:
        J={ce(i) for i in S}
        cc=components(18,[e for j,e in enumerate(C) if j not in J])
        rho=rank([B[i] for i in S])
        assert rho==len(J)-cc+1
        if len(S)==2 and rho==1:series.append(S)
        if cc==1:assert rho==len(J) and len(S)<=2*rho
        else:assert 3*cc<=2*len(J) and len(S)<=6*(rho-1)
        # Exponent at alpha=4/25, cleared denominators.
        assert 25*rho-4*len(S)>=25-8
        assert 6*rho-len(S)>=4
    assert set(series)=={(2*i,2*i+1) for i in range(9)}
    print("core cuts",sum(hist.values()),"minimum",min(hist),
          "projection checks",len(sets),"series pairs",len(set(series)))

def literal(n):
    r=(n-1)//2;R=r*(r+1)
    E=[]
    for a in range(-r,r+1):
        for b in range(-r,r+1):
            c=-a-b
            if abs(c)>r:continue
            s,t,v=sorted(map(abs,(a,b,c)));w=s*t
            N=2*R*(r-1)*(r+2)+2*n*(3*R+2)*v+21*R*v*v-6*n*v**3+6*(n*v-R)*w
            E.append(((a+r,n+b+r,2*n+c+r),F(N,12*n*R*R)))
    return E

def greedy_check(n):
    allE=literal(n);lam=max(w for _,w in allE)
    init=(1<<(3*n))-1
    levels=[{init}]
    for _ in range(2):
        levels.append({mask^sum(1<<v for v in e)
                       for mask in levels[-1] for e,w in allE
                       if all(mask>>v&1 for v in e)})
    nv=0;ns=0
    for masks in levels:
        for mask in sorted(masks):
            verts=[v for v in range(3*n) if mask>>v&1]
            R=len(verts)//3;p=F(R,n);h=p*p;hp=F(R-1,n)**2;dh=h-hp
            es=[(e,w) for e,w in allE if all(mask>>v&1 for v in e)]
            W=sum(w for e,w in es)
            if not W:continue
            d={v:sum(w for e,w in es if v in e) for v in verts}
            assert sum(d.values())==3*W
            eps={v:d[v]-h for v in verts}
            mu=W/R;bar=mu-h
            assert sum(eps.values())==3*R*bar
            E=sum(x*x for x in eps.values())
            z={v:d[v]-mu for v in verts}
            V=sum(x*x for x in z.values())
            assert E==V+3*R*bar*bar
            A={(v,u):sum(w for e,w in es if v in e and u in e) for v in verts for u in verts if u!=v}
            for v in verts:
                assert sum(A[v,u] for u in verts if u!=v)==2*d[v]
                assert sum(A[v,u]**2 for u in verts if u!=v)<=2*lam*d[v]
            Az=sum(A[v,u]*z[v]*z[u] for v in verts for u in verts if u!=v)
            Ae=sum(A[v,u]*eps[v]*eps[u] for v in verts for u in verts if u!=v)
            assert Az==sum(w*sum(z[v] for v in e)**2 for e,w in es)-sum(d[v]*z[v]**2 for v in verts)
            assert Ae==Az+4*bar*V+6*R*mu*bar**2
            ma={v:F(0) for v in verts};sq=ma.copy();energy=F(0)
            for e,w in es:
                prob=w/W;surv=[v for v in verts if v not in e]
                rem=[(f,u) for f,u in es if not set(f).intersection(e)]
                dd={v:sum(u for f,u in rem if v in f) for v in surv}
                ep={v:dd[v]-hp for v in surv}
                for v in surv:
                    a=ep[v]-eps[v];ma[v]+=prob*a;sq[v]+=prob*a*a
                    assert 0<=d[v]-dd[v]<=2*lam
                energy+=prob*sum(x*x for x in ep.values())
            for v in verts:
                bv=sum(w*w for e,w in es if v in e)
                rr=2*bv/W-F(1,n*n)-dh*d[v]/W
                expected=-(2*h*(eps[v]-bar)+sum(A[v,u]*eps[u] for u in verts if u!=v))/W+rr
                assert ma[v]==expected
                nv+=1
            assert energy-E==sum(2*eps[v]*ma[v]+sq[v] for v in verts)-sum(d[v]*eps[v]**2/W for v in verts)
            ns+=1
    print("literal n",n,"states",ns,"degree drift checks",nv)

def exponent_checks():
    alpha,g,c,eps=F(4,25),F(13,40),F(299,100),F(1,1000)
    b=c/2-1
    assert 0<alpha<F(1,6) and 2*alpha<g<F(1,3)
    assert eps+g*(2-b)<F(1,2)
    assert F(1,2)+eps+g*(1-b)<1-alpha
    assert 1-g<1-alpha and 1-g<1-2*alpha
    assert (1-alpha)/2<1-g
    assert 10-36*alpha>1-2*alpha and 2-3*alpha>1-alpha
    print("example exact exponents",alpha,g,c,b,eps)

if __name__=="__main__":
    graph_checks()
    for n in (5,7):greedy_check(n)
    exponent_checks()
    print("PASS")
