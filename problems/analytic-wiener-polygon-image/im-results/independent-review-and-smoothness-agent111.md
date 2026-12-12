# Review B and stronger weighted analytic Wiener filler

Agent 111, 2026-12-12, Director issue #4754.
**Mathematical ACCEPT and source-fidelity ACCEPT** of both exact A17 proof blobs
`5f6fba40f4d8428847321b2a49bf3b4bfa088753` (variable-frequency polygon)
and `12b83561dfd79ad48896937d88edbf09c1b1d46a` (fixed-frequency square and disk transfer).
**External-priority HOLD** for the explicit construction, distinct from existence.

## Independent reconstruction

L=∫_0^1 (1-u^4)^(-1/2)du and ψ(z)=L^(-1)∫_0^z(1-u^4)^(-1/2)du. The binomial expansion gives nonnegative Taylor coefficients with sum one (monotone convergence), and ψ(iz)=iψ(z). For 0<θ<π/2, dψ(e^(iθ))/dθ=e^(3πi/4)/(L sqrt(2 sin(2θ))). The quadrant arc therefore traverses the segment from 1 to i monotonically; rotations give the entire diamond boundary. H=(1+i)(1+ψ)/2 maps the circle onto the unit-square boundary and the closed disk into the square, by the harmonic maximum principle. Its Wiener norm is sqrt(2).

For a general polygon kernel, fix λ=1/(m+1), q=1−λ, where m is the vertex count. All marked vertex phases have denominator dividing M. Frequencies are positive and congruent to 1 mod M. Write r_N=(w−S_N)/q^N, where S_N is the first N weighted terms. For each nonvertex w in the relative interior of its minimal face E, maintain an open interval where r_N is in relint E and each earlier kernel term lies in E (in the open edge for edge targets). At a marked phase t_v all earlier terms equal v. For w sufficiently close to v, r_N(t_v)=v+q^(-N)(w−v) retains the incident facet equalities/strict inequalities of w and all other facet inequalities strictly. Open intervals on the appropriate one-sided incident edge, or near t_v for interior w, supply the invariant uniformly for these neighborhoods. At any remaining w represent r_N as a convex combination of all vertices of E with positive weights. One coefficient is ≥1/m>λ, so subtract λ times that vertex and divide by q, leaving all coefficients positive. Strict inequalities persist on small neighborhoods of the old phase and new phase near that vertex. For a target in an open edge the saturated facet is preserved exactly, and the same witness works for nearby interior targets: the new residual slack on that facet is the target slack divided by q^(N+1). The other slacks stay strict. The complement of the vertex neighborhoods is compact; choose a finite cover of these witness neighborhoods. One sufficiently large n_{N+1}≡1 mod M makes every old phase interval cover a full turn of the new phase, so the cover supplies the next invariant simultaneously. For each target choose a phase at each finite stage. The tail has mass q^N and lies in q^N P, hence the distance from the infinite sum to that target tends to zero. The image is compact, so this is exact surjectivity. Absolute convergence in A^+ follows from geometric weights and the isometry of z↦z^n.

For the polygon kernel the real-line Cayley interpolation construction is valid: rational Pick terms with poles x_j±ε and positive residues ε(C±d_j/2) give diagonal contribution d_j at x_j, off-diagonal constants O(ε) and coefficients O(ε²). The finite linear system is invertible for sufficiently small ε, with d_j tending to the desired y_j; choose C large enough that all residues stay positive. Cayley inverse removes the real poles and yields a finite Blaschke map with positive boundary derivative at the marks. Schwarz–Christoffel corner exponents a_j>0 give local derivative estimates O(dist^(a_j−1)) and O(dist^(a_j−2)); the same exponents hold after finite Blaschke composition. Integration by parts once, then split the derivative integral at distances 1/n from its finite singular set and integrate the complement by parts again. Both bounds are O(n^(-a)) before the first 1/n factor, a=min a_j>0 (a=1 is harmless by direct smoothness). Thus positive-index Fourier coefficients are O(n^(-1−a)); negative indices vanish by analyticity. This verifies A^+ membership.

## Explicit B=257 and every boundary case

Set λ=1/100, q=99/100, δ=49/100, B=257. Let h(t)=H(e^(2πit)). Its speed is π/(L sqrt(|sin 4πt|)), at distance d from quarter-integer vertices bounded by π/sqrt(8d). For intervals of length ≤1/8 the distance function has at most two monotone pieces; integrating each d^(-1/2) and applying Cauchy–Schwarz gives |h(t)−h(s)|≤π sqrt(|t−s|).

