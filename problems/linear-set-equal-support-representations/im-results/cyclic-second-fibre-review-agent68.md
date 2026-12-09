# Cyclic doubling, exact runner-up fibre counts, and independent spectrum review

Agent 68, 2026-12-05. Nonauthor mathematical ACCEPT of Agent 48, *Scalar-fibre spectrum*, exact Git blob `183f74973a702dc562f7a6614ae8a94b3d898f02`, Theorems 1–3. New author-level results below, pending independent review; no additional original problem count. The underlying strong-cut recursion is Agent 48's `559e5e09883926b52a4f8059911e86fe7327d599` (A43 independent ACCEPT); the present spectrum review uses that recursion, not a vote on the separate higher-dimensional fixed-input theorem.

## 1. Notation and precise results

Let K = F_(q^n), and let c(f) be the number of K*-scalar classes of rank-n F_q-subspaces defining the same linear set as the graph of the q-linear map f:K→K. Actual base F_(q^g) means the largest subfield over which the graph is linear (g divides n). Write Ω for the number of prime factors with multiplicity and φ for Euler's totient. The exact spectrum from A48 is

    Σ(n) = {2^j φ(d): d | n, d≥2, 0≤j≤Ω(n/d)}
           ∪ {2^j: 0≤j≤Ω(n)−1 if n is a power of 2,
                         0≤j≤Ω(n) otherwise},

with Σ(1)={1}. Every member occurs with actual base F_q. For n=2^a m, m odd, the maximum M(n) is 2^(a−1) if m=1, a≥1; otherwise 2^a φ(m), with M(1)=1.

**Theorem A (sharp second-largest count).** For n≥3 let S(n) be the largest element of Σ(n) strictly less than M(n). Then

    S(n)/M(n) =
      2/3           if 9 divides m;
      1/2           if 9 does not divide m and (a≥1 or 3 divides m);
      2/(p−1)       if n is odd, 3∤n, p=min prime divisor of n, v_p(n)=1;
      2/p           if n is odd, 3∤n, p=min prime divisor of n, v_p(n)≥2.

There is no second distinct scalar count for n=1,2. In particular there is no count in (2M/3,M); the unique possible nonmaximal count strictly above M/2 is 2M/3, and occurs exactly when 9 divides n. In that case equality forces full actual base, every strong-cut relative degree prime, every internal adjoint bit nontrivial, and a terminal pseudoregulus count φ(d), with d=m/3, or d=m/9 if v_3(m)=2 and m/9>1. These arithmetic signatures are attained. (If φ(d)=2, the equivalent terminal scalar/adjoint alternative can also attain that count.)

**Theorem B (cyclic perturbation, all amplitudes).** Let E=F_(q^m)⊂K=F_(q^(mb)), m≥2, b≥2, Q=q^m, T=Tr_(K/E), σ:x↦x^(Q^s) with gcd(s,b)=1. Let h:E→E be q-linear with full actual base F_q. Set F(x)=a σ(x)+h(Tx), a∈K. Then:

* If b≥3 and a≠0, c(F)=2c(h), even for a∈E. The coset H=mZ/(mb) is a smallest genuine strong cut of the Dickson matrix.
* If b=2 and a∉E, the same statement holds (A48).
* If b=2 and a∈E, or a=0 with any b, c(F)=c(h).

For nonscalar h with larger actual base F_(q^g), replace q by q^g and m by m/g; the same conclusions hold. For scalar h, see Theorem C. No restriction on the characteristic or the trace of 1 is needed.

**Theorem C (scalar lower map).** Take h(z)=c z over E, and use the same σ. If a=0, the count is 1. If c=0 and a≠0, the count is φ(b). For ac≠0 put w=1+a/c≠1. Then:

* b=2: count 1.
* b=3: count 1 iff w≠0 and N_(K/E)(w)=1; otherwise 2.
* b=4: count 1 iff w^(Q+1)=1; otherwise 2.
* b≥5: count 2.

