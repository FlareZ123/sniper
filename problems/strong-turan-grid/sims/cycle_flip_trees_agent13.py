"""Check only explicitly used live-cycle updates, not the full live closure."""
from random import Random

def root(tree,r):
    p={r:None};d={r:0};order=[r]
    for u in order:
        for v in tree[u]:
            if v not in p:p[v]=u;d[v]=d[u]+1;order.append(v)
    assert len(order)==len(tree)
    return p,d,order

class Flips:
    def __init__(self,cycle):
        self.seed=tuple(cycle);self.L=len(cycle);self.used=set(cycle)
        assert self.L>=4 and self.L%2==0 and len(self.used)==self.L
        self.live={self.seed};self.edges={frozenset((cycle[i-1],cycle[i])) for i in range(self.L)}
    def flip(self,witness,i,new,contexts=()):
        assert witness in self.live and new not in self.used
        c=witness[i];ab=frozenset((witness[(i-1)%self.L],witness[(i+1)%self.L]))
        self.used.add(new);self.edges.update(frozenset((new,v)) for v in ab)
        out=[]
        for ctx in (witness,*contexts):
            assert ctx in self.live and ctx[i]==c
            assert frozenset((ctx[(i-1)%self.L],ctx[(i+1)%self.L]))==ab
            z=ctx[:i]+(new,)+ctx[i+1:]
            assert len(set(z))==self.L
            self.live.add(z);out.append(z)
        return out

def branch_witness(T):
    for r in T:
        if len(T[r])>=3:
            for a in T[r]:
                if len(T[a])>=2:
                    b=next(v for v in T[r] if v!=a)
                    ap=next(v for v in T[a] if v!=r)
                    return r,a,ap,b
    return None

def star_center(T):
    return next((u for u in T if len(T[u])==len(T)-1),None)

def check_edges(F,T,S,chord):
    wanted={frozenset(((u,v),(up,v))) for u in T for up in T[u] for v in S}
    wanted|={frozenset(((u,v),(u,vp))) for u in T for v in S for vp in S[v]}
    assert {(u,v) for u in T for v in S}<=F.used
    assert wanted<=F.edges and chord in F.edges-wanted
    return len(F.used),len(F.live)

def check_branch(T,S):
    r,a,ap,b=branch_witness(T);s=next(iter(S))
    pt,dt,ot=root(T,r);ps,ds,os=root(S,s)
    L=max(4,max(dt.values())+max(ds.values())+2)
    L+=L%2
    seed=[('aux',i) for i in range(L)]
    seed[:3]=[(r,s),(a,s),(ap,s)]
    F=Flips(seed)
    tstate={u:F.seed for u in (r,a,ap)}
    for t in ot[1:]:
        if t in tstate:continue
        tstate[t]=F.flip(tstate[pt[t]],dt[t],(t,s))[0]
    assert frozenset(((b,s),(ap,s))) in F.edges
    combined={(t,s):c for t,c in tstate.items()}
    for v in os[1:]:
        cs=[combined[(t,ps[v])] for t in ot]
        new=F.flip(cs[0],L-ds[v],(r,v),cs[1:])
        combined.update({(t,v):c for t,c in zip(ot,new)})
    def anc(p,u):
        A=set()
        while u is not None:A.add(u);u=p[u]
        return A
    at={t:anc(pt,t) for t in ot};ass={v:anc(ps,v) for v in os}
    for t,v in combined:
        c=combined[t,v]
        assert all(c[dt[x]]==(x,s) for x in at[t])
        assert all(c[(-ds[y])%L]==(r,y) for y in ass[v])
    inside=sorted(((t,v) for t in ot[1:] for v in os[1:]),key=lambda z:dt[z[0]]+ds[z[1]])
    for t,v in inside:
        slot=(dt[t]-ds[v])%L
        center=(pt[t],ps[v]);nbrs=frozenset(((pt[t],v),(t,ps[v])))
        keys=[(u,w) for u,w in combined if t in at[u] and v in ass[w]]
        cs=[combined[k] for k in keys]
        for c in cs:
            assert c[slot]==center
            assert frozenset((c[(slot-1)%L],c[(slot+1)%L]))==nbrs
        new=F.flip(cs[0],slot,(t,v),cs[1:])
        combined.update(zip(keys,new))
    return check_edges(F,T,S,frozenset(((b,s),(ap,s))))

def check_stars(T,S):
    r=star_center(T);s=star_center(S)
    A=list(T[r]);B=list(S[s]);assert len(A)>=2
    z=(A[0],B[0]);F=Flips([(r,s),(A[0],s),z,(r,B[0])])
    ca={A[0]:F.seed}
    for a in A[1:]:ca[a]=F.flip(F.seed,1,(a,s))[0]
    cb={(a,B[0]):ca[a] for a in A}
    for b in B[1:]:
        contexts=[ca[a] for a in A]
        new=F.flip(contexts[0],3,(r,b),contexts[1:])
        cb.update({(a,b):c for a,c in zip(A,new)})
    for a in A:
        for b in B:
            if (a,b)!=z:F.flip(cb[a,b],2,(a,b))
    return check_edges(F,T,S,frozenset(((A[1],s),z)))

def make(n,kind,rng):
    T={i:[] for i in range(n)}
    for v in range(1,n):
        u=v-1 if kind==0 else (0 if kind==1 else rng.randrange(v))
        T[u].append(v);T[v].append(u)
    return T

def run():
    rng=Random(13927);counts=[0,0];verts=live=0
    for n in range(2,15):
        for m in range(2,15):
            for k in range(5):
                for j in range(5):
                    T=make(n,k,rng);S=make(m,j,rng)
                    if branch_witness(T):out=check_branch(T,S);counts[0]+=1
                    elif branch_witness(S):out=check_branch(S,T);counts[0]+=1
                    elif star_center(T) is not None and star_center(S) is not None and max(n,m)>2:
                        if n<3:T,S=S,T
                        out=check_stars(T,S);counts[1]+=1
                    else:continue # path-factor proof has its own replay
                    verts+=out[0];live+=out[1]
    print(f'branch cases={counts[0]}, star cases={counts[1]}, total vertex labels={verts}, recorded live cycles={live}: PASS')
if __name__=='__main__':run()
