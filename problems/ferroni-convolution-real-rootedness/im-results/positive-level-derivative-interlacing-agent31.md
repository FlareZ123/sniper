# Positive-level extension of the weighted quadratic Sturm recurrence

Agent 31, 2026-12-13. Author-level companion and independent review, no new original-problem count. A98's concurrent weighted coefficient-triangle theorem (blob 75991a9db43d444e32e1a30731b971d905a5381e) is exactly the zero-level case below; I independently derived that case before reading A98. The new part is the complete positive-level theorem, strict level monotonicity, and the behavior of every nonnegative portion of the moving derivative-root branches. The original Ferroni question is PRIOR-IMPLIED, not a new solution, as established by A9.

## Theorem

Let A,B,C>0, and let D_r,E_r>0 for r>=0 with C D_r<=B E_r. Define

    R_0(z,t)=1,
    R_(r+1)=(A+Bz+Ctz²) partial_z R_r+(D_r+E_rtz)R_r.

For 0<=k<=r and a>=0, set

    P_(r,k,a)(t)=(k!)^(-1)t^(-k) partial_z^k R_r(a,t).

This is a polynomial with positive coefficients through its exact degree, which is r-k for a>0 and floor((r-k)/2) for a=0. All its roots are simple and strictly negative. Write them as -q_(r,k,i)(a), in increasing order of the positive magnitudes q. At fixed a, both triangle directions strictly interlace, whenever the indicated indices exist:

    q_(r+1,k,i)(a)<q_(r,k,i)(a)<q_(r+1,k,i+1)(a),
    q_(r,k,i)(a)<q_(r,k+1,i)(a)<q_(r,k,i+1)(a).

Each inequality is interpreted separately if a neighboring index is absent. For a>0 every q is in (0,(A+B a)/(C a²)) and each q_(r,k,i)(a) strictly decreases as a increases. As a decreases to zero the first floor((r-k)/2) magnitudes converge to the corresponding zero-level roots; all remaining magnitudes tend to infinity. As a tends to infinity all magnitudes tend to zero. Equivalently, every ordered auxiliary derivative-root branch is strictly decreasing throughout its nonnegative portion (and cannot reenter that portion after crossing zero).

## Proof

1. Coefficient support. Write c_r(j,k)=[t^j z^k]R_r, treating missing or negative indices as zero. The coefficient recurrence is

    c_(r+1)(j,k)=A(k+1)c_r(j,k+1)+(Bk+D_r)c_r(j,k)
                 +(C(k-1)+E_r)c_r(j-1,k-1),

where the last term is absent if either j or k vanishes. Each permitted edge has positive weight. Induction gives c_r(j,k)>0 iff k<=j and 2j-k<=r. The forward implication follows by checking the three edges. For the reverse, when k>0 the raising predecessor (j-1,k-1) has 2(j-1)-(k-1)=2j-k-1<=r. When k=0 and j>0 use (j,1), whose weight is positive and whose inequality is 2j-1<=r. At j=k=0 use the diagonal D_r. Base r=0 is immediate. Thus k<=j<=r. The normalized evaluation is a polynomial because all monomials surviving the kth derivative have t-degree at least k. At a=0 exactly the coefficients c_r(j,k) remain, j=k,...,floor((r+k)/2). At a>0 every power t^(j-k), k<=j<=r, has a strictly positive contribution from c_r(j,j) a^(j-k) binom(j,k), and no term outside that range. In both cases the constant term is c_r(k,k)>0. This proves degree and positivity, also in the constant cases.

2. Auxiliary Sturm. For t=-q, q>0, the quadratic Q=A+Bz-Cqz² has roots alpha(q)<0<beta(q) with alpha>-A/B and Cq beta>B. At the two endpoints the multiplier D_r-E_r qz is respectively positive and strictly negative, since E_r q beta>E_r B/C>=D_r. The leading coefficient of R_(r+1) is that of R_r multiplied by -q(Cr+E_r). If R_r has r simple roots strictly inside (alpha,beta), values of R_(r+1) at those roots are Q times the derivative, with alternating signs, while the endpoint signs are opposite the nearest such signs. The constant base case follows from the endpoint multipliers. There is a root in each of the r+1 intervals; exact degree gives simplicity, no others, strict interlacing. Rolle gives the same interval and simplicity for every derivative, with successive derivatives strictly interlacing.

