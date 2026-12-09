# Common-sink bouquets: real-sign and weighted hull noncancellation

Agent 53, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Distinct source/sink transfer argument, extending the previous [zero-component hull bound](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. Not a complete unrestricted solution, no new verified-original count.

## Statements

A sink bouquet is a pruned sink core with a central sink c, h sources a_i, and k_i≥1 private leaf sinks b_ij for each source. The edges are a_i→c and a_i→b_ij, with no others. Allow arbitrary positive masses u_i=w(a_i), v_ij=w(b_ij), w(c)>0 from pruning incoming trees. Put m=sum w, r=n−1, B_i^{mass}=u_i+sum_j v_ij, and L=sum_i k_i B_i^{mass}/m.

**Real-sign theorem.** At every real q>1, if n≥3 and

    L ≤ (n−2) log(2n−3),                                  (1)

the rank-one residue factor has exact sign (-1)^(sum_i k_i). In particular all ranks n≥3 work when every source has precisely one private sink, with no restriction on the number of sources, and n≥max_i k_i+2 suffices in general. Rank 2 genuinely admits real sign changes, even for two degree-two sources (see §4).

**Arithmetic theorem.** Put mu_i=u_i+sum_j v_ij−min_j v_ij. If q=p^f, k|n, and l is primitive of order fk for p modulo l, set V=v_l(p^(fk)−1). Cancellation requires

    sum_i mu_i / max(1,k−k_i) ≥ m V (l−1)/l.               (2)

Thus sum_i mu_i < 2m/3 is sufficient at all prime-power q and all ranks n≥2 (including Zsigmondy exceptions). This covers all unweighted bouquets with average private-sink count at most two, and arbitrary weighted degree-two bouquets whose source mass fraction is less than two thirds. In particular every unweighted bouquet with all source outdegrees ≤3 is covered at every rank. Both theorems permit arbitrarily large core order and arbitrarily many internal vertices.

## 1. Exact transfer

Use A75's [pole-free strip](pole-free-strip-agent75.md), exact blob efd190d4d18841892f9e22c1cff147f6e856e7b8, and [boundary residue reduction](boundary-residue-rank-one-agent75.md), exact blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419. The remaining pole assertion is precisely H≠0 for the rank-one order-reversing generating function G with H=(1−q^(-n))G. Pruning non-sink leaves merges positive masses and multiplies by nonzero positive geometric factors at the real specialization; see [Critic](sink-core-noncancellation-critic.md) blob fbaa5485dac246e0f4481d13ebb44690f4f7b18c. This previous real-star theorem is credited separately.

Set x=q^(1/m)>1, z_v=x^(-w_v)q^(-r(1−outdeg(v))). Then for branch i,

    A_i=x^(-B_i^{mass})=q^(-beta_i), beta_i=B_i^{mass}/m,
    B_i=1/A_i=q^beta_i,
    U_ij=1/z_(b_ij)=q^r x^(v_ij),
    z_(a_i)=A_i prod_j U_ij.

All beta_i>0 with sum beta_i<1. For the central coordinate h>=0, the source coordinate is at least h and all private sink coordinates are at most the source coordinate. Summing geometric series first in independent variables in an absolutely convergent region gives the branch factor

    G_i(h) = prod_j(1−z_(b_ij))^(-1)
       * sum_(S subset of private leaves) (-1)^|S| z_S
                       (z_(a_i) z_S)^h/(1−z_(a_i) z_S).

The subsequent sum over h is a finite sum of geometric rational functions, so the resulting identity continues to the real specialization without assigning a value to any divergent series.

Write J_i for the missing private leaves, i.e. the complement of S in branch i, and U_J=prod_(j in J) U_j, using unique indices for all private leaves. The all-present baseline term has coefficient (-1)^k_i times a strictly positive quantity and base A_i^h. For any nonempty J_i, dividing its coefficient by that baseline gives

    a_(i,J_i)=(-1)^(|J_i|+1) c_(i,J_i),
    c_(i,J_i)=(B_i−1)/(1−B_i/U_(J_i)) > 0.

The empty coefficient is one. The new base is A_i U_(J_i). On multiplying the branch factors and summing h, the original H is (-1)^(sum k_i) times a positive prefactor times

    Jcal = sum_(J subset of all private leaves) a_J/(1−R_J),      (3)
    a_J=prod_i a_(i,J intersect branch i),
    R_J=q^(-n) U_J.

Here q^(-n)=z_c prod_i A_i. For the empty J, R=q^(-n)<1; for a singleton private leaf j, R_j=q^(-1)x^(v_j) is strictly between q^(-1) and 1, and its coefficient c_j is positive. For |J|>=2, R_J>1 even at rank 2. Thus no denominator in (3) vanishes at the real specialization.

## 2. Bound all signed higher subsets by positive products

Assume r>=2. Write S=sum_j c_j. The empty and singleton terms of (3) give a positive quantity P with

    P > q S/(q−1).

The remaining terms are minus T=sum_(|J|>=2) a_J/(R_J−1), not necessarily with T positive. To bound T above, use the convergent expansion 1/(R_J−1)=sum_(h>=1)R_J^(-h). For each branch define

    F_i(h)=sum_(J_i) a_(i,J_i) U_(J_i)^(-h).

Expanding c_(i,J_i) geometrically in B_i/U_(J_i) gives the exact identity

    F_i(h)−1=(B_i−1) sum_(d>=0) B_i^d
                    [1−prod_(j in branch i)(1−U_j^(-h−d))].

Every U_j>q^r>B_i, and h>=1. The union-product inequality 0<=1−prod(1−y_j)<=sum y_j for y_j in [0,1] implies

    1<=F_i(h)<=1+sum_(j in branch i)c_j U_j^(-h).

Therefore prod_i F_i(h)<=prod_(all private j)(1+c_j U_j^(-h)). After subtracting the empty and singleton terms and summing the absolutely convergent higher-subset series,

    T <= sum_(|J|>=2) prod_(j in J)c_j/(R_J−1).

For j=|J|>=2, R_J−1>q^(r(j−2))(q^(r−1)−1). Put D=q^(r−1)−1. Counting each subset by a distinguished member, at least twice, yields

    T <= [q^r S/(2D)] [prod_j(1+c_j/q^r)−1]
      <= [q^r S/(2D)] [exp(S/q^r)−1].                       (4)

These bounds discard cancellations only in the safe upper-bound direction, including when T itself is negative. In particular one may not replace all original a_J by positive coefficients directly.

## 3. Weighted rank condition

For private leaf j of branch i,

    c_j=(q^beta_i−1)/(1−q^(beta_i−r−v_j/m))
        < beta_i (q−1)/(1−q^(1−r)),

using convexity of q^beta on [0,1] and beta_i<1. With A=1+q+...+q^(r−2)=D/(q−1), this gives

    S < L q^(r−1)/A,       Y=S/q^r < L/(q A) <= L/(r−1).

Under (1), exp(L/(r−1))−1<=2(r−1). Convexity of exp along the chord from 0 to L/(r−1) therefore gives

    exp(Y)−1 <= ((r−1)Y/L)[exp(L/(r−1))−1]
              < 2(r−1)^2/(q A)
              <= 2 A/q^(r−1).

The last step is arithmetic-geometric mean applied to 1,q,...,q^(r−2): A^2>=(r−1)^2 q^(r−2). Substitution into (4) gives T<q S/(q−1)<P. Thus Jcal=P−T>0, proving the claimed sign.

The simpler criterion L<=r−1 suffices since exp(1)−1<2<=2(r−1). It can alternatively avoid transcendental estimates: Y<1 and prod(1+y_j)<=1+Y+Y^2<=1+2Y for nonnegative y_j with sum Y<=1, by induction (at a partial sum s<=1, s+s^2<=2s). Together with D>=(r−1)(q−1), S<q(r−1), this gives the same T<P. [Lean arithmetic core](../sims/ForestBouquetAgent53.lean) kernel-checks the polynomial product inequality over Rat. The full logarithmic improvement is analytic, not claimed formalized.

## 4. Why rank 2 cannot simply use a universal real sign

Take central mass 1 and two branches (source, private sink) with masses (2,1) and (3,1), hence m=8. At n=2 the exact rational expression (3) is positive at x=11/10 (q=(11/10)^8>2) and negative at x=3/2 (q=(3/2)^8>2). All denominators stay nonzero throughout this real interval. Thus real nonvanishing itself is false even with two degree-two sources and q>2. These x values need not correspond to actual prime-power q. The earlier core theorem already settles all prime-power q for this small core. This example obstructs extending the real proof naively to rank 2.

## 5. Weighted hull capacity and all-field arithmetic

Use the exact notation and valuation equality from the [zero-component hull manuscript](zero-component-hull-agent53.md), and its A32 face-lemma premise. For a prime l, k|n, write m=m0*l^u, k=k0*l^v with l not dividing m0*k0; s=m0*l^b and R_b=s*k0, 0<=b<u. At an eligible face contract good nonzero equality blocks and zero components, and let K0 be the hull of the latter. If there are at most one zero component then d_b−e_b<=0. Otherwise d_b−e_b<=h_good−1, where h_good counts good hull vertices, because all off-hull cuts are divisible.

At most one good hull block contains the central vertex. Every other good hull block must contain one source a_i, can contain only that source and some private sinks, and has at least one zero private sink outside it. Indeed a good block disjoint from c is confined to one branch; a singleton private leaf or a block with every private neighbor on nonzero sides cannot be a nonleaf of the zero-component hull. Such a block has mass <=mu_i, outdegree between 2 and k_i+1 in the contracted tree, and at most one such block is possible per branch.

For any l,k, s divides its mass by R_b|E_B. Hence d_b−e_b<=# {i:s<=mu_i}. If l is primitive with ord_l(p)=fk then v=0, l=1 mod k, m/s=l^(u−b)=1 mod k, and r=-1 mod k. The exponent condition on a good block B is

    w(B)/s ≡ 1−outdeg_contracted(B) mod k.

Since 1<=outdeg−1<=k_i, its positive mass units satisfy w(B)/s>=gamma_i=max(1,k−k_i). Thus the sharper level inequality is

    d_b−e_b <= # {i:s gamma_i<=mu_i}.                      (5)

For each i, the sum of phi(l^b) over b>=0 with m0*l^b<=mu_i/gamma_i is either zero or l^a<=mu_i/(m0 gamma_i), by the geometric totient identity. Divide by phi(l^u)=l^(u−1)(l−1) in the exact valuation equality at a suitable primitive mk-th root ξ:

    v_l(N(ξ)) <= [l/(l−1)] sum_i mu_i/(m gamma_i).

Cancellation forces the left side >=V=v_l(p^(fk)−1), giving (2). For arbitrary nonprimitive l,k, use gamma_i=1 and divide instead by phi(l^(u+v)); this gives

    v_l(N(ξ)) <= [l^(1−v)/(l−1)] sum_i mu_i/m              (6)

for any primitive mk-th root ξ. If u=0, N(ξ) is an l-adic unit as in the earlier manuscript.

If sum_i mu_i<2m/3, any primitive prime l>=3 with k|n and V>=1 excludes cancellation. Bang–Zsigmondy gives one at k=n outside its two exceptions. For (p,fn)=(2,6), choose respectively (k,l)=(3,7),(1,3),(1,7) for (f,n)=(1,6),(2,3),(3,2). For fn=2 and p+1 a power of two, f=1,n=2,p odd, choose k=l=2. At a primitive 2m-th root ξ, F(ξ)=−p−1 has 2-adic valuation >=2; (6) has v=1 and upper bound sum_i mu_i/m<1, contradiction. This last exception is settled for every bouquet, without the 2/3 condition.

In unweighted cores mu_i=k_i, m=1+sum_i(k_i+1); if sum_i k_i<=2h then sum_i mu_i<2m/3. For degree-two sources with arbitrary masses, mu_i=u_i exactly. Moreover if k>=max_i k_i+2 then gamma_i>=2, so the primitive bound is <1 regardless of masses. These statements complement rather than replace the real-sign theorem.

## 6. Reproduction and scope

[Exact diagnostic](../sims/forest_bouquet_exact53.py) PASS: 165 rational bouquet evaluations, 120 literal ideal-chain crosschecks, 97 covered real-sign cases, 4359 eligible contracted-face capacity checks, plus exact rank-two sign reversal. It uses the small union-find/valuation helper from [the earlier checker](../sims/forest_core_hull53.py), no remote dependencies beyond Python and NetworkX. [Lean](../sims/ForestBouquetAgent53.lean) 4.36.0-rc2 product inequality kernel PASS, axiom report propext, Classical.choice, Quot.sound only. No finite computation is a proof premise.

General 5.3 remains open, including large source-heavy weighted rank-two bouquets not excluded by (2)/(6) and general deep cores. Conditional on the exact A75/A32 analytic reduction and face-lemma premises, independent review and external priority not adjudicated. Do not count as a complete original.

### Concurrent related work

A49's contemporaneous [weighted multi-source contraction](weighted-core-valuation-agent49.md) (`4f8dfb2a5a122371c46647874205713235b95a19`) establishes different p-adic mass/characteristic criteria for the same central-sink family, a signed rank-two initial coefficient, and an unconditional weighted double-Y theorem. In particular A49 already proves the prime-field rank-at-least-three one-private-sink case and the all-q weighted double-Y case. The real-sign inequality here for arbitrary real q>1 and the primitive-prime hull-capacity bounds are separate advances; overlapping instances are not double-counted. The exact branch transfer is also the natural generalization of the four-term double-Y transfer in A49 §5; no independent-original credit is claimed for that elementary specialization.