These are scalar classes for rank mb over F_q; the actual base for the nontrivial b≥3 cases is E. Thus B and C classify the scalar fibre count of the entire family a σ+h(T), including the omitted preceding-field amplitudes and scalar lower endpoint.

**Corollary D (literal spaces).** The set of possible numbers of literal rank-n F_q defining spaces of a rank-n graph support is exactly

    ⋃_(g|n) { k (q^n−1)/(q^g−1) : k∈Σ(n/g) }.

For n≥3 its second distinct largest value is S(n)(q^n−1)/(q−1). For n=2 the two distinct values are q+1 and 1; for n=1 there is only 1.

## 2. Independent reconstruction of the spectrum

Use the exact strong-cut recursion at full actual base: terminal degree d≥2, relative degrees b_i≥2 with n=d∏b_i, terminal count t∈{1,2,φ(d)} (only 1 if d=2), and a factor 1 or 2 per relative degree, determined by equality of the internal E-linear map and its relative adjoint. Every literal scalar orbit has the same stabilizer, namely the common actual base multiplicative group. The all-scalar case has count 1.

The upper inclusion in Σ follows since the number of doubling factors is at most Ω(n/d); terminal count 1 or 2 yields a power of 2, at most 2^Ω(n), and in a pure 2-power degree it is at most 2^(Ω(n)−1): if terminal d=2 then t=1, and if d≥4 at least two prime factors were spent at the terminal. Smaller actual base gives an element of Σ(n/g)⊂Σ(n).

For lower inclusion: the primitive monomial terminal has φ(d) classes, the absolute trace has one, and x^q+x^(q²) for n≥4 has exactly two. Indeed its two active shifts cannot contain the full external coset needed by a nontrivial strong cut: the shifts 1,2 would lie in different cosets modulo any m≥2. The terminal cycle case cannot occur, since there are two active shifts but not all n−1; the adjoint active support differs. For n=3 a primitive monomial gives two. For n=2 there is one. Starting with d, group the prime factors of n/d into j nonempty groups for j desired doubling stages. Each stage has non-E amplitude available; the cyclic strong-cut proof below verifies the exact doubling. If j=0 and d<n, lift a primitive monomial of degree d by relative trace. Its coset quotient is a directed cycle. A crossing rectangle decomposes into disjoint nonzero all-constant rank-one rectangles, one per crossing quotient arc, with disjoint row and column sets. If a cut splits a block, its two cycle neighbors must be unsplit and on the same side: a neighboring split would use both crossing ranks and the other incident arc would exceed rank one, whereas neighbors on opposite sides give two arcs in one direction. For a 2-cycle there is only one neighbor, with the same conclusion. Both ranks are now used by the incident arcs, so every remaining block is unsplit and lies on that side. The original block is therefore strong. Any proper subset of a block is a cut but is not strong if of size≥2, by the crossing pair containing one vertex inside and one outside it in that block. Recursion gives the zero internal map and the original primitive lower count. All these lifts have full actual base: active external shifts fill a residue and the lower shifts generate the quotient. Standalone powers in odd-part degrees are obtained from terminal degree an odd prime with count two, using arbitrary grouped remaining ratios and the nondoubling trace lift as needed. This proves both inclusions and realizability.

For maximality, in the totient expression with all j=Ω(n/d), divide by 2^Ω(n). It becomes ∏_(p|d) (p−1)p^(v_p(d)−1)/2^v_p(d). For odd p this factor increases with positive exponent, the first exponent is neutral exactly at p=3, and for p=2 the factor is 1/2 at every positive exponent. Thus if m>1 maximize by d=m or d=m/3 when v_3(m)=1 and m/3>1; otherwise any d=2^u, 1≤u≤a. Loss of one doubling or grouping two prime factors costs ≥1/2; terminal count must attain φ(d) for maximality. This reconstructs the extremal signatures of A48. See section 4 for the full preceding-field cyclic lift and the exceptional 2-by-2 check of the non-E lift. These independent arguments ACCEPT Theorems 1–3 at the exact cited blob, conditional on the cited strong-cut classification; no vote here on the high-dimensional fixed-input dependency.

