#!/usr/bin/env python3
"""Exact finite diagnostics for fixed-size and functional fluctuation proof.

No simulation, third-party packages, or floating point. The asymptotic
probability arguments are in the manuscript, not inferred from these checks.
"""
from fractions import Fraction as Q
from math import comb

def labels(n):
    sums = [("s", s) for s in range(2*n-1)]
    diffs = [("d", d) for d in range(1,n)]
    return sums + diffs

def indicators(mask, n):
    a = [i for i in range(n) if mask >> i & 1]
    ss = {i+j for i in a for j in a}
    ds = {i-j for i in a for j in a if i>j}
    return tuple(int(k not in (ss if typ == "s" else ds))
                 for typ,k in labels(n))

def graphs(n):
    out=[]
    for typ,k in labels(n):
        edges=tuple((u,v) for u in range(n) for v in range(u+1,n)
                    if (u+v if typ=="s" else v-u)==k)
        loops=tuple(u for u in range(n) if typ=="s" and 2*u==k)
        out.append((edges,loops))
    return out

def main():
    projections = covariances = residuals = prefixes = transitions = 0
    for n in range(2,10):
        masks = list(range(1<<n))
        bit = [[(a>>i)&1 for i in range(n)] for a in masks]
        size = [a.bit_count() for a in masks]
        obs = [indicators(a,n) for a in masks]
        graphs_n=graphs(n)
        l=len(graphs_n)
        # Exact one-step graph description, comparing actual arithmetic sets.
        for a in masks:
            for v in range(n):
                if bit[a][v]:
                    continue
                b=a|(1<<v)
                for j,(edges,loops) in enumerate(graphs_n):
                    pred = obs[a][j] and (v in loops or any(
                        (u==v and bit[a][w]) or (w==v and bit[a][u])
                        for u,w in edges))
                    assert obs[a][j]-obs[b][j] == int(pred)
                    transitions += 1
        blocks = [
            tuple(int(j<2*n-1) for j in range(l)),
            tuple(2*int(j>=2*n-1) for j in range(l)),
            tuple((-1 if j%2 else 1) for j in range(l)),
            tuple(int(2<=j<min(l,7)) for j in range(l)),
        ]
        for m in range(1,n):
            p=Q(m,n)
            mass=[p**k*(1-p)**(n-k) for k in size]
            assert sum(mass)==1
            bysize=[a for a in masks if size[a]==m]
            event=sum(mass[a] for a in bysize)
            assert event==comb(n,m)*p**m*(1-p)**(n-m)
            means=[sum(mass[a]*obs[a][j] for a in masks) for j in range(l)]
            cs=[tuple(sum(mass[a]*obs[a][j]*(bit[a][i]-p) for a in masks)
                      /(p*(1-p)) for i in range(n)) for j in range(l)]
            # Prefix additivity of actual residuals, not just projected values.
            running=[Q(0) for _ in masks]
            mean=Q(0)
            coeff=[Q(0)]*n
            values=[0]*len(masks)
            for j in range(l):
                mean+=means[j]
                coeff=[x+y for x,y in zip(coeff,cs[j])]
                for a in masks:
                    values[a]+=obs[a][j]
                    one=Q(obs[a][j])-means[j]-sum(cs[j][i]*(bit[a][i]-p)
                                                     for i in range(n))
                    running[a]+=one
                    assert running[a]==values[a]-mean-sum(
                        coeff[i]*(bit[a][i]-p) for i in range(n))
                    prefixes+=1
            coeffs=[]
            fixed_L=[]
            for w in blocks:
                f=[sum(w[j]*obs[a][j] for j in range(l)) for a in masks]
                mu=sum(mass[a]*f[a] for a in masks)
                c=[sum(w[j]*cs[j][i] for j in range(l)) for i in range(n)]
                coeffs.append(c)
                L=[sum(c[i]*(bit[a][i]-p) for i in range(n)) for a in masks]
                R=[f[a]-mu-L[a] for a in masks]
                assert sum(mass[a]*R[a] for a in masks)==0
                for i in range(n):
                    assert sum(mass[a]*R[a]*(bit[a][i]-p) for a in masks)==0
                    projections+=1
                vr=sum(mass[a]*R[a]**2 for a in masks)
                vf=sum(mass[a]*(f[a]-mu)**2 for a in masks)
                vl=p*(1-p)*sum(x*x for x in c)
                assert vr==vf-vl
                assert sum(L[a] for a in bysize)==0
                cond_r2=sum(R[a]**2 for a in bysize)/len(bysize)
                assert cond_r2*event<=vr
                cond_mu=Q(sum(f[a] for a in bysize),len(bysize))
                cond_rmean=sum(R[a] for a in bysize)/len(bysize)
                assert cond_mu-mu==cond_rmean
                for a in bysize:
                    assert f[a]-cond_mu==L[a]+R[a]-cond_rmean
                residuals+=1
                fixed_L.append([L[a] for a in bysize])
            for i,c in enumerate(coeffs):
                for j,d in enumerate(coeffs):
                    pop=sum(x*y for x,y in zip(c,d))/n-sum(c)*sum(d)/n**2
                    empirical=sum(x*y for x,y in zip(fixed_L[i],fixed_L[j]))/len(bysize)
                    assert empirical==Q(m*(n-m),n-1)*pop
                    covariances+=1
    print(f"PASS: {projections} projection orthogonalities; {covariances} fixed-size covariances; "
          f"{residuals} conditional residual checks; {prefixes} prefix identities; "
          f"{transitions} literal monotone transitions")

if __name__=="__main__":
    main()
