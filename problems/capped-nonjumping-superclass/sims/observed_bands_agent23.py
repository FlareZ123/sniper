#!/usr/bin/env python3
"""Exact observed-rank-band diagnostics. Standard library only, no solver."""
from itertools import product, combinations
from collections import defaultdict
from random import Random


def diagonal_free(rows):
    p=len(rows[0]); masks=[sum(x<<j for j,x in enumerate(row)) for row in rows]
    for i,a in enumerate(masks):
        for b in masks[i+1:]:
            x=a&~b; y=b&~a
            if x and y and (x&-x).bit_length()<y.bit_length():
                return False
    return True


def trace(M):
    q,p=len(M),len(M[0]); P=sorted(range(q),key=lambda u:M[u],reverse=True)
    ranks=[]; deg=[]; swaps=0; disps=[]
    for j in range(p):
        k=sum(M[u][j] for u in P); zeros=inv=0
        for u in P:
            if M[u][j]: inv+=zeros
            else: zeros+=1
        Q=[u for u in P if M[u][j]]+[u for u in P if not M[u][j]]
        rank=[0]*q
        for h,u in enumerate(Q,1):rank[u]=h
        if ranks:
            assert sum(abs(a-b) for a,b in zip(rank,ranks[-1]))==2*inv
            disps.append(inv)
        else: assert inv==0
        swaps+=inv; ranks.append(rank); deg.append(k); P=Q
    return ranks,deg,swaps,disps


def runs(S,J):
    """Maximal consecutive membership runs in filtered list J, local indices."""
    out=[]; active={}
    for z,j in enumerate(J):
        A=S[j]
        for u in list(active):
            if u not in A:out.append((u,active.pop(u),z))
        for u in A:
            if u not in active:active[u]=z
    out.extend((u,l,len(J)) for u,l in active.items());return out


def dyadic(l,r):
    while l<r:
        t=1
        while l%(2*t)==0 and l+2*t<=r:t*=2
        yield l,l+t
        l+=t


def band(ranks,deg,a,h):
    S=[{u for u,x in enumerate(rank) if a<x<=h} for rank in ranks]
    J=[j for j,k in enumerate(deg) if k>=h]
    Q=[j for j,k in enumerate(deg) if a<k<h]
    F=[(u,J[l],J[r-1],h) for u,l,r in runs(S,J)]
    R=runs(S,Q); nodes=defaultdict(set)
    for u,l,r in R:
        blocks=list(dyadic(l,r));cnt=defaultdict(int)
        assert [x for x,y in blocks]==sorted(x for x,y in blocks)
        assert sum(y-x for x,y in blocks)==r-l
        for x,y in blocks:
            assert u not in nodes[x,y];nodes[x,y].add(u);cnt[y-x]+=1
        assert max(cnt.values(),default=0)<=2
    D=[(tuple(sorted(A)),tuple(Q[l:r])) for (l,r),A in nodes.items()]
    return F,R,D


def star_partition(M,U,J):
    gr=defaultdict(list);gc=defaultdict(list)
    for u in U:
        N=tuple(j for j in J if M[u][j]);
        if N:gr[N].append(u)
    for j in J:
        N=tuple(u for u in U if M[u][j]);
        if N:gc[N].append(j)
    a=[(tuple(A),N) for N,A in gr.items()];b=[(N,tuple(B)) for N,B in gc.items()]
    cost=lambda P:sum(len(A)+len(B) for A,B in P)
    return min((a,b),key=cost)


def hierarchy(ids,key,branch,d):
    ids=tuple(sorted(ids,key=key))
    if not ids:return None
    if d==0:assert len(ids)==1;return (ids,[])
    if len(ids)==1:return (ids,[])
    step=(len(ids)+branch-1)//branch
    return ids,[hierarchy(ids[i:i+step],key,branch,d-1) for i in range(0,len(ids),step)]


