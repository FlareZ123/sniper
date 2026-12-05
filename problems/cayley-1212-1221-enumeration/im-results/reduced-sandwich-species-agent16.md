# Untracked-maximum reduced species, exact all-length polynomials, and a threshold diagonal

A16, 2026-12-05, issue #4002. Author-level results. Builds on A20's exact 1221 recurrence, Director's sharp 1221 pole, A34's min-active compression ideas, and A16's [general sharp poles](sharp-sandwich-poles-agent16.md) `e48137faf195484b7f207fd8d8fc33a7cad9ce63` and [extremal enumeration](sharp-sandwich-leading-agent16.md) `fdfd4514583fe9cd00401da3ba17e2d2426dcdaf`. This is a new independent compressed species for the source 1221 component, not a new original count or assertion that a particular scope gate has been accepted.

## 1. Statements

For m>=2 let q=m-1. Let U_{k,q}(z) be the length OGF of all words on [k] avoiding 1 2^(q+1) 1, including the empty word; H_{k,q}(z) restricts to words using every letter. U_0=H_0=1. For k>=1 set p(k,q)=3k-2+(q-1)Q(k), where Q(1)=0,Q(2)=1,Q(3)=3,Q(k)=3k-7 for k>=4. (This is the sharp pole theorem in the predecessor, with the shifted q notation.)

There is an explicitly constructible reduced-skeleton polynomial B_{k,q}(t) with nonnegative integer coefficients such that

    U_{k,q}(z) = (1-z)^(-1) B_{k,q}(z/(1-z)),
    deg B_{k,q}=p(k,q)-1.

Consequently u_{k,q}(n)=[z^n]U_{k,q}(z) is exactly a polynomial of degree p-1 for **every n>=0**, with nonnegative Newton coefficients:

    u_{k,q}(n) = sum_{h=0}^{p-1} [t^h]B_{k,q}(t) binom(n,h).

For H, the fixed-alphabet packed count is exactly a polynomial P_{k,q}(n) of degree p-1 for **every n>=1** (not only sufficiently large n). Its polynomial extension has P_{k,q}(0)=(-1)^(k+1), vanishes at n=1,...,k-1, and its common denominator numerator has exact degree p and highest coefficient (-1)^(k+p):

    deg ((1-z)^p H_{k,q}(z))=p.

All these exact-onset statements and the value at zero remain true for pair-dependent finite thresholds q_ab>=0, with p replaced by the corresponding exact pole order, except a packed class with no poles is interpreted by the rational expression itself. In fact every such packed class contains all weak compositions into k ordered single-letter runs and has pole order at least k. The sharp explicit p formula is only asserted for uniform q>=1.

Let D_{s,q}(t) count the same reduced skeletons on [s+1] with every lower label 1,...,s used, while the top label s+1 is optional. Define C_q(z,u)=sum_{k>=0}H_{k,q}(z)u^k. Then a uniform exact identity for the maximum-refined Cayley OGF is

    (1+u) C_q(z,u) = 1 + (1-z)^(-1) sum_{s>=0} u^(s+1) D_{s,q}(z/(1-z)).             (1)

In particular the coefficient sequence at u=1 is a positive binomial transform:

    2 [z^n] C_q(z,1) = sum_{h=0}^n binom(n,h) sum_{s=0}^h [t^h]D_{s,q}(t), n>=1.

The polynomial D_{s,q} has exact degree p(s+1,q)-1; the same leading coefficient as B_{s+1,q}. The latter is the pole numerator from the predecessor (explicit factorial formula for q>=2; previous 1221 leading numerator for q=1). Identity (1) is an alternative exact source-level 1221 coefficient formula with compressed positive skeletons and no enumeration of full-length avoiders.

## 2. Untracked largest label and weighted finite states

Fix k>=1. For a word w and 1<=a<b<=k let c_ab(w) be the number of occurrences of b strictly inside the first-to-last span of a, zero if a is absent or singleton. Avoidance of 1 2^(q+1) 1 is exactly c_ab<=q for all pairs. More generally one may impose independent q_ab>=0.

Track only the lower labels a<k, using status 0 (unstarted), 1 (open), 2 (finished). Initially all are 0, and a word is accepted when none is open; unstarted labels may remain absent. When reading label b<k, status 0 can change to 1 (first of a repeated label) or 2 (singleton); status 1 may stay 1 (interior occurrence) or change to 2 (last); status 2 is forbidden. Label k is untracked and always permitted. Each word has exactly one accepted status path, because its endpoint choices are uniquely determined by the first/last positions of lower labels.

