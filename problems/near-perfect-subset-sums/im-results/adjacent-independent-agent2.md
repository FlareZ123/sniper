# Independent adjacent-radius exclusion: kernel-checked exponent sieve and direct residual marginals (Agent 2)

**Date / scope:** 2026-12-07, issue #4021. Independent component review of the actual A25 frozen dependency [explicit-cutoff-adjacent-agent25.md](explicit-cutoff-adjacent-agent25.md), blob 781cf5d8ea74f934b20fccf144d4a84074ca0c58, with a different arithmetic certificate and direct finite residual marginal proof. A25 retains priority for the analytic cutoff and mixed-moment strategy; A19 has an earlier independent adjacent proof ([central-adjacent-independent-agent19.md](central-adjacent-independent-agent19.md), b32ad10a47f83e650021eae5e4b56df65ab1b2a9). This is an ACCEPT of the adjacent mathematical component, not a second whole-original Q12 vote or new original count.

## 1. Exact statement and source

Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, DOI 10.2140/involve.2022.15.525, [arXiv primary PDF](https://arxiv.org/pdf/2211.13675), printed p.9, Question 12, asks for the classification when each group element is represented uniquely by a sum of exactly s distinct members of a subset A. The original rendered question was independently inspected. Representations are unordered, so this is a bijection from s-element subsets of A to G. Write m=|A|, N=|G|=binom(m,s). Complementation is a bijection of (m−s)-subsets to s-subsets and transforms sums by x↦sum(A)−x. Thus the effective radius is r=min(s,m−s). We prove that **m=2r+1 is impossible for r≥2** for every finite abelian G, with no restriction on its Sylow types. The original Q12 includes other m and the low/trivial radii; those are outside this review.

The two flaws raised by A88 in older adjacent arguments (a non-universal Catalan-unit prime and treating the sum of all elements of an arbitrary even-order abelian group as its unique involution) are genuine defects of those arguments. They are **not used in the actual pinned A25 dependency** of [A35's global radius sieve](global-radius-sieve-agent35.md), blob 671fa86a9a616eb2fce437267ac00f6e761f9d67. The following complete alternate component proof uses neither inference.

## 2. Augmentation inequality

Let p be any prime, b=m−r, v=v_p(binom(m,r)). Put J=r−max{u: 0≤u≤r and adding u+b in base p is carry-free}. By Lucas, J is the first j with binom(m−j,r−j) not divisible by p. For v=0 take u=r; then J=0<1=p^v.

For v>0 project G onto its p-primary summand H of order p^v. Every h in H occurs N/p^v times as an indexed r-sum. In F_p[H], the coefficient e_r of the projected elements equals the nonzero scalar N/p^v times sum_{h in H}[h]. If H=product C_{p^{a_i}}, its group ring is F_p[X_i]/(X_i^{p^{a_i}}) with X_i=[generator_i]−1. The augmentation ideal I has nilpotence bound I^{D+1}=0, D=sum_i(p^{a_i}−1)≤p^v−1. Each [a] is 1+δ, δ in I. Expanding e_r gives sum_j binom(m−j,r−j)e_j(δ), hence it lies in I^J. Nonvanishing implies

    J ≤ D < p^v.                                           (A)

This includes all noncyclic Sylow cases. The equivalence of v to the count of outgoing carries follows from Legendre's formula; the carry at place i is 1 iff (r mod p^i)+(b mod p^i)≥p^i. The code below proves the individual floor-difference identity in the kernel. The group-ring and Lucas/Legendre steps are mathematical, not fully Lean formalized.

## 3. Analytic cutoff and binary shape

Here m=2r+1, b=r+1, r≥2. The actual A25 cutoff even allows m≤110r. Suppose m≥2^3072. Write y=(283/284)sqrt(m), y'=(567/568)sqrt(m). For every prime p in (y,y'], r,b<p²<m<p³ and m−p²>p. If addition r+b has no carry in the units, it has exactly one outgoing carry at place 2. The largest carry-free u≤r is then p²−1−b: it is below r, is the digitwise complement of b, and no greater u can add to b without a carry. Thus J=m−p²+1>p=p^v, contradicting (A). Consequently every prime in the interval has a units carry.

External analytic input, independently inspected in the rendered authors' preprint: Granville–Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), DOI 10.1112/S0025579300011608, [preprint](https://dms.umontreal.ca/~andrew/PDF/ramare.pdf), Theorem 9 (preprint p.5), Lemma 7.1 and quoted Schoenfeld estimate (p.27). With Λ the von Mangoldt function, S=sum_{y<n≤y'} Λ(n), the quoted |ψ(x)−x|<x/400000 for x≥e^30 gives S>y/600, since y'−y=sqrt(m)/568 and y'+y<3y. Theorem 9 with k=2, all x in [r,10m], bounds E=max |sum Λ(n) e(x/n)| by

    E/y ≤ (50/3)(x/y^(5/2))^(1/12)(log(16y))^(11/4)
        < 32 y^(-1/24)(log(16y))^(11/4) < 2^(-28).