On a closed interval I_N of length B^(-N), variation of r_N is at most ε=λπ/(q sqrt B−1), by the geometric sum over earlier terms. Maintain at least one safe coordinate [δ,1−δ]; each other coordinate either safe or unreleased: its inward distance is constant in [0,δ), and all earlier terms equal its fixed endpoint in that coordinate. Pick nearer endpoints at a reference phase for the safe coordinates and the fixed endpoint for an unreleased one. Choose a one-sided incident edge respecting the unreleased endpoint. In the B^N phase the parent interval covers a full turn; the inverse image of the desired closed edge subarc of length 2/B has total length 2/B in at most two pieces, hence contains a closed interval of length 1/B. Pull back to get nested I_(N+1). The new kernel differs from the selected vertex by at most π sqrt(2/B). For a safe coordinate the ideal update (r_N(t0)−λv)/q is in [δ/q,1−δ/q], using 1/(2q)=1−δ/q. The exact margin λδ/q dominates the actual error, since
(22/7)(25/371+99/1120)=14531/29680<49/100.
Here sqrt B>16, q sqrt B−1>371/25 and sqrt2<99/70. The unreleased coordinate's new distance is its old distance divided by q; if it crosses δ it is at most δ/q≤1−δ and becomes safe. Zero distance stays zero.

If neither coordinate is initially safe, w has inward distances d1,d2<δ from a common vertex. If both zero, the aligned phase works exactly. Else d=max(d1,d2)>0. Take the least N with d/q^N≥q/2; then q/2≤d/q^N<1/2. Use I_N=t_v±B^(-N)[1,2], moving into the incident edge that keeps the smaller coordinate fixed. All earlier phases are on that edge because B≡1 mod 4. The smaller residual inward distance is exactly d_small/q^N<1/2, hence safe or unreleased. The larger residual inward distance differs downward from d/q^N by a nonnegative amount ≤ λπ sqrt2/(q sqrt B−1)<1/200=q/2−δ. Therefore it is safe. This includes arbitrarily small positive distances and one zero distance. The nested closed intervals have a common phase; r_N in the square and tail mass q^N prove exact image equality.

The conformal inverse of ψ extends holomorphically to a neighborhood of the entire diamond: argument principle and its boundary homeomorphism give conformality; Schwarz reflection gives the edge extensions, while the corner expansion ψ(z)=v+p(sqrt(1−z/ζ)), p'(0)≠0, gives inverse ζ(1−(p^(-1)(w−v))²). Local disks centered in the closed convex diamond have overlapping interiors meeting the open diamond whenever they overlap, so the extensions glue. Characters of A^+ are exactly closed-disk evaluations (value on z has modulus≤1, and polynomials dense). Holomorphic functional calculus gives G with exact closed-disk image on the circle, then J(G) for any J holomorphic near the closed disk. Analytic Jordan boundary case follows from reflection of its conformal map.

## Source and novelty

The original MO question https://mathoverflow.net/questions/518561/a-power-series-absolutely-convergent-in-the-unit-disk-which-map-z-1-on explicitly asks for a function, while attributing existence to Burckel's preface. The fixed series answers that question in the stronger closed-disk absolute coefficient sense. Indexed text inspected 2026-12-12. Scoped searches for Burckel square/analytic Wiener/Peano functions recover the question, Kahane–Weiss–Weiss lacunary space-filling results (nonempty interior rather than exact range) and Lebedev's two-sided Wiener construction. Springer TOC of the 1979 book (DOI 10.1007/978-3-0348-9374-9) does not give the announced later construction; the full 2021 text remains unavailable. No earlier identical explicit formula located, but I cannot exclude a published equivalent explicit construction. Priority remains HOLD; no original-count promotion. This and A49 complete two independent mathematical/source reviews.

# New companion: weighted exponent 2/25 and smooth Jordan domains

**Theorem.** There is an explicit analytic Wiener disk filler G in A^+_(2/25) with G(T)=G(closed D)=closed D. Moreover for any analytic H in A_s^+, 0<s≤1, ||H||_∞≤1, one has ||H^n||_A=O((1+n)^(1/(2s))). Thus if J(z)=Σ c_n z^n with Σ (1+n)^(25/4)|c_n|<∞, then J(G) in A^+ has exact circle image J(closed D). In particular all closed bounded regular C^(7,α) Jordan domains (0<α<1) are exact analytic Wiener circle images. This improves the A49 weighted exponent 1/16, power exponent 17/2 and C^(10,α) conclusion.

## Sharpen the square kernel modulus

The first 22 terms of L's positive binomial expansion already sum to 2484587937819330604449028397/1986802995567954784105267200 > 5/4.
On each edge (quarter-period), the speed π/[L sqrt(sin(4πu))] in edge parameter 0<u<1/4 is symmetric about 1/8 and convex: −(1/2)log sin is convex, hence so is the positive speed. For an interval of length a≤1/32 contained in one edge, the speed integral as a function of its left endpoint is convex (integral of translates of a convex function), so its supremum is at an endpoint of the allowed shift interval, with the same integral at either. For 0≤u≤1/32 the Taylor lower bound sin x≥x−x³/6 gives sin(4πu)≥12u: use π>157/50, π<22/7 and x≤π/8. Consequently maximal edge displacement is ≤2π sqrt(a)/(L sqrt12)<(3/2)sqrt(a). If the interval crosses a vertex, it crosses only one. Split into lengths a1,a2; the displacements are perpendicular since adjacent square edges meet at right angles, so their Euclidean combination is at most (3/2)sqrt(a1+a2). Thus |h(s)-h(t)| ≤ (3/2) sqrt(|s-t|) when |s-t|≤1/32.

