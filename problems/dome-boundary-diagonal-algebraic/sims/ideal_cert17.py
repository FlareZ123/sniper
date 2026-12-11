"""Exact ideal-membership witness generator. Pair selection is not trusted:
every accepted remainder and final membership is checked by independent
sparse coefficient convolution. No completeness assertion about Buchberger.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from collections import defaultdict

def certify_membership(initial, targets, variables, p, emit=None):
    R,*_ = ring(variables, GF(p), 'grevlex')
    conv = lambda poly: R.from_dict({m:int(c)%p for m,c in poly.terms()})
    initial = [conv(q) for q in initial]
    targets = [conv(q) for q in targets]
    polys=[]; known={}; steps=0; pairs=0
    def verify(lhs, rhs):
        # Independent exact check: lhs = sum of polynomial products on rhs.
        acc=defaultdict(int)
        for a,b in rhs:
            for m,c in a.items():
                for n,d in b.items():
                    acc[tuple(x+y for x,y in zip(m,n))] += int(c)*int(d)
        out={m:c%p for m,c in acc.items() if c%p}
        assert out=={m:int(c)%p for m,c in lhs.items() if int(c)%p}
    def put(poly):
        if poly in known:return known[poly]
        k=len(polys);polys.append(poly);known[poly]=k;return k
    def norm(expr, ids, source):
        nonlocal steps
        basis=[polys[i] for i in ids]
        q,r=expr.div(basis) if basis else ([],expr)
        if not r:return None
        h=r.monic()
        verify(expr,[(a,b) for a,b in zip(q,basis) if a]+[(R.ground_new(r.LC),h)])
        steps+=1
        if h not in known and emit is not None:
            inv=R.domain.one/r.LC
            rhs=[(a*inv,b) for a,b in source]+[(-a*inv,b) for a,b in zip(q,basis) if a]
            verify(h,rhs)
            emit.append((h,rhs))
        return put(h)
    def update(G,B,ih):
        # Gebauer-Moller-style pair filtering, as in the improved Buchberger
        # algorithm; these choices are only search heuristics, not evidence.
        mh=polys[ih].LM; C=G.copy();D=set()
        while C:
            ig=C.pop(); mg=polys[ig].LM; lcm=R.monomial_lcm(mh,mg)
            divides=lambda j: R.monomial_div(lcm,R.monomial_lcm(mh,polys[j].LM)) is not None
            if R.monomial_mul(mh,mg)==lcm or (not any(divides(j) for j in C) and not any(divides(j) for j in D)):
                D.add(ig)
        E={(ih,ig) for ig in D if R.monomial_mul(mh,polys[ig].LM)!=R.monomial_lcm(mh,polys[ig].LM)}
        N=set()
        for a,b in B:
            ma,mb=polys[a].LM,polys[b].LM;lcm=R.monomial_lcm(ma,mb)
            if R.monomial_div(lcm,mh) is None or R.monomial_lcm(ma,mh)==lcm or R.monomial_lcm(mb,mh)==lcm:N.add((a,b))
        return {j for j in G if R.monomial_div(polys[j].LM,mh) is None}|{ih},N|E
    # Initial rows are known generators; reduce/normalize sequentially.
    G=set(); B=set()
    for q in sorted((q for q in initial if q),key=lambda q:R.order(q.LM)):
        h=norm(q,sorted(G,key=lambda j:R.order(polys[j].LM)),[(R.one,q)])
        if h is None:continue
        if polys[h]==R.one:return steps, pairs
        G,B=update(G,B,h)
    while B:
        a,b=min(B,key=lambda ab:(R.order(R.monomial_lcm(polys[ab[0]].LM,polys[ab[1]].LM)),ab))
        B.remove((a,b));pairs+=1
        lcm=R.monomial_lcm(polys[a].LM,polys[b].LM)
        u=R.term_new(R.monomial_div(lcm,polys[a].LM),R.domain.one)
        v=R.term_new(R.monomial_div(lcm,polys[b].LM),-R.domain.one)
        sp=u*polys[a]+v*polys[b]
        verify(sp,[(u,polys[a]),(v,polys[b])])
        h=norm(sp,sorted(G,key=lambda j:R.order(polys[j].LM)),[(u,polys[a]),(v,polys[b])])
        if h is None:continue
        if polys[h]==R.one:return steps,pairs
        G,B=update(G,B,h)
    # We do not need G to be a Groebner basis. Explicitly certify every target.
    basis=[polys[i] for i in sorted(G,key=lambda j:R.order(polys[j].LM))]
    for target in targets:
        q,r=target.div(basis)
        assert not r, ('membership failed',target,r)
        rhs=[(a,b) for a,b in zip(q,basis) if a]
        verify(target,rhs)
        if emit is not None:emit.append((target,rhs))
        steps+=1
    return steps,pairs
