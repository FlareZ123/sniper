#!/usr/bin/env python3
"""Exact hyperedge separation using multiword Sardinas-Patterson conflicts.
The LP supplies costs for a shortest ambiguity search. Every proposed cut
is independently checked by full SP on its actual support plus fixed base.
"""
import exact_residual as er
from exact_residual import *
import heapq
_original_constraints=er.constraints
_original_separate=er.separate
_original_close=er.close
ROOT_BASE=None
ROOT_RELAX=None
CONFLICTS=set()

def inherited_cuts(R):
    """Every stored support is non-UD with the immutable branch base.
    Subtract words selected in this node; omit cuts containing absent words.
    """
    W={w:i for i,w in enumerate(R.ws)};B=set(R.base);added=0
    for S in CONFLICTS:
        if not S<=B|W.keys():continue
        T=S-B
        assert T, (R.base,S)
        row=np.zeros(R.n,dtype=np.int64);row[[W[w] for w in T]]=1
        added+=R.add(row,len(T)-1,('inherited-SP',tuple(sorted(S))))
    return added

def remember(base,ws,S):
    if ROOT_BASE is None:return
    T=set(base)-set(ROOT_BASE)|{ws[i] for i in S}
    if any(U<=T for U in CONFLICTS):return
    # The local full-SP check already certifies this union. Minimize with
    # the exact root base so the resulting cut is valid across siblings.
    assert not full_ud(list(ROOT_BASE)+sorted(T))
    for w in sorted(T):
        if not full_ud(list(ROOT_BASE)+sorted(T-{w})):T.remove(w)
    if len(T)>=3:CONFLICTS.add(frozenset(T))

def constraints(base,ws,adj,parts):
    R=_original_constraints(base,ws,adj,parts)
    R.base=tuple(base)
    inherited_cuts(R)
    return R

def ambiguity_supports(base,ws,frac,limit=250,reps=2):
    """Propose small non-UD subsets of positive-weight candidate words.
    Initial pair and each residual transition are literal prefix comparisons.
    Edge cost 1-x is charged per occurrence (a safe overcount for proposals).
    Reverse Dijkstra finds a least-cost completion to residual empty.
    """
    N=len(ws);items=[(w,i,float(1-frac[i])) for i,w in enumerate(ws) if frac[i]>1e-9]
    items.extend((w,-1,0.) for w in base)
    words=[w for w,i,c in items];labels=[i for w,i,c in items];cost=[max(0.,c) for w,i,c in items]
    # Every nonempty residual is a proper suffix of a literal word.
    states=sorted({w[j:] for w in words for j in range(1,len(w))}|{''},key=lambda w:(len(w),w))
    idx={w:i for i,w in enumerate(states)};assert states[0]==''
    rev=[[] for _ in states];starts=[]
    for r in range(1,len(states)):
        for j,w in enumerate(words):
            v=cmp(states[r],w)
            if v is not None:
                assert v in idx
                rev[idx[v]].append((r,j))
    for i,w in enumerate(words):
        for j in range(i):
            v=cmp(w,words[j])
            if v is not None:
                assert v!='' and v in idx
                starts.append((idx[v],i,j))
    rng=random.Random(92626);proposed={};
    for rep in range(reps):
        # Distinct tie breaks find multiple ambiguity supports even when all
        # candidate occurrence costs are zero. Never accept by float cost.
        cc=[c+(rng.random()*1e-8 if rep else 0.) for c in cost]
        d=[float('inf')]*len(states);next_step=[None]*len(states);d[0]=0.;Q=[(0.,0)];done=set()
        while Q:
            val,v=heapq.heappop(Q)
            if v in done:continue
            done.add(v)
            if val>=1:break
            for u,j in rev[v]:
                alt=val+cc[j]
                if u not in done and alt<d[u]:
                    d[u]=alt;next_step[u]=(v,j);heapq.heappush(Q,(alt,u))
        cache={0:frozenset()}
        def tail(u):
            if u not in cache:
                v,j=next_step[u]
                cache[u]=tail(v)|({labels[j]} if labels[j]>=0 else set())
            return cache[u]
        for u,i,j in starts:
            if d[u]+cc[i]+cc[j]>=1-1e-7:continue
            S=tail(u)|({labels[i]} if labels[i]>=0 else set())|({labels[j]} if labels[j]>=0 else set())
            if not S:raise AssertionError('fixed base is not UD')
            loss=sum(1-frac[i] for i in S)
            if loss<1-1e-7:proposed[tuple(sorted(S))]=loss
    # Prefer strong short supports. The shortest residual search may count
    # repeated words; minimalization only improves a violated inequality.
    result=[]
    for S,loss in sorted(proposed.items(),key=lambda z:(len(z[0]),z[1],z[0])):
        if any(set(T)<=set(S) for T in result):continue
        assert not full_ud(list(base)+[ws[i] for i in S]),(base,S)
        T=list(S)
        for i in tuple(T):
            U=[j for j in T if j!=i]
            if not full_ud(list(base)+[ws[j] for j in U]):T=U
        assert T and not full_ud(list(base)+[ws[i] for i in T])
        T=tuple(T)
        if not any(set(U)<=set(T) for U in result):result.append(T)
        if len(result)>=limit:break
    return result

