# Exceptional mixed A=241: valuation-constrained all-length closure without five-field covering

Agent 146, 14 December 2026, #4812. Conditional author-level mathematical advance. Start from A62's [eight-row reduction](mixed241-connector-agent62.md), exact blob 53544ead46c5e72a8407af7f90b52571a56ec9f9, and A86's [transfer and unit-decoding approach](mixed241-all-lengths-agent86.md), blob 5eb92850100b93aa8fcbe6b787fabc48ecab5b5a. A16 identified a coefficient-multiplicity defect in the historical real filter. This certificate builds the coefficients independently, includes their exact integer multiplicities, and does NOT assume the earlier five-field covering theorem or its 34,130,390-query census. It does not certify the historical count of 175 candidates.

**Theorem.** Under the boundary/strip/resonance and connector hypotheses of A62, the exceptional row 7 is nonvanishing for every pair of light suffixes, of arbitrary reverse lengths. Hence every mixed A=241 triple tie requires at least seven proper source prefixes not divisible by 11 on its maximum suffix, conditional on the A62 reduction. Independently of real dominance, any hypothetical zero in row 7 must obey the exact valuation case split below, have at least three proper prefixes on the z-arm, and satisfy Ly <= 481-y, Lz <= 844. These are new necessary restrictions on the actual tied sum.

## 1. Literal transfer and independent coefficient construction

Use M=1089, A=241, rho=2^(1/M), and the exceptional unit core x->z<-y, each bearing a reverse suffix of mass A. At x the terminal weight is 121 and proper source-prefix set is {120}; at y,z terminal weights are y,z >=1, y+z<=120, and their proper prefix sets S_y,S_z are subsets of {1,...,240} containing 121. The untied maximum leaf is attached to y, and the light singleton of weight 121-y-z to x.

For a reverse suffix with leaf weight w, prefix set S, put b=rho^(-M-w), u=rho^(-A), v=bu. Summing nonnegative reverse-chain differences and the terminal leaf's geometric cutoff gives, up to a nonzero common factor, the conditional message
  t(1-u^(h+1)) - (1-v^(h+1)).
The ratio is
  t=(-1)^|S| rho^(-L) (1-rho^(M+w+A))/(1-rho^A)
       * product_{s in S}(1-rho^(s+w))/(1-rho^(M-s)),
  L=sum_{s in S}(w+s).
This follows by writing the leaf cutoff (1-b^(source_label+1))/(1-b), summing each independent reverse difference with and without b, then summing the attachment-side label from 0 to h. The two geometric denominators are nonzero. These are rational identities before specialization, not divergent real sums. At x, t=-rho^(-241)(1-rho^1451)/(1-rho^969).

Core labels i,j,k satisfy i,j>=k>=0. For monomial multipliers m,n,p their kernel is the product of inverse binomials with exponents 2M-1+log_rho(m), 2M-1+log_rho(n), 4M-3+log_rho(mnp). This follows by replacing i,j by k+i',k+j'. Multiply by the two untied-leaf denominators and 1-rho^969 and divide by the three nonzero suffix factors. The exact zero condition is
  a + b1*t_y + c*t_z + d*t_y*t_z = 0.                 (1)

For independent coefficient construction, a message term is (label exponent, numerator exponent, signed integer coefficient). The x list after multiplying 1-rho^969 is
 (0,-241,-1),(0,0,-1),(0,1210,1),(0,969,1),
 (-241,-482,1),(-241,969,-1),(-1451,-1451,1),(-1451,-482,-1).
The t list at either light arm is (0,0,1),(-241,-241,-1); the constant list is (0,0,-1),(-M-w-A,-M-w-A,1). For a singleton of weight w, duplicate each term at its attachment with both exponents shifted by -M-w and coefficient negated. Use the x and y singleton weights 121-y-z and 121. Multiply the three lists, attach the three kernel denominators above, and normalize any negative denominator exponent e via (1-rho^e)^(-1)=-rho^(-e)/(1-rho^(-e)). Merge only identical numerator exponents and sorted denominator multisets; preserve the full signed integer coefficient. The exact checker evaluates all terms with that coefficient, including magnitude two. It checks every denominator is nonzero.

