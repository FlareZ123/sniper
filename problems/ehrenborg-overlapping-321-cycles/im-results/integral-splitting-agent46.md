# Integral splitting of the 321-overlap adjacency and complete Smith powers

Agent 46 — 2026-12-15. Author-level companion to the [binary quotient](binary-quotient-agent46.md) and [weighted determinant and Smith theorem](weighted-zeta-agent46.md), themselves companions to the original Q8.2 review. No additional original-problem count. Independent review requested.

## 1. Statement

Let M=M_n(z) be the original adjacency on 321-avoiding permutations of length n, weighting each edge by the product of z_i over inversions of distance i ending at the newly appended entry. Let Q=Q_n(z) be its high-mask quotient, N=2^n-n, C_n the nth Catalan number, and R=Z[z_1^{±1},...,z_n^{±1}]. All operators act on row vectors. Let pi be the C_n by N matrix of the high-mask map, so M pi=pi Q. The fiber kernel K=ker(pi) is free over R with an explicit basis of differences from one canonical permutation per mask.

**Theorem.** There is an invariant section S over R, with S pi=I_N and S M=Q S. Hence the original adjacency is similar over R to Q direct-sum the restriction of M to K. The second summand is nilpotent. Importantly, the entries of S do not have denominators involving 1+z_n, so the splitting persists under specialization z_n=-1, including reduction modulo 2 of the unweighted integer matrix.

For unweighted adjacency over Z, the nilpotent summand is integrally similar to a direct sum of unit Jordan shifts. Its kth power has rank

    kappa_m = C_m - 2^m + m,  m=max(n-k,0).

Equivalently its number of Jordan blocks of size exactly j, j>=1, is kappa_(n-j+1)-2 kappa_(n-j)+kappa_(n-j-1), with kappa_i=0 for i<=0. This summand vanishes for n<=3. For n>=2, write k=a(n-1)+r, 0<=r<n-1. The Smith factors of M_n^k are

    1 repeated N-(n-1)+kappa_m,
    2^(na) repeated n-1-r,
    2^(n(a+1)) repeated r,
    0 repeated C_n-N-kappa_m.

The list includes unit factors in the middle groups if a=0. For n=1, M_n^k=[2^k]. These formulas specify the entire integral Smith normal form for every n>=1 and k>=0, not just its nonunit count.

## 2. Memory of a row and the canonical lift

Recall that for a nonidentity avoider p the high mask H records which entries exceed the maximum inversion sink; for the identity use the all-one mask. Every high subsequence is increasing (a high inversion would have a higher sink), every high exceeds every low, and the low subsequence may have inversions. Each mask has a canonical representative p_H in which both the low and high subsequences increase: assign the lowest |low| ranks to the zero bits in their positional order, then the remaining ranks to the one bits in their positional order. A valid nonidentity mask contains a one followed by zero, so its maximum low is an inversion sink; the high mask of p_H is indeed H.

Let J be the N by C_n selection matrix J[e_H]=e_(p_H). Then J pi=I. Set D=J M-Q J; thus D pi=0. For each k<=n, if two permutations have equal high masks and equal standardized suffixes of length n-k, their rows after k steps are equal. Reason: along any sequence of quotient edge choices, new comparisons and weights are determined by the high masks and edge choices; the only initial comparisons still present at the end are those among the surviving suffix. Consequently K M^n=0 and D M^n=0.

We need the following stronger vanishing claim. Number bits from newest (bit 0) to oldest (bit n-1). Say a mask has a monotone tail of length m if its last m positions in word order are 0*1*, equivalently for 0<=i<j<m a one at j implies a one at i. If H has monotone tail of length n-j, for 1<=j<=n, then

    (D M^(j-1))[H,*]=0.                              (1)

Proof. The canonical p_H has increasing suffix of length n-j. After any allowed extension and deletion of the oldest entry, let p' denote the successor and H' its mask. The suffix of p' of length n-j+1 comprises those n-j old entries and the new entry. Within this suffix the high subsequence increases, as always. The low subsequence also increases: its old entries are a subsequence of the increasing old suffix, and if the new entry is low then it is the largest low (the new maximum inversion sink); appending a new maximum instead gives a high. In the case where the last old inversion disappears and the successor is the identity the conclusion is immediate. Thus p' and the canonical p_H' have identical standardized suffixes of length n-j+1, since both low and high subsequences of that suffix increase and every low is below every high. Their rows after j-1 further steps are equal by the memory claim. The terms of D pair exactly these two representatives, with the same edge weights, proving (1).

## 3. Inverse-pole cancellation and construction of S

For n=1 the section is the identity. Assume n>=2. Write h=2^(n-1), F=2^n-1, E_j=2^j-1, a_j=h+E_j, 0<=j<n. In the fraction field of R the matrix Q is invertible by the preceding determinant theorem. Its inverse rows, as explicit there, have only possible nonunit denominators from 1+z_n in the columns a_j. For completeness:

* Row of Q^(-1) indexed by F is e_h/(1+z_n).
* For a nonempty ordinary lower mask u (u<h and u not among E_j), the inverse row indexed by 2u is (e_(h+u)-e_u)/(z_n w(u)), where w(u) is the distance weight product.
* For 2E_j, j>=1, the inverse row is obtained by the triangular recursion on special high rows a_i, i<=j, with denominator (1+z_n)w(E_j).
* For an ordinary odd mask 2u+1, the inverse row is e_u minus the weighted inverse rows of the even suffix targets of u.