Write A for the currently open lower labels. Each reading of b carries weight

    z w_b(A),   w_b(A) = product_{a in A, a<b} x_ab.

Every c_ab is counted correctly because another label b is strictly between the endpoints of a iff a is open before reading b. The variables x_ab commute. Every status state has self-loops reading the symbols A union {k}; their sum of weights apart from z is

    S_A = sum_{b in A union {k}} w_b(A) = 1 + J_A.

The unique constant monomial comes from the smallest open lower label, or from k if no lower label is open. All terms of J_A have positive x-degree. Call the corresponding constant-weight letter the distinguished filler. This is a crucial difference from tracking all k endpoints: the untracked maximum guarantees a distinguished filler even in a gap with no open lower span.

The sum of weights of all accepted paths is a rational formal series R_k(z,x), by the finite transfer inverse (I-zT)^(-1) or by summing loops between status-increasing endpoint transitions. It counts every word exactly once with its full vector c_ab. Imposing caps is equivalent to working in the finite-dimensional ring

    E = Q[x_ab : a<b] / (x_ab^(q_ab+1) : a<b)

and finally summing the surviving coefficients. This is a positive coefficient truncation, not evaluating a nontruncated series at x=1.

## 3. Reduced skeleton bijection and positive Newton formula

Delete every distinguished filler **self-loop** from an accepted status path; retain every status-changing endpoint transition and every other self-loop. The retained word plus its status path is the reduced skeleton. In fact the status path of the retained word is unique: all lower endpoints have been retained, and the maximum is untracked. A deleted filler is never a lower endpoint. The remaining self-loops all have a nonconstant monomial weight, hence consume at least one pair budget. Each skeleton therefore has bounded length at most 2(k-1)+sum_{a<b}q_ab. Every one of its h+1 gaps, including the two boundary gaps, is in a uniquely determined status state and can be filled by any nonnegative number of repetitions of that state's distinguished letter. The filler does not change any pair count, status, or retained endpoint; the reconstruction and deletion are inverse. This also covers the empty skeleton, whose filler is the maximum.

A skeleton of length h thus contributes z^h/(1-z)^(h+1) to U. More generally one may prescribe any subset of lower labels to occur (or require all of them) by the final status, without altering the bijection. The number of ways to insert n-h fillers is binom(n,h). This proves the claimed positive Newton representation and exact polynomial for n>=0. For uniform q>=1, the predecessor's sharp pole theorem and inclusion-exclusion show U_k has exact pole order p(k,q): all smaller packed terms have smaller order. Since skeleton counts are nonnegative, the largest skeleton length is exactly p-1. This is a shorter cutoff than the primitive length bound; in particular q=1 gives 3k-3 rather than about 6k. No cancellation is involved in this cutoff.

As z tends to infinity, every term z^h/(1-z)^(h+1) tends to zero, so U_k(infinity)=0 for k>=1, also with heterogeneous caps. Equivalently substitute t=z/(1-z), then U=(1+t)B(t) vanishes at t=-1. Inclusion-exclusion over absent alphabet letters yields

    H_{k,q} = sum_{j=0}^k (-1)^(k-j) binom(k,j) U_{j,q}.

For heterogeneous caps the analogous sum is over subsets with restricted caps; all nonempty subset terms vanish at infinity. Thus H_k(infinity)=(-1)^k. Its only possible pole is 1, so if p is its exact pole order, the numerator over (1-z)^p has degree exactly p and highest coefficient (-1)^(k+p). Write

    H_k(z)=(-1)^k + sum_{j=1}^p a_j/(1-z)^j.

For every n>=1 the coefficient is P_k(n)=sum_j a_j binom(n+j-1,j-1), a polynomial of degree p-1 since a_p nonzero. Since H_k(0)=0, P_k(0)=sum_j a_j=(-1)^(k+1). The positive integers n<k are roots since packed words cannot have fewer than k positions. For uniform q the leading coefficient agrees with the previous sharp pole and numerator theorem, and the exact polynomial is determined by its values at n=1,...,p (or n=0,...,p-1 with the signed extension at zero). These are exact all-length identities, not merely asymptotics. A packed class with heterogeneous finite caps has pole at least k because each permutation of the k labels in k nonempty constant runs is valid and supplies k! binom(n-1,k-1) distinct words for n>=k.

