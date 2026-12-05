"""Exact diagnostics for the two-sided star and cyclic-chain construction."""
from collections import defaultdict, Counter
from itertools import product, combinations
from math import comb


def C(n, r):
    return comb(n,r) if n >= r >= 0 else 0


def r2_graph(a):
    assert a>0 and a%7==0
    schedule=[(4,5,6),(3,5,6),(4,5,6),(2,3,6),(4,5,6),(1,2,3),(4,5,6)]
    groups=[(1,2,3),(4,5,6),(4,5,6),(1,2,3)]+[p for _ in range(a) for p in schedule for _ in range(3)]
    m=len(groups)-1
    assert m==3+21*a
    e={t:sum(t in g for g in groups) for t in range(1,7)}
    assert all(e[t]==2+3*t*a for t in e)
    main=[3*x*(x+m+1) for x in range(1,m+2)]
    marks=[C(e[t],2)+sum(m-j+1 for j,g in enumerate(groups) if t in g) for t in range(1,7)]
    assert marks==[p*a*a+q*a+6 for p,q in [(36,30),(81,36),(135,60),(198,66),(270,90),(351,96)]]
    assert all(x%7!=6 and x%3==0 for x in main)
    assert all(x%7==6 and x%3==0 for x in marks)
    suffix=[0]*(m+2)
    for j in range(m,-1,-1): suffix[j]=suffix[j+1]+3*(j+1)-1
    leaves=[C(m-j+2,2)+suffix[j]+e[t]-1 for j,g in enumerate(groups) for t in g]
    assert all(x%3!=0 for x in leaves)
    counts=main+marks+leaves
    assert min(counts)>0 and len(counts)==len(set(counts))
    T=sum(C(3*x,2) for x in range(1,m+2))+sum(C(x,2) for x in e.values())+3*sum(C(m-j+2,2) for j in range(m+1))
    assert sum(counts)==3*T
    return len(counts),min(counts),T


def higher_star_graph(a,r,p=1,q=1):
    """Independent incidence-list evaluation of formula (1)."""
    L=r+3
    A=list(range(a)); B=list(range(a,2*a)); rows=[]
    for i in range(a):
        for j in range(i+1): rows.append([A[i]]+[v for v in B if v!=B[j]])
    for k in range(1,L+1):
        for j in range(k,a): rows.append([v for v in B[k:] if v!=B[j]])
    for i in range(r): rows.append([v for v in A if v!=A[i]]+B[1:])
    degrees=[0]*(2*a)
    for row in rows:
        for v in row: degrees[v]+=1
    b=len(rows)
    assert all(degrees[i]==i+1+r-(i<r) for i in range(a))
    assert all(degrees[a+j-1]==b-(a-j+1+r*(j==1)+sum((a-k)*(j<=k)+(j>k) for k in range(1,L+1))) for j in range(1,a+1))
    D=[p*C(d,r) for d in degrees]; w=[p*C(d-1,r-1) for d in degrees]; leaf=[]
    for row in rows:
        z=q*C(len(row)-1,r-1)
        for v in row: D[v]+=z
        leaf.append(q*C(len(row),r)+sum(w[v] for v in row))
    vals=D+leaf
    assert min(vals)>0 and len(vals)==len(set(vals)),(a,r,p,q,len(vals),len(set(vals)))
    T=p*sum(C(x,r) for x in degrees)+q*sum(C(len(row),r) for row in rows)
    assert sum(vals)==(r+1)*T
    return len(vals),min(vals),T


def literal_embeddings(FV,FE,fc,HV,HE,hc):
    """Independent injective search, deduplicate literal vertex/colored-arc sets."""
    out=defaultdict(set); inc=defaultdict(set)
    for (a,b),c in HE.items(): out[a,c].add(b); inc[b,c].add(a)
    order=sorted(FV,key=lambda u: -sum(u in e for e in FE))
    cmap=defaultdict(set)
    for v in HV: cmap[hc[v]].add(v)
    images={}; used=set(); seen=set()
    def walk(k):
        if k==len(order):
            seen.add((tuple(sorted(images.values())),tuple(sorted((images[a],images[b],c) for (a,b),c in FE.items()))))
            return
        x=order[k]; cand=cmap[fc[x]]-used
        for y in images:
            if (x,y) in FE: cand&=inc[images[y],FE[x,y]]
            if (y,x) in FE: cand&=out[images[y],FE[y,x]]
        for v in sorted(cand):
            images[x]=v; used.add(v); walk(k+1); used.remove(v); del images[x]
    walk(0)
    return seen


