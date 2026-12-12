# Deterministic exact finite examples for the near-axis Gale construction.
import itertools as it, random,collections

def det(A):
    n=len(A);B=[list(x) for x in A];sg=1;q=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if B[i][k]),None)
        if i is None:return 0
        if i!=k:B[i],B[k]=B[k],B[i];sg=-sg
        p=B[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=B[i][j]*p-B[i][k]*B[k][j];assert z%q==0;B[i][j]=z//q
            B[i][k]=0
        q=p
    return sg*B[-1][-1]

def example(r,delta):
    # One shared positive column with target c=r-1 and membership 0..delta.
    c=r-1;J=set(range(delta+1));rng=random.Random(40000+100*r+delta)
    while True:
        G=[];T=[[] for _ in range(r)];target=[];membership=[];shared=None
        # First r columns are the negative columns N_i.
        for i in range(r):G.append([0]*r);T[i].append(i);target.append(-1);membership.append({i})
        for i in range(r):
            for j in range(r):
                if i==j:continue
                if j==c and i in J:
                    if shared is not None:T[i].append(shared);continue
                    A=J;shared=len(G)
                else:A={i}
                v=[0 if k in A else (10**7 if k==j else rng.randrange(1,1000)) for k in range(r)]
                T[i].append(len(G));G.append(v);target.append(j);membership.append(A)
        for i in range(r):G[i]=[-sum(G[j][k] for j in T[i][1:]) for k in range(r)]
        m=len(G);plants={sum(1<<j for j in t) for t in T};dm={};ok=True
        for S in it.combinations(range(m),r):
            z=sum(1<<j for j in S);D=det([G[j] for j in S]);dm[z]=D
            if (D==0)!=(z in plants):ok=False;break
        if ok:break
    circuits=set(plants)
    for S in it.combinations(range(m),r+1):
        z=sum(1<<j for j in S);v=[(-1)**k*dm[z^(1<<j)] for k,j in enumerate(S)]
        if all(x>0 for x in v) or all(x<0 for x in v):circuits.add(z)
    ax=[[j for j in range(r,m) if target[j]==a] for a in range(r)];expect=set(plants)
    for i in range(r):
        for h in range(r):
            if i==h:continue
            for P in it.product(*(ax[j] for j in range(r) if j!=i)):
                if all(i in membership[p] for p in P):continue
                expect.add((1<<i)|(1<<h)|sum(1<<p for p in P))
    assert circuits==expect
    n=r+(r-1)*((r-delta)*(r-1)**(r-1)-r);assert len(circuits)==n
    print('r delta',r,delta,'m',m,'vertices',n,'G rows',list(map(list,zip(*G))),flush=True)
    if m<=17:
        full=(1<<m)-1;d=m-r-1;fac=collections.Counter();ind=set();data=sorted(circuits);bycol=[sum(1<<j for j,z in enumerate(data) if z>>i&1) for i in range(m)];active=(1<<n)-1
        states={active}
        for a in bycol:states|={s&~a for s in states}
        for s in states:
            if s.bit_count()<2:continue
            K=0;C=full;t=0
            while s:
                j=(s&-s).bit_length()-1;s&=s-1;z=data[j];K|=z;C&=z;t+=z in plants
            k=K.bit_count()-r-1
            if k>=2 and k<d and C.bit_count()+t==r:ind.add(k)
        spectrum=[k for k in range(2,d) if k not in ind]
        assert spectrum==list(range(2*r-2,d));print('face states',len(states),'spectrum',spectrum,flush=True)

for r,delta in [(3,0),(4,0),(4,1),(5,0),(5,2)]:example(r,delta)