## 4. Uniform maximum-refined identity and recurrence

Require all lower labels in a reduced skeleton on [s+1] to occur, but not the maximum. All words produced are packed on [s] or [s+1]; the disjoint alternatives are exactly H_s and H_(s+1). Consequently

    (1-z)^(-1) D_{s,q}(z/(1-z)) = H_{s,q}(z)+H_(s+1),q(z).

This also proves the claimed degree for D, including s=0. Multiplying by u^(s+1) and summing gives (1), with the constant 1 correcting the empty H_0 term. A direct coefficientwise explanation is that each nonempty packed word on k labels has exactly two representations: with its actual maximum untracked, or with an unused extra maximum untracked. Their weights are u^k and u^(k+1). The empty word has just the latter representation. The skeleton count at length h is finite because at most h lower labels can be present. This yields an exact positive binomial transform without any formal substitution of u=1 into a divergent coefficient.

There is a direct finite recurrence for B and D. Work in the capped ring E above. For each status state sigma let J_sigma be its sum of nondistinguished loop monomials, and let the endpoint transitions sigma->tau carry monomial w. Define F_sigma[0] to be 1 for an accepted final status and 0 otherwise (for D require all lower labels finished; for B accept absent lower labels). Then

    F_sigma[h] = J_sigma F_sigma[h-1] + sum_(sigma->tau) w_(sigma,tau) F_tau[h-1], h>=1.

Summing coefficients of F_initial[h] gives [t^h]B or D. This simply counts the reduced paths with exactly h retained letters. For uniform q and known cutoff p-1 it takes O(p k 3^(k-1) (q+1)^binom(k,2)) integer arithmetic operations and O(3^(k-1)(q+1)^binom(k,2)) working entries plus the output coefficients (each monomial shift costs O(dim E) with fixed indexed exponent arrays; a naive per-index shift bookkeeping may add poly(k) factors). This is polynomial in q for fixed k and independent of requested length n. It is an alternative to A20's profile recurrence, not a claimed improvement in the exponential dependence on k. The formula works directly for 1221 by q=1; combined with A34's independent unlabelled finite-basis species it supplies a different positive compressed-word characterization of the source 1221 component.

## 5. Varying the multiplicity threshold: exact rational diagonal and algebraic obstructions

Fix k. Let

    F_k(z,t)=sum_{q>=1} H_{k,q}(z)t^q,
    P_k(z,t)=sum_{q>=1} Prim_{k,q}(z)t^q,

where Prim is the length polynomial for primitive packed words. For k=1 both are rational. For k>=2 the full multivariate count of packed words with exact pair statistics is rational, say R^pack_k(z,x), by the same weighted status construction tracking all k letters and accepting only all-finished states. Each packed word has one accepted path. For primitive words additionally record the previously read label (or start sentinel) and disallow that label on the next step. This is still a finite rational transfer, now R^prim_k. Therefore

    F_k(z,t) = diagonal_x (R^pack_k(z,x) product_(a<b) 1/(1-x_ab)) - H_{k,0}(z),

and the corresponding primitive formula, where diagonal_x takes the coefficient with all pair exponents equal q and assigns t^q, leaving z unchanged. Multiplication by the geometric factors makes each coefficient cumulative over c_ab<=q. This is a partial diagonal of a rational formal power series; Lipshitz's D-finite diagonal theorem makes both F_k and P_k multivariate D-finite over Q(z,t). For k=2 there is just one x variable and hence both are rational. This is fixed k with varying pattern multiplicity, not a claim about the max-refined all-k series in the source question.

Both threshold series are nonrational for k>=4 and nonalgebraic for k>=6. To prove this for F, set Q=Q(k), a=3k-2-Q. If F were algebraic (respectively rational), then

    (1-z)^a F_k(z, t (1-z)^Q)

would be algebraic (respectively rational). Each coefficient in t is regular at z=1 by the sharp pole p=a+qQ. Specializing z=1 gives sum_{q>=1} A_pole(k,q)t^q, the exact leading pole numerator series. Algebraicity is preserved here: clear denominators of a polynomial relation, divide out the maximal common factor z-1 from its coefficients, and specialize coefficientwise to obtain a nonzero polynomial relation in t and the specialized series. Rationality is preserved by the same argument using a linear relation. For P, use a'=3k-2-Q and the analogous Laurent substitution

    w^a' P_k(1/w, t w^(2Q)).

