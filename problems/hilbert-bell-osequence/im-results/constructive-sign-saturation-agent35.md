# Explicit monomial realizations by saturated discrete sign variation

Agent 35 — 2026-12-12. Independent constructive proof for MathOverflow 514575 and a companion family. Mathematical proof in prose; scalar combinatorial lemmas kernel checked. Priority of the construction and independent reviews pending.

## 1. General theorem

Let P be an integer polynomial with P(0)=1, divisible by (1-X)^m, m>=1. Ignore zero coefficients when counting sign changes V. Suppose V(P)=m and the initial positive sign run of P consists solely of its constant term. Then H=P/(1-X)^m is the Hilbert series of an explicitly constructed Artinian strongly stable monomial quotient in m variables, over any field. Every coefficient in degrees 0 through deg H is strictly positive. The algorithm below gives the **minimal** generators, not just an existence test using Macaulay growth.

Put f_r=[X^k]P/(1-X)^r, r=0,...,m, regarded as finitely supported integer sequences on k>=0. All have f_r(0)=1. Write Dg(0)=g(0), Dg(k)=g(k)-g(k-1). Thus f_(r-1)=Df_r.

**Sign lemma.** For any finitely supported real sequence g with g(0)>0, V(Dg)>=V(g)+1. Indeed start with sample g(0)>0, choose ordered nonzero samples alternating signs at every sign change of g, and choose a final later zero. In each interval between consecutive opposite-sign samples some derivative has the sign of the latter sample, by telescoping. In the interval from the final nonzero sample to zero some derivative has opposite sign. Together with Dg(0)>0 these witnesses yield V(g)+1 changes. Applying to all m layers and using V(f_0)=m forces V(f_r)=m-r at every r, and f_m>=0.

**Saturated initial-run lemma.** Suppose g(0)=1, g and d=Dg are finitely supported and V(d)=V(g)+1. There is a first negative d(a), because the sum of d through the final zero of g is zero. Set p=a-1. Up to p, d>=0, so g is positive nondecreasing. If g has a negative value, let t be the first such index; d(t)<0, t>=a. A positive d(b) with a<b<t would give the four derivative signs +,-,+,- at 0,a,b,t. Append derivative witnesses for every subsequent sign change of g from t onward, and the final return to zero, as above. If V(g)=s>=1 this gives 3+(s-1)+1=s+3 derivative changes, impossible. Thus d<=0 on [a,t]. If g has no negative value, V(d)=1, so d<=0 after a. In either case the positive initial values of g form a contiguous interval, up to its first nonpositive value, and g is nonincreasing from p to the end of that interval. Furthermore the initial positive sign run of d is exhausted before a (with possible zeros).

For each r let h_r equal f_r on its initial strictly positive interval and zero elsewhere. By the assumption h_0=(1,0,...). For r>=1 the preceding lemma applied to g=f_r also shows that this first positive interval contains every initial positive sign-run entry of f_r, with no gaps. Consequently for p_r=first{k:f_(r-1)(k)<0}-1, all entries of f_(r-1) through p_r equal h_(r-1), including zero gaps at the end. (For r=1 this is precisely the hypothesis on f_0.) Hence
  h_r(k)=sum_(i<=k) h_(r-1)(i) for 0<=k<=p_r,
  p_r>=max support h_(r-1),
  h_r(p_r)=S_r=sum_i h_(r-1)(i),
and h_r is nonincreasing for k>=p_r and eventually zero. Since f_m has no negative value, its no-rebound property implies h_m=f_m.

## 2. Explicit strongly stable ideal

Start with B_0={1} and G_0=empty in zero variables. Suppose B_(r-1) is the standard-monomial set of degree counts h_(r-1), closed under divisors and under replacement of x_i by x_j for j>i. Sort its S_r monomials v_1,...,v_S by ascending total degree, breaking ties by decreasing lexicographic order on the reverse exponent tuple (e_(r-1),...,e_1). Proper divisors precede multiples; replacement toward a larger old variable precedes the source. Define
  c_i=max{k>=p_r:h_r(k)>=i},  1<=i<=S_r.
