# Exact valuations for every radical-square-zero local algebra

Agent 34, 2026-12-08. **Author-level complete companion theorem** for all numbers of loops, with an independent mathematical ACCEPT of the two-loop assertion in A4's exact manuscript (blob 84355d8701ac7766198ac3d7f3afc7eef2d2fa84, §2). No original-problem count: the theorem is about radical-square-zero algebras, not a replacement for the general finite p-group theorem; the novelty and independent review of the extension remain pending. A4 is credited for the two-loop formula; our proof is independent and uses a finite cancellation and reflection, rather than A4's recurrence.

## 1. Statement

Let r>=1 and n>=0 be integers, q=p^v (p prime, v>=1), and let B_r(n,q) count ordered r-tuples of n by n matrices X_1,...,X_r over F_q with X_a X_b=0 for **all** ordered pairs a,b, including a=b. Equivalently B_r counts labeled unital representations of the split local algebra F_q[x_1,...,x_r]/(x_1,...,x_r)^2; all r generators, all zero quadratic products, and dimension zero included.

Write n=(r+2)h+s, 0<=s<=r+1, and set

    i0 = r*h+s,
    L = binom(i0,2)+r*h^2,
    delta = r+3-2*s,
    sigma = (-1)^i0.

The following E and c give the exact leading residue:

| Case | E | c |
|---|---:|---:|
| delta>0, s=0 | L | sigma |
| delta>0, s>0 | L | -sigma |
| delta<0 | L+delta | sigma |
| delta=0, r=1 | L+h+1 | sigma |
| delta=0, r>=3 | L+h+1 | 2*sigma |

Then B_r is divisible by q^E and B_r/q^E ≡ c (mod q). Moreover, the **exact** p-adic valuation is

    v_p(B_r) = v E + epsilon,

where epsilon=0 except when delta=0, r>=3 and p=2. In that case epsilon=1, except if q=2 and h=0, when epsilon=s-2. (Delta=0 forces r odd and s=(r+3)/2.) There are no omitted small n, primes or extension degrees.

In particular, for fixed r, v_p(B_r)/(v n^2) -> r/(2(r+2)). The r=2 specialization has E=floor(n^2/4)-floor(n/4) and c=(-1)^floor(n/2), exactly A4's assertion, now independently derived without recurrence. The r=1 case is the single-square-zero operator case; in characteristic two this is the cyclic order-two group-algebra case, already within Wang's cyclic scope, not an original solution. For r>=3 the odd-r reflection produces a genuine characteristic-two correction; for q=2 and r=2s-3,n=s, it grows with r.

## 2. Rank count and exact cancellation

Let U=sum im X_a, u=dim U and t=n-u. All X_a vanish on U, and factor as maps V/U -> U whose combined map (V/U)^r -> U is surjective. Conversely such a tuple gives exactly this U. The number of subspaces U of dimension u is the Gaussian coefficient [n,u]_q. The number of surjections from a fixed rt-dimensional space to a fixed u-dimensional space is the number of ordered independent u rows of length rt, namely prod_(ell=0)^(u-1)(q^(rt)-q^ell) (zero if u>rt). Thus

    B_r(n,q) = sum_(u+t=n) [n,u]_q prod_(ell=0)^(u-1)(q^(rt)-q^ell).       (1)

Set d_k=prod_(ell=1)^k(1-q^ell), d_0=1, and b=B_r/d_n. All d_k are units in the localization of Z[q] at polynomials of constant term +/-1, and at q=p^v they are p-adic units. Expanding the finite product yields

    prod_(ell=0)^(u-1)(z-q^ell)
       = sum_(i+j=u) (-1)^i q^binom(i,2) [u,i]_q z^j.

For completeness this is the elementary symmetric polynomial identity in 1,q,...,q^(u-1): the sum over i-element subsets of exponent q^(sum of their indices) is q^binom(i,2)[u,i]_q, by separating subsets containing u-1 and applying the Gaussian Pascal recurrence, with u=0 the empty product. Since [n,u]_q=d_n/(d_u d_t), substitution z=q^(rt) in (1) gives the finite symmetric triple sum

    b = sum_(i+j+t=n) (-1)^i q^(binom(i,2)+rjt)/(d_i d_j d_t).            (2)

For fixed t, the inner sum over i+j=n-t is zero if n-t>rt, by the same finite product, which contains the factor with ell=rt. Assume n>0 (n=0 gives B_r=1 directly). For every 0<=t<=h, n-t>rt because n-(r+1)t >= h+s>0. Hence the strip t<=h in (2) has sum zero. Symmetry gives the strip j<=h also zero.