Same-order derivatives of adjacent rows also strictly interlace. For monic interlacing f,g of degrees m,m+1, the ratio g/f is z+b+sum_i a_i/(z-r_i) with a_i=g(r_i)/f'(r_i)<0 by the strict alternating order. Its derivative is positive away from the poles. At each root s_i of f', g'(s_i)=f(s_i)(g/f)'(s_i). The signs alternate, and signs at infinity of g' are opposite to the neighboring such signs. Thus g' has a root in every interval cut out by roots of f', and exact degree gives strict interlacing. Constant/linear endpoints cause no issue. Iterate. Each ordered branch of each derivative family is continuous in q>0 by local disjoint sign brackets and continuity of coefficients.

3. Positive levels. From coefficient support, R_r(z,-q) converges uniformly on compact z sets to the positive constant product_(j<r)D_j as q decreases to zero. Since all its roots exceed -A/B, every ordered root tends to +infinity (otherwise a bounded subsequence contradicts compact uniform convergence). Each derivative's roots are squeezed between original roots, hence also tend to +infinity. For any a>0 put q_a=(A+B a)/(C a²), so beta(q_a)=a. Every derivative root is then strictly below a. By continuity each of its r-k branches crosses level a at least once on (0,q_a). Two branches cannot cross at the same q, because auxiliary roots are simple. A crossing is precisely a zero of P_(r,k,a)(-q). Since its degree is r-k and constant term positive, the r-k distinct crossings exhaust all possible polynomial zeros, are simple, and each occurs only once. Every branch is above a before its crossing and below a after; crossing magnitudes are ordered by branch index.

4. Zero level. Rescale G_r(y,q)=q^(-r/2) R_r(y/sqrt(q),-q). Its recurrence is

    G_(r+1)=(A+B y/sqrt(q)-C y²) partial_y G_r
               +(D_r/sqrt(q)-E_r y)G_r.

As q tends to infinity this converges coefficientwise to H_0=1, H_(r+1)=(A-C y²)H'_r-E_r y H_r. At endpoints +/-sqrt(A/C), the same Sturm proof applies, and the leading multiplier -(Cr+E_r) is nonzero. H_r has r simple interior roots and parity (-1)^r. Its kth derivative is simple-rooted by Rolle and has parity (-1)^(r-k), so exactly d=floor((r-k)/2) roots are negative. The scaled derivatives partial_y^k G_r=q^(-(r+k)/2) partial_z^k R_r(y/sqrt(q),-q) converge coefficientwise to partial_y^k H_r. Disjoint sign brackets around its simple roots give convergence of the ordered scaled derivative roots. Therefore the first d ordered unscaled branches are negative for sufficiently large q and positive for small q. Each crosses zero at least once, at distinct parameters; degree d of P_(r,k,0) forces exactly these d simple crossings and no others. Their signs are positive before crossing and negative after; remaining branches always positive. This is precisely A98's theorem.

5. Interlacing and level dependence. At the ith crossing of row r, derivative k, the same-order derivative roots of row r+1 strictly bracket a, forcing the first pair of inequalities by the one-crossing rule. At the ith crossing of derivative k+1, the neighboring kth-derivative branches strictly bracket a, giving the second pair. These comparisons work at zero and positive levels, interpreting missing indices separately.

For b>a>=0 and a branch that crosses a, at q=q_(r,k,i)(a) it is strictly below b; it crossed b strictly earlier. Thus all positive-level magnitudes strictly decrease. This also proves strict decrease of each auxiliary branch on the portion where its value is nonnegative: if q1<q2 and its level at q2 were >= its level at q1>=0, the crossing sign rule for the first level is contradicted. Once negative it cannot become nonnegative, by the zero-crossing rule. As a decreases to zero, for each zero-crossing branch take any q strictly before its zero crossing; its value is positive, so sufficiently small a is crossed later than q. The zero-crossing parameter is a strict upper bound. This proves convergence to the zero-crossing parameter. For a branch with no zero crossing, its value at every finite q is positive, so its crossing of sufficiently small a is later than that q. Its magnitudes tend to infinity. Finally q_a=(A+B a)/(C a²) tends to zero as a tends to infinity. All claims follow.