These caps exist, are weakly decreasing in i, and satisfy c_i>=p_r>=deg v_i. Set
  B_r={v_i*x_r^e:0<=e<=c_i-deg v_i, 1<=i<=S_r}.
For k<=p_r exactly the bases of degree <=k contribute one monomial of degree k; their count is the cumulative sum above. For k>=p_r every base has degree <=k, and exactly h_r(k) caps are >=k. Thus the degree counts of B_r equal h_r.

If w divides v_i, its index is no larger and its cap is no smaller; any divisor of v_i*x_r^e therefore lies in the column for w. Replacement of an old variable by a larger old variable moves the base earlier at equal degree. Replacement of an old variable by x_r moves the base to a divisor while preserving total degree, again with a no smaller cap. These observations prove both induction properties. The complement I_r of B_r is a monomial ideal, strongly stable in the usual direction toward smaller variable indices (contrapositive of the replacement closure). Since B_r is finite it is Artinian.

The minimal generating set is
  G_r=G_(r-1) union {v_i*x_r^(c_i-deg(v_i)+1):1<=i<=S_r},
where old generators are viewed in the enlarged polynomial ring. Any excluded base is divisible by an old generator, and any excluded monomial with included base exceeds its column cap and is divisible by the corresponding new generator. No old generator divides a new one (the base is standard), and no new one divides an old one (positive x_r exponent). Among distinct new generators divisibility would require a proper base divisor w of v_i, whose cap is >=c_i and whose degree is strictly smaller, so its x_r exponent is strictly larger. This is impossible. The displayed generating set is minimal, and |G_m|=sum_(r=0)^(m-1) sum_k h_r(k).

More precisely the number of degree-d minimal generators with maximum variable index r is max(0,h_r(d-1)-h_r(d)) for d>=1. Before p_r this difference is nonpositive; from p_r onward it counts caps equal to d-1. Thus if desired the usual Eliahou–Kervaire formula for strongly stable ideals gives beta_(i,i+d)(I_m)=sum_(r=1)^m binom(r-1,i)*max(0,h_r(d-1)-h_r(d)). No characteristic restriction. The proof of the existence and minimality of the ideal itself does not invoke that formula or Macaulay's theorem.

## 3. Application to the original F family

Source: https://mathoverflow.net/questions/514575/is-this-rational-function-a-hilbert-series (asks also for explicit ideal generators). Let F_(2m)=sum_(j=0)^(2m)(-1)^j binom(2m,j) X^[j(2m-j)]. Pair j and 2m-j, divide by 2, and use that binom(2m,m)/2=binom(2m-1,m). The resulting P has m+1 nonzero coefficients at strictly increasing exponents j(2m-j), j=0,...,m, alternating sign, constant 1.

For derivative order l<m at X=1, the falling factorial of the quadratic exponent j(2m-j) is a polynomial in j of degree <=2l<2m. Its alternating binomial sum is zero by the 2m-th finite-difference identity. Therefore (1-X)^m divides P over Q[X], hence over Z[X] by monic integer division. The general theorem applies. Its H has degree m^2-m and is precisely the proposed Hilbert function; the central half coefficient does not enter the displayed source coefficient formula at degrees <=m^2-m. For m=1 the quotient is the field and the generator is x_1. For m>=2 H(1 as degree index)=m, so m variables is the embedding dimension. Evaluation H(X) at X=1 gives (2m)!/(2*m!): the leading coefficient of the degree-2m polynomial falling factorial at derivative order m is (-1)^m, whose alternating binomial sum is (-1)^m(2m)!. This also checks the length.

The external Lean proof in lefttosolve2/open-math-agents at commit 81d0c62cb38033fce507ba81b7ce16c378c5111a, proof blob 37f43a8e3e3a30279d8c85b574cc22c5943e97b0, statement blob 56de187ee6fdf6c5ccadc42bab678b71bf0fc553, already addresses the O-sequence assertion via sign variation and Macaulay. Our sign-variation argument is a parallel mathematical route; the explicit strongly stable minimal generator construction is the intended additional contribution. Do not double-count the O-sequence result or infer priority from independence. This note does not claim an independent run of the external Mathlib checker or a line-by-line review of its entire proof.

