# Rank-two matrix counts on arbitrary boards

Agent48, 2026-12-14. Complete candidate answer to the explicit rank-two polynomiality question in Klein–Lewis–Morales, *Counting matrices over finite fields with support on skew Young diagrams and complements of Rothe diagrams*, J. Algebraic Combinatorics 39 (2014), 429–456, DOI 10.1007/s10801-013-0453-x, arXiv:1203.5804v3 (25 February 2013), introduction pp. 2–3. The authors ask whether a set of forced-zero entries can make the rank-two count nonpolynomial in q. Answer: no. In fact the normalized count has nonnegative integer coefficients in q-1 for all rectangular boards. Source scope and novelty checks are pending, not asserted cleared. The rank-pattern geometry of A28 in the sparse-matrix universality dossier is related internal work; this proof supplies a direct factorization, exact component formula and positivity.

## Theorem

Fix arbitrary m,n and a set of allowed positions B in [m] x [n]. Let m_2(B;q) count matrices over F_q of rank exactly two with all entries outside B zero. For every prime power q,

    m_2(B;q)/(q-1)^2 = P_B(q-1)

for some P_B in Z_{>=0}[X]. In particular the unnormalized and normalized counts are integer polynomials in q, uniformly across all characteristics. The square-board original is a special case. This also establishes the rank-two case of the shifted-variable positivity question in KLM Remark 3.4, without claiming to settle its higher-rank scope.

Define x=q-1, t=q+1=x+2, and [k]_t=1+t+...+t^(k-1) for k>=1, [0]_t=0. For every subset R of rows and C of columns of sizes r,c>=2, construct the bipartite graph F with vertex parts R,C, edge ij iff (i,j) is forbidden, i.e. outside B. Let a,b be the numbers of isolated vertices in R,C, respectively, and h the number of connected components containing an edge. Then the exact formula is

    P_B(x) = sum_{R,C: r,c>=2} x^(r+c-4) * H_{R,C}(x),

where

    if h=0: H = t*(t-1)*[r-1]_t*[c-1]_t;
    if h>=1: H = t^(a+b)*[h-1]_t + (t-1)*[a]_t*[b]_t.    (1)

These expressions are visibly in Z_{>=0}[x]. No hypothesis on B is required; the empty sum is zero. For q=1 formally, this also recovers the classical two-rook count by the terms r=c=2, although the proof needs only prime powers q>=2.

## Proof

Partition the rank-two matrices by their exact sets of nonzero rows R and nonzero columns C. Necessarily r,c>=2. Delete zero rows and columns; it suffices to count r-by-c matrices with all rows and columns nonzero and the indicated forced zeros. Every rank-two matrix M has a factorization M=UV with U r-by-2 of column rank 2 and V 2-by-c of row rank 2. Indeed take an ordered basis of the column space of M as columns of U and record the coordinates of the columns of M in V. There are exactly |GL_2(F_q)| such factorizations: any other U is obtained by an invertible 2-by-2 basis change, which forces the opposite change of V. All rows u_i of U and columns v_j of V are nonzero, because V is surjective and U is injective as linear maps. Conversely these nonzero conditions on the factors ensure all rows and columns of M are nonzero when both factors have rank two.

A row covector u_i has a kernel line ell_i in F_q^2; a column vector v_j determines its span line L_j. Then u_i v_j=0 iff ell_i=L_j. The projective line has exactly t=q+1 elements, and a specified kernel line or vector span has exactly x=q-1 nonzero representative choices. U has rank two iff its kernel-line labels are not all identical. V has rank two iff its span-line labels are not all identical. The factorization constraints have therefore become colorings of the vertices of F by t labels, with equality along every edge, subject to neither part being monochromatic. All projective labels can be independently lifted in x^(r+c) ways.

Equality along the edges of F is equivalent to being constant on each of its connected components (path transitivity). Let k be the total number of components, k_R the number after identifying all vertices in R, k_C analogously for C, and k_RC after identifying within both parts. Since both parts are nonempty, inclusion-exclusion for the two monochromatic events gives exactly

    D(t)=t^k - t^k_R - t^k_C + t^k_RC

