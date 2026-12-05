from collections import Counter
from itertools import product

def mul(f,g):
    out=Counter()
    for (a,b),c in f.items():
        for (u,v),d in g.items():
            out[a+u,b+v]+=c*d
    return {k:v for k,v in out.items() if v}
def shift(f,j): return {(a+j,b+j):c for (a,b),c in f.items()}
def add(*fs):
    out=Counter()
    for f in fs: out.update(f)
    return {k:v for k,v in out.items() if v}
def neg(f): return {k:-v for k,v in f.items()}

# Coefficients of K/(-x*(x-y)), by total degree of K.
H={3:{(1,0):2,(0,1):1},4:{(2,0):1,(1,1):8},
   5:{(2,1):6,(1,2):7},6:{(3,1):1,(2,2):8,(1,3):4},
   7:{(3,2):2,(2,3):6,(1,4):1},8:{(3,3):2,(2,4):2},9:{(3,4):1}}
K=mul({(2,0):-1,(1,1):1},add(*H.values()))
A=mul({(1,0):1},mul({(0,0):1,(1,0):1,(1,1):1},mul({(0,0):1,(0,1):1,(1,1):1},{(0,0):1,(0,1):1,(1,1):1})))
P={(1,0):1,(1,1):1,(1,2):1,(2,2):1}
Q={(1,2):1,(1,1):1,(1,0):1,(0,0):1}
assert mul(K,{(0,0):1,(1,1):1})==mul({(1,0):1,(0,1):-1},add(P,neg(mul(A,Q))))

def word(r,d):
    return tuple(bit for j in range(r) for bit in (j%2 ^ (j in (d,d+1)),1^(j%2 ^ (j in (d,d+1)))))

def direct_deck(r,d):
    w=word(r,d); m=2*r
    pre=[0]
    for b in w: pre.append(pre[-1]+b)
    I=Counter()
    rootless=Counter()
    for i in range(m):
        for j in range(i+1,m+1):
            b=pre[j]-pre[i]; I[j-i-b,b]+=1
    rootless.update(I)
    for a,b in [(0,1),(1,0),(1,0)]:
        rootless[1-a,a]+=1; rootless[1-b,b]+=1;rootless[2-a-b,a+b]+=1
    choices=[]
    for t in product(range(3),repeat=3):
        a,b=1,0
        for k,arm in zip(t,[(0,1),(1,0),(1,0)]):
            b+=sum(arm[:k]);a+=k-sum(arm[:k])
        choices.append((a,b))
    rootless.update({(a+r,b+r):c for (a,b),c in Counter(choices).items()})
    for (a,b),c in I.items():
        for u,v in choices:
            rootless[r-a+u,r-b+v]+=c
    return dict(rootless)

def literal_masks(r,d):
    w=word(r,d);m=2*r;n=m+7
    labels=w+(0,0,1,1,0,1,0)
    adj=[0]*n
    edges=[(i,i+1) for i in range(m-1)]+[(m,0),(m,m-1)]+[(m,m+1+2*j) for j in range(3)]+[(m+1+2*j,m+2+2*j) for j in range(3)]
    for i,j in edges:adj[i]|=1<<j;adj[j]|=1<<i
    ys=sum(b<<i for i,b in enumerate(labels))
    out=Counter()
    for S in range(1,1<<n):
        seen=S&-S;todo=seen
        while todo:
            b=todo&-todo;todo-=b;i=b.bit_length()-1
            new=adj[i]&S&~seen;seen|=new;todo|=new
        if seen==S:
            b=(S&ys).bit_count();out[S.bit_count()-b,b]+=1
    return dict(out)

cases=queries=pair_tests=mask_tests=0
for r in list(range(6,82,2))+[96,128,192,256]:
    ds=list(range(2,(r-2)//2+1,2))
    if not ds:continue
    base=None;polys=[]
    for d in ds:
        f=direct_deck(r,d); pred=add(shift(K,d),shift(K,r-d-2))
        g=add(f,neg(pred))
        if base is None:base=g
        assert g==base,(r,d)
        polys.append(f);cases+=1
        if r==6:
            assert f==literal_masks(r,d);mask_tests+=1
    for s in range(1,2*r+8):
        vec=lambda f:tuple(f.get((s-b,b),0) for b in range(s+1))
        bg=vec(base)
        assert sum(vec(f)!=bg for f in polys)<=2
        queries+=1
    for j in range(0,len(ds)-1,2):
        d=ds[j];s=2*d+7
        vec=lambda f:tuple(f.get((s-b,b),0) for b in range(s+1))
        vals=[vec(f) for f in polys]
        assert vals[j]!=vals[j+1] and vals[j]!=vec(base) and vals[j+1]!=vec(base)
        assert all(v==vec(base) for k,v in enumerate(vals) if k not in (j,j+1))
        pair_tests+=1
print('PASS',cases,'literal interval decks,',queries,'query degrees,',pair_tests,'two-way distinguishing tests,',mask_tests,'connected-subset exhaustive crosschecks')