def canonical(node,pred):
    if node is None:return []
    ids,kids=node
    if pred(ids[-1]):return [node]
    if not pred(ids[0]):return []
    return [v for c in kids for v in canonical(c,pred)]


def full_partition(F,deg,d=3):
    if not F:return []
    branch=2
    while branch**d<len(F):branch+=1
    root=hierarchy(range(len(F)),lambda i:(F[i][1],i),branch,d)
    H2={};H3={};groups=defaultdict(list)
    for j,k in enumerate(deg):
        for a in canonical(root,lambda i:F[i][1]<=j):
            ak=a[0]
            if ak not in H2:H2[ak]=hierarchy(ak,lambda i:(-F[i][2],i),branch,d)
            for b in canonical(H2[ak],lambda i:F[i][2]>=j):
                bk=b[0]
                if (ak,bk) not in H3:H3[ak,bk]=hierarchy(bk,lambda i:(F[i][3],i),branch,d)
                for c in canonical(H3[ak,bk],lambda i:F[i][3]<=k):groups[ak,bk,c[0]].append(j)
    out=[]
    for (_,_,ids),J in groups.items():
        U=tuple(F[i][0] for i in ids);assert len(U)==len(set(U));out.append((U,tuple(J)))
    assert sum(len(U) for U,J in out)<=(d+1)**3*len(F)
    assert sum(len(J) for U,J in out)<=len(deg)*(d*(branch-1)+1)**3
    return out


def check_partition(M,P):
    seen=set()
    for A,B in P:
        assert A and B
        for u in A:
            for j in B:
                assert M[u][j] and (u,j) not in seen;seen.add((u,j))
    assert len(seen)==sum(map(sum,M))


def score(M,ranks,deg,B,check=True):
    q=len(M);p=len(M[0]);F=[];R=0;D=[];globalR=q;old=None
    for rank in ranks:
        new=[sum(h<x for h in B[1:-1]) for x in rank]
        if old is not None:globalR+=sum(a!=b for a,b in zip(old,new))
        old=new
    for a,h in zip(B,B[1:]):
        f,r,d=band(ranks,deg,a,h);F.extend(f);R+=len(r);D.extend(d)
        assert all(len(U)<=h-a for U,J in d)
    assert len(F)<=globalR and R<=globalR
    per=defaultdict(lambda:[0,0]);products=set()
    for U,J in D:
        per[len(J)][0]+=len(U);per[len(J)][1]+=len(J)
        if check:
            for u in U:
                for j in J:
                    assert (u,j) not in products;products.add((u,j))
    assert all(r<=2*R and t<=p for r,t in per.values())
    if check:
        expect={(u,j) for j,k in enumerate(deg) for u,x in enumerate(ranks[j])
                if any(a<k<h and a<x<=h for a,h in zip(B,B[1:]))}
        assert products==expect
    P=[pair for U,J in D for pair in star_partition(M,U,J)]
    if check:check_partition(M,full_partition(F,deg)+P)
    return len(F)+sum(len(A)+len(B) for A,B in P),len(F),R,globalR


def optimize(M,ranks,deg):
    q=len(M);v=[0]+[10**30]*q;prev=[None]*(q+1)
    for h in range(1,q+1):
        for a in range(h):
            F,R,D=band(ranks,deg,a,h)
            c=len(F)+sum(len(A)+len(B) for U,J in D for A,B in star_partition(M,U,J))
            if v[a]+c<v[h]:v[h]=v[a]+c;prev[h]=a
    B=[q]
    while B[-1]>0:B.append(prev[B[-1]])
    B=B[::-1];assert score(M,ranks,deg,B)[0]==v[q]
    return v[q],B


def grid(q,b,s,deg):
    G=[0]+[h for h in range(1,q) if h%b==s]+[q]
    B={0,q}
    for k in deg:
        B.add(max(h for h in G if h<=k));B.add(min(h for h in G if h>=k))
    return sorted(B)


