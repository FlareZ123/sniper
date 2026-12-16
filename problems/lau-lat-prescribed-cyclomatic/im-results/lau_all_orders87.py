"""Independent prescribed-core LAT all-order constructor (Agent 87).

The compressed certificate has O_F(1) exceptional pairs for each fixed core
and density vector. Literal mode expands all leaf/edge labels and rechecks
incidence, bijection, color classes, degrees and induced core. No external
libraries. Run with Python 3.11+.
"""
from fractions import Fraction as Q
from itertools import chain
from random import Random
from math import ceil


def densities(sizes):
    h = sum(sizes)
    u = [Q(1)] * len(sizes)
    for i in range(len(u)-2, -1, -1):
        u[i] = u[i+1]**2 / (8*h)
    norm = sum(s*x for s, x in zip(sizes, u))
    return [x/norm for x in u]


def seed(groups, peripheral, edges):
    H = list(chain.from_iterable(groups)); P = list(peripheral)
    assert H and all(groups) and len(set(H+P)) == len(H+P)
    gid = {v: i for i,g in enumerate(groups) for v in g}
    edges = [tuple(sorted(e)) for e in edges]
    assert len(set(edges)) == len(edges)
    assert all(x != y and x in H+P and y in H+P and (x in gid or y in gid) for x,y in edges)
    internal = [e for e in edges if e[0] in gid and e[1] in gid]
    assert all(gid[x] != gid[y] for x,y in internal)
    rows = {p: [e for e in edges if p in e] for p in P}
    assert all(rows.values())
    D = sum(len(row)-1 for row in rows.values()); B = len(H)+len(internal)+D
    vlab = {}; elab = {}; psum = {}; z = B
    pool = iter(range(1,B))
    for v in H[:-1]: vlab[v] = next(pool)
    for e in internal: elab[e] = next(pool)
    for p,row in rows.items():
        if len(row) == 1: continue
        for e in row[:-1]: elab[e] = next(pool)
        elab[row[-1]] = z
        z = sum(elab[e] for e in row)
        psum[p] = z
    assert next(pool,None) is None
    vlab[H[-1]] = z
    K = z + sum(len(row)==1 for row in rows.values())
    free = iter(sorted(set(range(B+1,K+1))-set(psum.values())))
    for p,row in rows.items():
        if len(row)==1: psum[p]=elab[row[0]]=next(free)
    nxt = max(H+P)+1
    for a in free:
        elab[tuple(sorted((H[0],nxt)))]=a; psum[nxt]=a; nxt+=1
    assert sorted(list(vlab.values())+list(elab.values())) == list(range(1,K+1))
    assert sorted(psum.values()) == list(range(B+1,K+1))
    w = {v:vlab[v] for v in H}; deg = dict.fromkeys(H,0)
    for e,a in elab.items():
        for v in e:
            if v in gid: w[v]+=a; deg[v]+=1
    for p,a in psum.items(): assert a == sum(x for e,x in elab.items() if p in e)
    return B,K,vlab,elab,psum,w,deg,nxt,edges