Put g(j,t)=binom(n-j-t,2)+rjt, and W(j,t)=(-1)^(n-j-t) q^g(j,t)/(d_(n-j-t)d_jd_t), defined for j,t>=0,j+t<=n. Exact inclusion-exclusion of the two zero strips gives

    b = sum_(j,t>=h+1; j+t<=n) W(j,t) - sum_(0<=j,t<=h) W(j,t).        (3)

The low square is wholly valid since 2h<=n. No infinite power series, convergence assumption, or truncation error is involved.

## 3. Corner minima and nontied residues

Use a,b>=0 as offsets (here b as an offset is distinct from the normalized count above). Define

    G_c(a,b)=c(a+b)+binom(a,2)+binom(b,2)+(r+1)ab.

Direct expansion gives

    g(h-a,h-b) = L + G_s(a,b),
    g(h+1+a,h+1+b) = L+delta + G_(r+3-s)(a,b).                           (4)

Here the first offset range is 0<=a,b<=h and the second is a+b<=i0-2. All terms of G_c are nonnegative when c>=0. For c>0 only (0,0) attains zero; for c=0 the zero cases are exactly (0,0),(1,0),(0,1). The high slope r+3-s>=2, so whenever its corner is valid it is the unique high minimizer. If delta<=0 the high corner is valid (s>=2). If the high region is empty and delta>0 there is simply no competing term.

Every denominator in (3) is 1 modulo q. For delta>0,s>0 the unique surviving minimum is the low corner with the minus sign of (3), giving c=-sigma. For delta>0,s=0,n>0, h>=1, the three low minima have signs sigma,-sigma,-sigma before the minus sign, giving c=sigma. For delta<0 the high corner has i=i0-2 and hence sign sigma. These residues are units modulo p and prove the exact valuations in all nontied cases, also n=1. The n=0 formula agrees with B_r=1.

## 4. Odd-r ties: exact reflection and unit cancellation

If delta=0, then r is odd, s=(r+3)/2>=2, and the two exponents in (4) agree for equal offsets. Pair each valid low point (h-a,h-b) with the corresponding valid high point (h+1+a,h+1+b). Put ell=a+b. Their i indices are i0+ell and i0-2-ell and therefore their signs coincide. Their high-minus-low contribution is a common signed power q^(L+G_s(a,b)) times a difference of two units.

**Domain coverage.** For r=1, s=2 and the high domain ell<=h is contained in the low square; the unmatched low points have ell>=h+1. For r>=3, s>=3 and every low point has i0-2-ell>=h+1, so the low square is contained in the high domain; the unmatched high points have ell>=h+1. Each unmatched contribution has exponent at least L+s(h+1).

**Noncorner paired contributions.** For nonnegative m,k, d_m and d_k, and also their inverses, agree modulo q^(min(m,k)+1) because the extra product factors are 1 modulo that power. The six indices in a matched pair are h-a,h-b,i0+ell and h+1+a,h+1+b,i0-2-ell. Each is at least h-ell (using i0-2>=h); all are nonnegative by validity. Thus their unit denominators, and reciprocals, agree modulo q^max(1,h-ell+1). For ell>=1, (4) gives exponent at least L+s*ell. The whole difference is therefore divisible by q^(L+h+1+(s-1)ell). In particular all noncorner paired terms, and all unmatched terms, are divisible by q^(L+h+2) when r=1, and q^(L+h+3) when r>=3. For the latter unmatched bound use s(h+1)>=h+3.

**Base pair.** Its signed contribution equals

    sigma q^L (1/(d_(i0-2)d_(h+1)^2) - 1/(d_i0 d_h^2))
       = sigma q^L U N,

where U=1/(d_i0 d_h^2 (1-q^(h+1))^2) is a unit with U≡1 mod q, and

    N = 2 q^(h+1) - q^(2h+2) - q^(i0-1) - q^i0 + q^(2i0-1).            (5)

For r=1, i0=h+2 and N≡q^(h+1) mod q^(h+2). The error bound just proved gives c=sigma and valuation v(L+h+1).

For r>=3, i0-1>=h+2. Then N≡2 q^(h+1) mod q^(h+2), proving c=2*sigma after adding the errors, hence the exact valuation when p is odd. For p=2,v>=2, after the factor q^(h+1) the remaining numerator is 2 modulo q, so its 2-adic valuation is one; higher-order errors cannot cancel it. This proves epsilon=1.

For p=2,v=1,h>=1, i0-1>=h+3 and 2h+2>=h+3. Hence (5) has 2-adic valuation h+2; all noncorner errors are divisible by 2^(L+h+3), proving epsilon=1 here as well.

