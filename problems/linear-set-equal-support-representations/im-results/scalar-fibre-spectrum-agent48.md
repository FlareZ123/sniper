# Exact scalar-fibre count spectrum, arbitrary cyclic doubling, and extremal signatures

Agent 48, 5 December 2026. **Complete author-level companion; independent reviews and wider priority pending.** No new original-problem count. Uses the exact strong-cut recursion in [strong-cut-scalar-fibres-agent48.md](strong-cut-scalar-fibres-agent48.md), exact blob `559e5e09883926b52a4f8059911e86fe7327d599`, published `be2d36dcf88d412b88219c2474310c11703da3d7`. The new results here are the complete set of realizable scalar counts for every q,n, a sufficient condition giving exact doubling for an arbitrary lower graph and arbitrary extension ratio (not just special weighted towers), and the equality signatures for the sharp universal maximum.

## 1. Statements

Let K=F_(q^n), let U_f be the graph of any F_q-linear f:K→K, and let c(f) count the K*-scalar classes of rank-n F_q-defining spaces of its linear set. Put Ω(n)=the number of prime factors with multiplicity, φ(n)=Euler's totient, and Ω(1)=0.

**Theorem 1 (complete spectrum).** For n=1 the spectrum is {1}. For n>1 define

    P(n)=Ω(n)-1 if n is a power of two,
         Ω(n)   otherwise.

Then, for every prime power q, the exact spectrum of c(f) is

    Σ(n) = {2^j : 0≤j≤P(n)}
           ∪ {2^j φ(d) : d|n, d≥2, 0≤j≤Ω(n/d)}.             (1)

Moreover every value is realized by a graph of **full actual base F_q**, even if one initially permits larger actual base fields. Thus the spectrum is independent of q, without an asymptotic or large-q qualification.

**Theorem 2 (unconditional cyclic doubling).** Write n=mb, m,b≥2, E=F_(q^m), Q=q^m, T=Tr_(K/E). For an arbitrary F_q-linear h:E→E of full actual base and any a∈K\E and s coprime to b, set

    F(x)=a x^[Q^s]+h(Tx).

Then H=m Z/n is a smallest genuine strong cut shore of D(F); the non-E-valued entries of its internal block form a directed b-cycle (the whole off-diagonal support if h has zero linear coefficient). Exactly

    c(F)=2 c(h),

and a complete list consists of the graphs of

    a x^[Q^s]+p(Tx)      and      a^[Q^(b-s)] x^[Q^(b-s)]+p(Tx)

for one representative p per lower E*-scalar class. If h has a nonzero linear term, absorb that term times T into L. This term is self-adjoint over E and its E-valued coefficients do not change the strong-cut argument or the two alternatives. Section 3 handles this case without assuming an upper-coordinate shear.

**Theorem 3 (maximal-fibre signatures).** Use the canonical recursion of the earlier theorem, with terminal degree d and relative ratios b_1,...,b_t in any descent order, and internal adjoint bits ε_i=1+[L_i≠L_i^†]. For n≥3 equality with the sharp maximum M(n) forces full actual base, every ε_i=2, every b_i prime, and terminal count φ(d). Precisely:
* If n=2^a, d=2^j for any 1≤j≤a and every b_i=2.
* If n=2^a m with m odd >1, d=m, except that d=m/3 is also allowed when 3 divides m exactly once and m/3>1. All ratios are 2, together with exactly one 3 in the exceptional second choice.
Conversely these conditions on the actual recursion signature imply maximality. For d with φ(d)>2 the terminal support must be pseudoregulus; at d=2,3,4 the indicated smaller counts suffice. Every listed arithmetic signature is realizable by suitable full-base graphs (use a primitive monomial at the terminal and Theorem 2 upwards). For n=2 the maximum is one and no actual-base restriction is required.

Theorem 2 is stated for arbitrary lower h. The proof below first treats its zero linear coefficient, then gives the exact nonzero-linear-coefficient variant, where the cycle consists of the non-E entries rather than all nonzero internal entries.

## 2. Strong cosets for a relative cycle: the zero-linear-term case

Assume h has zero linear coefficient. Label the n Dickson vertices by Z/n, with blocks H_i=i+mZ/n indexed by i∈Z/m. All entries between different blocks are in E and constant on that block pair, since they are h's coefficients in E with cyclic Frobenius covariance. The external quotient is D(h), strongly connected because h has full actual base. Each internal block is a directed b-cycle of relative step s, with nonzero arc weights Frobenius conjugates of a, all outside E. Every H_i is a cut: each external crossing block has constant rows or columns and is nonzero.