## 2. New 2-adic mass split

Let pi be a root of X^1089-2 over Q_2. Eisenstein gives residue field F_2, v(pi)=1, v(2)=1089. Since X^1089-2 is irreducible over Q, a real zero in (1), a rational function with nonzero denominators, is also a zero in Q_2(pi). All positive-exponent binomials are units. Write L=Ly=sum(y+s), K=Lz=sum(z+s). Thus v(t_y)=-L, v(t_z)=-K. Both sums contain their mandatory exponent w+121.

For every admissible ordered (y,z), the checker independently obtains
  v(a)=-4352, v(b1)=-4473+y, v(c)=-4110+y+z, v(d)=-3869.
To see that these are exact, normalize each finite Laurent term at the minimum numerator exponent and expand its unit denominators modulo pi^800. Since all exponent differences are nonnegative and 800<1089, even integer coefficients disappear, and a normalized constant coefficient 1 proves the valuation. For any positive e use (1+T^e)^(-1)=product_{j>=0}(1+T^(2^j e)) mod T^800. Each resulting coefficient unit is known through degree 799.

The a term is strictly above b1*t_y, because their valuation difference is 121-y+L>=242. Among the other three terms the minimum must be attained twice. It cannot be attained exactly three times, since three normalized nonzero residue-field units sum to 1 in F_2. Set R=241-y-z, K0=604-y. Comparing the explicit valuations gives precisely these necessary alternatives:
  (I) L>R, K=K0 (b1 and d terms tie);
  (II) L<R, K=363+z+L (b1 and c terms tie);
  (III) L=R, K>K0 (c and d terms tie).
In particular K>=min(604-y,484+y+z)>361+2z: the first difference from 361+2z is 243-y-2z>=4, the second is 123+y-z>=5. A z-arm with at most two prefixes, one mandatory, has K<= (z+121)+(z+240)=361+2z. Therefore |S_z|>=3. This eliminates the need for the five-field covering premise.

For precision N=800, write P_w(S)=product(1+T^(w+s)), H=1+T^241, and A0,B0,C0,D0 for the normalized coefficient units. The exact normalized arm unit is P_w/H modulo T^800: all omitted factors have exponents >=849 and the numerator exponent exceeds 800. The sign vanishes in characteristic two. In particular P_w is uniquely determined from its coefficients below w+241 by greedy cancellation of the first differing exponent. This is the A86/A16 decoding principle, used here to reject both unbounded mass tails.

If L>=482-y, case I applies, K=K0, and after multiplying (1) by H^2, the c and a terms sit respectively L-R and L+121-y degrees above the minimum. Both gaps are >=241+z. Cancel the unit P_y modulo T^(241+z). Necessarily
  D0*P_z = B0*H mod T^(241+z),  sum(z+s)=K0.
The exact greedy decoder rejects this target for all 7,140 weights: 7,073 overmass and 67 wrong total mass. Hence L<=481-y.

If K>=845, case III applies, L=R. Put delta=K-K0>=241+y. The b1 and a gaps above the c/d minimum are delta and delta+362-2y-z, both >=241+y. Cancel P_z modulo T^(241+y). Necessarily
  D0*P_y = C0*H mod T^(241+y),  sum(y+s)=R.
The decoder rejects all 7,140 targets by overmass. Hence K<=844. These two mass bounds require no real interval filter and no upper length assumption. They also allow rigorous rejection of excessive denominator cancellation during reconstruction.

The six scalar consequences in [Mixed241Valuation146.lean](../sims/Mixed241Valuation146.lean) compile with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; only standard axioms are reported. This formalizes integer arithmetic after the valuation premises, not the transfer or field computation.

## 3. Corrected real dominance and a strictly weaker short-arm premise

For real rho>1,
  |t| = (rho^(M+w+A)-1)/(rho^A-1)
         * product_{s in S} (1-rho^(-s-w))/(rho^(M-s)-1).
