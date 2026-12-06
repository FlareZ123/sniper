"""Exact face-flat initialization for arbitrary weighted directed sink cores.
Uses the pinned prior forest_tropical_flat_agent32.py for exact polynomial
projection, p-adic normalization and all-weight recursion. No weight census.
"""
from forest_tropical_flat_agent32 import (
    canonical, rays, cores, ideals, possible, solve_proj, hull_sum,
    val, phi, divisors, cyc, Counter, combinations, product, lru_cache,
    Fraction, sp, nx,
)
import sys, time


def need_scales(I,p,f,n,g):
    """Necessary positive D_j lower bounds at guaranteed existing scales."""
    C=I-1; Q=p**(f//g); req={}
    for k in divisors(n):
        for l in map(int,sp.factorint(cyc(g*k,Q))):
            v=val(k,l); h=val(g,l)+v; k0=k//(l**v)
            if h==0: V=Fraction(val(Q**(g*k)-1,l))
            elif l==2 and h==1: V=Fraction(val(Q+1,2))
            else: V=Fraction(1,phi(l**h))
            target=V*l**v; gap=hull_sum(l,C)-target
            assert gap>=0
            # The last coefficient is the entire geometric tail.
            # This finite bound grows to hull_sum and attains it once
            # the last capacity is C. Thus loop termination is exact.
            u=1; prefix=Fraction(0); L=l
            while prefix+Fraction(min(C,L-2)*l,(l-1)*L)<target:
                prefix+=Fraction(min(C,L-2),L);u+=1;L*=l
            for j in range(1,u+1):
                L=l**j; D=min(C,L-2)-int(gap*L)
                if D>0: req[(L,k0)]=max(req.get((L,k0),0),D)
    return tuple(sorted((L,k0,D) for (L,k0),D in req.items()))


def partitions(K,arcs):
    """Every connected partition corresponds to one set of contracted edges."""
    assert len(arcs)==K-1
    for mask in range(1<<(K-1)):
        par=list(range(K))
        def root(i):
            while par[i]!=i: i=par[i]
            return i
        for i,(a,b) in enumerate(arcs):
            if mask>>i&1:par[root(a)]=root(b)
        blocks={}
        for i in range(K):blocks[root(i)]=blocks.get(root(i),0)|(1<<i)
        B=tuple(sorted(blocks.values())); pos={v:i for i,b in enumerate(B) for v in range(K) if b>>v&1}
        E=tuple((pos[a],pos[b]) for a,b in arcs if pos[a]!=pos[b]); m=len(B)
        assert len(E)==m-1
        adj=[[] for _ in B]; out=[0]*m
        for a,b in E:adj[a].append(b);adj[b].append(a);out[a]+=1
        yield B,E,adj,out


def hull_size(adj,zeros):
    """Prune all leaves not in the distinguished zero set."""
    deg=list(map(len,adj)); q=[i for i,d in enumerate(deg) if d<=1 and i not in zeros]
    removed=set()
    while q:
        i=q.pop()
        if i in removed:continue
        removed.add(i)
        for j in adj[i]:
            if j in removed:continue
            deg[j]-=1
            if deg[j]==1 and j not in zeros:q.append(j)
    return len(adj)-len(removed)-len(zeros)


def compositions_mod(out, L, k0, n):
    """Positive a_B, sum <= L-1, a_B+L*(n-1)*(1-out_B)=0 mod k0."""
    minima=[1+(((n-1)*L*(d-1)-1)%k0) for d in out]
    rest=[0]*(len(out)+1)
    for i in range(len(out)-1,-1,-1):rest[i]=rest[i+1]+minima[i]
    def go(i,left,prefix):
        if i==len(out):yield prefix;return
        for a in range(minima[i],left-rest[i+1]+1,k0):
            yield from go(i+1,left-a,prefix+(a,))
    if rest[0]<L:yield from go(0,L-1,())


def scale_flats(K,parts,L,k0,D,n):
    """All witness flats for D_j>=D>0, complete by the hull lemma."""
    H=D+1; ans={}
    for B,E,adj,out in parts:
        m=len(B)
        if m<H+2:continue
        sinks=[i for i,d in enumerate(out) if d==0]
        if len(sinks)<2:continue
        for z in range(max(2,m-L+1),min(len(sinks),m-H)+1):
            for zeros in combinations(sinks,z):
                Z=set(zeros)
                if hull_size(adj,Z)<H:continue
                goods=[i for i in range(m) if i not in Z]
                for aa in compositions_mod([out[i] for i in goods],L,k0,n):
                    # Disjoint good blocks, positive leftover zero mass:
                    # each such initial flat has a positive rational point.
                    R=tuple(tuple(L*((B[i]>>v)&1)-a for v in range(K)) for i,a in zip(goods,aa))
                    RR,_,_,_=canonical(R,K)
                    assert len(RR)==len(goods)
                    # A necessary edge count for this possible face:
                    # e_j <= #good blocks - 1 - D.
                    ans[RR]=max(ans.get(RR,-1),len(goods)-1-D)
    return ans


def cut_masks(K,arcs):
    adj=[[] for _ in range(K)]
    for a,b in arcs:adj[a].append(b);adj[b].append(a)
    cuts=[]
    for a,b in arcs:
        seen={b}; q=[a]; m=0
        while q:
            v=q.pop()
            if v in seen:continue
            seen.add(v);m|=1<<v;q.extend(adj[v])
        cuts.append(m)
    return cuts


def forced_edges(R,K,cuts,L,k0):
    """Count tail masses identically multiples of k0*M/L on this flat."""
    _,free,N,D=canonical(R,K)
    total=[sum(row[j] for row in N) for j in range(len(free))]
    j0=next(i for i,t in enumerate(total) if t)
    e=0
    for m in cuts:
        A=[L*sum(N[v][j] for v in range(K) if m>>v&1) for j in range(len(free))]
        # A = integer multiple of k0*total iff it is proportional
        # and the ratio is an integer multiple of k0.
        if A[j0]%(k0*total[j0])==0 and all(a*total[j0]==A[j0]*t for a,t in zip(A,total)):
            e+=1
    return e


def initial_flats(K,arcs,I,p,f,n,g):
    req=need_scales(I,p,f,n,g)
    assert req, (I,p,f,n,g)
    parts=list(partitions(K,arcs)); cuts=cut_masks(K,arcs)
    families=[]
    for L,k0,D in req:
        fam=scale_flats(K,parts,L,k0,D,n)
        fam={R:b for R,b in fam.items() if forced_edges(R,K,cuts,L,k0)<=b}
        if not fam:return (),tuple((L,k0,D,0) for L,k0,D in req)
        families.append((L,k0,D,fam))
    report=tuple((L,k0,D,len(fam)) for L,k0,D,fam in families)
    # Most restrictive first. Carry every per-scale maximum edge bound.
    families.sort(key=lambda x:(-min(map(len,x[3])),len(x[3])))
    L,k0,D,fam=families[0]; states={R:(b,) for R,b in fam.items()}
    used=[(L,k0,D)]
    for L,k0,D,fam in families[1:]:
        nexts={}; used.append((L,k0,D))
        for R,bb in states.items():
            for S,b in fam.items():
                A,_,_,_=canonical(R+S,K)
                if not rays(A,K):continue
                new=bb+(b,)
                if any(forced_edges(A,K,cuts,l,k)>v for (l,k,d),v in zip(used,new)):continue
                # If two face tuples define the same flat, coordinatewise
                # maximum is a safe relaxation (never discards a witness).
                old=nexts.get(A)
                nexts[A]=new if old is None else tuple(map(max,zip(old,new)))
        states=nexts
        if not states:break
    return tuple(sorted(states)),report


def run(K,lo=5,hi=None,first=0,last=10**9,solve=True):
    count=Counter(); mx=0; start=time.monotonic()
    for i,(I,a,out,ind) in enumerate(cores(K)):
        if I<lo or (hi is not None and I>hi) or not first<=i<last:continue
        for p,f,n,g in possible(I):
            src=[j for j in range(K) if ind[j]==0]
            if len(src)==1 and (out[src[0]]-1)%p:continue
            count['orientations/fields']+=1
            C,rep=initial_flats(K,a,I,p,f,n,g)
            count['initial_flats']+=len(C)
            if not C:count['empty']+=1
            print('CASE',K,i,I,p,f,n,g,'requirements',rep,'flats',len(C), 'time',round(time.monotonic()-start,1),flush=True)
            if not solve:continue
            J,bad=ideals(K,a,n,f)
            for R in C:
                ok,L,stats=solve_proj(K,J,bad,R,p); assert ok,(K,i,a,R,p,f,n,g)
                count.update(stats);mx=max(mx,L)
            canonical.cache_clear();rays.cache_clear()
    print('PASS' if solve else 'INITIAL ONLY',K,lo,hi,first,last,dict(count),'maxsupport',mx,'seconds',round(time.monotonic()-start,1),flush=True)

if __name__=='__main__':
    K=int(sys.argv[1]); lo=int(sys.argv[2]) if len(sys.argv)>2 else 5
    hi=int(sys.argv[3]) if len(sys.argv)>3 else K-3
    first=int(sys.argv[4]) if len(sys.argv)>4 else 0
    last=int(sys.argv[5]) if len(sys.argv)>5 else 10**9
    solve='initial' not in sys.argv
    print('FIELDS',[(I,possible(I),[(t,need_scales(I,*t)) for t in possible(I)]) for I in range(lo,hi+1)],flush=True)
    run(K,lo,hi,first,last,solve)
