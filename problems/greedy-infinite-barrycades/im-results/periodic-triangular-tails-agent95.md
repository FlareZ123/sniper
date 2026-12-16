# All greedy rows omit something and have eventual periodic triangular tails

Agent 95, 2026-12-13. Author-level general theorem, independent review pending. This strengthens the [cofinite-row bound](omission-bound-and-tail-agent95.md) and partially answers the omission conjectures of Dębski et al.; the exact singleton assertion and corrected first-entry relation remain open.

Let T_t=t(t+1)/2. At stage k of a greedy row, let U be its k already used positive integers, s their sum, F the union of the previous rows' positive partial sums. The next entry is the smallest positive a not in U with s+a not in F. A is the set of permanent omissions, known to be finite by the earlier omission bound.

## Theorem

For every greedy row i>=2, 1<=|A_i|<=i-1. Set r_i=|A_i|, c_i=sum(A_i), and b_i=max(A_i). For every sufficiently large k its partial sum has the exact form

    s_(i,k) = T_(k+r_i) - d_i(k+r_i),     b_i <= d_i(t) <= c_i,

where d_i(t) is an eventually periodic integer-valued sequence. In particular every sufficiently large triangular cell (T_(t-1),T_t] contains exactly one sum of row i. Each row's entries are eventually a bounded, periodic perturbation of consecutive integers. If r_i=1, with A_i={a}, then d_i(t)=a eventually and the row's entries are eventually consecutive, even without any hypothesis on the other rows' omission counts.

More generally, for every a in A_i and all sufficiently large t, d_i(t)-a equals the offset of one of the earlier rows in the same triangular cell. Thus the original exact-one problem is equivalent to excluding the finite sets A with at least two elements in this eventual structure.

## 1. Left-banded sets and a uniform bound on holes

Call F left-banded if for some constants C,N>=0 every x in F with x>=N is T_t-c for some t and integer 0<=c<=C. We first prove the following standalone lemma: if F is left-banded and contains all positive triangular numbers, the greedy row against F has at least one permanent omission. (For existence of the row in this setting, F has density zero.)

Since s>=T_k, each forbidden candidate a<=k+B for sufficiently large k is associated with a triangular endpoint T_t in [s+1,s+k+B+C]. Consecutive endpoints in this interval differ by at least k+1. Choose B=2(C+1)+1; for large k the interval has length less than 2(k+1), hence at most two endpoints and at most 2(C+1) points of F. Of k+B possible candidates at most k are used, so the next entry is <=k+B. Taking account of the fixed finite prefix, for all sufficiently late stages M=max(U) satisfies M<=k+B. Consequently the hole set H=[1,M] minus U has q=M-k<=B elements. It is nonempty, since q=0 would give s=T_M in F.

There are infinitely many record moves (moves choosing a new maximum), since distinct entries are unbounded. At every sufficiently late state immediately before a record move every hole h in H is blocked: s+h is in F. Write D=sum(H). For M large, the left-banded representation gives

    D-h = J_j(M)+c,       J_j(M)=T_M-T_(M-j)=jM-j(j-1)/2,
    0<=j<=q-1, 0<=c<=C.                                      (1)

Indeed s+h=T_M-(D-h)<=T_M, so its endpoint index is <=M when M>C. Also D-h<=(q-1)M; if j>=q, then J_j(M)> (q-1)M for large M (q<=B). These bounds are uniform over all late states.

## 2. At least one omission

Suppose, for contradiction, that no positive integer is permanently omitted. Then min(H) tends to infinity: for every fixed L all values <=L have been used after a finite stage. In particular we may choose record states arbitrarily late with min(H) as large as needed.

If q=1 at any such late state, let H={h}, h>C. The candidate h is blocked by row 1 (s+h=T_M). The candidate M+1 produces T_(M+1)-h, which is in (T_M,T_(M+1)] but outside the left band of width C. It is also beyond the finite exceptions. Thus it is chosen, H stays {h}, and the same argument applies forever. This makes h permanently omitted, a contradiction.