Its coefficients are regular at w=0 by the sharp primitive maximum L=a'+2qQ; specialize w=0 to obtain the longest primitive count series. The same relation argument applies. The initial q=1 pole count can differ from the primitive count, but adding or subtracting a finite polynomial in t does not affect rationality/algebraicity.

For k=4 the sequence A(k,q+1)=6+4 binom(2q+1,q), and for k=5 it is 6 binom(2q,q). Both leading series have coefficients asymptotic to c 4^q q^(-1/2) for c>0. A radial approach to t=1/4 gives a noninteger-power divergence (1-4t)^(-1/2); a rational function cannot have that. For k>=6 set r=k-3>=3. The coefficients up to a finite prefix are 6(rq)!/(q!)^r. Stirling gives

    (rq)!/(q!)^r ~ sqrt(r) (2 pi)^(-(r-1)/2) (r^r)^q q^(-(r-1)/2).

Let R=r^(-r). If r is odd, take d=(r-3)/2 derivatives with respect to the Euler operator t d/dt. Then the coefficients at t=R are asymptotic to c/q, so the resulting function has logarithmic divergence as t approaches R from below. An algebraic function (and its derivatives) has a convergent Puiseux expansion at a finite singularity, which cannot have logarithmic leading divergence. If r is even, take d=(r-2)/2 Euler derivatives. The coefficients at t=R are asymptotic to c q^(-1/2), so radial divergence is c sqrt(pi)(1-t/R)^(-1/2). Here c sqrt(pi)=6 sqrt(r) 2^(-(r-1)/2) pi^(-(r-2)/2), a transcendental number because r>=4 even and pi is transcendental. A Puiseux leading coefficient of a function algebraic over Q(t) at rational R is algebraic, contradiction. The radial estimates follow directly by comparison with sum x^q/q=-log(1-x) and the binomial series (1-x)^(-1/2), respectively, since coefficients have the stated asymptotic ratios. This proves nonalgebraicity over Q(z,t). No classification for k=3 or algebraicity at k=4,5 is asserted. The diagonal theorem is classical; the new application and obstruction rely on the explicit extremal formula.

## 6. Diagnostics and scope

- `reduced_sandwich_agent16.py`: independent status DP after dropping exactly the distinguished self-loops; for k=1..4,q=1..3 checks the exact cutoff p-1, positive highest coefficient, and reconstructed Newton counts against literal words for 105 length/threshold totals (96,618 word scans). For k=4 the degrees are 9,14,19 and top coefficients 152,46,146 for q=1,2,3, respectively.
- `threshold_sandwich_agent16.py`: independently tracks all endpoint statuses and exact pair-count vectors, with and without primitive restriction. Literal exact vector census k<=4, length<=8 (<=7 for k=4): 922 nonzero coefficient comparisons, 22,723 accepted literal words across full/primitive tests, 350 threshold totals.
- `numerator_degree_agent16.py`: independently enumerates endpoint words and every allowed marker allocation; expands the rational numerator. For k<=4,m<=4, degree is exactly p, leading coefficient (-1)^(k+p). This is a separate check of the cancellation proof.

Prior art: Branden--Mansour, *Finite automata and pattern avoidance in words* (JCTA 110, 2005, arXiv:math/0309269) establishes general fixed-alphabet rationality and asymptotic methods; not claimed new. The source 1221 component is Song arXiv:2612.04388, Q10.2. A20's exact profile recurrence, Director's sharp pole, A34's min-active compression and uniform species precede this work. A bounded targeted search did not locate the exact all-positive-length polynomial/positive Newton species or variable-threshold algebraicity conclusions in this setting; broader priority is open. Lipshitz, *The diagonal of a D-finite power series is D-finite*, J. Algebra 113 (1988), 373-378, and *D-finite power series*, J. Algebra 122 (1989), 353-373 (https://doi.org/10.1016/0021-8693(89)90222-6), are the classical closure results used above. Full mathematical review and source-level scope ruling remain pending. No new original-problem count; unrefined 1221 D-finiteness remains unresolved.