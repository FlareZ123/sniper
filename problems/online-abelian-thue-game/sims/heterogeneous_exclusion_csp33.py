from collections import Counter
from functools import lru_cache
from itertools import combinations, product

@lru_cache(None)
def safe(w):
    return all(Counter(w[s:s+k]) != Counter(w[s+k:s+2*k])
               for k in range(1,len(w)//2+1)
               for s in range(len(w)-2*k+1))

def insert(w,g,c): return w[:g]+(c,)+w[g:]

def runs(w,F):
    rr=[[]]; rg=[0]
    for c in w:
        if F>>c&1: rr.append([])
        else: rr[-1].append(c)
        rg.append(len(rr)-1)
    return tuple(tuple(r) for r in rr),tuple(rg)

def canonical_palette_word(w):
    seen={}; out=[]
    for c in w:
        if c not in seen: seen[c]=len(seen)
        out.append(seen[c])
    return tuple(out)

@lru_cache(None)
def survive_canonical(w,q,h):
    if not safe(w): return False
    if h==0: return True
    return all(any(survive_canonical(canonical_palette_word(insert(w,g,c)),q,h-1)
                   for c in range(q)) for g in range(len(w)+1))

def survive(w,P,h):
    return survive_canonical(canonical_palette_word(w),P.bit_count(),h)

@lru_cache(None)
def survive_literal(w,P,h):
    if not safe(w): return False
    if h==0: return True
    return all(any(survive_literal(insert(w,g,c),P,h-1)
                   for c in range(P.bit_length()) if P>>c&1)
               for g in range(len(w)+1))

@lru_cache(None)
def frozen_square(w,F):
    for k in range(1,len(w)//2+1):
        for s in range(len(w)-2*k+1):
            u,v=Counter(w[s:s+k]),Counter(w[s+k:s+2*k])
            if any(F>>c&1 for c in u) and u==v: return True
    return False

@lru_cache(None)
def reachable(w,F,P,h):
    if frozen_square(w,F): return True
    if h==0: return False
    _,rg=runs(w,F)
    return any(reachable(insert(w,g,c),F,P,h-1)
               for g in range(len(w)+1)
               for c in range(P[rg[g]].bit_length()) if P[rg[g]]>>c&1)

def cut_constraints(w,F,rg,h):
    cuts=[]
    for s,t,e in combinations(range(len(w)+1),3):
        u,v=Counter(w[s:t]),Counter(w[t:e])
        if not any(F>>c&1 for c in u): continue
        if any(u[c]!=v[c] for c in set(u)|set(v) if F>>c&1): continue
        opts=[]
        for c in sorted(set(u)|set(v)):
            if F>>c&1: continue
            if u[c]<v[c]: opts.append((c,rg[s],rg[t]))
            elif v[c]<u[c]: opts.append((c,rg[t],rg[e]))
        if not opts: raise AssertionError('safe word has zero-cost frozen square')
        cost=sum(abs(u[c]-v[c]) for c in set(u)|set(v) if not(F>>c&1))
        if cost<=h: cuts.append(tuple(opts))
    return tuple(cuts)

def csp_exclusions(w,q,F,h,selected_gap):
    """Return exact per-run palettes, or None if the exclusion CSP is infeasible."""
    rr,rg=runs(w,F); A=((1<<q)-1)&~F; selected=rg[selected_gap]
    caps=[]; supports=[]
    for i,r in enumerate(rr):
        support=sum(1<<c for c in set(r)); supports.append(support)
        horizon=h if i==selected else h-1
        if horizon<0: return None
        colors=[c for c in range(q) if A>>c&1]
        min_size=None
        for k in range(support.bit_count(),len(colors)+1):
            found=False
            for add in combinations([c for c in colors if not(support>>c&1)],
                                    k-support.bit_count()):
                P=support|sum(1<<c for c in add)
                if survive(r,P,horizon): found=True; break
            if found: min_size=k; break
        if min_size is None: return None
        caps.append(len(colors)-min_size)
    cuts=cut_constraints(w,F,rg,h)

    @lru_cache(None)
    def solve(E):
        best_opts=None
        for opts in cuts:
            if any(all(E[i]>>c&1 for i in range(a,b+1)) for c,a,b in opts):
                continue
            feasible=[]
            for c,a,b in opts:
                delta=[]; ok=True
                for i in range(a,b+1):
                    if E[i]>>c&1: continue
                    if supports[i]>>c&1 or (E[i]|(1<<c)).bit_count()>caps[i]:
                        ok=False; break
                    delta.append(i)
                if ok: feasible.append((len(delta),c,a,b,tuple(delta)))
            if not feasible: return None
            if best_opts is None or len(feasible)<len(best_opts):
                best_opts=feasible
                if len(feasible)==1: break
        if best_opts is None: return E
        for _,c,a,b,delta in sorted(best_opts):
            nxt=list(E)
            for i in delta: nxt[i]|=1<<c
            ans=solve(tuple(nxt))
            if ans is not None: return ans
        return None

    result=solve(tuple(0 for _ in rr))
    if result is None: return None
    palettes=tuple(A^x for x in result)
    assert all(not(p&F) and (p&supports[i])==supports[i]
               for i,p in enumerate(palettes))
    assert all(survive(r,p,h if i==selected else h-1)
               for i,(r,p) in enumerate(zip(rr,palettes)))
    assert all(survive_literal(r,p,h if i==selected else h-1)
               for i,(r,p) in enumerate(zip(rr,palettes)))
    assert all(any(all(result[i]>>c&1 for i in range(a,b+1))
                   for c,a,b in opts) for opts in cuts)
    return palettes


def uniform_cover(w,q,h):
    out=0; full=(1<<q)-1
    for F in range(1,full):
        if not any(F>>c&1 for c in w): continue
        rr,rg=runs(w,F); P=full^F
        if not all(survive(r,P,h-1) for r in rr): continue
        cuts=cut_constraints(w,F,rg,h)
        if any(all(P>>c&1 for c,a,b in opts) for opts in cuts): continue
        for g,i in enumerate(rg):
            if survive(rr[i],P,h): out|=1<<g
    return out

def uniform_failure_profile(w,q,h):
    full=(1<<q)-1; rows=[]
    for F in range(1,full):
        if not any(F>>c&1 for c in w): continue
        rr,rg=runs(w,F); P=full^F
        cuts=cut_constraints(w,F,rg,h)
        if cuts:
            rows.append((F,'margin',len(cuts)))
        else:
            failed=[i for i,r in enumerate(rr) if not survive(r,P,h-1)]
            rows.append((F,'local',failed))
    return tuple(rows)

def brute_exists(w,q,F,h,gap):
    rr,rg=runs(w,F); A=((1<<q)-1)&~F; selected=rg[gap]
    choices=[]
    for i,r in enumerate(rr):
        support=sum(1<<c for c in set(r)); horizon=h if i==selected else h-1
        ps=[p for p in range(1<<q) if p&A==p and p&support==support
            and survive(r,p,horizon)]
        choices.append(ps)
    for P in product(*choices):
        E=tuple(A^p for p in P)
        if all(any(all(E[i]>>c&1 for i in range(a,b+1))
                   for c,a,b in opts)
               for opts in cut_constraints(w,F,rg,h)):
            return True
    return False

def verify():
    checked=feasible=0
    for q,nmax in ((2,4),(3,3),(4,3)):
        for n in range(nmax+1):
            for w in product(range(q),repeat=n):
                if not safe(w): continue
                for F in range(1,(1<<q)-1):
                    if not any(F>>c&1 for c in w): continue
                    for h in range(1,3):
                        for g in range(n+1):
                            brute=brute_exists(w,q,F,h,g)
                            csp=csp_exclusions(w,q,F,h,g) is not None
                            assert csp==brute,(q,w,F,h,g,brute,csp)
                            checked+=1; feasible+=csp
    print(f'PASS {checked} exact CSP-vs-brute certificate decisions; {feasible} feasible')

    symchecks=0
    for q,nmax in ((2,4),(3,3),(4,3)):
        for n in range(nmax+1):
            for w in product(range(q),repeat=n):
                if not safe(w): continue
                support=sum(1<<c for c in set(w))
                for P in range(1<<q):
                    if P&support!=support: continue
                    for h in range(3):
                        assert survive(w,P,h)==survive_literal(w,P,h),(q,w,P,h)
                        symchecks+=1
    print(f'PASS {symchecks} canonical-palette vs literal minimax checks')

    examples=
        ((0,1,0,2,3,1,3,4,2),5,2),
        ((0,1,2,0,1,3,4,5,0,2,0,4,2),6,3),
    )
    generated=0
    for w,q,h in examples:
        assert safe(w)
        for g in range(len(w)+1):
            cert=None
            for F in range(1,(1<<q)-1):
                if not any(F>>c&1 for c in w): continue
                P=csp_exclusions(w,q,F,h,g)
                if P is not None:
                    cert=(F,P); break
            assert cert is not None,(w,g)
            F,P=cert
            assert not reachable(w,F,P,h),(w,g,'heterogeneous reachability')
            generated+=1
        print(f'PASS generated all-gap CSP certificates for q={q}, h={h}, word={"".join(map(str,w))}')
    print(f'PASS {generated} generated per-gap certificates; frozen-square reachability excluded')

    rng=Random(330615); seeded=None
    for _trial in range(4):
        candidate=()
        for _ in range(12):
            options=[c for c in range(5) if safe(insert(candidate,len(candidate),c))]
            assert options
            candidate=insert(candidate,len(candidate),rng.choice(options))
        seeded=candidate
    assert seeded==tuple(map(int,'142123134102'))
    w=seeded; q=5; h=2
    assert safe(w) and uniform_cover(w,q,h)==0
    profile=uniform_failure_profile(w,q,h)
    assert len(profile)==30
    assert sum(reason=='margin' for _,reason,_ in profile)==28
    assert [(F,detail) for F,reason,detail in profile if reason=='local']==[(1,[0]),(30,[10])]
    for g in (0,9,12):
        cert=None
        for F in range(1,(1<<q)-1):
            if not any(F>>c&1 for c in w): continue
            P=csp_exclusions(w,q,F,h,g)
            if P is not None: cert=(F,P); break
        assert cert is not None
        F,P=cert
        expected={0:(14,(17,17,1,1,1,1,1,17,17,17)),
                  9:(22,(1,1,1,1,1,9,9,9,9,9)),
                  12:(14,(17,17,1,1,1,1,1,17,17,17))}
        assert (F,P)==expected[g],(g,F,P)
        assert not reachable(w,F,P,h)
    print('PASS 142123134102: uniform cover 0/13 gaps; 28 F have a repairable <=2 cut, F=1/30 fail local horizon; heterogeneous gaps 0,9,12')


if __name__=='__main__': verify()
