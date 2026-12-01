from selector_review44 import Graph, combinations, product, satisfiable, check

def one_clique(formulas, universal=True):
    formulas=list(formulas)
    if len(formulas)<2: formulas.append(((1,),))
    assert len(formulas)>=2 and all(formulas)
    g=Graph();T=[];P=[];C=[];states=[];parts=[[],[],[]]
    for f in formulas:
        v=[]
        n=max([abs(lit) for c in f for lit in c]+[0])
        for _ in range(n):
            cyc=g.cycle8();v.append(cyc[:2]);parts[0]+=cyc[::2];parts[1]+=cyc[1::2]
        states.append(v)
        cyc=g.cycle8();parts[0]+=cyc[1::2];parts[1]+=cyc[::2]
        t=g.vertex();p=g.vertex();T.append(t);P.append(p);parts[0].append(t);parts[1].append(p)
        g.edge(t,cyc[0])
        cs=[g.vertex() for _ in f];C.append(cs);parts[2]+=cs
        for c,ls in zip(cs,f):
            for l in set(ls): g.edge(c,v[abs(l)-1][int(l>0)])
    q=g.vertex();parts[1].append(q)
    c0=g.vertex();parts[2].append(c0);g.clique(parts[2])
    for i,t in enumerate(T):
        g.edge(t,q);g.edge(c0,t);g.edge(c0,P[i])
        for j,p in enumerate(P):
            if i!=j:g.edge(t,p)
        for c in C[i]:
            g.edge(c,q)
            for j in range(len(T)):
                if i!=j:g.edge(c,T[j]);g.edge(c,P[j])
    g.edge(c0,q)
    if universal:parts[2].append(g.universal())
    assert sorted(sum(parts,[]))==list(range(len(g.a)))
    for i,V in enumerate(parts):
        for v,w in combinations(V,2):assert bool(g.a[v]>>w&1)==(i==2)
    gens=[]
    for i,f in enumerate(formulas):
        if satisfiable(f):continue
        w=[0]*len(g.a);w[P[i]]=1;w[q]=-1
        for c in C[i]:w[c]=-1
        gens.append(w)
    return g,{p:gens for p in (0,2,3,5,7)}

if __name__=='__main__':
    forms=[((),),((1,),),((1,),(-1,)),((1,-1),),((1,2),(-1,),(-2,))]
    initial=([(f,) for f in forms[:3]]+list(product(forms[:3],repeat=2)))[:10]
    extra=[(((),),((),),((),)),(((),),((),),((1,),)),(((1,-1),),((),))]
    for i,fs in enumerate(initial+extra):
        g,gens=one_clique(fs,i%2==0)
        n=check(g,gens)
        print(i,'n',len(g.a),'d',len(gens[0]),'MIS',n,flush=True)
    print('PASS',len(initial)+len(extra))