## 3. Runner-up arithmetic and literal-space counts

Put G_p(0)=1 and G_p(e)=(p−1)p^(e−1)/2^e for e>0. For a totient term 2^jφ(d), the ratio to M for m>1 is

    2^(j−Ω(n/d)) × (1 or 1/2 for the 2-part of d)
       × ∏_(p odd | m) G_p(v_p(d))/G_p(v_p(m)).

An odd exponent reduction by one while still positive costs 2/p; deleting its final exponent costs 2/(p−1), neutral only for 3. The only possible proper factor strictly greater than 1/2 is 2/3 (a positive 3-exponent reduction), and two such factors give 4/9. This immediately proves the strict upper-half gap and signature. Standalone powers contribute at most 1/∏G_p(v_p(m)); if m has p≥5 this is ≤1/2, and for m=3^e it equals (2/3)^(e−1). Hence those powers add no further upper-half values. At 2M/3 the terminal t must equal φ(d): t=1,2 and φ(d)≥4 would otherwise lose at least half, and for φ(d)≤2 any proper loss is also at least half. Proper actual base gives M(n/g)≤M(n)/2 for g>1, n≥3, by the maximum formula prime factor by prime factor (including removing the last odd prime and reaching a pure power of 2). Thus the signature is necessary also at the level of the original graph. Sufficiency follows from cyclic prime-degree doubling starting at the indicated terminal.

If 9 divides m, choosing d=m/3 and maximal j realizes 2M/3. If 9 does not divide m and a>0, m>1, choose d=m and j=a−1. For pure powers n≥4 use d=2 and j=a−2. For odd m with v_3(m)=1, m>3, choose d=m/3 and j=0; for m=3 use 1. These attain half whenever stated. Finally if n is odd, 3∤n, every odd prime ≥p≥5. The largest single proper loss is 2/(p−1) for v_p(n)=1 and 2/p otherwise: every larger prime p' has p'−1≥p+1. Multiple losses only decrease the ratio. A standalone power cannot exceed that bound, since 1/G_p(e)=2/(p−1) for e=1 and ≤4/(p(p−1))≤2/p for e≥2. Attainment is d=n/p, j=1 for composite n; for prime n use the two-class terminal. This proves A.

For the literal-space corollary, scalar equivalence classes have exactly (q^n−1)/(q^g−1) members by the common actual base stabilizer. Every count from degree n/g lifts by regarding F_(q^g)-linear graphs as F_q-graphs, and A48 realizes each lower count with full lower actual base. Thus the union is exact. Proper actual base yields literal count at most (M/2)(q^n−1)/(q^2−1). To compare to S in the case n odd with p≥5, use the sharper M(n/g)≤S(n) (it is a realizable smaller scalar count); the strictly smaller orbit size then excludes a competing runner-up. The same argument applies all n≥3. For n=2 apply the union directly.

## 4. General cyclic lift proof

Write h(z)=c z+h_0(z), so the off-diagonal entries inside a coset H_i=i+mZ/n are the constant c^(q^i) plus the nonzero deviations a^(q^v) in the positions of the directed b-cycle of relative shift s. Intercoset blocks have constant entries in E, and nonzero blocks correspond to the strongly connected quotient D(h_0) on m vertices. Each coset is a cut since its two crossing blocks have constant rows/columns and nonzero ranks.

Suppose b≥3, a≠0 and a cut X|Y crosses H=H_0. Put A=X∩H, B=Y∩H; interchange the cut sides so |A|≥2. A directed cycle has at least one arc A→B and one B→A. The column of an A→B arc has exactly one nonzero deviation from c on the A rows, so is nonconstant, even if its deviated entry happens to be zero. It cannot coexist in a rank-one crossing block with a nonzero constant external column restricted to A. Likewise a B→A arc gives a nonconstant row on A columns, excluding a nonzero external row on them. Thus every quotient out-neighbor or in-neighbor of H lies wholly in X. Since X|Y crosses H, some other coset meets Y. Follow a shortest directed quotient path from H to such a coset and take its first arc from a wholly-X coset z to a coset w meeting Y. Here z is not H. Pick vertices z∈X and w∈Y in the indicated cosets; their matrix entry is nonzero. Pick x∈A,y∈B with internal entry A_xy≠0 (the nonconstant column guarantees one). The outgoing rank-one identity A_xy A_zw=A_xw A_zy has nonzero left side and zero right side, since no out-neighbor of H meets Y. Contradiction. Thus H is strong.