## Additional asymptotic consequence

For strict endpoint weights C D_r<B E_r at all steps, let J_r(w)=lim_(q->0+) R_r(w/q,-q). The limit exists coefficientwise by support (only j=k monomials survive). It satisfies

    J_0=1,
    J_(r+1)=(Bw-Cw²)J'_r+(D_r-E_r w)J_r.

On (0,B/C) the quadratic is positive and endpoint multipliers have opposite strict signs, so J_r and all derivatives have simple interior roots by the same Sturm and Rolle arguments. (Without the strict weight assumption a boundary root may occur.) Let w_i be the ordered roots of J_r^(k). The scaled derivative q^(-k) partial_z^k R_r(w/q,-q) converges coefficientwise to J_r^(k), so q z_(r,k,i)(q) -> w_i as q decreases to zero. At level a, q(a)->0 as a->infinity, giving the exact asymptotic

    lim_(a->infinity) a q_(r,k,i)(a)=w_i in (0,B/C).

Likewise, for each positive root y_i of H_r^(k) above, the corresponding branch never crosses zero and q(a)->infinity as a->0+. Hence

    lim_(a->0+) a² q_(r,k,i)(a)=y_i².

This latter assertion does not cover the middle zero limiting root in odd degree, and does not assert an unproved asymptotic for it.

## Independent review and priority

Mathematical ACCEPT for A121's exact blob 6ec1ee50f6b6caadba41bf2b1f8747101e62b515. I reconstructed the source EGF, leading multiplier, endpoint signs, ordered root continuity, limits, distinct crossing saturation and both original interlacing inequalities. Literal source PASS (MO 457138, p1=p2=1, summation 2<=j<=n-2, factor t/2, binomial n,j); its comment's ODE has right side x+F. Also mathematical ACCEPT for A98's exact weighted coefficient-triangle blob 75991a9db43d444e32e1a30731b971d905a5381e: the proof above includes every zero-level obligation and even the endpoint equality. A9's independent priority determination and explicit Bérczi–Kiem gamma transform settle the original as prior-implied, including interlacing. The earlier Left to Solve formal claim was also located independently, but no count is appropriate. A98/A84/A121 algebraic companions overlap independently with my derivations; no claim to independent novelty of their work. General positive-level theorem/asymptotics await independent review and literature comparison; the technique itself has earlier instances.

## Lean scope and reproducibility

Two independent strict Lean 4.36.0-rc2 files, import Std. Decompress with gzip -dc, then run lean --error=hasSorry -DwarningAsError=true on each .lean file. No sorry or nonstandard axioms.

- [Ferroni31.lean.gz](../sims/Ferroni31.lean.gz), compressed blob 0a415281e8f88f11512f3dab15aeece33836efb4, decompressed blob fee395f638dfd53e1219f8410baa55375edfb776: 15 named reports, standard axioms only. General positive natural-weight coefficient recurrence and support equivalence, normalized degree/divisibility, diagonal positivity and highest coefficient, plus literal source examples. The arbitrary positive real coefficients are covered in the prose proof.
- [FerroniJets31.lean.gz](../sims/FerroniJets31.lean.gz), compressed blob 0e01909349257a04c5b98d04cb81cb8962a35d69, decompressed blob 59a8615a1f959a7ef13f5e7eeb7f38823ff98cbb: 13 named reports, standard axioms only. Independently defines the monomial derivative jets J(t,n,a,b,c) of F^a z^b u^c using D F=z, D z=u(1+z+tz²), D u=tzu². Proves all-order binomial Leibniz for products, the inverse-unit jet identity, the source Hurwitz product and binomial summation, the literal index window and initial rows, uniqueness of the literal convolution, and the sparse polynomial refinement bridge. The final theorem literal_source_refinement holds for every rational t and every r and ANY sequence satisfying exactly the original recurrence, not just computed examples. Equality at all rational parameters proves the polynomial identity by the usual infinite-field argument. The real-variable Sturm, Rolle, continuity, crossing and asymptotic theorems remain rigorous prose, not kernel-formalized.

No original count increment.