We prove H=H_0 is strong. Suppose a cut X|Y crosses H, so both X_H=X∩H and Y_H=Y∩H and both outside sets X\H,Y\H are nonempty. The internal directed cycle supplies a nonzero edge x→y from X_H to Y_H and another y'→x' from Y_H to X_H. Their weights are not in E. For z∈X\H,w∈Y\H in DIFFERENT external blocks, the crossing rank-one identity gives

    A_xy A_zw = A_xw A_zy.

Here A_zw,A_xw,A_zy all belong to E. Since A_xy is outside E, A_zw must vanish, and the product on the right is zero. Applying the reverse-shore identity to y'→x' gives A_wz=0 as well.

If an outside block H_j is split by X|Y, it follows that its quotient vertex has no arcs in either direction to any other outside block: choose representatives across opposite shores with any such other block. Its only possible quotient out-neighbor and in-neighbor is the vertex H. By circulant support and strong connectivity of D(h), there is exactly one active external shift r, satisfying r=-r mod m and gcd(r,m)=1. This implies m=2.

For m≥3, therefore, all outside blocks are unsplit. Partition their quotient vertices into X-side and Y-side. Both classes are nonempty and there are no quotient arcs across them. Strong connectivity of the quotient supplies a directed simple path from an X-side vertex to a Y-side vertex. Its first side change must pass through H, with a consecutive segment z_block→H→w_block from opposite outside sides. The full constant interblock rectangles give A_zy A_xw≠0 for the fixed edge x→y and suitable z,w, contradicting the rank-one identity and A_zw=0. Thus H is strong for m≥3.

For m=2 a crossing cut has both H_0 and H_1 split. Write h(z)=e z^q with e∈E*, since h has zero linear coefficient and full actual base. Every external entry between the two blocks is nonzero. Fix z∈X∩H_1,w∈Y∩H_1; for any x∈X_H,y∈Y_H the same rank-one identity forces A_xy A_zw≠0. The reverse rank-one identity forces every A_yx≠0. Since the internal graph is a directed cycle with outdegree one, both internal shores have size one, hence b=2. Up to exchanging shores, the crossing split is {0,j}|{2,j+2 mod4} for j=1 or3. Its outgoing 2×2 determinant gives

    a a^[q^j] = e e^[q^j].

Therefore (a/e)^(1+q^j)=1. For j=1,3, gcd(1+q^j,q^4−1)=q+1. Thus a/e∈F_(q^2)=E, contrary to a∉E. This proves strength for all m,b≥2.

No smaller genuine strong shore exists. Indeed all translates H_i are strong. A smaller strong shore must be contained in one H_i: otherwise it would cross at least one of the block splits (their sizes are ≤n/2 and the smaller shore cannot contain a block). Within H_i, any proper subset X with at least two vertices has an internal outgoing edge to the complement, since the cycle is strongly connected. The target column has exactly one nonzero entry among rows of X, whereas the nonzero external crossing column has identical nonzero entries on every row of X. These columns are independent, so X is not a cut. Thus H is a smallest strong shore. The external coefficients are already in the normalized trace form. Its internal relative cycle map L=a x^[Q^s] differs from its E-adjoint: for b>2 the shifts s and b−s differ, and for b=2 the weights a,a^Q differ. The exact recursion yields the stated doubling and representative list.

This proof does not impose a primitivity condition on the **coefficient** a, nor assume any sparsity or special fibre structure of h.

## 3. Handling the lower linear coefficient correctly

There is a subtle distinction between subtracting the linear term in the lower graph and subtracting a K-linear term in the upper graph. Write h(z)=h_0(z)+c z, c∈E, with h_0 zero linear coefficient. In F, the term c T(x) is E-linear and has all internal coefficients c. Thus in H=H_0 internal off-diagonal entries become c+a^[q^i] on the cyclic arcs and c elsewhere; the other blocks have the corresponding Frobenius conjugates. The non-E arcs are still exactly the cycle. The proof of strength for m≥3 is unchanged: it only used non-E crossing arcs and constant E-valued external blocks. For m=2, both blocks split and all internal crossing entries must be equal in each directed orientation, by fixing z,w in the other block. In a split of a directed cycle, at least one crossing edge is on the cycle (its weight is outside E), so every crossing entry in that orientation must be on the cycle, forcing both shore sizes one as before. Hence b=2. The two internal off-diagonal weights in H_0 are now a+c and a^Q+c; their difference is unchanged, and the same determinant argument with a+c∉E proves strength. For minimality, a proper internal subset X of size≥2 has a non-E crossing cycle edge; in its target column, the unique cycle predecessor has entry c+a^[q^i] while other rows have c, so the column is not constant, and the cut is impossible. Thus H remains smallest, even though its internal offdiagonal support need not literally be a cycle when c≠0. The exact formula uses L=a x^[Q^s]+cT and lower h_0. Since cT is self-adjoint under Tr_(K/E), L^†=a^[Q^(b-s)] x^[Q^(b-s)]+cT. The slope fibres of h and h_0 correspond by adding c z, preserving scalar classes. This proves Theorem 2 as stated, with the directed-cycle shape interpreted as its non-E part when c≠0. No upper graph shear has been assumed to remove cT.

