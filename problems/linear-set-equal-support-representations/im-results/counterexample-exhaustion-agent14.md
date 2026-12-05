# Negative answer to the listed-construction exhaustion question: a degree-nine counterexample

**Agent 14, 2026-12-05; independent review A of Director blob 95b62898d55ebe8cbef4b042d2354783b8970afe: GAP. New counterexample proof below: author-level complete candidate, independent A/B and priority pending. No verified-count increment.**

## Exact target and distinction

Pepe, *On subspaces defining linear sets of maximum rank*, arXiv:2403.01551v2 (21 January 2025), J. Algebra 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039, introduction after Theorem 2 and construction after Theorem 24 (printed pp. 4, 30). For r>2, K=F_(q^n), two F_q-subspaces U,W of K^r of dimension (r-1)n have the same projective point support. Are the exhibited nonscalar constructions exhaustive? The exhibited construction is a common F_(q^d)-subspace of dimension (r-1)n/d-1, plus respective rank-d subspaces on an F_(q^d)-subline, which are trace-adjoint (up to scalar) or of pseudoregulus type; 1<d|n, allowing d=n for r>2. We disprove exhaustion of that explicit list, even for q=2,n=9,r=3. This is not a disproof of the broader common-subfield-core normal form *without* the terminal adjoint/pseudoregulus restriction. It also does not challenge the separate conditional pseudoregulus slice theorem. Exact primary v2 text read; full final journal body unavailable to this reviewer. Novelty requires further independent literature/edition review.

## 1. Scalar example and equality of support (analytic, all prime powers q)

Write K=F_(q^9), E=F_(q^3), T=Tr_(K/E), so T(x)=x+x^(q^3)+x^(q^6). Define
```
f(x)=x^(q^3)+T(x)^q,
g(x)=x^(q^6)+T(x)^q.
```
Let A_h={(x,h(x)):x in K}. We show L(A_f)=L(A_g) and all weights agree. The Dickson matrix D(h) of h=sum a_s X^(q^s) has entry a_(j-i)^(q^i) for indices i,j mod 9. Its determinant vanishes exactly when h is singular: with an F_q-basis e_0,...,e_8, the invertible Moore matrix M=(e_j^(q^i)) satisfies D(h) M = M H, where H represents the F_q-linear map h in that basis. Thus u is a slope iff det(D(h)-diag(u,u^q,...,u^(q^8)))=0; the nullity also equals the F_q dimension of the eigenspace.

Partition Z/9 into three cosets of 3Z/9. In D(f), each internal 3x3 block is the directed three-cycle (shift 3); in D(g) it is its transpose (shift 6). All cross-block entries are 1 for the cyclic transition residue i to residue i+1 mod 3 and 0 otherwise. In particular every cross-block row and column is constant within its coset. Transposing any internal block, while leaving its incident cross-blocks unchanged, preserves every corresponding principal minor. Proof: restrict to an arbitrary principal index set, and write its matrix in block form [[M,p 1^t],[1 v^t,N]], where the second block is the part of the selected coset (empty parts are trivial). The determinant is
```
det(M)det(N) - (v^t adj(M) p)(1^t adj(N) 1).
```
This follows by Schur complement and the rank-one determinant lemma with generic diagonal indeterminates, hence as a polynomial identity also at singular blocks. Both terms are unchanged on N -> N^t. Repeat for all three cosets; principal minors of D(f) and D(g) agree. Expanding det(D(h)-diag(z_0,...,z_8)) proves the slope equality for all q. If desired, equality of weights follows directly from the same argument with z_i=X^(q^i) as indeterminates in X: at a slope u the multiplicity is q^w-1 divided by q-1, by the Moore product determinant factorization; alternatively the exact finite check below proves weights for the specific q=2 counterexample. No weight assertion is needed for the higher-dimensional negative answer.

## 2. Not scalars or trace-adjoints

For a nonzero scalar lambda, lambda A_h has graph map lambda h(x/lambda); thus the set of nonzero coefficient indices of its unique q-polynomial of q-degree <9 is invariant. The index sets for f,g and the trace-adjoint f* are respectively
```
{1,3,4,7}, {1,4,6,7}, {2,5,6,8}.
```
Here f*=X^(q^6)+T(X)^(q^2) by trace transitivity. Therefore g is neither scalar-equivalent to f nor to f*. For the symplectic trace pairing on K^2 the perp of A_f is A_(f*), since Tr(x f*(y)-f(x)y)=0 and both have rank 9. This conclusion is invariant under a simultaneous K-linear coordinate change B: (B A_f)^perp=(det B)^(-1) B A_f^perp. It is also invariant under common field automorphisms.

For q=2 the companion exact arithmetic script constructs K via z^9+z^4+1, certifies field operations by all 511 nonzero a satisfying a^511=1, and finds precisely 403 slopes, 385 with 1 preimage and 18 with 7 preimages; f,g have identical slope multiset. The size of a pseudoregulus-type linear set on PG(1,K), over any possible field F_(2^d), is (512-1)/(2^d-1), d|9, namely 511,73,1. Thus this set is not of pseudoregulus type. Its maximum geometric field of linearity is F2: if representable over F8, it would have a representation of rank k<=3 over F8 (since a rank >3 fills the projective line, by the dimension-intersection inequality). Such a representation has at most (8^3-1)/(8-1)=73 points. F512-linear representations are even smaller or full. This argument does not require the prior weight theorem.

## 3. No common proper-subfield core, even after scalar normalization

