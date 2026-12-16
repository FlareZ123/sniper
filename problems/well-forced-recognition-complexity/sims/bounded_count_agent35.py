from itertools import product
from collections import Counter
from fractions import Fraction
import random

def padded(q,E):
    E=list(E)
    for i in range(q):
        a,b=q+2*i,q+2*i+1
        E += [(i,a),(i,b),(a,b)]
    return 3*q,E

def colors(n,E):
    return [f for f in product(range(3),repeat=n) if all(f[u]!=f[v] for u,v in E)]

def clutter(n,E,mode):
    P=colors(n,E); X=3*n; aux=X+1
    U=[7<<(3*i) for i in range(n)]
    F=[]
    for f in P:
        base=(1<<X)|sum(1<<(3*i+c) for i in range(n) for c in range(3) if c!=f[i])
        choices=[]
        for j,(u,v,c) in enumerate((u,v,c) for u,v in E for c in range(3)):
            if mode==1 and f[v]==c:base|=1<<(aux+j)
            if mode==2:
                choices.append(tuple(1<<(aux+2*j+d) for d,w in enumerate((u,v)) if f[w]!=c))
        for a in product(*choices):F.append(base|sum(a))
    return U+F,len(P),aux

def minimal_transversals(edges):
    cur={0}
    for e in edges:
        cand=set()
        for s in cur:
            if s&e:cand.add(s);continue
            p=e
            while p:
                b=p&-p;p-=b;cand.add(s|b)
        mins=[]; buckets={}
        for s in sorted(cand,key=int.bit_count):
            c=s.bit_count()
            if any(z&s==z for j,vs in buckets.items() if j<c for z in vs):continue
            mins.append(s);buckets.setdefault(c,[]).append(s)
        cur=set(mins)
    return cur

def coeffs(n,E,mode,P,h,x,a):
    ans={n:h**n*(3**n-P)}
    if mode==0:ans[n+1]=h**n*P*x
    if mode==1:ans[n+1]=h**n*P*(x+len(E)*a)
    if mode==2:
        ans[n+1]=h**n*P*(x+2*len(E)*a)
        ans[n+2]=h**n*P*len(E)*a*a
    return {i:v for i,v in ans.items() if v}

def weighted_spectrum(T,n,aux,h,x,a):
    out=Counter()
    for s in T:
        val=Fraction(1);p=s
        while p:
            b=p&-p;p-=b;i=b.bit_length()-1
            val*=h if i<3*n else x if i==3*n else a
        out[s.bit_count()]+=val
    return dict(out)

def cut_dp(m,edges,weights):
    adj=[[] for _ in range(2*m)]
    for (u,v),w in zip(edges,weights):adj[u].append((v,w));adj[v].append((u,w))
    def go(u,p):
        a,b=(0,1) if u>=m else (1,0)
        for v,w in adj[u]:
            if v==p:continue
            c,d=go(v,u)
            a,b=a*(c+w*d),b*(c+w*d)+a*d
        return a,b
    return go(0,-1)[1]

def cut_brute(m,edges,weights):
    ans=Fraction(0)
    for bits in range(1<<len(edges)):
        if bits.bit_count()!=m-1:continue
        parent=list(range(2*m))
        def root(u):
            while parent[u]!=u:u=parent[u]
            return u
        val=Fraction(1)
        for j,((u,v),w) in enumerate(zip(edges,weights)):
            if bits>>j&1:val*=w
            else:parent[root(u)]=root(v)
        if len({root(u) for u in range(m,2*m)})==m:ans+=val
    return ans