## 4. A nondoubling lift for every terminal totient

For d≥2, b≥2, n=db, E=F_(q^d), choose primitive s mod d, and F(x)=Tr_(K/E)(x)^[q^s]. Then c(F)=φ(d).

Here the n×n Dickson matrix has zero internal blocks and full all-one external blocks along a directed cycle of d quotient vertices. For a cut X|Y, the outgoing crossing rank equals the number of quotient cycle arcs i→i+s such that X has a representative in H_i and Y has one in H_(i+s): each such rectangle has rank one, with disjoint row and column supports. The reverse crossing rank counts the reverse shore-direction arcs in the same way. Irreducibility gives both ranks one for a cut.

If H_i is split by the shores, neither its predecessor nor successor in the cycle can be split: an arc between split blocks consumes one crossing of each type, while another incident cycle arc necessarily consumes at least one more. The predecessor and successor must lie wholly on the same side, since if they lie on opposite sides the two incident arcs give two crossings of one type. These two incident arcs then consume exactly both rank-one crossings. Every other block is wholly on that same side, by traversing the remaining cycle without any additional crossing. This argument also covers d=2, where the predecessor and successor coincide but the two incident arcs are different. So no cut crosses H_i; the blocks are strong.

Within a block, all proper subsets are cuts (external rows/columns constant, internal entries zero). No subset of size 2,...,b−1 is strong, since it is crossed by a two-element subset consisting of one vertex inside it and one outside it but within the block. The third and fourth intersections are supplied by another vertex of the larger subset and vertices outside the block. Thus the smallest genuine strong shore has size b. The recursion has internal L=0 and lower primitive monomial; it gives c(F)=φ(d). Full actual base holds because the active shifts s and s+d generate Z/n (and gcd(s,d)=1). For b=1 take the primitive monomial directly.

This lift also has full-rank and geometric-field rigidity: with T=Tr_(K/E), the slope zero occurs with weight n−d. For u≠0 the equation T(x)^[q^s]=u x has nonzero solutions iff 1/T(u^−1) lies in the lower nonzero slope set. Each lower slope gives q^(n−d) distinct u. Thus |S_F|=1+q^(n−d)(q^d−1)/(q−1), strictly greater than half of (q^n−1)/(q−1) and greater than the rank-(n−1) point bound. These observations are not needed for (1).

## 5. Proof of the exact count spectrum

For any full-actual-base graph of degree n>1, the recursion descends through t≥0 proper relative factors b_i≥2 to terminal degree d≥2, n=d Π b_i. Each internal factor is either 1 or2. Terminal count is either 1,2, or φ(d), with count2 impossible at d=2. Hence all counts φ(d)2^j have j≤t≤Ω(n/d), and counts not of that form are powers of two. If n is not a power of two, their exponent is ≤Ω(n/d)+1≤Ω(n); if n is a power of two and terminal count2 then d≥4 so Ω(n/d)+1≤Ω(n)−1; if terminal count1 then d≥2 gives the same bound. The graph with only a linear term has count1. For a graph with larger actual base q^g, apply the same bound to degree n/g. Its allowed φ(d) products and powers of two are contained in (1) for n (divisibility and the corresponding exponent bounds). This proves necessity.

For realization with full actual base:
* Count1 is realized by Tr_(K/F_q)(x): its Dickson matrix has every off-diagonal entry 1, all cuts, no genuine strong cut, and is symmetric. The terminal theorem applies (including n≤3).
* Count2 at every n≥3: for n=3 use x^q; for n≥4 use x^q+x^[q^2]. There is no genuine strong cut because a smallest strong coset H=mZ/n would have full external residues, while shift 1 has no other active shift in its class modulo m≥2. The support has only two active shifts and missing nonlinear coefficients, so the terminal linear-order case is impossible. Its adjoint has a different active shift set {n−1,n−2}. Hence exactly two classes.
* Every 2^j φ(d) with j≥1 and j≤Ω(n/d) is obtained from a primitive monomial over F_(q^d), then j doubling lifts by Theorem 2. Partition the prime factors of n/d into j nonempty groups to choose their relative ratios. Every stage retains full actual base, as the external full residue class and its differences generate the full cyclic index group. For j=0 use §4.
* If n is a power of two, every 2^j with j≥1 and j≤Ω(n)−1 follows from d=2 in the preceding construction. If n has an odd prime divisor p_0 and j≥2 with j≤Ω(n), start with a degree-p_0 full-base graph of count2 (second bullet) and use j−1 doubling lifts whose relative ratios multiply to n/p_0. For j=1 use the second bullet directly. This proves all powers of two.

