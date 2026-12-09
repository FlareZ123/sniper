#!/usr/bin/env python3
"""Independent exact encoder/decoder diagnostic for cube-zero rarity.

Input: one triangular distance-monoid table per line, as printed by
formal_integrality_fast_agent36.cpp (n<=9).  This is a finite replay of the
structural compression, not the proof of the asymptotic counting estimate.
"""
from bisect import bisect_left
from collections import Counter, deque
from itertools import combinations_with_replacement, product
import sys


def unpack(line, n):
    a=[[max(i,j) for j in range(n+1)] for i in range(n+1)]
    vals=list(map(int,line.strip()))
    assert len(vals)==n*(n+1)//2
    for (i,j),v in zip(combinations_with_replacement(range(1,n+1),2),vals):
        a[i][j]=a[j][i]=v
    return a


def blocks(R, cuts):
    m={r:sum(c<i for c in cuts) for i,r in enumerate(R)}
    rr=[next(r for r in R if m[r]==j) for j in range(len(cuts)+1)]
    return m,rr


def place(n, Rtypes, Q, cuts, cutcounts, flatgaps):
    # The gap -1 is before R, gap i is between R_i,R_(i+1).
    gaps=Counter(flatgaps)
    gaps.update(dict(zip((-1,)+cuts,cutcounts)))
    types=['B']*gaps[-1]
    for i,x in enumerate(Rtypes):
        types.append(x)
        types.extend(['B']*gaps[i])
    assert len(types)+len(Q)==n
    it=iter(types)
    kinds={r:('Q' if r in Q else next(it)) for r in range(1,n+1)}
    R=[r for r in kinds if kinds[r] in ('P','F')]
    F=[r for r in R if kinds[r]=='F']
    P=[r for r in R if kinds[r]=='P']
    B=[r for r in kinds if kinds[r]=='B']
    phi={r:F[bisect_left(F,r)] for r in range(n+1)}
    bl,rr=blocks(R,cuts)
    keep=[];rep={};groups={}
    for r in B:
        gap=bisect_left(R,r)-1
        if gap==-1 or gap in cuts:
            rep[r]=r;keep.append(r)
        else:
            key=bl[R[gap]],phi[r]
            if key not in groups:
                groups[key]=r;keep.append(r)
            rep[r]=groups[key]
    return F,P,B,R,phi,bl,rr,keep,rep


def table_reps(T, keep, R, F, bl, rr):
    # For every block without a fixed rank choose a deterministic pair.
    fixed={bl[r]:r for r in reversed(F)}
    pairs={}
    for x,y in product(keep,repeat=2):
        j=bl[T[x,y]]
        if j not in fixed and j not in pairs:
            pairs[j]=x,y
    assert set(fixed)|set(pairs)==set(range(len(rr)))
    cols=sorted(set(y for x,y in pairs.values()))
    return fixed,pairs,cols


