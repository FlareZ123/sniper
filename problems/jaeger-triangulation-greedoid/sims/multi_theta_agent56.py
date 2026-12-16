"""Seeded sanity tests: generalized theta classification and analytic rank-two boundary."""
from itertools import product, combinations
from random import Random
from rank_threshold_agent56 import tours, compatible, greed_rank2

def make(rng,k):
    H=rng.choice((-2,-1,0,1,2))
    E=[]; P=[]; S=[]; V=[];n=2
    for i in range(k):
        ell=abs(H)+2*rng.randint(1,2 if k<=3 else 1)
        signs=[1]*((ell+H)//2)+[-1]*((ell-H)//2);rng.shuffle(signs)
        if abs(H)==2 and rng.randrange(3)==0:ell=2;signs=[H//2]*2
        v=[0,*range(n,n+ell-1),1];n+=ell-1;V.append(v)
        p=[]
        for a,b,s in zip(v,v[1:],signs):
            p.append(len(E));E.append((a,b) if s==1 else (b,a))
        P.append(p);S.append(signs)
    R=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):R[u].append(i);R[v].append(i)
    for r in R:rng.shuffle(r)
    v=rng.randrange(n);base=(v,rng.choice(R[v]))
    return E,P,S,V,R,base

def family(P,S,order):
    B=set();k=len(P)
    for j in range(k):
        opts=[]
        for a,i in enumerate(order):
            if a==j:continue
            sg=-1 if a<j else 1
            opts.append([e for e,s in zip(P[i],S[i]) if s==sg])
        B.update(frozenset(x) for x in product(*opts))
    return B

def predict(P,S,V,R,base):
    v,e=base;k=len(P)
    def order_at(u,first):
        rr=R[u];i=rr.index(first);seq=rr[i:]+rr[:i]
        lookup={p[0] if u==0 else p[-1]:j for j,p in enumerate(P)}
        seq=[lookup[x] for x in seq]
        return seq[::-1] if u==0 else seq
    if v in (0,1):return family(P,S,order_at(v,e)),True,None
    b=next(i for i,vs in enumerate(V) if v in vs)
    h=V[b].index(v);sigma=1 if e==P[b][h] else -1
    at_s=order_at(0,P[b][0]);at_t=order_at(1,P[b][-1]);at_s.remove(b);at_t.remove(b)
    if sigma==1:at_s.append(b);at_t.append(b)
    else:at_s.insert(0,b);at_t.insert(0,b)
    X={e for j,(e,s) in enumerate(zip(P[b],S[b])) if j>=h and s==sigma}
    Y={e for j,(e,s) in enumerate(zip(P[b],S[b])) if j<h and s==sigma}
    Fs,Ft=family(P,S,at_s),family(P,S,at_t)
    Bb=set(P[b]);J={x for x in Fs if not x&Bb or x&X}|{x for x in Ft if not x&Bb or x&Y}
    tri=not X or not Y or Fs==Ft
    reverse=not tri and all(all(s==-sigma for s in S[i]) for i in range(k) if i!=b)
    return J,tri,reverse

def run():
    rng=Random(5608123);stats={}
    for k in (2,3,4,5):
        for _ in range(60):
            E,P,S,V,R,base=make(rng,k)
            C=[frozenset(x) for j in range(k) for x in product(*(p for i,p in enumerate(P) if i!=j))]
            J=set(tours(E,R,base,C));F,t,reverse=predict(P,S,V,R,base)
            assert J==F,(k,E,R,base,J^F)
            if len(J)<=200:assert t==all(compatible(E,b,c) for b,c in combinations(J,2))
            if k==3:
                g,_=greed_rank2(list(J));assert g==bool(t or reverse),(E,R,base,t,reverse,g)
            stats[k,t]=stats.get((k,t),0)+1
    print('PASS 240 generalized theta instances:',stats)

if __name__=='__main__':run()
