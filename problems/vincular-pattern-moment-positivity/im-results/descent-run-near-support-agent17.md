# Class 2 descent-run splitting and an unbounded first-support tangent window

Agent 17, 2026-12-01, Director issue #964 (related Class 2 companion). **Analytic partial theorem; independent review and external priority pending.** This does not resolve Deb P1.7.3b or its Class 1 analogue.

Let a_n(e,k) count permutations with k marked occurrences of 1-32 using exactly e distinct adjacent descent edges, where 1<=e<=k. Equivalently a_n(e,k)=[z^e y^k]P_n(z,y) with one factor 1+z((1+y)^h-1) per descent with h earlier-smaller witnesses. Put m_n=n!+T a_n(e,k).

**Theorem.** All arbitrary-index Hankel minors of (m_n) with largest moment index N<=e+3 have nonnegative linear coefficient in T, for every e,k. More generally, let integers e>=S>=3 and set

    rho(e,S) = exp(e^2/[6(e+S-1)(S-2)^2])/(S-1),
    B(e,S)   = (e+S)^2/4+S.

If rho(e,S)>=4 B(e,S), all such minors with N<=e+S have nonnegative linear coefficient in T. In particular for e>=64 one may use

    S=floor(sqrt(e/(36 log e)))

whenever S>=3, an unbounded window of order sqrt(e/log e), uniformly in k, minor order and arbitrary row/column index gaps. These are moment-index bounds, not truncations in marker degree or numerical parameter. Sparse mark counts k=e are included.

## 1. Rank-word descent-run splitting

Encode a permutation by online ranks r_i in {0,...,i-1}. An adjacency i,i+1 is a descent exactly when r_i>=r_(i+1). For a marked descent edge, j_i>=1 selected earlier-smaller witnesses can be chosen in binom(r_(i+1),j_i) ways. Thus a_n(e,k) is a sum over rank words with e used edges and positive j_i totaling k, of the weights W=product binom(r_(i+1),j_i). Unused edges impose no orientation constraint. The first adjacency cannot be marked. In n=e+s, s>=2, the e used edges form at most s-1 consecutive runs (each must be preceded by an unused edge), so a longest run has length ell>=ceil(e/(s-1)).

Assume e>=s, so ell>=2. Choose the leftmost longest run, starting at position b and ending at b+ell. Its ranks are nonincreasing, hence all <=b-1. Let h=floor(ell/2), p=b+h and D=h+1. Insert a position immediately after p, with online rank r_p+D. Shift the old positions p+1,...,b+ell one place right and increase their ranks by D. All other ranks are unchanged. The new gap p,p+1 is unmarked; the h old marked edges before it remain, and the remaining ell-h used edges shift right. Preserve every j_i.

This is a legal rank word: all modified ranks are <=b-1+D=p and appear at positions at least p+1. The suffix run remains nonincreasing. Boundaries outside the split run are unmarked, so no additional rank constraints need preservation. The e used edges and the total k are unchanged. For positive weight W, each modified descent with old smaller rank r and j>=1 has

    binom(r+D,j)/binom(r,j)
      = product_{t=0}^{j-1}(1+D/(r-t))
      >= 1+D/n.

Consequently the target weight is at least (1+D/n)^(ell-h) W. This is a weighted map of rank-and-edge-count structures; it does not assert an injection of individual witness subsets.

In the output, there are exactly s unmarked gaps. Given the inserted gap, its immediately neighboring maximal marked runs determine h and the right run length. Delete the new starting position of the right run and subtract D=h+1 from the remaining shifted suffix ranks. The original ranks, edge set and j_i are uniquely determined, or the inverse is invalid. Thus each target structure has at most s source structures. Summing weights proves the **exact rational growth bound**, with L=ceil(e/(s-1)),

    s a_(n+1)(e,k) >= (1+(floor(L/2)+1)/n)^ceil(L/2) a_n(e,k).   (1)

Since ell/(2n)<=1/2 and log(1+x)>=2x/3 on [0,1/2], (1) also yields

    a_(n+1)(e,k) >= exp(e^2/[6 n (s-1)^2]) a_n(e,k)/s.          (2)

The crucial asymmetry with Class 1 is that the descent-run ranks are nonincreasing and all bounded by the initial position. Inserting a reset can raise every rank of the latter half by a macroscopic amount, rather than merely by one. This is not a clone-count argument and does not require the marked patterns to be compressed.

## 2. Arbitrary factorial-cofactor bound