def encode(a, exhaustive=True):
    n=len(a)-1
    e=1
    while a[e][1]!=e:
        assert a[e][1]>e
        e=a[e][1]
    assert a[e][e]==e
    F=[r for r in range(1,n+1) if a[e][r]==r]
    nf=[r for r in range(1,n+1) if r not in F]
    phi={r:F[bisect_left(F,r)] for r in range(n+1)}
    assert all(a[e][r]==phi[r] for r in range(n+1))
    assert all((a[1][r]==r)==(r in F) for r in range(1,n+1))
    assert all(a[phi[x]][phi[y]]==phi[a[x][y]] for x,y in product(range(n+1),repeat=2))
    assert all(a[x][y]==a[x][phi[y]] for x,y in product(F,range(n+1)))
    # The large-fixed-part encoding: all nonfixed pair values from compressed
    # ranks and their fixed-point fiber. Check it independently of the small code.
    allmap={(phi[r],bisect_left(nf,r)):r for r in range(1,n+1)}
    assert all(allmap[phi[a[x][y]],bisect_left(nf,a[x][y])]==a[x][y]
               for x,y in product(nf,repeat=2))
    B=[r for r in nf if not any(a[i][j]==r for i in range(1,r) for j in range(i,r))]
    assert all(a[x][y]>max(x,y) for x,y in product(B,repeat=2))
    P=sorted({a[x][y] for x,y in product(B,repeat=2)}-set(F))
    Q=tuple(r for r in nf if r not in B and r not in P)
    R=sorted(F+P)
    Rtypes=tuple('F' if r in F else 'P' for r in R)
    cuts=tuple(i for i in range(len(R)-1) if any(a[R[i]][b]!=a[R[i+1]][b] for b in B))
    good=[bisect_left(P,R[i]) for i in cuts if R[i] in P]  # V cuts 0,...,p-1
    bad=len(cuts)-len(good)
    assert bad<=len(F)-1
    gaps=Counter(bisect_left(R,b)-1 for b in B)
    cutcounts=tuple(gaps[i] for i in (-1,)+cuts)
    flatgaps=tuple(i for i in sorted(gaps) if i!=-1 and i not in cuts for _ in range(gaps[i]))
    FF,PP,BB,RR,ph,bl,rr,keep,rep=place(n,Rtypes,Q,cuts,cutcounts,flatgaps)
    assert (FF,PP,BB,RR,ph)==(F,P,B,R,phi)
    for x in B:
        assert all(a[x][y]==a[rep[x]][y] for y in B)
        assert all(a[x][r]==a[rep[x]][r] for r in R)
    assert set(P)<={a[x][y] for x,y in product(keep,repeat=2)}
    assert len(flatgaps)<=len(B)-len(keep)+len(cuts)+len(F)
    assert cuts==tuple(i for i in range(len(R)-1) if any(a[R[i]][b]!=a[R[i+1]][b] for b in keep))
    d=len(B)-len(keep)
    defect=len(F)-1+len(Q)+d+len(good)
    assert len(keep)+len(P)-len(good)+defect==n-1
    T={(x,y):a[x][y] for x,y in product(keep,repeat=2)}
    V=tuple(tuple(bisect_left(P,T[x,y]) for y in keep) for x in keep)
    assert all(V[i][j]<=V[i+1][j] for i in range(len(keep)-1) for j in range(len(keep)))
    CV=tuple(tuple(v-sum(c<v for c in good) for v in row) for row in V)
    shapes=tuple(tuple(tuple(v<=c for v in row) for row in V) for c in good)
    maxh=0;seen=set()
    if exhaustive:
        for t in range(1,n):
            hs=tuple(max([-1]+[i for i,r in enumerate(R) if a[r][b]<=t]) for b in keep)
            H=sorted(set(hs)-{-1})
            assert all(i in cuts for i in H)
            maxh=max(maxh,len(H))
            I={ (x,y,z):hs[k]>=bisect_left(R,T[x,y])
                for x,y in product(keep,repeat=2) for k,z in enumerate(keep)}
            assert all(I[x,y,z]==I[x,z,y]==I[y,z,x] for x,y,z in product(keep,repeat=3))
            for i in H:
                if R[i] in P:
                    j=bisect_left(P,R[i]);seen.add(j)
                    S=tuple(tuple(T[x,y]<=R[i] for y in keep) for x in keep)
                    assert S==shapes[good.index(j)] and len(set(S))<=len(H)+1
        assert seen==set(good)
    fixed,pairs,cols=table_reps(T,keep,R,F,bl,rr)
    MC=tuple(tuple(a[r][b] for b in cols) for r in rr) if cuts else ()
    # Minimal generator words by breadth-first search, recording one parent.
    par={0:None};queue=deque([0])
    while queue:
        x=queue.popleft()
        for b in B:
            y=a[x][b]
            if y not in par:
                par[y]=(x,b);queue.append(y)
    assert set(nf)<=set(par)
    parents=tuple(par[r] for r in Q)
    qc=sorted({b for x,b in parents})
    QC=tuple(tuple(a[r][b] for b in qc) for r in Q)
    Fop=tuple(tuple(a[x][y] for y in F) for x in F)
    cube=(a[a[1][1]][1]==n)
    assert defect or cube
    code=(Rtypes,Q,cuts,cutcounts,flatgaps,Fop,CV,shapes,MC,parents,QC)
    return code,(len(F),len(B),len(P),len(Q),d,len(good),bad,defect,cube,maxh)


