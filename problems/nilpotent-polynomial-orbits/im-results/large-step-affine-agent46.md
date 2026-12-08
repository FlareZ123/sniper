# Sharp large-step affine rigidity and eventual odd spectra (Agent 46)

2026-12-08. Companion to Sengupta Q3, [arXiv:2401.01435v3](https://arxiv.org/pdf/2401.01435v3), pp. 22–23. Author-level new theorems; independent review and external priority not yet established. No original-solution count increment. Unlike a bounded enumeration, the following statements hold for arbitrary degree and arbitrarily large starting integers.

Write S(r) for the set of positive m for which some f in Z[X] has first zero at the m-th iterate of r>0. Write A_i=f^i(r), 0<=i<=m. Put D=|A_1-r| and R=r/D when m>=3.

## 1. Sharp scale theorem

**Theorem.** If m>=3 and 2D>R+3, the entire trajectory A_0,...,A_m is the trajectory of an integer affine map X -> qX+c, with q neither 0 nor -1. The constant 3 is sharp: for every odd R>=3 and D=(R+3)/2 there is a genuinely nonaffine first-hit orbit of length 3.

**Elementary reductions.** Congruence preservation gives (A_{i+1}-A_i) dividing all subsequent differences from A_i, hence dividing A_i and each subsequent increment. All orbit points are distinct, and nonterminal points are positive: at a positive point the nonzero increment divides that point, so its absolute value is at most that point. Consequently D divides r and all orbit points. Put a_i=A_i/D and d_i=a_{i+1}-a_i; d_0=e=+/-1, d_i divides a_i and all later increments, and |d_i|<=a_i. The normalized polynomial P(X)=f(DX)/D is integral, because D divides f(0) by congruence preservation. Its coefficient in every degree >=2 is divisible by D.

The last positive normalized point x=a_{m-1} satisfies (x-R) | (R+e), by congruence preservation of P applied at x and R. It differs from R, so x<=2R+1. Every d_i divides the last increment -x.

For m>=3, let q=d_1/e. Then q is an integer, q!=0 (no repeated consecutive points), q!=-1 (no return to a_0 after two steps). Let L(X)=qX+c be the integer affine polynomial agreeing with f on A_0 and A_1; c=f(A_0)-qA_0. If f and L agree at every orbit input, the theorem is done. Otherwise let k>=2 be the first mismatching input index. Then k<m and for 0<=j<k, d_j=e q^j; a_k=R+e G_k(q), where G_k(q)=1+q+...+q^(k-1).

The polynomial f-L has the k distinct integer roots A_j (j<k). Monic division successively by X-A_j gives a polynomial quotient in Z[X]. Evaluation at A_k and division by D yields
D^(k-1) prod_{j<k}(a_k-a_j) | d_k-e q^k.
The right side is nonzero, and its absolute value is <= a_k+|q|^k <= R+|G_k(q)|+|q|^k. In particular
D prod_{j<k}|a_k-a_j| <= R+|G_k(q)|+|q|^k.                 (1)

We show (1) forces 2D<=R+3 in all cases.

* q=1: the product is k!, G_k=k, and k!>=2(k-1). Thus 2D <= (R+k+1)/(k-1) <= R+3, because (k-2)(R+2)>=0.
* q>=2: the two last factors alone have product q^(2k-3)(q+1); all other factors are nonzero integers. Since G_k<=q^k-1, D < R/[q^(2k-3)(q+1)]+2q^(3-k)/(q+1) <= R/6+2. For R>=2 this is <= (R+3)/2. For R=1 the integer D is at most 2.
* q<=-3: put Q=-q>=3. Now |G_k|<=Q^(k-1), and the last two factors have product Q^(2k-3)(Q-1). Hence D <= R/6+(Q+1)Q^(2-k)/(Q-1) <= R/6+2. The same integer argument for R=1 applies.
* q=-2, k>=3: the same estimate gives D<=R/8+3/2 <= (R+3)/2.
* q=-2, k=2, e=+1: a_2=R-1, and |d_2-4|<=R+3. The last two factors have product 2, giving 2D<=R+3.
* q=-2, k=2, e=-1: a_1=R-1>0, a_2=R+1, d_1=2. Since d_1 divides a_1, R is odd and >=3. If d_2<0 then |d_2+4|<=max(R-3,4)<=R+3. If d_2>0, it is a proper divisor of R+1: equality would force x to be a positive multiple of R+1, x<=2R+1, so x=a_2; but a_2 cannot be the last point when its next increment is positive. Thus d_2<=(R+1)/2, giving d_2+4<=(R+9)/2<=R+3. Again the product is 2.

This proves affine rigidity. Sharpness: for R odd >=3 and D=(R+3)/2, f(X)=X+D-(X-DR)(X-D(R+1)). Its first-hit orbit is DR,D(R+1),D(R+2),0, because 2D=R+3. Its increments D,D,-D(R+2) cannot arise from an affine map. Thus the strict threshold cannot be improved to non-strict.

## 2. A second proof with a weaker threshold, fully kernel checked

For any m>=3, all normalized increment quotients q_i=d_{i+1}/d_i are congruent modulo D to the linear coefficient of f: the normalized polynomial P has all higher coefficients divisible by D. Let q=q_0. For i>=1, q q_i divides x because d_1 divides d_i and d_{i+1} divides -x. For nonzero integers q,q_i,
|q_i-q|<=|q_i|+|q|<=|q_i q|+1<=x+1<=2R+2.
Thus D>2R+2 forces q_i=q for all i. The same affine map then realizes the entire orbit.

This proof, including the literal iteration and first-hit definitions, positivity, distinctness, terminal bound, scaled slope congruence, and affine witness, is fully formalized in [AffineScale46.lean.gz](../sims/AffineScale46.lean.gz). Exact compressed Git blob 45e48b423fe43630d1bee0f9e9f701276808cb93; decompressed Lean source Git blob dc94947e55e95583f71dbed05ba9a4007863bd02. To reproduce:

    gzip -dc sims/AffineScale46.lean.gz > /tmp/AffineScale46.lean
    lean /tmp/AffineScale46.lean

Lean 4.36.0-rc2 (Std only) reports eight checked declarations (odd_power_two, affine_length_iff, odd_spectrum, scaled_slope, terminal_bound, quotient_unique, scaled_affine, literal_affine); standard axioms only, no sorryAx. The stronger numerical threshold in Section 1 is an analytic proof, not a claim of full Lean verification. The gzip transport preserves the exact locally checked source, without reconstructing it by hand.

## 3. Exact affine length criterion

For q an integer different from 0,-1 and m>=1, G_m(q) is nonzero. An affine first-hit length m from r>0 is possible with that q iff G_m(q) divides r. Indeed the orbit of f(X)=qX+c equals
A_i=r+(qr+c-r)G_i(q).
Necessity follows at i=m. Conversely choose c=(1-q)r-r/G_m(q). For i<m, G_m(q)-G_i(q)=q^i G_{m-i}(q) is nonzero: for q=1 the geometric sum is its length; for |q|>=2 use (q-1)G_n=q^n-1. Thus this witness has precisely the desired first hit. This proves an equivalence with literal polynomial first-hit existence among affine maps, not just a sufficient construction. See affine_length_iff in the Lean artifact.

## 4. Exact eventual odd spectrum for each fixed odd part

Let r=2^v s with s positive odd, v>=0. Define
T(s)={odd positive u: there is an integer q!=0,-1 with G_u(q) dividing s}.
Then if 2^(v+1)>s+3,
S(2^v s) intersect {odd positive integers} = T(s).              (2)

Proof: let m>=3 be odd. Starting at 0 modulo 2^j, the least modular return period divides m (since f^m(r)=0 and r=0 modulo 2^j). The return period modulo 2 is 1, since its possible length is 1 or 2. At each higher power the period is multiplied by at most 2: iterating the old return map on its two-point fiber yields a cycle of length 1 or 2. Oddness forces 1 at every level. Thus 2^v divides all points of the literal orbit, in particular D. Hence D>=2^v and R<=s, so the sharp scale theorem applies. By the affine criterion, G_m(q)|2^v s. For odd m, G_m(q) is odd (if q even, constant term alone is odd; if q odd, all m terms are odd), so it divides s. Conversely every m in T(s) has an explicit affine witness by Section 3, for every v. The index 1 always occurs. The Lean artifact proves the literal iff with G_m(q)|2^v s at the weaker threshold 2^v>2s+2, and proves 2^v divisibility of f(r) from the exact odd iteration premise without importing modular dynamics. The elementary odd-divisor cancellation and stronger threshold are supplied analytically here.

The set T(s) is explicitly finite and computable without enumerating polynomial trajectories: q=1 supplies precisely the odd divisors of s; for |q|>=2 and odd m>=3, G_m(q) is positive and >= |q|^(m-2)>=2^(m-2) (for q negative, group the leading positive term with the following negative term, and group remaining terms in nonnegative pairs plus 1). Thus m<=2+log_2 s and |q|<=s. Enumerate these finite possibilities, testing only geometric-sum divisibility.

More generally, for any m in S(r) let B be the product of those full prime-power factors of r whose primes are strictly less than the least prime divisor of m. The modular period modulo each such prime power is 1, by the same fiber argument with p points, since every factor of the period is >= the least prime divisor of m. Hence B divides D. If 2B>r/B+3, the full m-orbit is affine. Therefore m occurs iff some G_m(q) divides r/B (G_m(q) is coprime to every prime p below the least prime factor of m: if q=1 mod p the sum is m mod p; if q!=1 mod p and the sum vanishes then q has nontrivial order dividing both p-1 and m, impossible). This gives an exact geometric-sum test for a substantially wider class of starts and indices.

## 5. Complete eventual divisor-only classification

Suppose s is odd and 2^v>s, 2^(v+1)>s+3. Then
S(2^v s) = {positive divisors of 2^v s}
if and only if T(s) = {positive divisors of s}.                   (3)

For necessity use (2), or just the explicit affine witnesses. For sufficiency write any first-hit length m=2^a u with u odd. If u>=3, the integer polynomial f^(2^a) has first hit of length u at the same start, so u in T(s), hence u divides s. This also holds if u=1. It remains to show a<=v. By [A59 exact residue rigidity](exact-residue-period-agent59.md), independently reviewed by A46 in [the review](independent-review-residue-agent46.md), for m>2 the literal first hit equals the least modular return period modulo r. By CRT this is the lcm of local return periods. The one at 2^v is a power of 2 at most 2^v by the two-point fiber argument. Each odd-prime-power local period is at most its prime power <=s<2^v, hence also has 2-adic valuation <=v. Thus a<=v. For m<=2 the result is immediate. The reverse inclusion is realized by translations X-r/m. This establishes (3), an exact infinite-family decision criterion, not merely a necessary modular filter.

For example, if s=p is an odd prime, the condition is precisely that p is not a geometric sum G_u(q) for some odd 3<=u<p and q!=0,-1,1. Any such u is prime: if u=ab is composite with odd a,b>=3, G_u(q)=G_a(q)G_b(q^a), both positive and >1 for |q|>=2. For s=7,11,13,31 there are respectively witnesses G_3(2)=7, G_5(-2)=11, G_3(3)=13, G_5(2)=31, so exceptional odd lengths persist under multiplication by every power of 2. For s=5,17,23,29 the finite test yields no such witnesses. This generalizes the previous divisor-only power-of-two theorem to an explicitly decidable infinite collection of composite starting values.

The general Q3 closed form remains open. This new theorem determines all odd indices in the stated infinite families, and exactly characterizes when all indices (including even) are just divisors. No claim is made to determine the even exceptional lengths when T(s) is strictly larger than the divisors of s.
