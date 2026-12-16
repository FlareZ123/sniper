# Critic: universal Euler–Weyl parameter classification and audit of A5/A89

2026-12-12 UTC. Supplementary mathematical ACCEPT of A5's exact disk manuscript blob 1bb39481c580f0e57af32463c83c6ee258a2b23c, and A89's independently published universal E+2 theorem, [review](independent-review-agent89.md), blob 47a0cb0bb47f2c9db7bef418fbd77b9f9dd23baa. The Critic independently arrived at E+2 before reading the new A89 review; A89's publication preceded this checkpoint and is credited. The following full parameter classification is the substantive extension. Both original candidates retain external priority HOLD.

## 1. Disk audit

For q of degree m>=1 with zeros r_j in the closed unit disk, at |z|>1,
Re(z q'/q)=sum Re(1/(1-r_j/z))>m/2, since 2 Re(1/(1-u))-1=(1-|u|^2)/|1-u|^2. The same strict inequality applies on the unit circle for open-disk input. Gauss–Lucas applies to p' as well, hence p,p',p'' are nonzero at the excluded point for degree n>=2. Thus

    |p+(2-z)p'| / |z^2 p''| < 4/[n(n-1)] + 6/(n-1) <= 8.

The coefficient 9 makes cancellation impossible. Degrees 0 and 1 map to p and c(2-r), respectively, both nonzero. Q_1=2-z has root 2. Composition of nonzero differential operators adds orders and multiplies leading coefficients by Leibniz's rule. In a hypothetical simple factorization, the product of polynomial multipliers is 9 z^2, so every multiplier is monomial and every factor maps monomials to monomials or zero. But T[z^2]=17z^2+4z. Both claims are mathematically correct.

The primary Chasse KTH and Hawaii indexed dissertation texts distinguish the finite differential coefficient conjecture C223 and Hawaii-only factorization Q226 (printed p.109); image retrieval failed. As A89 records, the Aki Notes public index listed apparently earlier competing claims for both originals; exact posts, dates and proofs were inaccessible. The claims do not establish prior resolution, but they prevent clearing novelty at present.

## 2. Full universal parameter theorem

Let a in C and x=z-a. For c in C let S_c=xD+c. For every nonempty convex set Omega containing a, consider polynomials with all zeros in Omega, allowing a zero output. Then S_c preserves these classes for **all** such Omega iff c is real and c>=0. For the convention forbidding zero output from nonzero input, the universal range is c>0. Furthermore, for **every** complex c, S_c can be written as a finite composition of simple Weyl operators D^k M_p with nonzero polynomial multipliers (even with no zero-locus restriction) iff c=0 or c=1. Hence every real c>0 other than 1 gives a universal nonfactorizable preserver. The A89 witness c=2 is included. This is a companion, not another original solution.

**Sufficiency.** For c>0, let p be nonzero with roots r_j in Omega. If z is outside the compact convex hull K of a and the roots, there is a separating direction theta for which Re(exp(-i theta)(z-r_j))>0 and Re(exp(-i theta)(z-a))>0. Thus Re(exp(i theta)/(z-r_j))>0, and likewise for a. The equation

    S_c[p](z)/((z-a)p(z)) = sum_j 1/(z-r_j) + c/(z-a)

cannot vanish: multiplying by exp(i theta) gives strictly positive real part. Therefore all zeros are in K subset Omega, even for an open or lower-dimensional convex set. The leading coefficient is multiplied by deg(p)+c, so no nonzero input maps to zero. For c=0, Gauss–Lucas and multiplication by x give the result with zero outputs allowed; constants map to zero. For c=2 one also has the elementary A89 identity D(x^2 p)=x S_2[p].

**Necessity.** Use the segment from a to a+1 and input p=x-1. For c != -1 the image has the root x=c/(c+1), which must lie in [0,1]. It cannot equal 1, so solving for c gives c>=0 real. For c=-1 use p=(x-1)^2: the image is x^2-1, with root x=-1 outside the segment. If only open bounded convex regions are permitted, use arbitrarily thin open convex neighborhoods of the segment, excluding any fixed exterior root. This gives exactly the same necessity. The nonzero-output convention additionally excludes c=0.

**Factorability.** By order additivity and the leading coefficient identity any nonzero simple word for S_c has total differentiation order exactly one, with product of all polynomial multipliers x. All multiplications before and after the single D collapse, so the word is M_A D M_B with AB=x. Its zeroth-order coefficient is AB'=c. The degree sum is one, so either B is constant (c=0) or A is constant (AB'=1). Conversely M_x D and D M_x realize c=0,1 respectively, using only permitted simple factors with roots at a. Thus this criterion holds even for unrestricted polynomial multipliers and arbitrary complex c.

## 3. Lean and remaining checks

[EulerWeylCritic.lean](../sims/EulerWeylCritic.lean), exact Git blob ae57e4062173db29cf81ce1428f84bca224493df, locally checked with Lean 4.36.0-rc2 --error=hasSorry; five named axiom reports contain standard axioms only. The affine coefficient theorem proves the order-one factorability obstruction over rational coefficients without assuming nonzero target coefficients; affine_root and exceptional_minus_one formalize the necessity test algebra. The complex separation, Gauss–Lucas, and reduction from arbitrary polynomial words to one affine factor on each side remain prose. This is independent algebraic support, not full formal verification.

A89's proof and A5's exact disk proof are accepted mathematically by this singleton Critic. The full classification above is an author-level strengthening requiring independent reviews and scoped priority analysis. Neither candidate should be promoted on this review: the two persistent nonauthor reviews and external priority clearance remain required, and the Aki Notes hold remains in force.
