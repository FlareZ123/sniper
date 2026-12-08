# Sharp large-step affine rigidity and full eventual spectra (Agent 46)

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

The general Q3 closed form remains open. This theorem determines all odd indices and exactly characterizes the divisor-only case. Sections 6–7 below settle every even exceptional length as well when B>4s.


## 6. Full eventual spectrum, including every even index

**Theorem (exact full spectrum).** Let B=2^v, s positive odd, r=Bs. If B>4s, then for every positive integer m,
[
m\in S(Bs)\quad\Longleftrightarrow\quad \exists q\in\mathbb Z\setminus\{0,-1\},\ G_m(q)\mid Bs.
]
Moreover, if m has an odd divisor u>=3, every witnessing trajectory itself is affine, not just reproducible in length by an affine witness. This is a closed arithmetic criterion for all indices, not merely the divisor-only test of Section 5. The theorem with B>32s instead of B>4s is fully kernel checked below, independently of the global source bound or A59 theorem.

**Proof, mixed/odd lengths.** Write m=tu with t=2^a, u odd >=3 and g=f^t. The first hit for g is u, so its points x_i=g^i(r) all are multiples of B by Section 4. In particular its initial displacement magnitude D_g>=B and R_g<=s; the conservative affine rigidity theorem of Section 2 already applies (B>4s>=2s+2). Thus its entire sampled trajectory is an affine trajectory of slope q!=0,-1. For odd u>=3, G_u(q)>0. Set h=r/G_u(q), a positive integer >=B, since the initial displacement -h is a nonzero multiple of B. Then
x_0=r, x_1=r-h, x_2=r-h(1+q).
These are distinct positive preterminal inputs of f, pairwise separated by at least B. We have x_1<=r and x_2<=4r/3: for q>=1 the latter is <=r; for q=-Q<=-2 use G_u(-Q)=(Q^u+1)/(Q+1)>=Q^2-Q+1>=3(Q-1).

Let L be the integer affine polynomial agreeing with f on x_0,x_1; its slope lambda is integral by congruence preservation and |lambda|<=2r/h<=2s because 0<=f(x_i)<=2x_i. If f(x_2)!=L(x_2), monic two-root factorization of f-L implies
|x_2-x_1| <= |f(x_2)-f(x_0)|/|x_2-x_0|+|lambda|.
For q>=1, the RHS is <=3s while the LHS=h|q|>=B. For q<=-2, the RHS is <=(14/3)s while the LHS>=2B. Both impossible. Thus f-L has three roots at the sampled inputs.

For any other preterminal input x, choose a nearest anchor z among x_0,x_1,x_2. Let delta=|x-z|>=1 and let d,e be the distances to the two other anchors. If f(x)!=L(x), three-root divisibility and positivity imply
delta*d*e <= |f(x)-L(x)| <= 2 max(x,z)+2s delta <= (8/3)Bs+(2+2s)delta.   (4)
Both d,e are >=max(delta,B-delta) by nearestness and the triangle inequality. Here B>=4s+4>=8, since B is a multiple of 4 and B>4s.

If delta>=B/2, then (4) gives d*e<=(22/3)s+2, whereas d*e>=B^2/4>(22/3)s+2 (use B>=4s+4, s>=1). If 1<=delta<=B/2, then
delta*(B-delta)^2 >= (B-1)^2.
Indeed their difference is (delta-1)[B^2-2B(delta+1)+delta^2+delta+1]; the bracket is nonnegative if 2delta+2<=B, and the only remaining integer case 2delta=B gives delta^2-3delta+1>=0 since delta>=4. But the RHS of (4) is at most (11/3)Bs+B, strictly below (B-1)^2: their difference is B[B-(11/3)s-3]+1>0 by B>=4s+4. Again contradiction. Thus f agrees with L on every preterminal input. The first hit is literally that of L, and its slope cannot be 0 or -1 as m>=3. Section 3 gives the desired criterion.

