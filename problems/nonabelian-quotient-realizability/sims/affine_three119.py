"""Construct any mixed three-supported affine list on an odd abelian group.

Input m=order of translation step, r=index of its cyclic subgroup (odd).
The model is the fixed coset (0,j) and paired cosets (+i,j),(-i,j),
with T:(i,j)->(i,j+1), R:(i,j)->(-i,-j), I identity.
No enumeration of permutations. A normalization by pre/posttranslations
(and optional postinversion) gives the general <=3 support statement.
"""
from collections import Counter
from random import Random

def construct(m,r,u,v,w):
    assert m>0 and m%2 and r>0 and r%2 and u+v+w==m*r and min(u,v,w)>=0
    assert w>0 or v%m==0
    lab={}
    def put(x,c):
        assert x not in lab
        lab[x]=c
    def fill_pairs(vertices, nref):
        V=set(vertices)
        if nref%2:
            assert (0,0) in V
            put((0,0),2); V.remove((0,0)); nref-=1
        pairs=[]
        for i,j in sorted(V):
            y=(-i,(-j)%m)
            assert y in V
            if (i,j)<y:pairs.append(((i,j),y))
        assert nref<=2*len(pairs)
        for a,b in pairs[:nref//2]:put(a,2);put(b,2)
        for x in V:
            if x not in lab:put(x,0)
    def central(u,v,w):
        assert u+v+w==m
        V={(0,j) for j in range(m)}
        if not w:
            assert v in (0,m)
            for x in V:put(x,int(v>0))
            return
        if not v:fill_pairs(V,w);return
        if v%2==0 and w%2==0:
            k=v//2
            P=[(0,j) for j in range(1,k+2)]
            Q=[(0,(-j)%m) for j in range(k+1,0,-1)]
            assert len(set(P+Q))==v+2
            for path in (P,Q):
                for x in path[:-1]:put(x,1)
                put(path[-1],2)
            fill_pairs(V-set(P+Q),w-2)
        else:
            start=(-v*pow(2,-1,m))%m
            P=[(0,(start+j)%m) for j in range(v+1)]
            assert len(set(P))==v+1
            for x in P[:-1]:put(x,1)
            put(P[-1],2)
            fill_pairs(V-set(P),w-1)
    def pair(i,u,v,w):
        assert u+v+w==2*m and min(u,v,w)>=0
        V={(s,j) for s in (i,-i) for j in range(m)}
        if w==0:
            assert v%m==0
            for s in (i,-i):
                use=int(v>=m)
                v-=use*m
                for j in range(m):put((s,j),use)
            return
        assert u%2==v%2==w%2==0
        k=v//2
        P=[(i,j) for j in range(k+1)]
        Q=[(-i,(-j)%m) for j in range(k,-1,-1)]
        for path in (P,Q):
            for x in path[:-1]:put(x,1)
            put(path[-1],2)
        fill_pairs(V-set(P+Q),w-2)
    U,V,W=u,v,w
    i=(r-1)//2
    if not W:
        while i:
            take=min(2*m,V);pair(i,2*m-take,take,0);V-=take;U-=2*m-take;i-=1
        central(U,V,W)
    else:
        while i:
            if W>2*m:pair(i,0,0,2*m);W-=2*m;i-=1
            elif U//m+V//m>=2:
                a=min(U//m,2)*m;b=2*m-a
                assert b<=V
                pair(i,a,b,0);U-=a;V-=b;i-=1
            else:break
        if i:
            assert i==1 and U+V+W==3*m and U//m+V//m<=1 and 2<=W<=2*m
            if W==2:
                assert U+V==3*m-2 and U%m==V%m==m-1
                a,b=(m,0) if U>=m else (0,m)
                c=0
            else:
                a,b,c=U%2,V%2,1 if W%2 else 2
                assert a+b+c<=m
                delta=m-a-b-c
                da=min(delta,U-a);a+=da;delta-=da
                db=min(delta,V-b);b+=db;delta-=db
                assert 0<=delta<=W-c-2
                c+=delta
            assert a+b+c==m
            pair(1,U-a,V-b,W-c)
            U,V,W=a,b,c
        central(U,V,W)
    assert len(lab)==m*r and Counter(lab.values())==Counter({i:x for i,x in enumerate((u,v,w)) if x})
    Y=[]
    for (i,j),c in lab.items():Y.append((i,j) if c==0 else (i,(j+1)%m) if c==1 else (-i,(-j)%m))
    assert set(Y)==set(lab) and len(Y)==len(set(Y))
    return lab

def test():
    ncases=0
    for m in range(3,18,2):
        for r in range(1,10,2):
            n=m*r
            for w in range(1,n):
                for v in range(n-w+1):
                    construct(m,r,n-v-w,v,w);ncases+=1
            for v in range(0,n+1,m):construct(m,r,n-v,v,0);ncases+=1
    rng=Random(119)
    for _ in range(2000):
        m=2*rng.randint(1,75)+1;r=2*rng.randint(0,15)+1;n=m*r
        w=rng.randint(1,n-1);v=rng.randint(0,n-w)
        construct(m,r,n-v-w,v,w);ncases+=1
    print('PASS',ncases,'complete and random count cases, every literal permutation checked')
if __name__=='__main__':test()