def sat(M,ranks,deg,b):
    q,p=len(M),len(M[0]);active={h for h in range(1,q) if any(0<k<q and abs(h-k)<b for k in deg)}
    D=0;Ah=0;Dstep=0
    for x,y in zip(ranks,ranks[1:]):
        counts=[sum(h in active for h in range(min(i,j),max(i,j))) for i,j in zip(x,y)]
        D+=sum(min(b,c) for c in counts);Ah+=sum(counts);Dstep+=min(q*b,sum(counts))
    assert D<=Dstep<=Ah
    total=0
    for s in range(b):
        B=grid(q,b,s,deg);R=q
        for x,y in zip(ranks,ranks[1:]):
            R+=sum(any(min(i,j)<=h<max(i,j) for h in B[1:-1]) for i,j in zip(x,y))
        total+=R
    assert total<=b*q+D


def dense_fixture(m):
    b=m*m;q=m*b;P=list(range(q));cols=[];cuts=[]
    def add(k):
        S=set(P[:k]);cols.append(tuple(int(u in S) for u in reversed(range(q))));cuts.append(k)
    lo,hi=1,q-1
    while lo<=hi:
        add(lo);lo+=1
        if lo<=hi:add(hi);hi-=1
    swaps=0
    for stop in range(m-1,0,-1):
        for a in range(stop):
            h=(a+1)*b;add(h);P[a*b:(a+2)*b]=P[(a+1)*b:(a+2)*b]+P[a*b:(a+1)*b];add(h);swaps+=1
    M=list(map(tuple,zip(*cols)));assert diagonal_free(M)
    ranks,deg,A,_=trace(M);assert A==b*b*swaps
    B=list(range(0,q+1,b));_,F,R,G=score(M,ranks,deg,B,check=m<=6)
    assert R==q and G==q+2*b*swaps and b*swaps<=F<=G
    assert len(set(M))==q and set(deg)==set(range(1,q))
    assert sum(abs(a-c) for a,c in zip(deg,deg[1:]))>=(q-2)*(q-1)//2
    return q,len(cols),A,F,R,G


def main():
    mats=cases=dp=shifts=0
    for q,p in [(1,4),(2,4),(3,3),(3,4),(4,3)]:
        for flat in product(range(2),repeat=q*p):
            M=[flat[i*p:(i+1)*p] for i in range(q)]
            if not diagonal_free(M):continue
            ranks,deg,_,_=trace(M);mats+=1;vals=[]
            for mask in range(1<<(q-1)):
                B=[0]+[h for h in range(1,q) if mask>>(h-1)&1]+[q]
                vals.append(score(M,ranks,deg,B)[0]);cases+=1
            assert optimize(M,ranks,deg)[0]==min(vals);dp+=1
            for b in range(1,q+1):sat(M,ranks,deg,b);shifts+=b
    rng=Random(23)
    for _ in range(100):
        q,p=rng.randrange(2,13),rng.randrange(2,13)
        slopes=sorted([rng.randrange(-20,21) for _ in range(q)],reverse=False)
        intercepts=[rng.randrange(-60,61) for _ in range(q)]
        xs=sorted(rng.sample(range(-30,31),p));ys=[rng.randrange(-200,201) for _ in xs]
        M=[tuple(int(s*x+c>=y) for x,y in zip(xs,ys)) for s,c in zip(slopes,intercepts)]
        if not diagonal_free(M):M=M[::-1]
        assert diagonal_free(M);ranks,deg,_,_=trace(M);mats+=1
        for _ in range(8):
            B=[0]+[h for h in range(1,q) if rng.randrange(2)]+[q];score(M,ranks,deg,B);cases+=1
        optimize(M,ranks,deg);dp+=1
        for b in range(1,q+1):sat(M,ranks,deg,b);shifts+=b
    print('PASS',f'matrices={mats} bands={cases} DP={dp} grid_shifts={shifts}',flush=True)
    print('dense fixture (q,p,A,F,R,G):',flush=True)
    for m in range(2,8):print(m,dense_fixture(m),flush=True)

if __name__=='__main__':main()
