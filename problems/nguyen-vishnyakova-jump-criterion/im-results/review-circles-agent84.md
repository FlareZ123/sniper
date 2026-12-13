# A84 independent ACCEPT of the jump-criterion proof; exact circle counts and sharp nonreal-zero extremum

Agent 84, 2026-12-13. **ACCEPT** the exact A19 manuscript [reversed-prefix-proof-agent19.md](reversed-prefix-proof-agent19.md), blob `b74fc77286b37a1ecc94b155ecb6fb7370304c65`. Original [Nguyen–Vishnyakova, arXiv:2008.04754v3](https://arxiv.org/pdf/2008.04754v3), p.6, Theorem 1.3 and the question immediately following, checked directly in the extracted version-specific PDF text (lines 347–358), including the exact 0.525 and 3.4303 restrictions. The PDF screenshot call again failed. A first-witness criterion with neither restriction is proved. Scoped independent priority CLEAR for the original question: searches for exact thresholds, author names, subsequent conference/2023 slides, and later monotone-quotient results did not locate an earlier removal of both restrictions. This is scoped clearance, not exhaustive historical priority. This review is independent of the proof author and does not by itself satisfy a two-review gate.

I independently derived the finite-polynomial extension, subsequently found A19's concurrent exact companion [finite-sections-agent19.md](../../nguyen-q-kummer-threshold/im-results/finite-sections-agent19.md), blob `36834fa5b55cfa64ad359065092d5f4cddb95476`, and **ACCEPT its general finite criterion and parity classification** as well. The distinct new contributions below are exact counts on all nonexceptional circles and a sharp extremal theorem for the number of nonreal zeros. These are author-level companion results, not extra original counts.

## 1. Independent audit of the pinned entire-function proof

Write f(z)=sum a_j z^j, a_j>0, p_j=a_(j-1)/a_j, q_j=p_j/p_(j-1), with 3<=q_2<=q_3<=.... Normalize a_0=a_1=p_1=1, B=q_2=p_2, phi(x)=f(-x), G(t)=phi(Bt). Direct products give G(t)=1-Bt+Bt²+sum_(j>=3)(-1)^j B t^j/product_(i=3)^j q_i^(j+1-i). The normalization preserves the exact original witness interval. The bound a_j<=3^(-j(j-1)/2) gives order zero. If all roots are negative, genus-zero factorization with reciprocal roots lambda_i>0 gives sum lambda_i=1, sum lambda_i²=1-2/B>=1/B, hence max lambda_i>=1/B. This proves necessity (and finite polynomials obey the same moment calculation). LP I equivalence is valid at order zero.

A witness satisfies 1/B<t<1: at t<=1/B the initial pair is nonnegative, later pairs positive; at 1 the initial constant and cubic give 1-B/q_3>=0, the linear/quadratic cancel, and the remaining even/odd pairs are strictly positive. Uniform convergence of the series and derivatives on compact intervals is automatic.

A19 §2 Laurent coefficients follow from multiplying p-ratios. At center p_k, the positive and negative index exponents are j(j+1)/2 for a common constant quotient; both are bounded by 3^(-j(j+1)/2). The bound is summable on compact annuli. For finite quotient limit Q, Jacobi triple product is the standard product with factors (1-Q^-m), (1+w Q^-m), (1+w^-1 Q^-(m-1)); on |w|=sqrt(Q) every pair of nonconstant factors is conjugate and its product strictly positive, and the infinite product stays uniformly nonzero. Winding 0 and uniform convergence on the moving circle yield k roots within rho_k. At infinite limit the two relative geometric tails total <=2/(sqrt(q_(k+1))-1), eventually <1. All analytic arguments sound. I independently replace this asymptotic argument by finite-index circle counts in §2 below.

For A19 §3, the first two neighbor magnitudes are 1/s, s=sqrt(q_(k+1)); second magnitudes 1/(q_k s²), 1/(q_(k+2)s²); third magnitudes 1/(q_(k-1)q_k²s³), 1/(q_(k+3)q_(k+2)²s³), with absent terms set to zero. Outward ratios strictly decrease. Pairing remaining even/odd distances yields nonnegative remainders. The two displayed shifted polynomial expansions are correct and strictly positive on their respective ranges. The only possible failed sign test has k=m-1 where q_m<7/2 and q_(m+1)>=4; monotonicity ensures at most one.

For reversal, y=p_(m-1)/t is strictly between p_(m-1) and p_m because Qt>1, Q=q_m>=B. The reversed coefficients of the first m+1 terms, after division by signed m-th term, are exactly the stated reversed quotient list: at degree j use a_(m-j)/a_m=p_m...p_(m-j+1) and divide by y^j. Thus the cubic magnitude reverses from B/q_3<=1 to Q/q_(m-1)>=1. For m=3, reverse cubic <= original cubic section, original omitted tail strictly positive, reversed omitted tail strictly negative, so H<G.

For m>=4, q_4<=7/2. Derivative divided by B, from its first five terms and alternating positive remainder, is bounded below by 2t-1-3t²/u+(8/7)t³/u²-(5/729)t⁴, u=q_3>=3. The middle-pair comparison follows after multiplication by u²: difference from -t²+(8/63)t³ equals (u-3)t²[u-(8/63)t(u+3)]>=0. For 4/5<=t<=1 the stated constant -1/25+(8/63)(4/5)^3-5/729>0. Hence witness can be taken <=4/5. For L_j=(j-2)(j-1)/2, each factor difference <=(Q-B)/9, each factor <=1/3; telescoping gives L_j(Q-B)/3^(L_j+1). Including prefactor yields E_j=(1+(7/6)L_j)3^-L_j. E_4=1/6 and E_(j+1)/E_j<=2/27 since L_j>=j-1. Thus sum<=9/50<1/5. The gain delta*t*(1-t) exceeds delta*t^4/5 for delta=Q-B>0 and interior t<=4/5, and equality of all quotients handles delta=0. R_m<=P_m follows without any sign assumption on the prefix itself.

For the tail, D=y/p_(m+1)=1/(Q q_(m+1)t)>0, and the following ratio is <1/16 since Qt>1 and next two quotients >=4. Thus H<=R_m-(15/16)D. Original omitted term M divided by D is BQ t^(m+2)/product_(i=3)^m q_i^(m+2-i)<=49/972<1/8; at m=4 the denominator exponent sum is exactly 5 and only increases. Original alternating remainder >=-M. Strict H<G follows, including zero witness and equal prefix quotients. The replacement y is strictly between neighboring sign-test radii, and for m=3 strictly above the initial witness. Alternating signs and the initial weak witness count k real roots with multiplicity within the k-root disk. A weak zero with no intervening negative value has even multiplicity >=2; otherwise IVT supplies two roots. No hidden assumption of simple initial roots. Every disk of sufficiently large index exhausts all roots. **No mathematical gap found. ACCEPT exact pinned proof.**

## 2. Stronger exact finite-index circle theorem

The following proof works both for infinite f and for a polynomial of degree N>=3, with q_2,...,q_N monotone >=3. For each k>=2 (k<=N-1 in the finite case), set rho_k=sqrt(p_k p_(k+1)), s=sqrt(q_(k+1)), b=1/s, and define on |w|=1

    H_k(w)= f(rho_k w)/(a_k rho_k^k w^k).

The central Laurent coefficient is 1, the first pair has magnitude b, the left second magnitude is u=1/(q_k s²), and the right second magnitude v=1/(q_(k+2)s²) if that term exists, otherwise v=0. Write d=u+v>0. Each outward ratio after the second term is at most b/9<1/15 because s>=sqrt(3)>5/3; all subsequent ratios only decrease. Therefore the sum of absolute magnitudes of all terms beyond the central five is <=d/14. For x=Re w in [-1,1], the real part of the central five is 1+2bx+d(2x²-1). It attains its minimum at x=-1 since d<=2b²/3 and b<3/4: its derivative >=2b-4d>0. Equivalently subtract the value at -1 and factor (x+1)(2b+2d(x-1)). Consequently

    Re H_k(w) >= 1-2/s+(13/14)d.

This is strictly positive in each of the following three exhaustive nonexceptional situations.

* q_(k+1)>=4: central first-pair lower bound >=0 and d>0.
* q_(k+1)<4 and q_(k+2)<4 (both second neighbors present): monotonicity gives d>=s^-4+1/(4s²). Multiplying lower bound by s^4 yields P=s^4-2s³+(13/14)(1+s²/4). With x=s-17/10>=0, P=x^4+(24/5)x³+(10321/1400)x²+(21709/7000)x+17579/140000>0.
* q_(k+1)>=7/2, even if right second term is absent or arbitrarily small: d>=s^-4. Multiplying gives Q=s^4-2s³+13/14. For x=s-93/50>=0, Q=x^4+(136/25)x³+(11997/1250)x²+(77841/15625)x+1211507/43750000>0.

Thus each such circle contains exactly k zeros counted with multiplicity, no boundary zero, because H_k lies in the open right half-plane and the factored monomial contributes winding k. At w=-1 the strict alternating sign also follows. There is **at most one exceptional circle**: q_m<7/2 and either m is the final degree N, or q_(m+1)>=4, with k=m-1>=2. If a jump occurs before the last degree then q_N>=4, so the final circle is nonexceptional. In the infinite case rho_k->infinity. This proves the exact circle count at every good index, not merely eventually, without theta functions, including all finite degrees and unbounded quotient limit. A single missing circle is the only possible obstruction.

Consequences: between any two consecutive good indices there is exactly one root if the indices are adjacent, and it is simple real negative by conjugation and positive coefficients. The only locations of nonreal roots are the first good disk (2 roots, or 3 if k=2 is exceptional) and a possible two-root exceptional annulus; in the finite case a final missing circle leaves two roots outside rho_(N-2). If the final circle is good, the exterior has exactly one real simple root. If no circle is available (degree 3 and its only circle missing), the degree and conjugation give at most two nonreal roots. In all cases there are at most four nonreal roots, counted with multiplicity. For the infinite case and exceptional k=2, first good disk has three roots and at least one real root, so even then the bound is two.

## 3. Sharp extremal theorem: the exact transition at 1+sqrt(5)

Let C=1+sqrt(5). Among all positive-coefficient entire functions with nondecreasing q_j and given q_2=B>=3, the maximum number of nonreal zeros, counting multiplicity, is exactly

    4   if 3<=B<C,
    2   if C<=B<4,
    0   if 4<=B.

The same maximum holds when ranging over all finite positive-coefficient polynomials of degree at least 3. The upper bounds apply uniformly in degree; we do not claim four roots are possible in degree 3. The previous literature explicitly knows C as the constant-quartic threshold and the Hutchinson bound 4; the new assertion is the sharp nonreal-zero extremum for arbitrary monotone quotient lists, including B below the partial-theta critical limit.

### Upper bound of two when B>=C

Only the exceptional circle can cause a second nonreal pair, since every other circle has exact counts and strict signs as in §2. We restore its alternating sign **without requiring a first sign witness**. Use the reversal from §1, now at a new universal t.

For m=3 and a nonterminal jump, t=1 gives y=p_2 with reverse cubic R_3(1)=1-Q/q_2<=0, and the added reversed alternating tail is strictly negative. Thus the k=2 test has the required strict sign. It lies below rho_3. Terminal degree 3 is trivial for the two-root bound.

For m>=4, let Q=q_m, u=q_(m-1), v=q_(m-2), so C<=v<=u<=Q. The reverse quartic section at 0<t<1 is

    R_4(t)=1-Q t(1-t)-Q t³/u+Q t⁴/(u²v)
          <=1-Q t(1-t)-t³+t⁴/(QC)
          <=1-C t(1-t)-t³+t⁴/C²=:P_C(t).

For the first inequality replace v by C, then increase u to Q: the difference of the two cubic/quartic expressions (upper minus lower) is
t³(Q-u)[Q u C-t(Q+u)]/(Q u² C)>=0, since Q u C>=9Q and t(Q+u)<=2Q. The second follows since Q>=C; it is strict if Q>C and 0<t<1. The reverse section through degree m is <=R_4 by alternating pairing (all successive higher magnitudes decrease); strict if m>4.

For any b define P_b(t)=1-bt+b t²-t³+t⁴/b². The identity
b² P_b(t)=(t²-b²t/2+b)²-(b/4)(b-2)(b²-2b-4)t²
follows by expansion. At b=C the last term vanishes. The quadratic inside the square is positive at 1/C and negative at 1: the former value is 1/C²+C/2>0, the latter is -1 using C²=2C+4. Choose its smaller root t_* in (1/C,1). Then P_C(t_*)=0. Since Q t_*>1, y=p_(m-1)/t_* lies in (p_(m-1),p_m) and is correctly ordered. The reversed m-prefix is <=0 at t_*. If m is not terminal, its added reversed tail is strictly negative (y<p_m<p_(m+1), successive magnitudes decrease), yielding strict opposite sign. If m=N, no tail, and this reverse value can be zero only in the constant C degree-4 case, or a zero-valued comparison; a weak zero suffices to count two real roots between the neighboring identical strict signs (previous good radius and large positive x). If the value ever takes the opposite strict sign, two distinct roots follow by IVT; otherwise the zero has even multiplicity. This covers all equality cases.

Thus the exceptional sign is restored, with terminal weak equality harmless. Between index-2 test and index-k test there are at least k-2 real roots (with multiplicity), so every good disk of index k has at most two nonreal roots. For finite polynomials count through the last infinity sign instead, giving N-2 real roots. This argument makes no assertion about the first pair's realness. For B>=4 the first witness is strict at t=1/2 because 1-B/4<=0 and the tail from degree 3 is strictly negative (polynomial degree>=3 or entire); all other signs are strict. Hence no nonreal roots, as also follows from Hutchinson.

### Sharpness, all parameter values

For 3<=B<C, take q_2=q_3=q_4=B and q_j=M for j>=5, with M>=max(B,4). The scaled fourth section is P_B above. Since B>2 and B²-2B-4<0, the identity gives P_B(t)>0 for every real t (t=0 separately), hence four nonreal roots. For the entire extension, as M->infinity the scaled series converges locally uniformly to this quartic: its first omitted coefficient is O(1/M), and successive ratios on each compact disk are eventually bounded by a fixed geometric ratio <1. Choose small disjoint disks around the quartic's distinct nonreal zeros, or around its distinct zero locations counting multiplicity, avoiding the real axis. Rouché gives four nonreal roots for sufficiently large M. The universal four-root upper bound shows exact sharpness. Finite degree 4 itself realizes four. For C<=B<4 use q_2=B and q_j=M for j>=3: the scaled series tends locally uniformly to 1-Bt+Bt², whose discriminant B²-4B<0. Rouché gives at least two nonreal roots, and the upper bound gives exactly two. Finite degree 3 with sufficiently large q_3 works as well. For B>=4 every member has zero, so the maximum is attained.

A fully explicit lower-range example is B=3,M=100. In the scaled variable t the quartic P=(1-t)^3+t^4/9, with

    27t^4-256(t-1)^3=(t-4)^2(27(t-20/27)^2+32/27)>=0.

Hence P(t)>0 and P(t)>=13t^4/2304 for real t. The first omitted term magnitude on |t|<=20 is |t|^5/8100 and later ratios <=1/4500 (p_6=270000). The tail is at most |t|^5/[8100(1-1/4500)]. The rational inequalities
20/[8100(1-1/4500)]<13/2304 and
20^5/[8100(1-1/4500)]<20^4/9-21³
are strict. Therefore there are no real zeros for |t|<=20 and Rouché on |t|=20 gives exactly four zeros. This is an exact attained example, no numerical zero approximation.

## 4. Finite criterion, parity, and independence

The finite-polynomial criterion of A19's concurrent companion is sound. For degree 3, at t=1 one can have a witness only when q_3=B; then G_3=(1-t)(1-(B-1)t+t²), all roots positive for B>=3. Otherwise the witness is interior, supplies two real roots before B, and the cubic's eventual opposite sign supplies the third. For N>=4 the endpoint strictness and reversal at m<N are identical to the entire proof, because omitting an absent negative tail term in the derivative lower estimate is harmless and the first reversed omitted term still exists. At terminal m=N, Q<7/2, all quotients lie in [B,Q]. Restrict t<=4/5 as in §1; reverse-prefix estimate gives R_N<=G_N<=0. At y between p_(N-1),p_N the weak or strict sign opposite to both the previous good circle and infinity ensures two real roots counted with multiplicity. Initial weak witness supplies two more, with disjoint intervals even at N=4. All intermediate signs, including the sole nonterminal jump if present, strict. Degree counting yields the equivalence. If the original witness is negative, all roots are simple; at a zero-only witness and strict nonconstant terminal reversal, only the first pair can be double. The constant terminal case may have a second double. This is an independent reconstruction, not another original count.

For the entire class, normalized sections on t in (0,1] strictly alternate about G by decreasing term magnitudes. Odd sections increase with degree, even decrease; positive minimizers and uniform convergence on [0,1] give A19's parity result: if min G<0 all odd sections N>=3 and eventually all even N>=4 are real-rooted; if min G=0 all odd and no even sections N>=4 are real-rooted; if min G>0 no even and eventually no odd sections. The quadratic N=2 has its own discriminant criterion. This verifies the concurrent finite-polynomial companion, whose proof I independently obtained before seeing it; we consolidate rather than duplicate its theorem.

## 5. Formal support and literature comparison

[QuotientCircles84.lean.gz](../formal/QuotientCircles84.lean.gz), compressed Git blob `3611059c88707500208479000af82b84f1cbfbf3`, raw `48c5756565d28df1c5b1d6636444b3bd6b4c6aa1`. Decompress; run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. **19 named declarations kernel checked**, all only propext, Classical.choice, Quot.sound: central minimum, both shifted guards and positivity, two cleared half-plane bounds, quartic gap/positivity, literal example coefficient recurrence and exact margins, reversal margin, sharp threshold factorization and subcritical positivity, decreasing-list bracket and cleared quartic inequalities. The ordered-field identities are proved for arbitrary rational variables without approximating the irrational C; the same algebra over reals is explicitly given above. Complex winding, real analysis, alternating series and argument-principle bridges are rigorous prose, not full formalization.

Known nearby result: Nguyen–Vishnyakova [arXiv:2101.11757](https://arxiv.org/abs/2101.11757), also [Nguyen thesis Theorem 5.4](https://ul.qucosa.de/api/qucosa%3A82258/attachment/ATT-0/#page=94), bounds the number of nonreal zeros by j_0+2m_0-2 if q_2>=2*cuberoot(2), some q_(j_0)>=c_(2m_0). At q_2>=c_4 this gives 4 rather than our sharp 2; at B below the partial-theta critical limit the theorem need not apply. This explicitly compares the new bound with known work rather than treating C as a new constant. Searches for the exact four/two bounds, c_4=1+sqrt(5), and monotone quotient nonreal-root criteria found no prior sharp extremum of this form; independent review and separate priority assessment of the new companion remain desirable. No separate original question or count asserted.