def cyclic_test(h,r,mode):
    # mode=0 uniform; modes 1..4 independently modify vertex, incoming, outgoing, chain labels.
    b=list(range(r)); sing=list(range(r,r+h-1)); FV=set(b+sing)
    fc={v:0 for v in FV}; alpha=[0]*r; beta=[0]*r; gamma=[0]*(h-2)
    if mode==1: fc[b[0]]=1
    if mode==2: alpha[0]=1
    if mode==3: beta[0]=1
    if mode==4: gamma[-1]=1
    FE={(sing[-1],v):alpha[j] for j,v in enumerate(b)}
    FE.update({(v,sing[0]):beta[j] for j,v in enumerate(b)})
    FE.update({(sing[j],sing[j+1]):gamma[j] for j in range(h-2)})
    N=2**(h-2); HV=set(); HE={}; hc={}; comps=[]; types={}
    def vertex(color):
        x=len(HV); HV.add(x); hc[x]=color; return x
    for i in range(N):
        # Two copies of a leaf type, r distinct prototypes, two or three centers.
        B=[vertex(fc[b[j%r]]) for j in range(r+1)]
        types.update({v:(fc[b[j%r]],alpha[j%r],beta[j%r]) for j,v in enumerate(B)})
        Cside=[vertex(fc[sing[0]]) for _ in range(r+1)]
        for j,x in enumerate(B):
            for k,y in enumerate(Cside):
                if (i+j+k)%5!=0: HE[x,y]=types[x][2]
        comps.append((B,Cside))
    blocks=[]
    for t in range(1,h-1):
        blocks.append([vertex(fc[sing[t]]) for _ in range(N//2**t)])
    for i,(B,Cside) in enumerate(comps):
        for v in Cside: HE[v,blocks[0][i//2]]=gamma[0]
        for v in B: HE[blocks[-1][0],v]=types[v][1]
    for t in range(len(blocks)-1):
        for j,v in enumerate(blocks[t]): HE[v,blocks[t+1][j//2]]=gamma[t+1]
    wanted=Counter((fc[v],alpha[j],beta[j]) for j,v in enumerate(b))
    expected=set()
    for i,(B,Cside) in enumerate(comps):
        chain=[blocks[t][i//2**(t+1)] for t in range(len(blocks))]
        for y in Cside:
            for leaves in combinations([v for v in B if (v,y) in HE],r):
                if Counter(types[v] for v in leaves)!=wanted: continue
                arcs=[(v,y,HE[v,y]) for v in leaves]+[(y,chain[0],HE[y,chain[0]])]+[(u,v,HE[u,v]) for u,v in zip(chain,chain[1:])]+[(chain[-1],v,HE[chain[-1],v]) for v in leaves]
                expected.add((tuple(sorted((*leaves,y,*chain))),tuple(sorted(arcs))))
        if mode==0:
            for x in B:
                for leaves in combinations([v for v in Cside if (x,v) in HE],r):
                    arcs=[(x,v,HE[x,v]) for v in leaves]+[(v,chain[0],HE[v,chain[0]]) for v in leaves]+[(u,v,HE[u,v]) for u,v in zip(chain,chain[1:])]+[(chain[-1],x,HE[chain[-1],x])]
                    expected.add((tuple(sorted((x,*leaves,*chain))),tuple(sorted(arcs))))
    actual=literal_embeddings(FV,FE,fc,HV,HE,hc)
    assert expected==actual,(h,r,mode,len(expected),len(actual))
    return len(HV),len(actual)


if __name__=='__main__':
    n=v=0
    for a in range(7,701,7):
        N,_,_=r2_graph(a); n+=1; v+=N
    print('r=2 modular family:',n,'parameters,',v,'vertices')
    n=v=0
    for r in range(3,8):
        for a in (64,96,128):
            for p,q in ((1,1),(3,2),(2,7)):
                N,_,_=higher_star_graph(a,r,p,q); n+=1; v+=N
    print('r>=3 two-side family:',n,'parameters,',v,'vertices')
    n=v=t=0
    for h in range(3,6):
        for r in (2,3):
            for mode in range(5):
                N,T=cyclic_test(h,r,mode); n+=1; v+=N; t+=T
    print('cyclic literal tests:',n,'hosts,',v,'vertices,',t,'distinct copies')