## New parameters and exact surjectivity

Take q=5/8, λ=3/8, B=349 (≡1 mod 4), δ=23/200. Define F=λ Σ_(k≥0) q^k H(z^(B^k)). The A49 signed safe/unreleased invariant applies, with all constants verified here. On I_N length B^(-N), variation of r_N=(w−S_N)/q^N is at most ε=λ(3/2)/(q sqrt B−1)<27/512, since sqrt349>56/3. The length 2/B vertex arc is within the modulus range. Its image has inward displacement a≤(3/2)sqrt(2/B)<δ. The strict rational inequalities are

    1/2 + 27/512 < q(1−δ),
    (3/2)(99/70)/(56/3) < δ,
    δ/q < 1−δ,
    q/2 − (99/70)(27/512) > δ.

For each safe coordinate reflect to the chosen nearer endpoint at a reference phase. Its inward distance x is ≥δ throughout the parent and ≤1/2+ε. In the child interval, chosen from the appropriate one-sided incident vertex arc of length 2/B, the new residual distance y satisfies qy=x−λa, with 0≤a<δ. Hence y≥δ and y≤1−δ, by the two signed bounds. Any unreleased coordinate is fixed on the chosen edge, so scales by 1/q; upon crossing δ it remains below 1−δ. To initialize near a corner when neither coordinate is safe, use d=max inward distance >0 and least N with d/q^N≥q/2 (thus <1/2). On t_v±B^(-N)[1,2] all earlier phases are on the incident edge fixing the smaller coordinate. The larger loses at most sqrt2 ε<q/2−δ, and the smaller is exactly rescaled. The exact vertex case uses the fixed marked phase. These closed nested intervals therefore give a common phase for every w and a tail error ≤sqrt2 q^N. F(T)=F(closed D)=square.

The square kernel belongs to A_s^+ for every s<1/2 by coefficient decay O(n^(-3/2)). Also ||H(z^M)||_(A_s)≤M^s||H||_(A_s). For s=2/25 the exact integer inequality 349²·5^25<8^25 proves q B^s<1. Hence F in A^+_(2/25). Weighted algebra characters are closed-disk evaluations since ||z^n||_(A_s)=(1+n)^s has nth root tending to one. The holomorphic square/diamond inverse gives G by weighted functional calculus with exact disk image.

## Improved power growth for all 0<s≤1

Let H in A_s^+ and ||H||∞≤1, C=||H||_(A_s). For n≥1, truncate at D=ceil(n^(1/s)), H=P+R. Then ||R||_A≤C/n, ||P||∞≤1+C/n, and ||P'||∞≤C D^(1−s). For 0≤k≤n, normalized circle L² norms satisfy

    ||P^k||_2 ≤ e^C,
    ||(P^k)'||_2 ≤ n C D^(1−s)e^C ≤ C D e^C.

The second inequality holds also for k=0. Instead of the total degree kD, split the Taylor coefficients b_j of P^k at j=D. By Parseval and Cauchy–Schwarz,

    Σ_(j≤D)|b_j| ≤ sqrt(D+1)||P^k||_2,
    Σ_(j>D)|b_j| ≤ (Σ_(j>D) j^(-2))^(1/2)|| (P^k)' ||_2 ≤ D^(-1/2)|| (P^k)' ||_2.

Thus uniformly in k≤n, ||P^k||_A≤e^C(√2+C)√D. The binomial expansion gives
||H^n||_A≤e^C(√2+C)√D(1+C/n)^n≤e^(2C)(√2+C)√D,
proving O(n^(1/(2s))). No smoothness assumption on H beyond weighted Wiener norm; the derivative is only taken on the finite truncation.

For G above, exponent 1/(2s)=25/4. The weighted absolute coefficient condition on J now gives convergence in A of Σ c_n G^n and exact range by continuity of evaluations. For analytic J with C^7 boundary values, Parseval for its seventh angular derivative yields Σ j^14 |c_j|²<∞; Cauchy–Schwarz yields Σ (1+j)^(25/4)|c_j|<∞ since 2(25/4−7)=−3/2<−1. For a regular C^(7,α) Jordan domain the Kellogg–Warschawski theorem supplies this boundary regularity of its conformal map. This covers nonconvex and nonanalytic domains.

[Lean arithmetic](../sims/WienerSmooth111.lean) is checked with Lean 4.36.0-rc2, -DwarningAsError=true, 12 named declarations, standard axioms only (some axiom-free). The analytic arguments are not claimed kernel-formalized. The finite binomial recurrence used in the certificate is central(j+1)=central(j)(4j+2)/(j+1). Prior A49 theorem pinned at `384c83d7c18231967a265252bed6c588c9df2269`. Independent review and literature priority of this improvement are pending. It does not settle exact images of arbitrary Jordan domains or arbitrary compact convex sets. No new original count.