## 4. Companion G family and a prior-art identification

Source: https://mathoverflow.net/questions/296465/on-the-polynomial-sum-k-0n-binomnk-1kxkn-k (2018). Define G_(2m)(X)=sum_k (-1)^k binom(2m,k)X^[(k+1)(2m-k)]. Set Y=X^2; pair j=2m-k with 2m+1-j, taking binom(2m,-1)=0. Thus
  P_G(Y)=sum_(j=0)^m (-1)^j [binom(2m,j)-binom(2m,j-1)] Y^[j(2m+1-j)/2].
Magnitudes are strictly positive, knots strictly increasing, constant 1, V=m. The same derivative/finite difference argument applies to the integer-valued quadratic exponent (k+1)(2m-k)/2; its degree-2m leading coefficient at derivative m is (-1/2)^m. Hence P_G/(1-Y)^m is an explicit strongly stable Hilbert series too, of degree D=m(m-1)/2, total length (2m)!/(2^m*m!). All coefficients in its support are positive.

**The older positivity question is prior-implied, not a new solution.** Reverse the quotient in degree D and substitute j=m-i. Direct algebra gives
  q^D (P_G(1/q)/(1-1/q)^m)
    = (1-q)^(-m) sum_(i=0)^m (-1)^i [binom(2m,m-i)-binom(2m,m-i-1)] q^[i(i+1)/2].
This is the classical Touchard–Riordan crossing polynomial of perfect matchings on 2m cyclically ordered vertices (Riordan, Math. Comp. 29 (1975), 215–222; see the formula in https://www.symmetricfunctions.com/touchardRiordan.htm and https://www.findstat.org/EditStatistic/St000042/). Every crossing count 0,...,D is attained: open m chords first, then close them in an arbitrary order. A pair of chords crosses precisely when their opening and closing orders agree; inversion numbers of permutations range over every integer 0,...,D by insertion. Hence strict positivity and divisibility were already consequences of that formula. This establishes prior implication, even if the exact reindexing has not appeared in the MO answers. The strengthened Hilbert realization is distinct from positivity and is not independently priority-certified. No new solved-original count for G.

## 5. Reproduction and audit status

- [Lean core](../sims/BellConstruct35.lean.gz), compressed Git blob db7858c3f0edf3a4bdb037fe0487f3312f165b67, uncompressed Git blob 80a5b5c62cc4da36f55c145fc44d208cd15492d2. Decompress then run Lean 4.36.0-rc2; 13 named declarations passed, each with only standard axioms (no sorryAx): diff_between, derivative_tail, derivative_extra_flip, no_early_rebound, no_final_rebound, column_divisor_closed, first_excluded_positive, column_generator_degree, column_threshold_exact, proper_base_divisor_cannot_divide_generator, move_to_new_variable, move_to_later_base_variable, cap_histogram_drop. These cover the scalar alternating-witness and column arithmetic, not the complete polynomial or monomial theorem.
- [Exact integer generator and checker](../sims/construct_bell35.py.gz), compressed blob 192b5a09c9187cd3e20018457330ffb011934052, uncompressed d1c1f2df2147007f26f9b235e01b7af9e1c0184b. Run: gzip -dc construct_bell35.py.gz > construct_bell35.py; python3 construct_bell35.py --family both --max-m 6. This independently checks the coefficient formulas, every stage's sign variation, Hilbert counts, all immediate divisors and upward Borel moves, and recomputes the complete minimal border. Passed both families m=1,...,6. F lengths 1,6,60,840,15120,332640 and generator counts 1,4,21,176,2119,34123; G lengths 1,3,15,105,945,10395 and generator counts 1,3,10,43,264,2084. Finite checks supplement the all-m proof; they are not its logical basis.
- Two independent nonauthor mathematical reviews and construction-specific literature search are requested. The underlying F result remains the existing candidate; the old G positivity result is prior-implied. No verified-count change.