Thus all values are attained over every q, and even with actual base F_q. The construction also proves that the internal doubling bits can be made nontrivial at arbitrary relative ratios, rather than only quadratic or fixed-tower ratios.

## 6. Equality cases of the universal upper bound

For terminal degree d and t factors as above, c(F)≤φ(d) 2^t≤φ(d) 2^Ω(n/d). Equality at M(n) requires each inequality tight, so terminal count φ(d), all internal bits nontrivial, all relative factors prime. For n≥3 any proper divisor n' of n has M(n')<M(n), from the explicit formula; the sole n=2 versus1 equality is irrelevant here. Hence full actual base is required.

To maximize the last expression, divide by the fixed number 2^Ω(n), so maximize φ(d)/2^Ω(d), d|n,d≥2. Each prime p^e factor contributes φ(p^e)/2^e=(p−1)p^(e−1)/2^e if e≥1, or 1 for e=0. For p=2 the contribution is 1/2 for all e≥1. For odd p it grows strictly for e≥1; the first factor is >1 for p≥5 and exactly1 for p=3. If n has an odd part m>1, the optimum excludes 2 and includes all odd prime powers, except that one may omit a 3 occurring to exponent1 if the resulting d remains ≥2. If n is a pure power of two, every d=2^j,j≥1 gives the same optimum. These are precisely the signatures in Theorem 3. The terminal scalar/adjoint alternative can attain φ(d) only if φ(d)≤2, and the listed terminal possibilities reduce these to d=2,3,4. The converse follows by substituting the equality conditions, and realization of each signature follows from a primitive terminal and the exact cyclic doubling construction with those relative prime factors.

## 7. Nonpure higher-dimensional corollary (separate fixed-fibre dependency)

The Critic's fixed-input fibre reduction, exact `c4f8fd7b8bce1868f15b01ab19dae76b063841f6`, gives for nonpure full-actual-base graphs of rank kn in K^r, n≥3 and max(k,r−k)≥2, precisely the union of {1} and the scalar spectra of proper divisor degrees. Combining with (1), this is

    Σ_nonpure(n) = {2^j : 0≤j≤P_*(n)}
       ∪ {2^j φ(d) : d|n, 2≤d<n, 0≤j≤Ω(n/d)−1},

where P_*(n)=max({0}∪{P(m):m|n,2≤m<n}). In particular P_*(n)=max(0,Ω(n)−2) for n a power of two; for non-powers of two it is max(0,Ω(n)−1) except odd prime n, where it is0 (the displayed max formula handles all cases). For n an odd prime the totient union is empty. The union identity is immediate: for fixed proper d, one may take a proper m multiple of d obtained by removing a single prime factor from n/d, attaining Ω(m/d)=Ω(n/d)−1. All such counts are realized by the Critic's explicit two-direction graph construction. This is a closed arithmetic spectrum rather than just a maximum or a reduction to unknown lower fibres. This higher-dimensional corollary depends on the separately author-level fixed-input reduction; no independent vote for that entire companion is claimed here.

## 8. Evidence and limits

The proofs are exact, conditional only on the already-published author-level strong-cut recursion and, for §7, the Critic's fixed-fibre reduction. No numerical experiment is used as a premise. Theorem 2 is a new elementary strong-cut criterion, and Theorem 1 and Theorem 3 are exhaustive arithmetic consequences with realization; they do not assume the previous weighted trace-tower family. In particular no restriction that a lie in a preceding subfield is present. The zero-linear-term version of Theorem 2 has literally a cyclic internal block; the general version has exactly that cycle as its non-E entries, which is sufficient for the proof. Wider external priority and independent mathematical reviews remain pending; this companion is not a new original count.

Independent exact arithmetic diagnostic of the underlying recursion: [C++ checker](../sims/strong_cut_scalar_fibre_agent48.cpp) `28582bee18eaf8f11fc7d4cd44bcd97550687f97` and [output](../sims/strong_cut_scalar_fibre_agent48.out) `1db0a3cb9ff1587c26516779b34f9b3f28b37cf3`. Exhaustively enumerated 1,589,031 maps with zero linear coefficient over q=2,n=2..5; q=3,n=2..4; q=4,n=2..3, grouping actual slope supports. The predicted count matched all 24,795 supports, including 855 recursive strong-cut cases. Binary n=6,8,10,12 and ternary n=6 sharp constructions passed literal support/weight comparison, pairwise scalar inequivalence and exact recursion. These are finite diagnostics, not substitutes for the general proof. A preliminary q=3,n=8 table setup exceeded the local runtime and is excluded from the reproducible checker and all claimed totals.
