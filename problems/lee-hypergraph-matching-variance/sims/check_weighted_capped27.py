"""Exact weighted/mixed-size star switches and reversible-score diagnostics."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import prod


def verify(n, edges, weights):
    E = tuple(frozenset(e) for e in edges)
    w = tuple(map(Q, weights))
    k = tuple(map(len,E))
    K = max(k)
    types = sorted(set(k))
    assert all(2<=len(e)<=K and min(e)>=0 and max(e)<n for e in E)
    assert len(w)==len(E) and min(w)>0
    C = max(sum(w[i] for i,e in enumerate(E) if u in e and v in e)
            for u,v in combinations(range(n),2))
    B = (K-1)**2*C
    D = {t:max(sum(w[i] for i,e in enumerate(E) if len(e)==t and v in e)
               for v in range(n)) for t in types}
    masks=tuple(sum(1<<v for v in e) for e in E)
    M={}
    def visit(i,m,occ,mass):
        M[m]=(occ,mass)
        for j in range(i,len(E)):
            if not (occ&masks[j]):
                visit(j+1,m|(1<<j),occ|masks[j],mass*w[j])
    visit(0,0,0,Q(1))
    A={m:[i for i,e in enumerate(E) if not (occ&masks[i])] for m,(occ,_) in M.items()}
    deg={m:[sum(w[i] for i in A[m] if v in E[i]) for v in range(n)] for m in M}
    expect=lambda f:sum(mass*f(m) for m,(occ,mass) in M.items())
    Z=expect(lambda m:1)
    EU=expect(lambda m:n-M[m][0].bit_count())
    P={t:{m:Q(0) for m in M} for t in types}
    soft_positive=False
    strict_reverse=False
    for m,(occ,mass) in M.items():
        for i,e in enumerate(E):
            if not (m&(1<<i)):continue
            base=m^(1<<i)
            options={v:[j for j in range(len(E)) if (masks[j]&occ)==1<<v] for v in e}
            assert all(sum(w[j] for j in options[v])>=deg[base][v]-(K-1)*C for v in e)
            for I in combinations(e,k[i]-1):
                mass_sum=Q(0)
                for js in product(*(options[v] for v in I)):
                    if any(masks[j]&masks[l] for j,l in combinations(js,2)):continue
                    new=base|sum(1<<j for j in js)
                    assert new in M and (masks[i]&~M[new][0]).bit_count()==1
                    removed=[j for j in range(len(E)) if new&(1<<j) and masks[j]&masks[i]]
                    assert set(removed)==set(js)
                    assert (new^sum(1<<j for j in removed))|(1<<i)==m
                    mass_sum+=prod(w[j] for j in js)
                assert mass_sum>=prod(max(Q(0),deg[base][v]-B) for v in I)
                P[k[i]][m]+=mass_sum
    for t in types:
        C1=expect(lambda m:sum(w[i] for i in range(len(E)) if k[i]==t and (masks[i]&~M[m][0]).bit_count()==1))
        forward=expect(P[t].__getitem__)
        assert forward<=C1<=D[t]*EU
        strict_reverse |= forward<C1
        direct=expect(lambda m:sum(w[i]*sum(prod(max(Q(0),deg[m][v]-B) for v in I) for I in combinations(E[i],t-1)) for i in A[m] if k[i]==t))
        assert direct<=forward
    star={m:{i:w[i]*prod(max(Q(0),1-B/deg[m][v]) for v in E[i]) for i in A[m]} for m in M}
    star_deg={m:[sum(star[m][i] for i in A[m] if v in E[i]) for v in range(n)] for m in M}
    for m,(occ,mass) in M.items():
        assert all(star_deg[m][v]<=max(Q(0),deg[m][v]-B) for v in range(n))
        assert sum(w[i]-star[m][i] for i in A[m])<=B*(n-occ.bit_count())
        soft_positive |= any(star[m].values())
    for t in types:
        T=expect(lambda m:sum(star[m][i]*sum(prod(star_deg[m][v] for v in I) for I in combinations(E[i],t-1)) for i in A[m] if k[i]==t))
        assert T<=D[t]*EU
    if len(types)==1:
        t=types[0]
        # q >= 1/(D**(1/k)+1+k*B), checked without irrational arithmetic.
        rhs=n*Z/EU-1-t*B
        assert rhs<=0 or rhs**t<=D[t]
    cross_positive=False
    for a in (Q(1),Q(3,2),Q(3)):
        cap={m:{i:prod(a/max(a,deg[m][v]) for v in E[i]) for i in A[m]} for m in M}
        W={m:sum(w[i]*cap[m][i] for i in A[m]) for m in M}
        R={m:sum(cap[m^(1<<i)][i] for i in range(len(E)) if m&(1<<i)) for m in M}
        Y={m:W[m]-R[m] for m in M}
        assert expect(Y.__getitem__)==0
        assert expect(lambda m:(n-M[m][0].bit_count())*Y[m])==expect(lambda m:sum(k[i]*cap[m^(1<<i)][i] for i in range(len(E)) if m&(1<<i)))
        diag=overlap=cross=Q(0)
        for m,(occ,mass) in M.items():
            Wv=[sum(w[i]*cap[m][i] for i in A[m] if v in E[i]) for v in range(n)]
            assert max(Wv)<=a
            diag+=mass*sum(w[i]*cap[m][i]**2 for i in A[m])
            for i,j in product(A[m],repeat=2):
                if masks[i]&masks[j]:
                    overlap+=mass*w[i]*w[j]*cap[m][i]*cap[m][j]
                else:
                    r=cap[m|(1<<j)][i]-cap[m][i]
                    s=cap[m|(1<<i)][j]-cap[m][j]
                    bridge=sum(w[h] for h in A[m] if masks[h]&masks[i] and masks[h]&masks[j])
                    assert bridge<=K*K*C
                    assert 0<=r<=cap[m][i]*((1+bridge/a)**K-1)
                    assert 0<=s<=cap[m][j]*((1+bridge/a)**K-1)
                    cross_positive |= r*s>0
                    cross+=mass*w[i]*w[j]*r*s
        assert expect(lambda m:Y[m]**2)==diag+overlap+cross
    print(f'n={n} labels={len(E)} sizes={types} states={len(M)} soft_nonzero={soft_positive} strict_reverse={strict_reverse} cross_nonzero={cross_positive}',flush=True)
    return len(M),soft_positive,strict_reverse,cross_positive


if __name__=='__main__':
    # Parallel labels and genuine nonlinear intersections.
    cases=[(6,[(0,1),(0,1),(0,2,3),(1,2,3),(2,4),(3,5),(0,4,5),(1,4,5)], [Q(i,3) for i in (1,2,3,4,5,2,1,3)]),
           (7,list(combinations(range(7),2))+[(0,1,2),(3,4,5)], [Q(1)]*21+[Q(1,8),Q(1,7)]),
           (6,[(0,1,2),(0,1,3),(2,4,5),(1,4,5),(0,3,4)], [Q(i,2) for i in (1,2,3,4,5)]),
           (13,[tuple((i+x)%13 for x in base) for i in range(13) for base in [(0,1,4),(0,2,7)]],[Q(1)]*26),
           (8,list(combinations(range(8),2)),[Q(1)]*28)]
    totals=[verify(*case) for case in cases]
    assert any(r[1] for r in totals) and any(r[2] for r in totals) and any(r[3] for r in totals)
    print('PASS:',sum(r[0] for r in totals),'states; nonzero trim, strict reverse and nonzero cross all exercised')