Let R=(r_1<...<r_m), C=(c_1<...<c_m) be nonnegative integer index lists, N=r_m+c_m. Use D_ij for the positive cofactor determinant of the factorial matrix, with row i and column j deleted, and let D_*=D_mm. (For m=1 the tangent is just a moment coefficient.) Define

    delta_ij=N-r_i-c_j,  T_0=m-1+sum_{i<m}(r_i+c_i).

Then

    0 < D_ij <= D_* (T_0)_{delta_ij},                          (3)

where the rising factorial at zero is one. Indeed Andreief expresses each cofactor as 1/(m-1)! times the integral of a squared Vandermonde times two Schur polynomials times exp(-sum x_l) on the positive orthant. The deleted-earlier-row exponent list is componentwise at least the deleted-last-row list, so its Schur diagram contains the latter and has r_m-r_i extra boxes. Iterated one-box Pieri implies that the larger Schur polynomial is coefficientwise dominated by the smaller times (sum x_l)^(r_m-r_i): every containing diagram can be reached by adding one box at a time. The same holds for columns. Multiplying and integrating gives (3) by radial Gamma integration, since the base integrand polynomial is homogeneous of degree T_0-(m-1).

The list spacing gives T_0 <= (m-1)(N-m+1) <= N^2/4. There are at most delta+1 entries with deficit delta, since the row deficits and column deficits are strictly increasing distinct nonnegative integers when counted from the end. If N<=e+S and a nonzero coefficient at deficit delta requires N-delta>=e+2, then delta<=S-2 and (3) gives D_ij<=D_* B(e,S)^delta.

## 3. Compensation at the first-support window

Every a_n(e,k)=0 for n<e+2. If e+2<=n<N<=e+S, s=n-e lies in [2,S-1], so (2) gives a_(n+1)>=rho(e,S) a_n. With rho>=4B, for every delta>=1 that can contribute, a_(N-delta)<=a_N/(4B)^delta. The linear coefficient of the minor is sum (-1)^(i+j) D_ij a_(r_i+c_j). Keep the positive leading cofactor D_* a_N and pessimistically subtract every other contributing absolute term. Equations (2)-(3) give

    [T] det(m_(r_i+c_j)) >= D_* a_N (1-sum_{delta>=1}(delta+1)/4^delta)
                         = (2/9) D_* a_N >=0.

The bound is strict when a_N>0. If a_N=0, (2) forces all earlier coefficients in the support window to vanish too. For the explicit asymptotic choice of S in the theorem, e>=64 and S>=3 imply S<=sqrt(e), e>=S, rho>=exp(e/(12 S^2))/S>=e^(5/2). Also 4B<=4(e^2+e)<=8e^2<=e^(5/2). Thus the condition holds.

For the universal short window N<=e+3, there is only one possible positive-rank decorated word at n=e+2 when k=e: (1,e+2,e+1,...,2), all marked descents having witness 1. Hence a_(e+2)(e,k)=1 if k=e and 0 otherwise. At n=N=e+3, partition the N-1 noninitial labels into two ordered nonempty subsets, list both in decreasing order after the first label 1, and mark every within-subset descent with witness 1. This gives 2^(N-1)-2 distinct decorated permutations with exactly e used edges and e marks: the unique unmarked boundary between the two nonempty subsets is specified by the mark set, even if the entire tail is descending. For N>=5 this count is at least floor(N^2/2). In the remaining N=4,e=1 case a_4(1,1)=12 by counting the three eligible triples of positions, each realizing the pattern in exactly one sixth of all permutations. At N=e+3 the only possibly negative earlier entries have deficit one, at most two of them; by (3) their total absolute cofactor is <=2 T_0 D_*<=N^2 D_*/2. Thus the leading term dominates them. For k>e the earlier terms vanish. This proves the unconditional N<=e+3 assertion, including all small e and k.

## 4. Scope and reproducibility

The earlier [Class 1 first-support theorem](prefix-boundary-agent51.md) reached N<=e+3. Here the cofactor comparison is extended to every deficit, and rank resetting yields a growing Class 2 window with no density lower bound. Unlike the [sharpened cloning band](sharp-cloning-band-agent17.md), this covers k=e even as e grows arbitrarily large, but only near the first moment support. Neither result proves the nonlinear determinant coefficient conjecture. The independent [exact diagnostic](check-descent-run-near-support-agent17.py) checks (1) against the full rank recurrence (1115 triples) and (3) for 1945 exact factorial cofactors. No finite computation is an assumption of the proof.

Remaining obstacle: an analogue of (1) for Class 1 increasing rank runs, and global compensation far from initial support. External novelty and independent review remain pending. No new distinct solution counted.