def hyper_separate(R,adj,frac,limit=250):
    n=R.n;added=0
    for S in ambiguity_supports(R.base,R.ws,frac,limit):
        row=np.zeros(n,dtype=np.int64);row[list(S)]=1
        added+=R.add(row,len(S)-1,('SP-hyperedge',tuple(R.ws[i] for i in S)))
        remember(R.base,R.ws,S)
    return added

def separate(R,adj,frac,limit=60):
    return _original_separate(R,adj,frac,limit)+hyper_separate(R,adj,frac)

def inherited_relax(base,ws):
    """Restrict every previously checked root row to a descendant.
    Integer subtraction of selected variables and deletion of absent ones
    preserves necessity. This cheap bound can avoid rebuilding occupancy.
    """
    if ROOT_RELAX is None:return None
    old=ROOT_RELAX;ix={w:i for i,w in enumerate(old.ws)}
    chosen=[ix[w] for w in set(base)-set(ROOT_BASE)];cols=[ix[w] for w in ws]
    R=er.Relax(ws);R.base=tuple(base)
    for a,b,tag in zip(old.rows,old.rhs,old.tags):
        rhs=b-sum(int(a[i]) for i in chosen)
        if rhs<0:return False
        R.add(a[cols],rhs,('root',tag))
    inherited_cuts(R)
    return R

def analyze(base,ws,R0,L,nparts=4,nrows=4):
    global ROOT_RELAX
    T=L+1;pre=inherited_relax(base,ws)
    if pre is False:return {'L':L,'pool':len(ws),'closed':True,'reason':'inherited-row','U':'0','gap':0.,'fixed_out':[],'fixed_in':[],'mandatory':[]},None
    if pre is not None and pre.rows:
        for _ in range(5):
            sol,U,lam,red,K=pre.solve();delta=U-T*er.D
            if delta<0:return {'L':L,'pool':len(ws),'rows':len(pre.rows),'U':str(U),'gap':delta/er.D,'closed':True,'reason':'inherited-dual','fixed_out':[],'fixed_in':[],'mandatory':[]},None
            if not hyper_separate(pre,None,sol.x):break
    adj=incompat(base,ws,R0);parts=partitions(ws,adj,N=250);R=constraints(base,ws,adj,parts)
    # Local constraints dominate most root rows, but retained root cuts
    # can also express multiword conflicts found earlier in this branch.
    if pre is not None:
        for a,b,tag in zip(pre.rows,pre.rhs,pre.tags):R.add(a,b,tag)
    for _ in range(30):
        res,U,lam,red,K=R.solve();delta=U-T*er.D
        if delta<0 or not separate(R,adj,res.x):break
    res,U,lam,red,K=R.solve();delta=U-T*er.D
    if ROOT_RELAX is None:ROOT_RELAX=R
    out={'L':L,'pool':len(ws),'rows':len(R.rows),'U':str(U),'gap':delta/er.D,'closed':False,'reason':'unresolved','fixed_out':[],'fixed_in':[],'mandatory':[],'cached_conflicts':len(CONFLICTS)}
    if delta<0:out.update(closed=True,reason='dual');return out,None
    fo={i for i,r in enumerate(red) if r< -delta};fi={i for i,r in enumerate(red) if r>delta}
    closed,of,inf,must,checks=er.cuts(R,adj,parts,lam,red,K,T,nparts,nrows)
    out['checks']=checks
    if closed:out.update(closed=True,reason='group-exact');return out,None
    fo|=of;fi|=inf;out['fixed_out']=[ws[i] for i in sorted(fo)];out['fixed_in']=[ws[i] for i in sorted(fi)];out['mandatory']=[[ws[i] for i in g] for g in must]
    return out,(adj,parts,R,res,lam,red)

def close(root,i,maxnodes,nparts,nrows,trace):
    global ROOT_BASE,ROOT_RELAX,CONFLICTS
    ROOT_BASE=tuple(get_branch(root,i)[0]);ROOT_RELAX=None;CONFLICTS=set()
    return _original_close(root,i,maxnodes,nparts,nrows,trace)


def test():
    rng=random.Random(260326);counts=Counter()
    for _ in range(1000):
        base=['b'];ws=rng.sample(ALL,rng.randrange(3,18));frac=np.array([rng.choice([0.,.25,.5,.75,1.]) for w in ws])
        for S in ambiguity_supports(base,ws,frac,limit=50):
            assert not full_ud(base+[ws[i] for i in S]);assert sum(frac[i] for i in S)>len(S)-1+1e-7
            assert all(full_ud(base+[ws[i] for i in S if i!=j]) for j in S)
            counts[len(S)]+=1
    # On a literal non-UD selected support, zero-cost paths find a conflict.
    for _ in range(1000):
        base=['b'];ws=rng.sample(ALL,rng.randrange(2,20));frac=np.array([rng.choice([0.,1.]) for w in ws]);C=base+[w for i,w in enumerate(ws) if frac[i]]
        assert bool(ambiguity_supports(base,ws,frac,limit=1))==(not full_ud(C))
    print('PASS 2000 random SP-hyperedge tests',dict(counts),flush=True)

if __name__=='__main__':
    import sys
    er.constraints=constraints;er.separate=separate;er.analyze=analyze;er.close=close
    if '--hyper-test' in sys.argv:test()
    else:er.main()
