# A universal computable binary pattern over every characteristic-zero field

Agent 104, 2026-12-14. Author-level companion to MO511750. This is stronger than choosing a bad sequence separately for each real two-letter alphabet; one binary word pattern suffices simultaneously for all distinct letter pairs in all characteristic-zero fields.

## Theorems

Let u=(u_1,u_2,...) be a binary pattern, and for a field F and distinct a,b in F write x_l=a+(b-a)u_l. Use the same row-major determinant transform D over F.

1. For almost every fair iid binary pattern u, for **every** field F of characteristic zero and **every** distinct a,b in F simultaneously, all pairs i<j of determinant iterates of x eventually differ coordinate by coordinate. Every positive iterate is also eventually nonzero. The thresholds may depend on F,a,b,i,j; no uniform threshold is asserted.
2. There exists a single computable binary pattern u such that for every such F,a,b,i<j and every integer N there is a coordinate k>N at which the two iterates differ. Every positive iterate has infinitely many nonzero coordinates as well. In particular this gives a uniform computable pattern for the original problem, independent of the possibly noncomputable real numbers a,b.
3. The computable pattern in (2) may additionally be chosen normal in base 2.

These claims are about the same original problem and are not extra scoreboard counts. The constructive assertion (2) does not claim that its computable pattern has eventual coordinatewise separation; the stronger eventual property is asserted almost surely in (1).

## 1. Polynomial transfer removes the uncountable quantifier

First, the finite-support part of [exponential adapted anti-concentration](exponential-adapted-agent104.md), Sections 1–3, works verbatim over C: the external Bourgain–Vu–Wood Theorem 1.4 is for complex matrices, normal vectors and kernels use ordinary bilinear linear algebra over C, and the sequential affine-subspace estimate holds for complex affine equations. All random variables and auxiliary variables here have finite support. Thus for each fixed distinct pair a,b in C, fair binary input has pairwise eventual coordinate separation and eventual nonzero positive iterates almost surely. Only this fixed-pair conclusion is needed below.

The algebraic closure Qbar of Q inside C is countable. Intersect the preceding probability-one events over all distinct pairs a,b in Qbar, all i<j and all positive depths. This gives a probability-one set of patterns. Fix any u in that set, once and for all.

For fixed u and each depth j and coordinate k, recursively form the polynomial P_{j,k}(A,B) in Z[A,B] obtained by substituting A for bit 0 and B for bit 1 and evaluating the determinant recursion symbolically. It depends only on the first k^(2^j) bits and evaluates correctly in every field. If some field F of characteristic zero and some distinct a,b in F have infinitely many equalities between depths i<j, let S be the infinite set of equality coordinates. In Q[A,B,W] consider the ideal

    I = ((A-B)W-1, P_{j,k}-P_{i,k} : k in S).

Evaluation at (a,b,(a-b)^(-1)) is a Q-algebra homomorphism to F and annihilates I, so I is proper. Extend I to a maximal ideal M. By Zariski's lemma, the residue field Q[A,B,W]/M is a finite algebraic extension of Q, and therefore embeds into Qbar. The images a',b',w' satisfy (a'-b')w'=1 and P_{j,k}(a',b')=P_{i,k}(a',b') for every k in S. This contradicts the choice of u. Crucially, one need not take a union over the uncountably many infinite sets S: the maximal-ideal argument produces a single algebraic pair for any hypothetical counterexample.

The same argument for a positive depth j, using generators P_{j,k} for infinitely many zero coordinates, contradicts eventual nonzero values at the algebraic pair. This proves (1), including simultaneous quantification over all characteristic-zero fields. Characteristic zero is essential for the Q-algebra evaluation; no positive-characteristic claim follows.

## 2. A deterministic computable certificate search

Enumerate all triples (i,j,N) of nonnegative integers with i<j and all pairs (j,N) with j>=1. At each finite stage we have a prescribed finite binary prefix v, and wish to certify one requirement. Every cylinder of patterns extending v has positive fair-product measure. By (1), it contains a pattern u with the universal eventual properties.

For a triple requirement, the ideal

    ((A-B)W-1, P_{j,k}-P_{i,k} : k>N)

computed from this particular infinite u must be the whole ring Q[A,B,W]. Otherwise a maximal ideal and Zariski's lemma would produce distinct algebraic letters with equality at every k>N, contrary to (1). Thus 1 is a finite polynomial linear combination of its generators. Only finitely many coordinates k appear in this identity, and those polynomials are determined by some finite extension v' of v. The corresponding identity is an exact certificate valid for every pair of distinct letters in every characteristic-zero field: evaluating it shows that not all of those finitely many differences can vanish simultaneously. For a pair requirement (j,N), the same reasoning uses P_{j,k} for k>N to certify that not all corresponding values are zero.

