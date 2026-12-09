from collections import Counter
from itertools import combinations

def pairs(xs):
    xs=list(xs); assert len(xs)%2==0
    return list(zip(xs[::2],xs[1::2]))

def construct(s,t,j):
    assert s>=2 and t%2==1 and j>0 and j%2==s%2
    q=s*t; b=j*t; n=s*q+b; k=n//(2*t); L=t*(n-1)
    groups=[list(range(i*q,(i+1)*q)) for i in range(s)]
    B=list(range(s*q,n)); m=min(s,b); eps=s%2; h=s//2; r=(s-m)//2
    selected=list(range(m-eps))+([s-1] if eps else [])
    remaining=[i for i in range(s) if i not in selected]; minus=[]; plus=[]
    for z,(i,l) in enumerate(pairs(remaining)):
        if r%2 and z==r-1:plus.extend([i,l])
        else:minus.append(i);plus.append(l)
    minus_pairs=set(pairs(minus));plus_pairs=set(pairs(plus))
    E=lambda a,b:tuple(sorted((a,b)))
    slots=[g.copy() for g in groups]; M=[]; col={}; reserved={}; cross=[]
    for i,l in combinations(range(s),2):
        c=('c',i,l);cross.append((i,l,c))
        for a in groups[i]:
            for z in groups[l]:col[E(a,z)]=c
        w=t-((i,l) in minus_pairs)+((i,l) in plus_pairs)
        for _ in range(w):M.append(E(slots[i].pop(),slots[l].pop()))
    for i,v in zip(selected,B):
        e=E(slots[i].pop(),v);M.append(e);reserved[i]=e
    for g in slots:M.extend(E(a,z) for a,z in pairs(g))
    Bpairs=[E(a,z) for a,z in pairs(B[m:])];M+=Bpairs
    reserved_set=set(reserved.values())|set(Bpairs)
    pools=[[E(a,z) for a in groups[i] for z in B if E(a,z) not in reserved_set] for i in range(s)]
    D=L-q*q
    for i,l,c in cross:
        for idx,cnt in [(i,D//2),(l,D-D//2)]:
            for _ in range(cnt):col[pools[idx].pop()]=c
    extras=(j-eps)//2; diags=[('d',p) for p in range(h+eps+extras)]
    for i,g in enumerate(groups):
        for a,z in combinations(g,2):col[E(a,z)]=diags[i//2]
    spare=list(Bpairs)
    for i in selected:
        if i==s-1 and eps:spare.append(reserved[i])
        elif i%2==0:col[reserved[i]]=diags[i//2]
        else:spare.append(reserved[i])
    if eps:
        for _ in range((t+1)//2):col[spare.pop()]=diags[h]
    for c in diags[h+eps:]:
        for _ in range(t):col[spare.pop()]=c
    assert not spare
    counts=Counter(col.values());uncol=[e for e in combinations(range(n),2) if e not in col]
    for c in diags:
        for _ in range(L-counts[c]):col[uncol.pop()]=c
    assert not uncol and len(col)==n*(n-1)//2
    assert Counter(col.values())==Counter({c:L for c in set(col.values())}) and len(set(col.values()))==k
    assert sorted(x for e in M for x in e)==list(range(n));mc=Counter(col[e] for e in M)
    f=sum(abs(mc[c]-t) for c in set(col.values()));assert f==2*((max(s-b,0)+3)//4),(s,t,j,f)
    return col,M

if __name__=='__main__':
    cases=0
    for s in range(2,10):
        for t in (1,3,5):
            for j in range(1,8):
                if j%2!=s%2:continue
                construct(s,t,j);cases+=1
    print('positive auxiliary construction:',cases,'PASS')
    base,baseM=construct(3,1,1);s=10;n=s*s
    G=[list(range(i*s,(i+1)*s)) for i in range(s)]
    w=[g[0] for g in G];basecolors=list(set(base.values()));basecolors.sort()
    C={};M=[];slots=[g[1:] for g in G]
    for i,j in combinations(range(s),2):
        for a in G[i]:
            for b in G[j]:C[a,b]=('d',base[i,j]) if (a,b)==(w[i],w[j]) else ('c',i,j)
        M.append((slots[i].pop(),slots[j].pop()))
    for i,g in enumerate(G):
        for a,b in combinations(g,2):C[a,b]=('d',basecolors[i//2])
    M.extend((w[i],w[j]) for i,j in baseM)
    assert len(set(C.values()))==n//2 and set(Counter(C.values()).values())=={n-1}
    assert sorted(x for e in M for x in e)==list(range(n))
    c=Counter(C[tuple(sorted(e))] for e in M);assert sum(abs(c[z]-1) for z in set(C.values()))==2
    print('square transfer K10 -> K100: exact min 2 (analytic lower), witness and balance PASS')