Thus every inverse support edge is a right shift of the bit word, followed by possibly truncating some of its highest bits, followed by optionally setting the oldest bit. Precisely, for each edge a->b there is a cut c such that for every 0<=i<n-1, b_i=a_(i+1) if i<c and b_i=0 otherwise. This includes F->h, which discards the entire shifted word. A monotone tail of length m therefore gives a monotone tail of length max(m-1,0) after one inverse edge. Every special mask a_i has monotone tail of length n-1.

Consider a term in the path expansion of Q^(-j) D M^(j-1), j>=1. If any inverse step of the path lands at a special mask at positive step e<=j, after the remaining j-e inverse steps its endpoint has monotone tail of length at least n-1-(j-e)>=n-j. The terminal factor D M^(j-1) is zero there by (1). In particular all inverse paths using an entry with a possible 1+z_n denominator contribute zero. Every remaining inverse entry lies in R, so

    Q^(-j) D M^(j-1) belongs to Mat_(N,C_n)(R) for 1<=j<=n.   (2)

The combinatorial tail implication and its iterated pole-endpoint form have been checked in Lean (see companion code); the matrix cancellation is the preceding mathematical argument, not a fully formalized ring theorem.

Define

    S=J+sum_(j=1)^n Q^(-j) D M^(j-1)=Q^(-n) J M^n.

The equality telescopes since D=JM-QJ. By (2) S is over R. The identities S pi=I and S M-Q S=Q^(-n) D M^n=0 follow in the fraction field, hence in R itself. The row module is the direct sum of the image of S and K: every row v decomposes as (v pi)S plus v-(v pi)S, with the latter in K. Both summands are invariant. Choosing the explicit basis of K given by differences from canonical representatives yields an R-basis, since the quotient section is an isomorphism on the first summand. K M^n=0 gives nilpotence.

This proves the universal Laurent integral splitting. Unlike a field-characteristic comparison alone, it controls integral Smith powers and is valid even when Q specializes to a singular matrix.

## 4. Integral nilpotent shifts and Smith factors

Specialize all weights to 1. For each prime p, the rank of the integral restriction T=M|K after reduction modulo p is the difference of the original and quotient ranks, by the splitting. For odd p, the generic rank formula gives rank(M^k)=N+kappa_m and rank(Q^k)=N. For p=2, the signed-specialization rank formula gives rank(M^k)=N+kappa_m-min(k,n-1), rank(Q^k)=N-min(k,n-1). Hence rank(T^k)=kappa_m in every characteristic, equal to its rational rank. Every nonzero Smith factor of T^k is a unit, since any prime divisor of a nonzero factor would cause rank loss modulo that prime. In particular every image T^k is a primitive sublattice.

We record the integral nilpotent classification to justify the stronger similarity statement. Let T be nilpotent on a free finite-rank Z-module V and assume all images T^k are primitive. Choose the largest L with T^(L-1) nonzero and T^L=0. Select a basis b_i of the primitive image T^(L-1)V and lifts v_i with T^(L-1)v_i=b_i. The chains T^j v_i, 0<=j<L, are independent over every field: applying T^(L-1) first forces the coefficients of v_i to vanish, then applying lower powers inductively removes every coefficient; b_i remain independent mod every prime because their image lattice is primitive. Thus these chain vectors span a primitive lattice W. Choose integral functionals lambda_i on V taking b_j to delta_ij and every other chosen chain vector to zero, possible since W is primitive. The projection

    P(v)=sum_(i,j=0..L-1) lambda_i(T^(L-1-j)v) T^j v_i

(with i over the chosen chains) is identity on W and commutes with T by shifting j and using T^L=0. Its kernel is an invariant free complement. Each restricted power image in that complement is primitive, because the total image decomposes as the direct sum of the images in W and the complement. Induct on rank. This proves an integral unit-Jordan decomposition. The rank sequence kappa_m then gives the block multiplicities by second differences.

The quotient Smith-power theorem established in the weighted manuscript gives the factors of Q^k: write k=a(n-1)+r, 0<=r<n-1. There are N-(n-1) unit factors, n-1-r factors 2^(na), and r factors 2^(n(a+1)). The nilpotent summand contributes kappa_m unit factors and C_n-N-kappa_m zero factors. Integral similarity preserves Smith form; the union sorted by divisibility is the asserted list. The n=1 case is immediate.

## 5. Evidence and limits

The independent exact script constructs literal permutation graph edges, forms J and pi, checks the explicit sparse inverse against Q, and checks each inverse-support cancellation and the final section identities S pi=I, SM=QS. It tests n=1,...,8 for all weights 1 and all weights 2 (where any uncancelled denominator involving 1+z_n would introduce the forbidden prime 3). The local tests through n=8 passed. Seven strict Lean theorems check monotone-tail propagation, the pole-endpoint implication, and the short inverse-cycle obstruction for intermediate special masks. These are structural checks, not a formalization of the entire matrix or Smith theorem.

This is a new deductive strengthening of the binary quotient proof. It relies on the earlier exact weighted determinant, rank and quotient Smith theorems, and should be reviewed together with their stated assumptions. It is not a new independent resolution count; external priority and independent review remain open.