def decode(n,code):
    Rtypes,Q,cuts,cutcounts,flatgaps,Fop,CV,shapes,MC,parents,QC=code
    F,P,B,R,phi,bl,rr,keep,rep=place(n,Rtypes,Q,cuts,cutcounts,flatgaps)
    fop={(x,y):Fop[i][j] for i,x in enumerate(F) for j,y in enumerate(F)}
    def fixedsum(x,y):
        return fop[phi[x],phi[y]]
    good=[bisect_left(P,R[i]) for i in cuts if R[i] in P]
    vmap={(v-sum(c<v for c in good),tuple(v<=c for c in good)):v for v in range(len(P)+1)}
    assert len(vmap)==len(P)+1
    pmap={(phi[r],bisect_left(P,r)):r for r in R}
    # For a fixed fiber the compressed strict count distinguishes each P and its top.
    assert len(pmap)==len(R)
    T={}
    for i,x in enumerate(keep):
        for j,y in enumerate(keep):
            v=vmap[CV[i][j],tuple(S[i][j] for S in shapes)]
            T[x,y]=pmap[fixedsum(x,y),v]
    fixed,pairs,cols=table_reps(T,keep,R,F,bl,rr)
    M={}
    for r in R:
        j=bl[r]
        for b in keep:
            if not cuts:
                M[r,b]=n
            elif j in fixed:
                M[r,b]=fixedsum(fixed[j],b)
            else:
                x,y=pairs[j]
                M[r,b]=MC[bl[T[x,b]]][cols.index(y)]
    T={(x,y):T[rep[x],rep[y]] for x,y in product(B,repeat=2)}
    M={(r,b):M[r,rep[b]] for r,b in product(R,B)}
    rows={r:{b:T[r,b] for b in B} for r in B}
    rows.update({r:{b:M[r,b] for b in B} for r in R})
    par=dict(zip(Q,parents));qc=sorted({b for x,b in parents})
    qvals={(r,b):QC[i][j] for i,r in enumerate(Q) for j,b in enumerate(qc)}
    waiting=set(Q)
    while waiting:
        ready=[r for r in waiting if par[r][0] in rows]
        assert ready
        for r in ready:
            p,b=par[r];row={}
            for x in B:
                z=rows[p][x]
                row[x]=qvals[z,b] if z in par else rows[z][b]
            rows[r]=row
            waiting.remove(r)
    words={b:(b,) for b in B}
    for x,y in product(keep,repeat=2):
        r=T[x,y]
        if r in P and r not in words:
            words[r]=(x,y)
    waiting=set(Q)
    while waiting:
        ready=[r for r in waiting if par[r][0] in words]
        assert ready
        for r in ready:
            p,b=par[r];words[r]=words[p]+(b,);waiting.remove(r)
    a=[[max(i,j) for j in range(n+1)] for i in range(n+1)]
    for x,y in product(range(1,n+1),repeat=2):
        if x in F or y in F:
            a[x][y]=fixedsum(x,y)
        else:
            z=x
            for b in words[y]:
                z=rows[z][b]
            a[x][y]=z
    return a


def main():
    n=int(sys.argv[1]);count=cubes=0;hist=Counter();maxdef=0;maxq=0;maxs=0;maxd=0;maxh=0;maxf=0
    for line in open(sys.argv[2]):
        a=unpack(line,n)
        code,stats=encode(a)
        assert decode(n,code)==a, (n,line,stats)
        f,b,p,q,d,s,bad,defect,cube,h=stats
        count+=1;cubes+=cube;maxdef=max(maxdef,defect);maxq=max(maxq,q);maxs=max(maxs,s);maxd=max(maxd,d);maxh=max(maxh,h);maxf=max(maxf,f)
        hist[(f==1,defect==0,cube)]+=1
    print('PASS n',n,'tables',count,'cube',cubes,'max defect/q/goodcuts/deleted/h/f',maxdef,maxq,maxs,maxd,maxh,maxf,'classes',sorted(hist.items()))


if __name__=='__main__':
    main()
