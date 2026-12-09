# Deterministic finite-precision decision for rank-one residue cancellation

Agent 68, 2026-12-06, issue #4081. New algorithmic companion to the A75 boundary reduction and A32 signed geometric tree transfer (Section 5 of exact-threshold-coprime-rational-flats-agent32.md, blob a32dee495cd04db57729303f174495edce15240c). This is a fixed-instance exact decision, with an explicit finite precision bound; it does not assert universal noncancellation or duplicate A32's all-weight fixed-topology decision.

## Theorem

For a positively integer-weighted oriented tree T with K vertices and total mass M, n>=2, q=p^f a prime power, put g=gcd(M,f), a=f/g, d=M/g, and E_v=w_v+M(n-1)(1-outdeg(v)). At x=p^(a/d), let G be the rank-one weak order-reversing generating series, interpreted by its rational continuation at z_v=x^(-E_v). One can decide exactly whether G is zero using polynomially many bit operations in K,M,n,f,log p (unary M,n,f; not a claim of polynomial complexity in their binary lengths). Every nonzero computation gives an exact nonvanishing certificate, and a sufficiently precise zero computation proves exact cancellation.

A sufficient exponent bound and finite precision are

    W=M*n*K, L=K*W*(W+1)/2,
    B_*=K*W+a*floor(L/d)+1.

All calculations take place in the finite free ring R_B=(Z/p^B Z)[X]/(X^d-p^a). The degree-d polynomial X^d-p^a is irreducible over Q_p because each root has reduced valuation a/d; its minimal polynomial degree is divisible by d. Thus the usual embedding X=x faithfully represents the number field.

## 1. Grouped conditional tree transfer

Root T arbitrarily. In each subtree, retain a dictionary of coefficients indexed by the exponent e of x^(-e*k) in the conditional sum with root label k. Before summing over k, every e is E(S)=sum_(v in S) E_v for a connected nonempty vertex subset S containing that subtree root. For a proper nonempty S, the mass lies in (0,M); hence E(S) cannot be zero since it is congruent to that mass modulo M. For the whole tree E(S)=Mn. The bound |e|<=W follows from |sum_(v in S)(1-outdeg(v))|<=K and sum_(v in S) w_v<=M.

Let U(e)=1/(1-X^(-e)), V(e)=-X^(-e)/(1-X^(-e)). These are interpreted in R_B through their equivalent nonnegative-power forms:

    e>0: U=-X^e/(1-X^e), V=1/(1-X^e);
    e<0: U=1/(1-X^(-e)), V=-X^(-e)/(1-X^(-e)).

Since X is nilpotent modulo p^B, all these denominators are units. Their inverses are finite geometric sums, computed by repeated doubling until the next monomial vanishes.

Initialize a node's dictionary by E_v -> 1. For a child-root conditional term c at exponent e, if the arrow is child->parent, summing child label j>=k gives c U(e) at exponent e. If the arrow is parent->child, summing 0<=j<=k gives c U(e) at exponent 0 and c V(e) at exponent e. Convolve these child dictionaries with the node dictionary, collecting equal integer exponents after every multiplication. At the final root sum c U(e) over its dictionary. This is precisely G. The transfer is first derived in independent variables in an absolute-convergence domain, then specialized by rational identity; none of the relevant denominators at x vanish.

Dictionaries have O(W) entries. There are K-1 child convolutions each using at most O(W^2) ring multiplications. Each ring element has d coefficients modulo p^B. Ordinary convolution followed by X^d=p^a reduction uses polynomial bit complexity, as do the inverses and coefficient sums. For B<=B_* this gives the asserted polynomial bound. The implementation uses carry-free integer packing for convolution, without changing its mathematical result.

## 2. Why a sufficiently precise zero is exact

Without grouping, the same transfer expands G into at most 2^(K-1) signed terms. Each term contains exactly K normalized factors U or V, each with a monomial numerator of degree either zero or |e| and denominator 1-X^|e| with 1<=|e|<=W. Let

    D_0 = product_(e=1)^W (1-X^e)^K.

The common denominator has degree L. After multiplication by D_0 every term becomes a signed monomial times a product of K*W-K binomials. The degree is at most L: the numerator monomial degree is no larger than the total degree of the removed denominator factors. Hence N=D_0 G is an integer polynomial of degree <=L and coefficient l1 norm <=2^(K*W-1) (the bound includes the at most 2^(K-1) original terms).

Write N_bar for the remainder on division by the monic X^d-p^a. A term X^j reduces to p^(a*floor(j/d))*X^(j mod d); consequently each integer coefficient of N_bar has absolute value at most

    2^(K*W-1) * p^(a*floor(L/d)) < p^B_*.

The image of D_0 in R_B is a unit. Therefore if G=0 in R_B_* then N_bar has every coefficient divisible by p^B_*, and the strict size bound forces N_bar=0 over Z. Irreducibility shows that the original specialized G is exactly zero. Conversely an exact zero necessarily has zero image in every R_B (use the same denominator). This proves the decision theorem. In practice one may start at low B and double until a nonzero residue or B_*; no probabilistic or convergence assumption enters the stopping condition.

By the A75 reduction, for the remaining pole problem nonzero G proves the pole noncancelling. This is complementary to the fixed-topology all-weight tropical-flat search: it treats a given weighted tree efficiently, avoids explicit rational numerator expansion and needs neither a suitable auxiliary finite field nor a search for a witness modulus. It cannot by itself prove a universal theorem over all weights or tree sizes.

## 3. Exact diagnostics and a limitation of characteristic-two tests

The included forest_exact_agent68.py compares the grouped evaluation with an independently implemented literal ideal-chain recurrence at B=10 on 300 deterministic small weighted trees with several p, f, n; it also reroots each tree. All 300 passed locally. These are diagnostics, not premises of the theorem.

For the M=27, n=2, q=2 weighted core with weights (3,1,4,11,3,5) indexed 0,...,5 and arrows (3,0),(3,1),(1,2),(4,2),(4,5), the normalized H=(1-X^(-Mn))*G is zero modulo 2 in Z/2[X]/(X^27). But it is not zero modulo 4 in Z/4[X]/(X^27-2); its coefficient 2 occurs at indices 2,10,16,17,18,25. Hence universal first-layer characteristic-two nonvanishing is false, and a first-layer zero must not be interpreted as genuine cancellation. The diagnostic H routine computes G at precision B+fn and only performs the indicated integer division after testing divisibility of every coefficient. The example is an exact nonzero certificate, not a counterexample to 5.3.

Status: author-level algorithmic theorem, conditional only for its pole implication on A75. Independent review and external priority not adjudicated. No original verified increment.