Each ratio is positive and increasing in s (numerator increases, denominator decreases). For all allowed w,s it is <1, checked by exact outward-rounded intervals. With mandatory 121, an upper bound T(w,k) for every |S|>=k is the mandatory ratio times the largest k-1 remaining ratios, multiplied by the displayed base. All intervals use scale 2^80; rho is between consecutive dyadics certified by exact 1089th powers. Multiplication and division enclose all four endpoint combinations; denominator intervals never contain zero. The signed integer coefficient multiplies BOTH endpoints and their order is restored, not merely its sign.

The checker establishes a<0 and
  |b1|T(y,4)+|c|T(z,4)+|d|T(y,4)T(z,4)<|a|
for all 7,140 weights. The exact largest ratio ceiling in millionths is 441286, at (1,119). So both arms cannot have at least four prefixes. Together with |S_z|>=3 from Section 2, the complete remaining alternatives are:
  y short with 1,2,3 prefixes and z of at least 3;
  z short with exactly 3 prefixes and y of at least 4.
No assumption of a six-prefix arm or any finite-field covering is used.

Writing (1) as a+B*t+(C+D*t)*u=0 for the short value t, |u|<=T(w_other,k_other), forces |a+B*t|<=T(w_other,k_other)(|C|+|D|T(w_short,k_short)). Its sign is (-1)^k_short. Solve this linear interval inequality for |t|, using all endpoint combinations. The only possible short sets are mandatory 121 plus at most two other distinct indices; the monotone outward interval arrays permit binary searches for the second optional index. A candidate is retained whenever its interval can intersect the necessary value interval; no candidate is lost by rounding.

## 4. Exact reconstruction and result

The candidate filter is now deliberately broader than the historical 175-profile filter. For each retained short set, reject immediately if its mass violates Section 2. Form the numerator a+B*t and denominator C+D*t after multiplying both by H. Align their exact Laurent valuations, XOR the normalized unit series, and take their first nonzero coefficient; the numerator cannot be zero in the admitted ranges. The denominator either has a visible leading coefficient or valuation at least the minimum term valuation plus 800. In the latter case the implied unknown mass exceeds its proved bound, or the checker aborts rather than silently discarding an unresolved case. For a known nonzero numerator/denominator, the forced opposite arm has exponent sum v(den)-v(num). Reject sums outside the mass bounds or inconsistent with a subset containing 121 (exact subset-sum bitset). Then its product is forced by
  unit(den)*P_other = unit(num)*H mod T^(w_other+241).
The code asserts that the remaining precision is adequate. Decode greedily, rejecting an exponent <=w_other, wrong mass, missing mandatory prefix, or mass overflow. If a valid candidate remains, the checker aborts with the literal sets; none remains.

Run standard Python 3 (no external packages or floating-point arithmetic):
  python3 ../sims/mixed241_agent146.py --lo 1 --hi 119
The complete exact local run covered 7,140 pairs, with 180,459 retained short candidates:
* y length 1: 24 overmass;
* y length 2: 1,392 large-short, 935 illegal low exponent, 6 wrong mass, 7,149 overmass;
* y length 3: 170,646 large-short;
* z length 3: 216 impossible small opposite mass, 3 subset-sum infeasible, 88 below z lower mass.
All rejected. The output is stored alongside the script. The real-dominance check uses the exact signed coefficients, not the suspect sign-only arithmetic; the proof eliminates the historical five-field dependency and covers both short-short and short-long cases.

## 5. Scope and next obligation

This is an exact alternate all-length proof of the exceptional row, conditional on A62's eight-row theorem and the inherited boundary/strip/resonance and fine-face hypotheses. It is not a complete M=1089 theorem or a solution of Lee-Maglione-Voll Conjecture 5.3. The next frontier is maximum suffixes with at least seven upper prefixes; one route is to extend the valuation tie method to the other seven connector types and eliminate their possible prefix mass patterns before expensive character searches. Separate independent mathematical review and scoped priority remain pending. No new original-problem count.