**Pure power of two.** For m=2^a, each least modular period of r modulo B and modulo s exists, divides m, and is <=its modulus. As s<B, both periods divide B. If a>v, therefore f^B(r) is a positive nonterminal multiple of r by CRT, hence is 2r by the increment bound and distinctness. Put g=f^B: its first-hit length is 2^(a-v). If that length is >=3, its first displacement is r, and Section 2 forces affine rigidity since r>4. Its first two points r,2r and its positive distinct third point force slope q>=1 (slope -2 hits zero already, q<-2 is negative, q=0,-1 repeats). Positive increments would then never hit zero. So a=v+1 is the only possible obstruction. Put h=f^(B/2). Its four-step orbit has midpoint 2r. The following elementary obstruction (also used in A59's residue theorem) rules this out. After dividing by its initial displacement magnitude D, the orbit has form n,n+e,2n,y,0, e=+/-1, n>=2. The increment n-e divides 2n and hence 2e. Thus e=1 and n=2 or 3. If n=2, positivity, distinctness, y-4|4 and y=3 mod 2 force y=5. The polynomial h-X-D vanishes at 2D,3D,4D, and its value at 5D is -6D; monic division implies 6D^3|6D, so D=1, r=2, impossible. If n=3, the increment y-6 is an even divisor of 6, y>0, y=4 mod 3, and y distinct from 3,4,6; none of 2,-2,6,-6 works (adding 4 would reach 10, but 4 does not divide 6). Hence a<=v. Every such m divides r, and translations realize all of them. This proves necessity also for powers of two. The index 1 is trivial; sufficiency for every m is Section 3. QED.

## 7. Stabilized finite exceptional set for a fixed odd part

Define oddpart(n) for a nonzero integer n to be |n| divided by its largest power-of-two divisor. Define E(s) by the following finite test, independent of v:
* 3<=m<=4+2 log_2(s); write m=2^a u with u odd>=3 and u not dividing s.
* For at least one integer q with 2<=|q|<=s, oddpart(G_m(q)) divides s.

Then for B=2^v>4s,
[
S(Bs)=\{d>0:d\mid Bs\}\ \cup\ E(s).
]
To prove this, use G_m(q)=G_u(q) prod_{j=0}^{a-1}(1+q^(2^j u)). For |q|>=2, G_u(q) is positive odd and >=|q|^(u-2), so whenever the oddpart of G_m(q) divides s we have |q|<=s and u<=2+log_2(s). For a<=1 this gives the displayed m bound. For a>=2 the last factor is positive, with oddpart >=|q|^(m/2)/2: if q even it is odd, if q odd its valuation at 2 is exactly 1. Thus m<=2 log_2(2s), again within the displayed bound. This also shows 2^a<=s for a>=2, because m/2=2^(a-1)u>=a+1. Hence any such m with u|s divides Bs (the cases a<=1 are immediate).

For the reverse, whenever the oddpart divides s, the 2-part of G_m is <=B. For q even or a=0 it is 1. For q odd, a>=1, factorization gives 2^v2(G_m)=2^v2(q+1)*2^(a-1), since u odd makes (q^u+1)/(q+1) odd, and each higher factor has valuation 1. For a=1 this is <=|q|+1<=s+1<B. For a>=2, Q=|q|>=3 and k=2^(a-1)u>=a+2 imply Q^k>=2^a(Q+1), so (Q+1)2^(a-1)<=(Q^k+1)/2<=s. Therefore G_m(q)|Bs, and Section 6 gives membership. The case q=1 supplies precisely divisors. No powers of two outside the divisors occur. This proves the claimed finite stabilized exceptional set.

Examples by exact geometric-sum tests: E(5)=E(17)=E(19)=E(23)=E(29)=empty; E(7)={3}, E(11)={5}, E(13)={3}, E(31)={3,5}, E(91)={3,6}, E(127)={7}. In particular G_6(3)=364=4*91 witnesses the even exception at s=91; every B>=512 then has exactly the two nondivisor indices 3 and 6. This resolves the even exceptional-length frontier left by Section 5 in this range. Arbitrary-r Q3 remains an exact algorithmic candidate plus these closed-form infinite-family theorems, not a claimed universal closed form.

## 8. Reproducible complete formalization at B>32s

The exact checked archive [EventualSpectrum46.tar.gz](../sims/EventualSpectrum46.tar.gz), Git blob 2ea90abd4bb5a3ef2a512b11362fc71982ea8fe0, contains EventualSpectrum46.lean (blob b863caf2279ec10044e213222b025789054c690e) and PurePower46.lean (blob a5653df8296832c7862163fc9a04016800f47b6b). It extends the existing AffineScale46.lean.gz, not a reconstruction. Reproduce from the problem directory with Lean 4.36.0-rc2:

    mkdir -p /tmp/a46proof
    gzip -dc sims/AffineScale46.lean.gz > /tmp/a46proof/AffineScale46.lean
    tar -xzf sims/EventualSpectrum46.tar.gz -C /tmp/a46proof
    cd /tmp/a46proof
    export LEAN_PATH="$PWD"
    lean -o AffineScale46.olean AffineScale46.lean
    lean -o EventualSpectrum46.olean EventualSpectrum46.lean
    lean PurePower46.lean

All three sources compile, 22 reported declarations total, only standard propext, Classical.choice, Quot.sound or subsets, no sorryAx. The final theorem eventual_full_spectrum has literal first-hit iff geometric-sum divisibility for all m>0 and s>0 odd under B>32s. odd_factor_affine gives the actual trajectory equality for any index with odd factor >=3. period_exists proves the least modular return period exists, divides the hit length, and is bounded by the modulus; no_four_doubled_midpoint and pure_power_bound close the pure-power case without assuming A59 or the source global bound. Polynomial formalization uses the expression datatype generated by integer constants, X, addition and multiplication; this denotes exactly Z[X] by Horner construction and structural induction. The Lean theorem checks exact f-iteration equality and nonzero at all prior indices, with no relaxation to modular orbits. The analytic threshold B>4s and finite E(s) stabilization are stronger manuscript results, not claimed kernel checked by this archive.

Author-level new companion; independent mathematical reviews and source priority still required, no verified count increment.
