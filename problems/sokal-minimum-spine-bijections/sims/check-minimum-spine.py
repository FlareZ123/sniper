from itertools import product, permutations
from collections import Counter

# Input parent tuple has roots 0; order each proper-child list.
# Output tree: (label, tuple proper children, tuple improper fragments).
def forest_data(p):
    n=len(p); ch={v:[] for v in range(n+1)}
    for v,u in enumerate(p,1): ch[u].append(v)
    mins={}
    def visit(v):
        mins[v]=min([v]+[visit(w) for w in ch[v]])
        return mins[v]
    for r in ch[0]: visit(r)
    if len(mins)!=n: return None
    pc={v:tuple(w for w in ch[v] if v<mins[w]) for v in mins}
    h=Counter(mins[w] for w in mins if p[w-1] and p[w-1]>mins[w])
    return ch,mins,pc,h

def transform(ch,pc):
    def T(r):
        path=[]
        u=r
        while True:
            path.append(u)
            if not ch[u]: break
            w=min(ch[u],key=lambda v:min_label(v))
            if min_label(w)>=u: break
            ch[u].remove(w)
            u=w
        m=path[-1]
        A=tuple(T(w) for w in pc[m]); B=tuple(T(w) for w in path[:-1])
        return m,A,B
    def min_label(v): return min([v]+[min_label(w) for w in ch[v]])
    return tuple(sorted(T(r) for r in ch[0]))

def inverse(F,n):
    p=[0]*n; pc={}
    def T(t):
        v,A,B=t
        children=[T(a) for a in A]
        for w in children: p[w-1]=v
        pc[v]=tuple(children)
        chain=[T(b) for b in B]+[v]
        for u,w in zip(chain,chain[1:]): p[w-1]=u
        return chain[0]
    for t in F: T(t)
    return tuple(p),pc

def check_levels(F,p,mins,pc,h):
    n=len(p); k=len(F); L=k
    pending=list(F)
    for j in range(1,n+1):
        l=next(i for i,t in enumerate(pending) if t[0]==j)
        v,A,B=pending[l]
        assert len(A)==len(pc[v]) and len(B)==h[v]
        assert len(pending)==L
        assert L==k-(j-1)+sum(min(u,mins[w])<j for w,u in enumerate(p,1) if u)
        pending[l:l+1]=list(A+B)
        L+=len(A)+len(B)-1
    assert not pending and L==0

def canon(t):
    v,A,B=t
    return v,tuple(sorted(map(canon,A))),tuple(map(canon,B))

def inv_signed(F,mark):
    t=F[0]; v,A,B=t
    U=tuple(z for z in F[1:] if z[0]!=mark)
    M=next((z for z in F[1:] if z[0]==mark),None)
    C=sorted(A+U)
    if C:
        w=C[0]
        if w in A:
            A=tuple(z for z in A if z!=w); U=U+(w,)
        else:
            U=tuple(z for z in U if z!=w); A=tuple(sorted(A+(w,)))
    elif M is not None:
        B=(M,)+B; M=None
    elif B:
        M,B=B[0],B[1:]
    else:
        return F,mark
    return ((v,A,B),)+tuple(sorted(U+(() if M is None else (M,)))), None if M is None else M[0]

def sign_weight(F,mark):
    def W(t):
        _,A,B=t
        w=[W(c) for c in A+B]
        return len(A)+sum(z for z,y in w),len(B)+sum(y for z,y in w)
    w=[W(t) for t in F]; k=len(F); m=mark is not None
    return sum(z for z,y in w)+k-1-m,sum(y for z,y in w)+m,(-1)**(k-1)

for n in range(1,7):
    trees=0; decorated=0; images=set(); signed=0; fixed=0
    for p in product(range(n+1),repeat=n):
        if any(u==v for v,u in enumerate(p,1)): continue
        data=forest_data(p)
        if data is None: continue
        trees+=1; ch,mins,pc,h=data
        for orders in product(*(permutations(pc[v]) for v in range(1,n+1))):
            order={v:orders[v-1] for v in range(1,n+1)}
            F=transform({v:list(c) for v,c in ch.items()},order)
            assert inverse(F,n)==(p,order)
            assert F not in images;images.add(F);decorated+=1
            check_levels(F,p,mins,pc,h)
        F=tuple(sorted(map(canon,transform({v:list(c) for v,c in ch.items()},pc))))
        for mark in [None]+[t[0] for t in F[1:]]:
            G,m=inv_signed(F,mark); w=sign_weight(F,mark); w2=sign_weight(G,m)
            assert inv_signed(G,m)==(F,mark)
            if G==F and m==mark:
                assert n==1; fixed+=1
            else:
                assert w[:2]==w2[:2] and w[2]==-w2[2]
            signed+=1
    print(n,trees,decorated,signed,fixed,flush=True)
