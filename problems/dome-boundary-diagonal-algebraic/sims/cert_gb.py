"""Finite-field ideal membership by a derivation DAG, independently replayed.
The critical-pair strategy is the improved Buchberger algorithm as implemented
in SymPy polys.groebnertools (BSD-licensed), based on Becker--Weispfenning.
Only the finite polynomial identities in the replay are trusted.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from collections import defaultdict

def certify(p, n, inputs, goals):
    """inputs, goals: lists of sparse dicts exponent tuple -> integer coeff."""
    R, *X = ring(','.join('x%d'%i for i in range(n)),GF(p), 'grevlex')
    zero = (0,)*n
    f = [R.from_dict(d) for d in inputs]
    assert all(f)
    dag = [None]*len(f)
    I = {g:i for i,g in enumerate(f)}
    def add(g, terms):
        if g in I: return I[g]
        i=len(f); I[g]=i; f.append(g); dag.append(terms); return i
    def normal(g, terms, J):
        J=list(J)
        q,h=g.div([f[j] for j in J]) if J else ([],g)
        if not h:return None
        c=R.domain.one/h.LC
        if h*c not in I:
            rterms=[(j,q0*c) for j,q0 in terms if q0]
            rterms += [(j,-q0*c) for j,q0 in zip(J,q) if q0]
            return add(h*c,rterms)
        return I[h*c]
    order=R.order; lcm=R.monomial_lcm; mul=R.monomial_mul; div=R.monomial_div
    def update(G,B,ih):
        mh=f[ih].LM; C=G.copy(); D=set()
        while C:
            ig=C.pop();mg=f[ig].LM;hmg=lcm(mh,mg)
            if mul(mh,mg)==hmg or (not any(div(hmg,lcm(mh,f[j].LM)) is not None for j in C) and not any(div(hmg,lcm(mh,f[j].LM)) is not None for _,j in D)):
                D.add((ih,ig))
        E={(i,j) for i,j in D if mul(mh,f[j].LM)!=lcm(mh,f[j].LM)}
        Bnew=set()
        for i,j in B:
            mi,mj=f[i].LM,f[j].LM; lm=lcm(mi,mj)
            if div(lm,mh) is None or lcm(mi,mh)==lm or lcm(mj,mh)==lm:Bnew.add((i,j))
        return {i for i in G if div(f[i].LM,mh) is None}|{ih},Bnew|E
    # Reduce input generators first, preserving their ideal membership.
    G=[]
    for i in range(len(inputs)):
        k=normal(f[i],[(i,R.one)],G)
        if k is not None:G.append(k)
    F=set(G);G=set();B=set()
    while F:
        k=min(F,key=lambda j:order(f[j].LM));F.remove(k);G,B=update(G,B,k)
    while B and R.one not in I:
        i,j=min(B,key=lambda ij:order(lcm(f[ij[0]].LM,f[ij[1]].LM)));B.remove((i,j))
        lm=lcm(f[i].LM,f[j].LM)
        a=R.term_new(div(lm,f[i].LM),R.domain.one/f[i].LC)
        b=R.term_new(div(lm,f[j].LM),-R.domain.one/f[j].LC)
        k=normal(a*f[i]+b*f[j],[(i,a),(j,b)],sorted(G,key=lambda j:order(f[j].LM)))
        if k is not None and k not in G:G,B=update(G,B,k)
    if R.one in I:G={I[R.one]}
    G=sorted(G,key=lambda j:order(f[j].LM))
    targets=[]
    for goal in goals:
        g=R.from_dict(goal)
        if g in I:targets.append(I[g]);continue
        q,h=g.div([f[j] for j in G]);assert not h,('goal not proved',g,h)
        targets.append(add(g,[(j,q0) for j,q0 in zip(G,q) if q0]))
    # Prune unused nodes, then verify every retained identity with pure Python.
    needed=set(targets)
    for i in range(len(f)-1,-1,-1):
        if i in needed and dag[i] is not None:needed.update(j for j,_ in dag[i])
    def plain(g):return {e:int(c)%p for e,c in g.items() if int(c)%p}
    vals={}; steps=[]
    for i in sorted(needed):
        if dag[i] is None:res=plain(f[i]);assert res=={e:int(c)%p for e,c in inputs[i].items() if int(c)%p}
        else:
            out=defaultdict(int)
            for j,q in dag[i]:
                assert j<i
                for e,c in plain(q).items():
                    for d,b in vals[j].items():out[tuple(x+y for x,y in zip(e,d))]+=c*b
            res={e:c%p for e,c in out.items() if c%p}
            assert res==plain(f[i])
            steps.append((i,[(j,plain(q)) for j,q in dag[i]]))
        vals[i]=res
    for g,i in zip(goals,targets):assert vals[i]=={e:int(c)%p for e,c in g.items() if int(c)%p}
    return len(needed),sum(len(q) for _,ts in steps for _,q in ts), (steps,targets,vals)