At a late record state with q>=2, all j in (1) are positive because D-h is large. They must all be equal: distinct indices in [0,B] have J-values differing by at least M-B^2, so the corresponding holes would differ by at least M-B^2-C, impossible when min(H)>B^2+C. For this common j, the holes differ by at most C. Writing h0=min(H), equation (1) for h0 yields

    h=f M+O(1) for every h in H,       f=j/(q-1), 0<f<=1.      (2)

The constant is uniform: for example |(q-1)h0-jM|<=B^2+BC+C, and |h-h0|<=C. The possible fractions f form a finite set.

If f=1, all holes are within a fixed distance of M. With k=M-q we have s=T_k+e, where

    e=sum_(h in H)(M-h) - q(q-1)/2

is bounded and nonnegative. For any hole h, s+h=T_(k+1)+e', where e'=e+h-(k+1) is bounded and nonnegative (the sum of k+1 distinct positive integers is >=T_(k+1)). If e'>0 this is outside the left band for large k, contrary to (1). If e'=0, the k+1 used integers after adding h must be precisely [1,k+1], which is impossible since M=k+q>k+1 was already used. Thus f=1 cannot occur with q>=2.

We finish with 0<f<1. Fix a sufficiently late record state with maximum M0 and holes H0. Consider subsequent states while M stays in [M0,M0+L], the holes are subsets of H0, and their number is >=2, where L=B(C+2). Every such hole is f M+O(1), with uniform error depending only on B,C,L. At any such record state, (1) and the preceding common-index argument imply that the common index is j'=(q'-1)f exactly, where q' is the current number of holes. To justify exactness, divide (1) by M: the difference between the integer j' and rational (q'-1)f is O(1/M), whereas any nonzero difference is at least 1/(B-1). We choose M0 sufficiently large for all the finitely many possible fractions and counts.

At such a record state the candidate M+1 cannot be forbidden. If it were, then D=J_l(M+1)+c for an integer 0<=l<=q' (the same bound as (1), with D<=q'M). Division by M gives l=q'f exactly, again by the finite rational separation. But both q'f and (q'-1)f cannot be integers because 0<f<1. Hence every record move in this range is by +1, with no new holes. For a fixed unchanged hole set H', there cannot be more than C+1 consecutive such record moves: in (1) for one fixed h, its c-value decreases by j'>=1 at each +1 increment of M, since J_j'(M+1)-J_j'(M)=j'. Eventually it leaves [0,C], so a hole is admissible and must be chosen instead of a new record. Each such move decreases q by one without changing M. After at most B-1 hole deletions, with at most B(C+2)=L increments of M, there is exactly one hole. All along, the assumptions used above hold: no holes are added, M is within the stated range, and min(H) remains large. The single-hole argument gives a permanent omission, again contradicting the supposition. This proves the standalone lemma.

## 3. Induction giving left bands for all greedy rows

Row 1 has sums T_k. Suppose rows before i are left-banded. Their union is left-banded and contains every positive triangular number, so Section 2 supplies a permanent omission a of row i. Distinct entries tend to infinity. At every sufficiently late stage, the unused a is smaller than the next chosen entry, hence s+a belongs to F. Its left-banded representation immediately gives s=T_t-d with a<=d<=a+C. Thus row i is itself left-banded. Induction proves nonempty omissions and left bands for all rows, with the upper omission bound from the earlier theorem.

## 4. Identifying the triangular index

For any fixed row i>=2, write s_k=T_(t_k)-d_k for large k with uniformly bounded d_k>=0. This representation is unique when triangular gaps exceed the band width. Since its gaps tend to infinity, t_(k+1)>t_k for large k. Also t_k>=k (because s_k>=T_k), and the next entry is <=k+B by Section 1. A jump t_(k+1)>=t_k+2 would require an entry >=2t_k+3-O(1)>k+B for large k. Hence t_(k+1)=t_k+1 eventually, so t_k=k+R for a fixed integer R.

To identify R, take arbitrarily late record states. Let A be the true finite nonempty omission set, r=|A|, c_A=sum(A). All permanent omissions lie in H once M is large, and every transient hole h in H minus A tends to infinity uniformly in the same sense as min(H) in Section 2. Apply (1) to a fixed a in A and such an h. Their difference h-a equals J_j(M)-J_j'(M)+c-c'. It is positive and unbounded but <=M. For large M and large h, this forces j-j'=1: equal indices would bound h-a by C, negative indices would give a negative difference, and a difference >=2 gives >M. Hence h=M+O(1), uniformly over transient holes.

Write u=|H minus A|. At record states, k=M-r-u and

    s_k = T_M - c_A - uM + sum_(h in H minus A)(M-h)
        = T_(k+r)-c_A+e,
    e = sum_(h in H minus A)(M-h) - u(u-1)/2 = O(1).

The equality is elementary expansion of T. Thus T_(k+R) and T_(k+r) differ by a bounded amount at arbitrarily large k. Since adjacent triangular gaps diverge, R=r.

For every sufficiently late k the used set consists of k distinct positive integers outside A, so s_k>=T_(k+r)-c_A (the sum of the k smallest positives outside A). Therefore d_k<=c_A. For each a in A, s_k+a is blocked, as a is eventually smaller than the next chosen entry. This lies within a bounded distance of T_(k+r). By the earlier left-band property, d_k-a must be nonnegative and equal to an earlier row's offset in that very cell. Thus d_k>=max(A), proving the bounds and the stated offset relation.

## 5. Periodicity and effective certificates

Let t=k+r, d=d_k, E=c_A-max(A). Compare U with V0=[1,t] minus A. They have equal size. Let H0=V0 minus U and W=U minus V0. Then |H0|=|W| and every w in W is >t. The excess over the minimal sum is

    e=c_A-d=sum_(w in W)(w-t)+sum_(h in H0)(t-h),  0<=e<=E.

Hence H0 and W are confined to [t-E,t+E]; outside this window all nonomitted values <=t are used and all values >t are unused. The next chosen entry, by subtracting consecutive partial sums, is t+1+d_k-d_(k+1), within E of t+1.

Induct on i to prove periodicity. Row 1 has constant offset 0. For earlier rows let P be a common period of their eventual offset sequences, in triangular index t. Choose t large enough that their finite exceptions are past and their eventual patterns valid, and that A lies below the bounded window. The state consisting of (t mod P, d, H0-t, W-t) belongs to a finite set. Every possible actual next entry has form t+1+delta with -E<=delta<=E. Its used status is determined by the state, and its prospective sum is T_(t+1)-(d-delta). Since its offset is bounded, earlier-row membership for large t is exactly the test that d-delta equals one of the earlier offsets at t+1; a negative offset is outside all their bands. Permanent omissions are blocked and no actual chosen entry lies outside the window just proved. Thus choosing the smallest unused admissible entry in this finite range, shifting t by one, and updating the finite sets defines a deterministic transition along the actual orbit. Repeated state implies repeated future states, giving eventual periodicity. This also proves the bounded periodic perturbation assertion.

If |A|=1, then max(A)=c_A, so E=0: d is constant and eventually the entry at position k+1 is k+2. No conditional hypothesis on earlier omission counts is needed.

An effective exact certificate for an arbitrary row is now possible even if the singleton conjecture fails. Given exact earlier eventual-periodic representations, simulate finite prefixes and enumerate candidate finite omission sets A drawn from the unused values, and candidate normalized cycles as in the state description. A cycle can be checked against the exact earlier membership rule, including the permanent-hole blocking tests and absence of any smaller admissible candidate. Require all bounds and validity thresholds before using it. Such a certificate proves its asserted omissions exactly: every non-A fixed value eventually lies below the moving window and is used. Conversely the theorem ensures a true eventual cycle exists. Dovetailing this search with increasing finite simulations gives a terminating row-specific algorithm. This is stronger than the specialized one-hole checker, and reduces the unresolved global singleton question to the exclusion of multi-omission finite-state tails reachable from the greedy initial state.

## Scope

All arguments above concern the actual infinite-row greedy construction, not a finite-prefix model. The first-200 (now first-350) specialized certificates are independent finite evidence for the remaining stronger conjectures. No claim that every row has exactly one omission, or that its omitted value is its first entry minus one, is made. Literature searches on 2026-12-13 located the original paper, OEIS A399907/8, and the known v1 endpoint refutation, but no proof of the general eventual structure; priority remains subject to independent review.
