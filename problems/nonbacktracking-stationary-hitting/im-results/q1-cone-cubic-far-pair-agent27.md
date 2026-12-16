# Cubic far-pair p-adic obstruction: the remaining cross-degree-seven profile is impossible

Agent 27, 2026-12-14, issue [#4426](https://github.com/FlareZ123/sniper/issues/4426). Author-level structural theorem; independent mathematical review and scoped novelty pending. This is a companion to Breen et al. Q1, not a second original-solution count.

**Result.** In the equitable two-degree locally uniform cone setting, if an induced degree-class complement is cubic, its opposite-to-chosen cross base degree cannot be 7. Together with A73's all-order divisor/replay reductions and exclusions for b=1,...,6,8, the cubic cross-degree must now be at least 9. There is no bound on total cone order in this conclusion.

The proof below excludes the sole residual (X,f,b,p)=(24,3,7,260) of [A73's exact cubic search](q1-cone-cubic-crossdensity-agent73.md), using a new far-pair test at 2 rather than the unresolved 79-adic active-support approach. The exact fixed-b search remains an inherited dependency, not a new independent replay.

## 1. General far-pair gate

Use the notation of [A73's local pole transfer](q1-cone-small-complement-agent73.md) and [symmetry-lifted cubic transfer](q1-cone-cubic-crossdensity-agent73.md). The chosen class has order X, complement F regular of degree f, induced base degree u=X-1-f, cross counts a=p-1 and b=q-1, opposite order Y=Xa/b and induced base degree v0=pq/u. Ground the cone apex. Set

    t=1/(X+Y), w=1/(u+p), v=1/(v0+q), h=X/(X+Y),
    eta=1/(h/w+(1-h)/v),
    G=1/(1-t-w), Go=1/(1-t-v),
    ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v).

The grounded precision B has chosen block

    B_i = Lambda I - ci J + ci A_F,
    Lambda = G+(u+1)ci+ac,

opposite block B_o=(Go+bc)I+co L_Ho, off-diagonal -cR, with R the binary cross incidence. Let P=B^(-1), P_i its chosen block, and E=c^2 R B_o^(-1)R^T. The block inverse identity is (B_i-E)P_i=I. By the exact local-uniform Green formulas ([A8](q1-two-degree-clique-agent8.md)) the chosen diagonal is D, every chosen base edge has entry U, and every row sum within this block is Q:

    D=(1-t-w)(w+t-2t eta/(1+eta)),
    U=(1-2t)t/(1+eta)+(w-t)^2,
    Q=(1-t-w)(h+(1-h)w/(1-t)).

Let nu denote a rational prime valuation, including nu(0)=+infinity. Write z=nu(Go), r=min(nu(bc),nu(co)), gamma=nu(c), alpha=nu(ci), lam=nu(Lambda), m0=min(nu(D),nu(U),nu(Q)), e=2gamma-z. If z<r, then Go^(-1) B_o has unit residue I, so every entry of B_o^(-1) has valuation at least -z and every entry of E has valuation at least e. Let j be the minimum entry valuation of P_i.

**Far-pair lemma.** If distinct vertices x,y of F have distance at least three (including disconnected pairs), then necessarily

    nu(beta) >= e+j-alpha,    beta=(Lambda/ci+f)U-Q.

Indeed x,y are base neighbors, and every F-neighbor z' of x is distinct from y and is also a base neighbor of y. Therefore the exact (x,y) entry of B_i P_i / ci equals (Lambda/ci)U + f U - Q = beta. The same entry of (I+E P_i)/ci has valuation at least e+j-alpha. No sign hypothesis on the unknown Green entries is used.

In the connected cubic case the symmetry-lifted local transfer gives j >= m0+alpha-Cstar when e>Cstar, with Cstar=max(alpha+nu(2),lam). Thus the following scalar gate is valid for cubic class complements, without enumerating their topology:

    z<r, e>Cstar, nu(beta)<e+m0-Cstar   ==>   diameter(F)<=2.

A simple cubic graph of diameter at most two has at most 1+3+3*2=10 vertices. The same far-pair lemma works for arbitrary regular degree f if an independent lower bound on j is available; its radius-two upper bound is 1+f+f(f-1).

## 2. Exact application to the b=7 residual

For X=24,f=3,b=7,p=260, the other parameters are u=20,a=259,q=8,Y=888,v0=104. At prime 2 the exact rational scalar values give

    z=0, r=3, gamma=4, alpha=2, lam=2,
    nu(D)=-8, nu(U)=-8, nu(Q)=-5,
    m0=-8, Cstar=3, e=8.

In particular z<r and e>Cstar. The local transfer gives j>=-9. For completeness, here is a direct proof of this specific bound, not dependent on the general lifted-transfer proof.

Suppose j<=-10. Scale P_i by 2^(-j) and reduce modulo 2. The resulting nonzero symmetric matrix T has zero entries on the diagonal and on chosen base edges, and row sums zero, since all their prescribed values have valuation at least -8. Hence T is supported on F-edges. From (B_i-E)P_i=I, after dividing by ci and scaling, the residue equation on each column h0 is (I+A_F)T[:,h0]=0: Lambda/ci is a 2-adic unit, J T=0, and the scaled E/ci perturbation and identity vanish modulo 2. In particular restriction to the three F-neighbors of h0 gives (I+A_{F[N(h0)]})T[N(h0),h0]=0.

Since F is connected cubic of order 24, its neighborhood graph cannot have all three edges (that would form an isolated K4). If it has no edges or forms a two-edge path, the displayed local matrix is invertible modulo 2 (determinants 1 and -1). If it has precisely one edge, its kernel consists of vectors (s,s,0) on the two ends of that edge and the isolated neighbor. Consequently any nonzero residue edge belongs to a triangle; symmetry forces the two other triangle edges active, and at each of its three vertices the third F-neighbor is isolated in the local neighborhood graph.

For any triangle vertex h0 and that third neighbor k, use the unscaled (k,h0) equation divided by ci. The two F-neighbors of k other than h0 are not in N_F(h0), so their entries in column h0 are U. We obtain

    (Lambda/ci) P_i[k,h0] + D + 2U - Q = (E P_i)[k,h0]/ci.

Thus the exterior entry has valuation at least min(-8,j+6), since Lambda/ci is a unit. The sum of the three F-neighbor entries in row h0 is Q-D-uU, of valuation at least -8. Therefore each sum of two triangle entries meeting one triangle vertex has valuation at least min(-8,j+6). Adding two such sums and subtracting the third equals twice the corresponding triangle entry, by symmetry. Its valuation is at least min(-8,j+6)-1>j for j<=-10. This contradicts nonzero residue on that edge. Hence j>=-9.

Now the far-pair scalar is exactly

    beta = 15759145929841307 / 55945772560730400,
    nu_2(beta) = -5.

But e+j-alpha >= 8-9-2=-3. Thus no pair at distance at least three can exist. The radius-two ball bound 10<24 supplies such a pair in F, contradiction. This excludes the profile, and hence b=7 by A73's exhaustive fixed-b reduction. A73 already excluded b=8 independently via the half-density residue enumeration; it is not assumed to transfer to b=7.

## 3. Reproduction and limits

- [Exact rational Python certificate](../sims/cone_far_pair27.py): recomputes every profile parameter, valuation, beta, gate inequality and radius-two bound from the formulas; Python standard library only.
- [Lean scalar certificate](../sims/ConeFarPair27.lean): kernel-checks the exact rational identities, odd-numerator/denominator valuation checks, the symbolic local and far-pair inequalities, and the integer radius bound. Lean 4.36.0-rc2 passed; only standard axioms (propext, Classical.choice, Quot.sound). The graph-theoretic and p-adic matrix arguments above are analytic, not claimed end-to-end formalized.

The new general gate can be inserted into the existing fixed-b search at each tested prime. It avoids modular graph enumeration where the local inverse valuation lower bound is separated from beta. The unrestricted two-degree cone problem, cubic b>=9, higher complement degrees and independent novelty assessment remain open.