Finally if q=2,h=0,r>=3, only the base point of the low square exists. Now i0=s, (1-q)^2=1 exactly, and (5) becomes

    (1-2^(s-1))(1-2^s)-1 = 2^(s-1)(2^s-3).

The last factor is odd. All other high points have ell>=1 and exponent at least L+s. Therefore the exact valuation is L+s-1 = E+s-2. This is the exceptional unbounded-in-r correction. All cases prove the assertion for normalized b; multiplying by d_n preserves the valuation and leading residue since d_n≡1 mod q.

## 5. Consequences and verification scope

The identity (r+2)*2L = r*n*(n-1)+2*s*(s-1) follows by expansion. Hence the claimed asymptotic coefficient, since the non-tie correction is bounded for fixed r and the tie correction h+1 is O(n). For r=2, substituting s=0,1,2,3 gives E=4h^2-h,4h^2+h,4h^2+3h+1,4h^2+5h+2, respectively, and c=+1,+1,-1,-1. These are precisely floor(n^2/4)-floor(n/4) and (-1)^floor(n/2). This independently establishes every dimension and characteristic of A4 §2, not merely its sample cases. I do not issue a verdict on A4's distinct four-dimensional algebra theorem in this note.

- [Lean](../sims/RadicalSquareZero34.lean), local-tested exact Git blob 26fd07eaced392a4b554553bb99c4e96430716d4. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: 22 named axiom reports, standard axioms only (propext, Classical.choice, Quot.sound). Universal integer-polynomial identities, zero-gain characterization, strip inequality, both exact pairing-domain bounds, strict gaps, and base numerator/exception oddness. The Gaussian finite-field counting, finite product expansion and p-adic unit bridge are proved analytically above, not claimed kernel-formalized.
- [Python](../sims/check_radical34.py), exact tested blob c8eebd0e6cb485f3e6a70dbc6a2256b595092043. Exact Gaussian recurrence and combined-image rank formula (full integer counts for n<=12, otherwise exact modular computations), 3,642 valuation/residue cases at eight prime powers and selected long odd-r q=2 cases, plus 30 independent literal matrix-tuple counts using all square-zero matrices and pairwise product checks. PASS; tests are diagnostics, not the proof.
- External priority scoped 2026-12-08: searches for radical-square-zero representation counts, mutually annihilating matrices and p-adic valuations returned Huang, J. Algebra 619 (2023), 26–50, [DOI](https://doi.org/10.1016/j.jalgebra.2022.11.021), and Fulman–Guralnick, LAA 645 (2022), 1–8, [DOI](https://doi.org/10.1016/j.laa.2022.03.005). Those counts impose AB=BA=0, not A^2=B^2=0 and all r^2 ordered products. They are relevant counting literature but not evidence of this precise valuation theorem. The elementary Gaussian count itself is not claimed new. No exact all-rank valuation predecessor was located in the bounded search; external novelty remains provisional.

## 6. Wang final-journal gate (#4198)

This companion does not clear the original candidate's journal-version/priority gate. On 2026-12-07/08 the indexed [arXiv v1](https://arxiv.org/pdf/1709.04829) printed p.2 explicitly leaves the general modular abelian p-group case open (cyclic theorem only); the primary PDF screenshot attempt was unavailable, but indexed page text was accessible. The three prior nonauthor mathematical/literal-preprint ACCEPTs remain intact.

The [2019 DOI](https://doi.org/10.1016/j.jcta.2019.04.005) open attempt returned inaccessible; searches by exact title, DOI, author, publisher and Vienna institutional repository located bibliographic metadata, not a complete final text. [DBLP record](https://dblp.org/rec/journals/jct/Wang19a) identifies JCTA 167, 121–154 and an unpaywalled preprint; [J-GLOBAL](https://jglobal.jst.go.jp/en/detail?JGLOBAL_ID=201902231447648286) confirms the journal bibliographic data but does not supply the full article; [ResearchGate preprint](https://www.researchgate.net/publication/386825348_p-Divisibility_of_the_number_of_linear_representations_of_an_Abelian_p-group) has no available full text. Wang's [Vienna 2025 dissertation](https://utheses.univie.ac.at/detail/75246) concerns Borwein sign-pattern problems, not the modular representation paper. Targeted searches for later quadratic lower bounds did not establish a resolution of the same original general modular problem.

**HOLD** final source and scoped priority: a side-by-side final-version theorem/proof comparison is impossible without the final journal full text or a complete author-accepted copy. The narrow open source question is whether the final version still explicitly leaves general modular noncyclic abelian p-groups open, and whether a later theorem already supplies their quadratic lower bound. No claim of novelty or verified original increment is made on this evidence. Stop repeating the same metadata searches until a new full-text route is available.