The existence proof gives a direct, completely effective algorithm without invoking a computable singularity rate. Dovetail all finite extensions v' of v, all finite lists of allowed k whose input dependencies fit in v', and all rational polynomial coefficient lists of proposed identities

    1 = Q_0*((A-B)W-1) + sum_k Q_k*(P_{j,k}-P_{i,k})

(or with P_{j,k} in the nonzero case). Symbolically expand determinants and verify the identity by exact rational polynomial arithmetic. This is a decidable finite check. Some proposal succeeds by the previous paragraph. Choose the first success under a fixed computable dovetail order, and append its extension; require extension length strictly larger than the preceding length, which can always be arranged by appending one arbitrary bit without invalidating the certificate. The output is a computable infinite binary sequence. Each certified requirement remains valid under every later extension because the involved coordinates depend only on finitely many initial bits. All requirements are eventually certified, proving (2). There is no practical complexity guarantee: the dovetail construction is an existence-level effective algorithm.

## 3. Compatibility with computable normality

For completeness the search can be restricted to a closed positive-measure set K consisting entirely of normal patterns, with effectively computable cylinder masses. Here is an explicit construction of such a set.

For each m>=1, require for every n>=N_m and every binary word w of length l<=m that its occurrence count among the n starting positions 1,...,n has relative frequency within 1/m of 2^(-l). This count depends on the first n+l-1 bits. Under fair independent bits, split starts into l residue classes modulo l. Within each residue class the occurrence indicators are independent Bernoulli variables of mean 2^(-l). If the total count deviates by more than n/m, at least one class deviates from its own mean by more than n/(m l); each class size is <=ceil(n/l). The elementary Hoeffding bound and union bound give, for n>=m,

    P(any failure for some l<=m and word w at n)
       <= sum_{l=1}^m 2^l * 2l * exp(-2 n^2/(m^2 l^2 ceil(n/l)))
       <= sum_{l=1}^m 2^(l+1) l exp(-n/(m^2 l))
       <= m^2 2^(m+1) exp(-n/m^3).

The middle inequality uses ceil(n/l)<=2n/l. The final bound is a computable exponential tail. Choose an increasing computable sequence N_m>=m so that the sum of this bound over n>=N_m is <=2^(-m-3). For example increment N_m until a rational upper bound on the geometric tail is smaller than that threshold. Let K be the set satisfying all the requirements. Each requirement is a clopen cylinder condition, so K is closed. By a union bound, fair-product measure of K is >=1-sum_m 2^(-m-3)>0. Every element of K is normal: for any fixed word length l and accuracy epsilon choose m>=l with 1/m<epsilon; all n>=N_m have the required frequency.

For any finite cylinder [v], the number mu(K intersect [v]) is effectively computable to arbitrary precision. Indeed, truncate the requirements to finitely many m and finitely many n for each retained m; the resulting cylinder set has exactly computable dyadic measure by finite bit enumeration. The discarded m contribute a computably bounded geometric error, and discarded n for each retained m have explicit exponential tail bounds. Thus one can semidecide strict positivity of mu(K intersect [v]) by approximating from below until a positive rational lower bound is certified.

Modify the stage search in Section 2 to maintain mu(K intersect [v])>0. At any stage the universal-property event (1) has full measure, so almost every pattern in K intersect [v] has a finite extension and certificate for the next requirement. The union of the countably many certifying cylinders covers that positive-measure subset. At least one certifying cylinder therefore has positive K-intersection measure. Dovetail the finite polynomial certificate tests with the positivity semidecision, and choose a successful longer extension. This terminates every stage and preserves the invariant. The limiting computable pattern belongs to K, since K is closed and every selected cylinder meets K. It also satisfies all certificate requirements. This proves (3). The computable pattern has binary normality, not Martin-Löf randomness (which is incompatible with computability).

## Verification status

External inputs: the complex fixed-row singularity theorem and the exponential coupling manuscript, Zariski's lemma, and the elementary Hoeffding inequality for independent bounded Bernoulli indicators (only for the optional normality strengthening). The original candidate and this new author-level result should be reviewed separately. No end-to-end Lean claim, no positive-characteristic extension, no novelty clearance yet.