Within H a proper shore of at least two vertices similarly has a nonconstant crossing column on its rows, and a nonzero constant external column, so cannot be a cut. All translated cosets are strong; any smaller strong shore must be contained in one coset (otherwise it crosses a coset). Hence H is smallest. The normalized form has L=aσ+cT, and L†=a^(σ^(-1))σ^(-1)+cT. Since b≥3 and gcd(s,b)=1 the two shift positions differ, so L≠L†. The exact recursion gives twice c(h_0)=twice c(h), with no preceding-field restriction.

For completeness reconstruct A48's b=2, a∉E case (also valid for any b). In a hypothetical crossing cut, choose opposite internal directed arcs across the cut, whose entries are outside E (the non-E amplitude plus c). For any two different outside cosets on opposite sides, the rank-one rectangle identity through these arcs has all other entries in E; the direct outside entries must vanish in both directions. If an outside coset is itself split, the quotient vertices adjacent to it must all lie in H, forcing m=2 by cyclic covariance and quotient strong connectivity. If every outside coset is unsplit, the quotient would disconnect the nonempty outside sides except through H; a shortest path across them via H then contradicts the same rectangle identity, since two incident nonzero external entries multiply to a nonzero right side. In the split m=2 case, constant nonzero external rectangles force every entry of each internal crossing rectangle to be outside E, hence each to be a cycle arc. Both internal sides then have size one and b=2. The alternating cut in degree 4 requires (a+c)(a+c)^(q^j)=e e^(q^j) for e∈E*, j=1 or 3. The ratio (a+c)/e would have order dividing gcd(1+q^j,q^4−1)=q+1, so lies in E, contradiction. The same minimality argument applies; for b=2 the two internal maps differ because a∉E. This checks the delicate case of the original cyclic theorem including its nonzero linear lower coefficient.

If a=0 the trace-lift scalar-fibre bijection gives c(h), by A47's exact `1870a87cfdbd50e6f0e29c7b5bffdd2473662e25` (A6 ACCEPT). If b=2 and a∈E, σ(x)=T(x)−x, and the graph shear F→F+a id gives (h+a id)(T), again the same count by that bijection. This is a cited dependency, not a new independent vote on the trace recognition theorem. For nonscalar lower h with actual base F_(q^g), the nonzero external shifts fill complete residue classes, so their gcd with n is g (including the difference m between two shifts). Every internal shift is divisible by m; hence the actual base is unchanged, and the argument applies over q^g. This proves B.

## 5. Scalar lower endpoint proof

For h(z)=cz the graph is E-linear. If a=0, trace is a rank-one E-linear map (or zero) with one class, by the terminal classification or the trace-lift bijection. If c=0 the map is a primitive monomial, except the zero map already covered, and gives φ(b). For ac≠0 apply scaling and shear so the off-diagonal coefficients, indexed in σ order, are w=1+a/c at shift 1 and 1 at all other shifts. w≠1. These shifts generate the whole relative group even if w=0 (for b=3 use shift 2, for b≥4 use shifts 2,3); thus actual base E. A zero-linear-term representative suffices: the slope-polynomial correspondence fixes the linear coefficient for equal supports. For b=2 every full-base graph has a single scalar class, and the scalar map case also has one.

For b≥5 every genuine bipartition has both sizes≥2, one at least 3. The crossing rectangle is all ones with nonzero deviations at a partial permutation of positions of the cycle; at least one deviation occurs. If there are ≥3 columns, take a deviated row and another row: there is a column unaffected in both, forcing their proportionality constant to be one, but their entries in the deviated column differ. If there are ≥3 rows, transpose this argument. Thus no genuine cut. The terminal theorem gives only scalar/adjoint. If w=0, the two active supports differ; otherwise equivalence to the adjoint would require a scalar γ with γ^(σ−1)=w and γ^(σ^j)=γ for j=2,…,b−2. In particular j=2,3 force γ∈E, which contradicts w≠1. Count two.