def incidence(n,E,mode):
    clauses=[(u,v,c) for u,v in E for c in range(3)];m=len(clauses)
    C=m+2*n; rows=[{i,i+1} for i in range(C-1)]
    blocks=[set() for _ in range(3*n)];roots=[]
    for i in range(3*n):
        roots.append(C);blocks[i].add(C);C+=1
    last=roots[:]
    for i in range(n):
        rows += [{m+2*i,roots[3*i],roots[3*i+2]},{m+2*i+1,roots[3*i+1],roots[3*i+2]}]
    aux=[];rowblocks=[]
    for j,(u,v,c) in enumerate(clauses):
        pair=[]; eids=[]
        for w in (u,v):
            i=3*w+c;h,a,b=C,C+1,C+2;C+=3
            blocks[i].update((h,a,b));rows += [{last[i],h},{h,a},{a,b}];eids.append(len(rows)-1);last[i]=h;pair.append((a,b))
        (a,b),(d,e)=pair
        qids=[]
        if mode==0: rows.append({j,a,b,d,e});qids.append(len(rows)-1)
        if mode==1:
            p=C;C+=1;aux.append({p});rows += [{a,b,p},{j,p,d,e}];qids += [len(rows)-2,len(rows)-1]
        if mode==2:
            p,q=C,C+1;C+=2;aux += [{p},{q}];rows += [{a,b,p},{d,e,q},{j,p,q}];qids += [len(rows)-3,len(rows)-2,len(rows)-1]
        rowblocks.append(eids+qids)
    blocks += [set(range(m+2*n))]+aux
    return C,rows,blocks,rowblocks

def subdivide(C,rows,blocks,base):
    adj=[[] for _ in range(C)]
    for r,R in enumerate(rows):
        for c in sorted(R):adj[c].append(r)
    rails=next(i for i,B in enumerate(blocks) if 0 in B)
    oldsize=[len(B)+base*sum(len(adj[c]) for c in B) for B in blocks]
    h=max(oldsize[:rails]);extra={}
    for i in range(rails):
        c=min(blocks[i]);extra[(adj[c][0],c)]=h-oldsize[i]
    rr=[set() for _ in rows]; newblocks=[set(B) for B in blocks];rowrep=[{i} for i in range(len(rows))]
    bid={c:i for i,B in enumerate(blocks) for c in B}
    CC=C
    for r,R in enumerate(rows):
        for c in sorted(R):
            L=base+extra.get((r,c),0);prev=c
            for _ in range(L):
                d=CC;CC+=1;newblocks[bid[c]].add(d)
                rowrep[r].add(len(rr));rr.append({prev,d});prev=d
            rr[r].add(prev)
    assert all(len(B)==h for B in newblocks[:rails])
    return CC,rr,newblocks,rowrep

def close(seed,rows):
    while True:
        old=seed
        for r in rows:
            w=r&~seed
            if w and not w&(w-1):seed|=w
        if seed==old:return seed

def minseed(S,C,rows):
    masks=[sum(1<<i for i in R) for R in rows];s=sum(1<<i for i in S);full=(1<<C)-1
    return close(s,masks)==full and all(close(s^(1<<i),masks)!=full for i in S)

def main():
    rng=random.Random(3517732);cltests=0;ws=0;tree=0;direct=0;trans=0
    for q,E in [(1,[]),(2,[]),(2,[(0,1)])]:
        n,E=padded(q,E)
        for mode in ([0,1,2] if q==1 else [0,1]):
            F,P,aux=clutter(n,E,mode); T=minimal_transversals(F);cltests+=1;trans+=len(T)
            for _ in range(10):
                h,x,a=[Fraction(rng.randint(1,10),rng.randint(1,5)) for _ in range(3)]
                assert weighted_spectrum(T,n,aux,h,x,a)==coeffs(n,E,mode,P,h,x,a)
                ws+=1
            C,rows,B,RB=incidence(n,E,mode);C,rows,B,rowrep=subdivide(C,rows,B,1)
            for s in rng.sample(sorted(T),min(20,len(T))):
                S=[rng.choice(sorted(B[i])) for i in range(len(B)) if s>>i&1]
                assert minseed(S,C,rows),(q,mode,S);direct+=1
            RT=[set() for _ in range(C)]
            for r,R in enumerate(rows):
                for c in R:RT[c].add(r)
            S=[rng.choice(sorted(set().union(*(rowrep[r] for r in rb)))) for rb in RB[:-1]]
            assert minseed(S,len(rows),RT);direct+=1
    for m in range(1,7):
        E=[(i,i+1) for i in range(m-1)]+[(i,i+m) for i in range(m)]
        for _ in range(20):
            w=[Fraction(rng.randint(1,10),rng.randint(1,5)) for _ in E]
            assert cut_dp(m,E,w)==cut_brute(m,E,w);tree+=1
    print(f'PASS {cltests} complete compressed clutters, {trans} exact minimal transversals, {ws} weighted spectra, {tree} weighted tree-cut DP/brute comparisons, {direct} actual subdivided lazy minimality checks')
if __name__=='__main__':main()