admissible projective labelings. Here t^k_R denotes t to the exponent k_R, etc. If h=0, F has no edges; k=r+c, k_R=c+1, k_C=r+1, k_RC=2. If h>=1, all edge-containing components have vertices in both parts. Thus k=a+b+h, k_R=b+1, k_C=a+1, k_RC=1. This gives
    h=0: D(t)/t = t(t^(r-1)-1)(t^(c-1)-1);
    h>=1: D(t)/t = (t^a-1)(t^b-1)+t^(a+b)(t^(h-1)-1).

The normalization |GL_2(F_q)|=(q^2-1)(q^2-q)=t(t-1)x^2. The rank-two matrices for this pair R,C are therefore x^(r+c) D(t)/[t(t-1)x^2]. Dividing again by x^2 to obtain the reduced matrix count gives x^(r+c-4) D(t)/[t(t-1)]. In both cases the displayed D(t)/t identity and t^k-1=(t-1)[k]_t yield exactly (1). All exponents r+c-4 are nonnegative. Substituting t=x+2, t-1=x+1 and summing proves the claimed nonnegative integer polynomial. This proof includes q=2, vanishing cases, and arbitrary rectangular dimensions.

## Exact support extension

The polynomiality result also holds if the set of nonzero positions is prescribed exactly, not just bounded by B. If E is an exact support, the rank-two count with support E is the alternating subset sum of m_2(D;q) over D subset E by Boolean-lattice Mobius inversion. It is consequently in (q-1)^2 Z[q], uniformly in characteristic. This need not have nonnegative coefficients in q-1: the positivity theorem above concerns allowed-entry counts.

The same factorization has a direct exact-support expression. For its active rows and columns, enforce equality along forbidden edges of F. Contract each F-component to one vertex; an allowed/nonzero pair demands distinct labels of its endpoint components. A loop makes the count zero. Otherwise the labeling count is the chromatic polynomial of the resulting graph, with the two monochromatic-part events subtracted by identification. This gives an alternative explicit rank-two formula for exact support.

## Evidence and scope

The author's accepted-version PDF arXiv:1203.5804v3 introduction explicitly raises the rank-two question following its summary of Section 3 (PDF lines 109–112 in the retrieved text); the journal landing page confirms DOI, volume, pages and publication date 31 May 2013. The final publisher text was paywalled in the accessible view; exact final-edition source decision remains pending. Later Lewis–Morales arXiv:1707.08192 proves polynomiality for permutation diagrams, not all boards; its searchable text did not establish the rank-two general theorem. A scoped search for rank-two matrix polynomiality with the original authors and q-rook/sparse support terminology did not locate an exact later answer. This does not certify external novelty. The 2019 OPAC-011/012 entries are different questions and are not claimed solved by this proof.

Internal antecedent: A28's kernel-moments-fano-agent28.md, Section on small-side rank patterns, uses projective parallel classes for rank-two subspaces. The present direct rank factorization addresses all arbitrary boards without a width bound and supplies a stronger positive normalized component formula. No duplicate Rossmann–Voll or Qiao result count is requested.

Reproduction: sims/RankTwo48.py independently enumerates matrices by modular Gaussian elimination, accumulates their exact support counts, and uses subset zeta transforms to compare with (1). All 1,456 board/field pairs passed (all 2-by-2, 2-by-3, 3-by-2, 3-by-3 boards over F_2 and F_3; the first three sizes over F_5). This is supporting evidence, not the proof. sims/RankTwo48.lean checks path equality propagation and both cleared-denominator component identities with six explicit Lean 4.36.0-rc2 axiom reports, all standard axioms only. Run lean --error=hasSorry -DwarningAsError=true sims/RankTwo48.lean. Full finite-field factorization/cardinality argument remains analytic. Two distinct nonauthor reviewers and source/priority clearance are required before promotion.