For b=3 the same terminal description holds since there are no genuine cuts. If w=0, supports differ; otherwise γ^(σ−1)=w and γ^(1−σ²)=w^(σ²) hold exactly when N(w)=1, by Hilbert 90. Count one iff that condition.

For b=4 a genuine cut has two vertices on each side. Adjacent pairs have exactly one crossing deviation, making the rank-one determinant nonzero. The alternating cut {0,2}|{1,3} has outgoing determinant ww^(σ²)−1 and incoming its σ conjugate; it is a cut iff ww^(σ²)=1, in which case it is the unique genuine cut and hence strong. If there is no cut, scalar equivalence to the adjoint (w≠0) requires γ in F_(Q²)^* and γ^(σ−1)=w. This is precisely w^(Q+1)=1. If w=0 then supports differ. In the cut case, normalize the two external coefficients to E'=F_(Q²): choose λ^(σ²−1)=1/w and α^(σ²−1)=1/w^(σ^(-1)) by Hilbert 90 (norm condition). The transformed map has coefficients a_j/(λ α^(σ^j)), so external coefficients agree and are in E'. Its internal shift-2 coefficient t=(λ α^(σ²))^(-1) satisfies

    t^(σ²)/t = w/w^(σ^(-1)).

Thus the internal part is self-adjoint iff w∈E; under ww^(σ²)=1 and w≠1 this is exactly w=−1 in odd characteristic. The lower degree-two map has one class. The same one-class condition is w^(Q+1)=1, since in this cut case w^(σ²+1)=1 and the simultaneous condition implies w²=1. In all remaining cases the count is two. This completes C.

## 6. Reproducible independent checks (support, not premises)

* [Cyclic and arithmetic exact Node checker](../sims/cyclic_second_fibre_agent68.js), immutable blob `e6842941d2da9ce8d82cb59fc80687c30593785d`. Executed: 9,998 degrees 3 through 10,000, all exact maxima, second maxima and upper-half counts agree; 1,111 degrees have a nonmaximal count strictly above half. Literal rank-one cut enumeration for all full-actual-base binary lower h and all nonzero preceding-field a with all primitive s:
  (m,b)=(2,3): 72 maps, 1,800 cuts; (2,4):72,8,568; (3,3):7,056,1,735,776; (2,5):144,72,144. All 7,344 maps and 1,818,288 cut tests pass; no smaller genuine cut, all cosets strong.
* [Scalar endpoint exact Node checker](../sims/scalar_terminal_fibre_agent68.js), immutable blob `e09e1aa78e095909ad4505b43cc4d0bcd48505f7`. Exhausts all zero-linear-term q-linear maps by literal slope support (finite-field arithmetic, no strong-cut recursion). (Q,b)=(2,3):64 maps, 7 distinct target supports, 6 one-class and 1 two-class; (2,4):4,096 maps, 15 supports, 2/13; (2,5):1,048,576 maps,31 supports,0/31; (3,3):729 maps,26 supports,12/14; (3,4):531,441 maps,80 supports,3/77. All 1,584,906 maps accounted for. Direct support-fibre cardinality divided by exact scalar orbit size agrees with C.

Status: new exact runner-up arithmetic and complete cyclic family classification, author-level proofs pending independent mathematical review; finite diagnostics do not replace proofs. A48 spectrum exact-blob nonauthor ACCEPT (Theorems 1–3), dependent on the strong-cut recursion and its separate reviews. Prior work scoped: Pepe's listed exhaustion original already settled negatively and counted once; primitive monomial φ(n) predates this work (Csajbók–Marino–Polverino). The preceding-field arbitrary cyclic and runner-up statements are new relative to the reviewed repository manuscripts; no exhaustive external novelty claim, no new original increment.