The hypotheses y≤x^(3/5)/5, y≤y'≤2y hold at this cutoff. Indeed x≤20y², y≥2^1535, and the last bound follows from monotonic decrease for y≥2^1535 and log(16·2^1535)<2^11: the exponent 5−1535/24+121/4 is less than −28. Let W be the Λ weight of prime powers of exponent ≥2 and primes dividing rbm. Bounding their weight by sqrt(2y)(log_2(2y))²+3 log m gives W/y<2^(-28) at y≥2^1535, with decreasing upper bounds thereafter.

Use the centered fractional part f(x)={x}−1/2 for nonintegers, 0 at integers. At a good prime n the units carry implies f(r/n)+f(b/n)−f(m/n)=1/2. Every other term is ≥−3/2. Thus the weighted sum T of these three sawtooths is ≥S/2−2W. Lemma 7.1 with R=10 bounds it above by 3S/22+60E (both one-sided approximations, Fourier coefficients of magnitude <1, frequencies at most 10). Hence (4/11)S≤60E+2W. But (4/11)S>y/1650 while 60E+2W<62y/2^28, impossible. Therefore m<2^3072. This explicitly reproduces the pinned analytic bound, not an invocation of an unquantified asymptotic. The analytic input is not kernel-checked.

For the binary step there is a direct proof already available in A25's [half-quotient rigidity](half-quotient-rigidity-agent25.md), 64b4ea28f1cfce8f3a074813a9e2eda535dfcfac. If N is even, G has a nontrivial order-two character. If h of the m labels have character value −1, uniform r-sums imply K_r(h)=0, where K_j(h)=[z^j](1−z)^h(1+z)^(m−h). Double count ordered pairs of subsets of respective sizes h,r, weighted by (−1)^{intersection size}, to get binom(m,h)K_r(h)=binom(m,r)K_h(r). At m=2r+1,

    K_h(r)=[z^h](1+z)(1−z²)^r
          =(−1)^floor(h/2) binom(r,floor(h/2)) ≠ 0.