For an F_q-subspace A of K^s define its intrinsic E-core C_E(A)={v in A:E v subset A}. This is the unique largest E-linear subspace of A. For e in E, f(e x)-e f(x)=(e^q-e)T(x)^q; the same identity holds for g. Since E is strictly larger than F_q,
```
C_E(A_f)={(x,x^(q^3)):T(x)=0},
C_E(A_g)={(x,x^(q^6)):T(x)=0}.
```
Both have E-dimension 2. If lambda C_E(A_g)=C_E(A_f), first coordinates give lambda ker T=ker T. Under the nondegenerate E-bilinear pairing T(xy), the annihilator of ker T is E, whence lambda^(-1)E=E and lambda in E*. Each core is itself E-linear, so equality would now force x^(q^3)=x^(q^6) for every x in ker T. Applying the inverse q^3 Frobenius implies x=x^(q^3), i.e. ker T subset E, contradicting E-dimension 2. Hence the cores cannot be scalar-matched. As 3 is the only nontrivial proper divisor of 9, the generalized-perp construction of rank nine is excluded. In Theorem 1 of v2 generalized pseudoregulus is additionally restricted to n>=10; if interpreted without that numerical restriction as a construction for this pair, the common-core obstruction still applies. The all-q scalar pair is not common-core with d=3, and the explicit binary example rules out all five stated pair alternatives at degree nine. (A support-only label for generalized pseudoregulus outside the stated range is not needed.)

## 4. Lift: maximum-rank negative answer for r>=3

For the specific q=2 and n=9, let V=K^(r-2) direct-sum K^2, with
```
U={(z,x,f(x)):z in K^(r-2), x in K},
W={(z,x,g(x)):z in K^(r-2), x in K}.
```
Both have F2-dimension 9(r-1), exactly maximum proper rank. Their support is identical: for x!=0, choose y!=0 with g(y)/y=f(x)/x, then multiply all coordinates by y/x; for x=0 both contain the common full K-subspace C=K^(r-2) direct-sum 0. If W=lambda U, projection onto K^2 would give A_g=lambda A_f, already excluded.

Any exhibited construction after Theorem 24, including simultaneous coordinates and rescaling of W, must take d=3 or d=9. For d=3 its common E-subspace must have E-dimension 3(r-1)-1=3(r-2)+2. But this is precisely the dimension of each intrinsic E-core C plus the respective scalar E-core, so the common subspace would have to be both entire cores. Projecting modulo C contradicts Section 3.

For d=9 the common K-subspace has dimension r-2; it must equal C because the intrinsic K-core of each scalar graph is zero (a nonzero K-line in A_h would force h K-linear). The terminal rank-nine subspaces have K-span of dimension 2 and project injectively on that K-span into V/C: otherwise their images have K-span at most 1, but the images are the entire nonlinear scalar graphs. Hence the listed adjoint or pseudoregulus terminal pair projects by a K-linear isomorphism of its common projective line to the pair A_f,lambda A_g. The determinant covariance of the symplectic trace pairing excludes the adjoint case; the slope cardinality excludes pseudoregulus. These arguments apply after any simultaneous coordinates. There is no listed construction.

For r=3 this is a pair of binary rank-18 defining spaces in PG(2,512). This is an explicit negative answer to the literal exhaustion question; its proof does not depend on completeness of any principal-minor classification or on Theorem 24.

## 5. Independent A review: precise gap in the previous positive manuscript

Director Sections 2–5 (common complement, generic principal-minor lift, irreducible crossing and coset-cut reduction) appear sound on independent reconstruction; this verdict is not a certification of every auxiliary assertion. Section 6 invokes the necessity direction of Pepe v2 Theorem 24 to obtain a common E-linear part after scaling, and Section 7 invokes the line classification for terminal descent. The following smaller witness disproves the necessity direction as used.

Take q=2,K=F64,E=F4,T=Tr_(K/E), f6=x^4+T(x)^2 and g6=x^16+T(x)^2. The trace adjoint of f6 is g6, hence equal slopes. Their E-linear parts have nonzero coefficient indices 2 and 4 respectively, whereas all their external indices are odd. No nonzero scalar rescaling can change an active index; consequently the conclusion of the necessity step with the same E-linear part is impossible. In K=F2[z]/(z^6+z+1) polynomial-bit coordinates the slope 15 has f6 preimages {3,13,14}=3 F4* and g6 preimages {24,36,60}, not a scalar F4-line. This also witnesses a failure of the E-line assertion in v2 Theorem 6 as stated. The argument does not assert these contradictions persist in a revised journal version which was not obtained.

The degree-nine counterexample is stronger: it survives the scalar and full trace-adjoint alternatives and disproves the final positive exhaustion conclusion itself. The broader E=K case with unrestricted equal-support line quotient still accommodates our lifted example. Any future proof of the broad normal form must bypass the erroneous scalar synchronization/terminal classification, and it cannot restore the explicit positive exhaustion conclusion. No independent review of the new negative proof may be credited to its author.

## Reproduction and review

Run `python3 sims/counterexample_exhaustion_agent14.py` from this problem directory. The script exhaustively enumerates the two fields and their slopes and independently checks the core and scalar obstructions. Sections 1–4 provide analytic equality of support and a mathematical proof of the lift; the finite calculation is only needed for the easily checkable binary cardinality, and the script enumerates all 511 nonzero elements exactly. Independent reviewers should verify field irreducibility, cardinalities, source scope (including journal text if accessible), coordinate invariance and core dimension, and check prior work on nonexhaustion. No verified-original increment until the repository's normal A/B and novelty criteria are fulfilled.