def plans(groups, peripheral, edges, L, alpha=None, literal=False, require_optimal=True):
    """L counts new leaves beyond the raw finite seed; no order residue.

    Raises AssertionError on a too-small L (or invalid parameters). With
    require_optimal=False the finite label construction may be checked even
    before the degree intervals separate. It still checks group equality.
    """
    B,K,vlab,elab,psum,w,deg,nxt,old_edges = seed(groups,peripheral,edges)
    q = list(map(len,groups)); h=sum(q); H=list(chain.from_iterable(groups))
    alpha = densities(q) if alpha is None else list(map(Q,alpha))
    assert L>=0 and len(alpha)==len(q) and all(x>0 for x in alpha) and sum(x*y for x,y in zip(alpha,q))==1
    assert all(b*b > 4*a-a*a for a,b in zip(alpha,alpha[1:]))
    b = [int(x*L/2) for x in alpha[:-1]]
    b_last,r = divmod(L-2*sum(x*y for x,y in zip(b,q)),2*q[-1]); b.append(b_last)
    M=K+L; W=2*M+1; N=2*M-B; cursor=K; cert=[]
    tail_cursor=M-r-2*sum(s*s for s in q)
    tail_start=tail_cursor
    # The seed peripheral labels can be moved to the new high interval.
    if literal:
        vlab.update({p:W-z for p,z in psum.items()})
    leaf_map={}  # z -> (parent, flipped), only in literal mode
    for gi,g in enumerate(groups):
        s=q[gi]; Bp=b[gi]-s; P=s*Bp; extra=r if gi==len(groups)-1 else 0
        lo=cursor+1; hi=cursor+2*P; cursor=hi
        tlo=tail_cursor+1; thi=tail_cursor+2*s*s; tail_cursor=thi
        assert P>=1
        C=lo+hi; Ct=tlo+thi; anchor=g[0]
        # Main pairs have sum C, tail pairs sum Ct. Tail slots are bounded
        # and close to M; their flips add only O_F(1) to hub weights.
        base={v:w[v] for v in g}
        E=sum(range(M-r+1,M+1)) if extra else 0; base[anchor]+=E
        flip_count=(-sum(base.values()))%s
        flips=[]; tail_fixed={}; fixed={}; sw=[]
        z=thi-((thi-M)%s)
        for _ in range(flip_count):
            i=thi-z
            assert 0<=i<s*s and i not in tail_fixed
            flips.append(i); tail_fixed[i]=anchor
            base[anchor]+=W-2*z; z-=s
        assert sum(base.values())%s==0
        mean=sum(base.values())//s
        deficit={v:mean-base[v] for v in g}
        # Each transfer chooses fresh main pairs at distance delta <= P//2.
        for recv in g:
            while deficit[recv]>0:
                donor=next(v for v in g if deficit[v]<0)
                delta=min(deficit[recv],-deficit[donor],P//2)
                assert delta>0
                i=0
                while i in fixed or i+delta in fixed: i+=1
                j=i+delta
                assert j<P
                fixed[i]=recv; fixed[j]=donor
                sw.append((i,j,recv,donor,delta))
                deficit[recv]-=delta; deficit[donor]+=delta
        assert all(x==0 for x in deficit.values())
        used=dict.fromkeys(g,0)
        for owner in fixed.values(): used[owner]+=1
        assert all(x<=Bp for x in used.values())
        assert len(fixed)==2*len(sw)
        # Independent arithmetic check of sparse transfer certificate.
        check={v:w[v]+Bp*C+s*Ct for v in g}; check[anchor]+=E
        for i in flips:
            assert tail_fixed[i]==anchor
            check[anchor]+=W-2*(thi-i)
        for i,j,recv,donor,delta in sw:
            assert j-i==delta and fixed[i]==recv and fixed[j]==donor
            check[recv]+=delta; check[donor]-=delta
        assert len(set(check.values()))==1
        for v in g: w[v]=check[v]; deg[v]+=2*b[gi]
        deg[anchor]+=extra
        if literal:
            # Fill baseline main pair slots, then swap only the lower member.
            owners=dict(fixed)
            spare=[v for v in g for _ in range(Bp-used[v])]
            for i,v in zip((i for i in range(P) if i not in owners),spare): owners[i]=v
            assert len(owners)==P
            lower=dict(owners)
            for i,j,recv,donor,delta in sw: lower[i],lower[j]=donor,recv
            for i in range(P):
                leaf_map[lo+i]=(lower[i],False)
                leaf_map[hi-i]=(owners[i],False)
            # Fixed tail reserve; fill its remaining pair slots per hub.
            towner=dict(tail_fixed)
            spare=[v for v in g for _ in range(s-sum(x==v for x in tail_fixed.values()))]
            for i,v in zip((i for i in range(s*s) if i not in towner),spare): towner[i]=v
            assert len(towner)==s*s
            for i in range(s*s):
                leaf_map[tlo+i]=(towner[i],False)
                leaf_map[thi-i]=(towner[i],i in flips)
            if extra:
                for z in range(M-r+1,M+1): leaf_map[z]=(anchor,False)
        cert.append((P,extra,len(flips),len(sw),max(used.values())))
    assert cursor==tail_start and tail_cursor==M-r
    assert sum(deg.values())==sum(seed(groups,peripheral,edges)[6].values())+L
    # True lower/upper over any bijective total labeling, not just ours.
    lb=lambda d:(d+1)*(d+2)//2
    ub=lambda d:(d+1)*(2*N-d)//2
    sep = min(lb(deg[v]) for v in groups[0])>2*N-1 and all(
        min(lb(deg[v]) for v in g2)>max(ub(deg[v]) for v in g1)
        for g1,g2 in zip(groups,groups[1:]))
    if require_optimal: assert sep
    if sep: assert len(set(w.values())|{W})==len(groups)+1
    if literal:
        assert set(leaf_map)==set(range(K+1,M+1))
        for z,(v,flip) in leaf_map.items():
            a,c=(W-z,z) if flip else (z,W-z)
            elab[tuple(sorted((v,nxt)))]=a; vlab[nxt]=c; nxt+=1
        assert sorted(list(vlab.values())+list(elab.values()))==list(range(1,N+1))
        vw=dict(vlab); d2=dict.fromkeys(vlab,0)
        for (u,v),a in elab.items():
            vw[u]+=a; vw[v]+=a; d2[u]+=1; d2[v]+=1
        assert all(vw[v]==w[v] and d2[v]==deg[v] for v in H)
        assert all(vw[v]==W for v in vlab if v not in H)
        assert set(old_edges)=={e for e in elab if set(e)<=set(H+list(peripheral))}
        assert len(vlab)==len(H)+M-B and len(elab)==M-len(H)
        if sep: assert all(vw[u]!=vw[v] for u,v in elab)
    return cert,sep


def threshold(groups,peripheral,edges,alpha=None):
    B,K,vlab,elab,psum,w,deg,nxt,old_edges=seed(groups,peripheral,edges)
    q=list(map(len,groups)); h=sum(q); alpha=densities(q) if alpha is None else list(map(Q,alpha))
    C=max(deg.values())+4*h+2
    # Sufficient effective bounds from the proof; intentionally conservative.
    R0=2*sum(s*s for s in q)
    A=max(w.values())+2*(R0+2*h)+1
    L=max(1,K,A,ceil(max(Q(C)/x for x in alpha)))
    for i,(s,a) in enumerate(zip(q,alpha)):
        T=2*s if i<len(q)-1 else ceil(60/a)+2*s
        bmin=max(T,ceil(Q(8*T+2,s)))
        L=max(L,ceil(4*(s+1)/a),ceil(4*bmin/a),ceil(8*(A+1)/a))
    L=max(L,1+int(2*(C+4+4*K)/(alpha[0]**2)))
    lin=4*C+2*K+2+2*K*(C+1)
    for a,b in zip(alpha,alpha[1:]):
        margin=(a*a+b*b)/2-2*a
        L=max(L,1+int(lin/margin))
    return L


def main():
    rng=Random(87); cases=[]
    for _ in range(100):
        q=[rng.randrange(1,5) for _ in range(rng.randrange(1,5))]
        groups=[]; h=0
        for s in q: groups.append(list(range(h,h+s))); h+=s
        P=list(range(h,h+rng.randrange(5)))
        gid={v:i for i,g in enumerate(groups) for v in g}
        E=[(u,v) for u in range(h) for v in range(u+1,h) if gid[u]!=gid[v] and rng.randrange(3)==0]
        for p in P:
            row=[(v,p) for v in range(h) if rng.randrange(2)]
            E.extend(row or [(rng.randrange(h),p)])
        cases.append((groups,P,E))
    cases += [([[0,1],[2,3]],[4],[(0,2),(0,4),(1,4),(2,4)]), ([[0]],[1],[(0,1)]), ([[0,1]],[],[]), ([[0,1,2],[3,4,5],[6,7,8]],[],[])]
    ntests=0; flipmax=swapmax=0; residues=set()
    for args in cases:
        L0=threshold(*args)
        q=list(map(len,args[0]));
        for L in range(L0,L0+2*q[-1]+3):
            c,sep=plans(*args,L)
            assert sep
            ntests+=1; flipmax=max(flipmax,max(x[2] for x in c)); swapmax=max(swapmax,max(x[3] for x in c)); residues.add((q[-1],c[-1][1]))
    # Explicit bounded literal cases, with no exception suppression.
    lit=0; lit_opt=0
    small = [args for args in cases[:30]+cases[-4:] if len(args[0])<=2][:12]
    for args in small:
        for L in range(10000,10000+2*len(args[0][-1])+1):
            c,sep=plans(*args,L,literal=True,require_optimal=False)
            lit+=1; lit_opt+=sep
    # Non-default rational density vector.
    for L in range(1000,1004):
        c,sep=plans([[0],[1]],[],[(0,1)],L,alpha=[Q(1,10),Q(9,10)],literal=True)
        lit+=1; lit_opt+=sep
    # Nontrivial optimal literal cases with even/odd class size and all remainders.
    for s in (1,2,3,4,5,6):
        args=([list(range(s))],[],[])
        for L in range(1000,1000+2*s):
            c,sep=plans(*args,L,literal=True); lit+=1; lit_opt+=sep
    print(f'{len(cases)} cores, {ntests} exact compressed all-order/optimality checks PASS; {lit} literal bijections ({lit_opt} interval-optimal) PASS')
    print(f'max flips per class {flipmax}, max swaps {swapmax}, top-class residue cases {len(residues)}')

if __name__=='__main__': main()