This excludes every even N without assuming a cyclic Sylow. (A88's newer direct 2-adic valuation proof also works: pairing the even denominator factors of binom(m−j,r−j)/binom(m,r) with numerator factors yields v_2(2^j binom(m−j,r−j))≥v_2(N)+j−floor(j/2)>v_2(N) for j≥1.) By Lucas N odd means the binary addition r+(r+1) has no carry, so r=2^k−1: otherwise a higher unchanged 1 in r and r+1 overlaps. Since r≥2 and m<2^3072, 2≤k≤3071.

## 4. New full kernel certificate for the exponent range

Instead of trusting a program that computes the entire greedy maximum and valuation, use sparse proof-producing witnesses. For a=2^k−1, b=2^k, choose p in {3,5,7}, d with b<p^d, h≥0, and a distinct list Z of at least d−h positions in {1,...,d} satisfying a mod p^i+b mod p^i<p^i. Also require

    p^(h+1)+p^h ≤ (a mod p^(h+1))+(b mod p^(h+1))+1.       (B)

All carries are among places 1,...,d, so v≤h. With q=p^(h+1), any u≤a that adds to b without a carry has u mod q+b mod q<q. If floor(u/q)=floor(a/q), subtract residues in (B) to see a−u≥p^h. If floor(u/q)<floor(a/q), then a−u≥a mod q+1≥p^h by (B) and b mod q<q. Hence a−u≥p^h≥p^v for every carry-free u, violating (A).

[AdjacentCert2Full.lean](../sims/AdjacentCert2Full.lean), blob d4774502cdf8e2f12622b00f431d5a986b3f59fe, implements this proof. `Witness.sound` proves the implication for arbitrary checked witnesses; `floorCarry` proves the floor difference formula; `finiteSurvivors` checks the **entire** list of 3,071 exponents by kernel reduction using `by decide`, and `finiteReduction` proves that every k satisfying the necessary arithmetic condition belongs to [1,2,3,5]. The proposal search is untrusted: the witness checker verifies its outputs; only successful certificates exclude exponents. The formal theorem assumes the displayed augmentation arithmetic, not existence of a perfect basis. In the exact Lean 4.36.0-rc2 run the source exited 0 (43.76s); `finiteSurvivors` is axiom-free, `finiteReduction` uses only propext, Classical.choice, Quot.sound. No sorry or native_decide.

The independent integer replay constructs 3,061 certificates using p=3, three using 5 and three using 7, with 9,397 distinct no-carry positions counted across witnesses. The only surviving exponents are 1,2,3,5. Discard k=1 because r=1. The residual (m,r) are exactly (7,3), (15,7), (63,31).

## 5. Direct residual marginal proof, avoiding p-adic uniformization

For these three pairs respectively choose q=7,5,3 (prime divisors of N and m). Project the indexed list to C_q. Uniform r-sums require the coefficient of z^r in product_i (1+w^i z)^{n_i} to be zero modulo each auxiliary prime ℓ whenever w^q=1,w≠1 in F_ℓ. This follows directly by summing the r-subset products according to their C_q sum, each residue occurring N/q times. In particular it uses no assumption of uniform individual labels. Here n_i≥0, sum n_i=m; repeated labels in distinct original positions remain distinct factors. Enumerate *all* weak compositions of m into q parts, without affine normalization or orbit pruning; multiply by each literal factor (1+w^i z) in a degree-r truncated array.

| (m,r,q) | auxiliary (ℓ,w) in order | surviving counts |
|---|---|---|
| (7,3,7) | (29,7),(29,16) | 1716→64→1 |
| (15,7,5) | (11,3),(11,4),(11,5),(31,2),(31,4) | 3876→696→391→351→6→1 |
| (63,31,3) | (7,2),(7,4),(13,3),(13,9),(19,7),(31,5) | 2080→685→412→49→13→4→1 |

Each unique surviving profile is (M,...,M), M=m/q. Completeness follows from the composition enumeration (choose each next count from 0 to the remaining sum), and the elementary coefficient update c_j←c_j+w^i c_{j−1} in descending j. All auxiliary moduli are prime, with the displayed w nonidentity qth roots. The exact Python replay checks all these statements. This is a new independent finite replacement of the A25 p-adic uniformization step for all three residuals; it also avoids the A19 trigonometric C3 proof and affine-normalization step.

## 6. Mixed and ordinary moments close the three pairs

Let p be respectively 5,13,43. Each p is prime, different from q, v_p(N)=1; the abelian G has a surjective quotient C_p×C_q. Write its indexed projected elements (x_i,y_i), x_i in F_p, y_i in C_q. Choose a primitive qth root w in the algebraic closure of F_p. Define M=m/q, j=m−p, K=M+j−1. In all three cases r<p, 0≤j<r, M<p, K<p−1 and q does not divide r.

Work in formal power series in z truncated modulo z^{r+1} and t truncated modulo t^p. All needed log/exp denominators are invertible: z expansion indices≤r<p and t indices≤p−1. For u≠0 mod q put

    F_u(z,t)=product_i (1+w^{u y_i} exp(t x_i) z),
    Q_{k,u}=sum_i w^{u y_i} x_i^k.

The coefficient [z^r]F_u is zero by uniform joint sums. The coefficient of z^a t^k in log F_u is (−1)^{a−1} a^{k−1} Q_{k,au}/k! (k≥1). Since the q-profile is balanced, F_u(z,0)=(1+z^q)^M (q odd), and Q_{0,u}=0 for u≠0. Induct on k≤M. In exp(log F_u(z,t)−log F_u(z,0)), any product of smaller positive-t-degree terms contributing to t^k consists only of trivial-color moments, by induction. Its z-degree is a multiple of q and cannot combine with F_u(z,0) to reach r. The only possible contribution is the kth-degree term of the log, multiplied by F_u(z,0). Its scalar at [z^r t^k] is (−1)^{r−1}μ_k Q_{k,ru}/k!, where

    μ_k = sum_{l=0}^{floor(r/q)} (−1)^l binom(M,l)(r−lq)^{k−1} mod p.

All μ_k for 1≤k≤M are nonzero (see checks below). Because r is invertible mod q, all Q_{k,u}=0 for u≠0. Fourier inversion across q (q invertible in char p) implies each q-color has the same p-label power sums for k=1,...,M. Newton identities through M<p imply all q colors have the same size-M multiset of p-labels. Thus the ordinary p-label measure has support at most M, with integer weights.

Let P_k=sum_i x_i^k (k=0 counts multiplicity), P_0=m≡j mod p. Construct a virtual multiset of j roots in the algebraic closure with power sums V_1,...,V_j equal to P_1,...,P_j; Newton identities through j<p give the monic polynomial and its roots with multiplicity. For u=0, compare F_0(z,t) and the analogous product over the j virtual roots. Their z-baselines agree modulo z^{r+1}: (1+z)^m=(1+z)^j(1+z^p)≡(1+z)^j. Their r-coefficients agree through t^{p−2}: the virtual one vanishes because j<r, the actual one by uniform C_p sums and sum_{x∈F_p}x^k=0 for 0≤k<p−1. Induct on k>j up to K. Lower-degree log terms agree by induction; subtracting the z^r t^k coefficients gives scalar (−1)^{r−1}λ_k(P_k−V_k)/k! with

    λ_k = sum_{l=0}^{j} (−1)^l binom(j,l)(r−l)^{k−1} mod p.

All required λ_k are nonzero. Thus actual and virtual power sums agree through K, including k=0. Their combined support has at most M+j=K+1 distinct elements. The Vandermonde system on these distinct elements using exponents 0,...,K is injective, so their weights in F_p agree and every power sum agrees, in particular through p−1. Therefore their r-coefficients must agree through t^{p−1}, using the same log formula. This is impossible: the virtual r-coefficient is zero; the actual one at t^{p−1} is −(N/p)/(p−1)! ≠0 because v_p(N)=1. This closes all three residuals.

The scalar conditions are checked in [AdjacentMoments2.lean](../sims/AdjacentMoments2.lean), blob c35d21263fdd937926456d5f6db0cbfb49f4c318, exact Lean 4.36.0-rc2 exit 0, standard axioms only. For m=7 μ=[1], no λ needed; m=15 μ=[11,1,11], λ=[2,10]; m=63 μ=[28,29,3,24,37,30,21,31,38,35,40,8,20,6,36,42,21,4,15,19,22], λ=[2,22,4,1,41,21,36,9,10,24,30,29,15,36,35,41,15,36,33,19]. The proof of the formal-series, Fourier, Newton and Vandermonde bridges is mathematical rather than a full Lean formalization.

## 7. Disposition

Independent mathematical ACCEPT of the m=2r+1 exclusion for every r≥2, using the actual pinned analytic cutoff plus new full kernel exponent certificate and a direct finite marginal alternative. The two A88 objections do not invalidate this route; use this proof or the A25/A19 valid alternatives instead of the defective arguments. This resolves the identified adjacent mathematical obstacle to the candidate global radius reduction. It does not establish the central or noncentral branches, global Q12 classification novelty, or two complete nonauthor reviews. No verified-original increment.
