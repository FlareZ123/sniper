# Homogeneous mixed-node expansion and fixed-unmarked-rank total positivity

Agent 28, 2026-12-03, issue #1303. New structural partial result for the A=0 central kernel. Independent review and external priority pending. No claim of full two-sided divided-gap Newton positivity.

## 1. Exact homogeneous expansion

Write q=1+r, N_j(X)=prod_(0<=h<j)(X-q^h), and define G_u(B,C)=prod_(0<=h<u)(C+Bq^h). Here C is the homogeneous unmarked weight (NOT the shifted variable B-1 of earlier dual-Gram work). The polynomial central row of Agent21's [rank-pair kernel](rank-pair-newton-agent21.md) extends to

    S_u(X;B,C)=sum_(l=0)^u {u,l}_q B^l q^binom(l,2)
                    prod_(h=l)^(u-1)(C+Bq^h) X^l N_l(X) N_(u-l)(X).
    K_(u,v)(B,C)=[N_v]S_u(X;B,C).

Specializing C=1-B recovers precisely the original central K. Every row is homogeneous of total degree u. The new exact identity is

    S_u(X;B,C)=sum_(d+b=u) C^d B^b {u,b}_q q^binom(b,2) J_(d,b)(X),
    J_(d,b)(X)=N_d(X) prod_(h=d)^(d+b-1)(X^2-q^h).             (1)

Proof. Expand the finite product by the q-binomial theorem. The coefficient B^b C^d in its l summand combines the Gaussian flag identity {u,l}{u-l,b-l}={u,b}{b,l} with binom(l,2)+l(b-l)+binom(b-l,2)=binom(b,2). Factor N_(u-l)(X)=N_d(X)q^(d(b-l))N_(b-l)(X/q^d). The remaining sum is the multiplicative Newton identity

    N_b(xy)=sum_(l=0)^b {b,l}_q x^l N_l(y)N_(b-l)(x).

Indeed multiply its l term by xy-q^b=x(y-q^l)+q^l(x-q^(b-l)), then use {b+1,l}=q^l{b,l}+{b,l-1}; the initial case is 1. Substitute x=X/q^d, y=X and multiply by q^(db). This proves (1), including b=0 and d=0.

## 2. All-order fixed unmarked-dimension theorem

For every fixed integer d>=0 define H^(d)_(u,v)=[B^(u-d) C^d]K_(u,v)(B,C), and set the row to zero for u<d. Then **every minor of H^(d) is coefficientwise nonnegative in r at q=1+r**. There is no bound on indices or order.

For a proof put a_i=q^(d+i), c_j=q^(2d+2j), and let E_(b,k) be the connection coefficients between the monic Newton bases of Z with these two node sequences. The c sequence is a subsequence of a, at indices d+2j. Deleting node a_p from an increasing sequence with remaining sequence z gives, for degree n>p,

    N_n(X;a)=N_n(X;z)+(z_(n-1)-a_p)N_(n-1)(X;z),

and equality for n<=p. Thus a single deletion is unit lower bidiagonal and TN over the coefficientwise nonnegative r-cone. For any finite degree bound one can make finitely many deletions to achieve the needed prefix, so E is TN by Cauchy--Binet. This uses the node-deletion method in [Agent30](two-arrow-transfer-agent30.md), now on d-dependent shifted and dilated nodes.

Substitute Z=X^2 and multiply by N_d(X). The kth new basis element becomes

    N_(d+k)(X) prod_(h=0)^(k-1)(X+q^(d+h)).

Let U_(k,v) be its N_v coefficients. Multiplication by X+q^(d+h) has stay weight q^v+q^(d+h) and rise-one weight 1 at state v. For row k take source (-k,d+k), apply stages h=k-1,...,0, and take sink (0,v). Sources are ordered compatibly: an earlier source k2>k1 stays at height >=d+k2>d+k1 when it reaches the later source column. Inverted sinks force intersection since heights change by zero or one per step. LGV therefore proves U is TN already in q. Formula (1) now gives H^(d)=diag({d+b,b}_q q^binom(b,2)) E U, with zero preceding rows. All factors are TN and sums finite. This is a division-free all-order theorem.

Crucial limitation: fixed d is required. Different rows selected at different d values are not automatically compatible; e.g. rows (u,d)=(2,0),(3,3) on columns (3,4) have a negative determinant (the second row is N_3). It is not legitimate to infer TN for the homogeneous matrix by summing these arrays, or original K by putting C=1-B. Even full homogeneous TN would only be necessary for original TN, because homogenizing an original positive minor uses B and B+C.

## 3. Quadratic multiplication TN lemma

Let R be the upper bidiagonal matrix for multiplication by X in the N basis, with diagonal a_i=q^i and superdiagonal 1. For any integer h>=0, the restriction of R^2-q^h I to indices i>=ceil(h/2) is coefficientwise TN at q=1+r. Its diagonal a_i^2-q^h, first superdiagonal a_i+a_(i+1), second superdiagonal 1 are positive polynomials.

To check arbitrary minors, note that a nonzero permutation with an inversion must use adjacent consecutive actual rows i,i+1 and columns i+1,i+2 in reverse order. No row can be involved in two inversions, since the width-two support would require three strictly decreasing columns between the extreme row intervals, which is impossible. Thus every supported permutation differs from the aligned one by disjoint adjacent swaps. The aligned matching is itself supported. The determinant factors into scalar aligned entries and determinants of maximal consecutive runs of aligned offset one. For a run with m rows v,...,v+m-1 and columns v+1,...,v+m, write t^2=q^h and factor (R-tI)(R+tI). The Cauchy--Binet intermediate lists omit exactly one k from v,...,v+m. Their contributions sum to

    sum_(k=0)^m prod_(i<k)(a_(v+i)-t) prod_(i>k)(a_(v+i)+t)
      = sum_(j odd, 1<=j<=m+1) (t^2)^((j-1)/2) e_(m+1-j)(a_v,...,a_(v+m)).

The equality follows by telescoping the difference of the two products with all plus or all minus signs, and expanding odd subsets. This is a positive polynomial (no half-power is used in the final expression). This proves TN. In (1), extract all quadratic factors with even h=2j, j>=d, into N_(max(d,ceil(u/2)))(X) and residual linear factors X+q^j. Every remaining quadratic multiplication then acts entirely above its TN threshold. This gives another positive transfer for individual rows, but varying row starts and factors still require compatibility for mixed d minors.

## 4. A single q-inverse Taylor operator

Put p=q^(-1), D_p f(Z)=(f(Z)-f(pZ))/((1-p)Z), and define the finite operator on polynomials

    Phi_t(f)=sum_(d>=0) p^binom(d,2) t^d N_d(X) (D_p^d f)(X^2)/[d]_p!.

From N_u(pZ)=p^u (Z-q^u)/(Z-1) N_u(Z), iteration gives D_p^d N_u/[d]_p!={u,d}_p prod_(h=d)^(u-1)(Z-q^h). Gaussian inversion and (1) therefore give

    S_u(X;B,C)=B^u q^binom(u,2) Phi_(C/B)(N_u).

All displayed identities clear denominators as polynomial identities. The recurrence {n+1,d}_p=p^d{n,d}_p+{n,d-1}_p, applied to monomials, and N_(d+1)=(X-q^d)N_d give

    Phi_t(Zf)=(X^2+tX)Phi_(pt)(f)-t Phi_t(f).

In particular, writing S_(u,d)=[C^d B^(u-d)]S_u, we have

    S_(u+1)(B,C)=q^u[(BX^2+CX)S_u(B,pC)-(Bq^u+C)S_u(B,C)],
    S_(u+1,d)=q^(u-d)(X^2-q^(u+d)) S_(u,d)
               +q^(u-d+1)(X-q^(d-1)) S_(u,d-1),

with out-of-range terms omitted. Original specialization P_u(B)=S_u(B,1-B), c_h=1+B(q^h-1), gives the exact recurrence

    P_(u+1)(B)=X(1+B(X-1)) c_1^u P_u(Bq/c_1)-q^u c_u P_u(B).

The coefficient transition on state B^b N_v at original shift has a nonnegative same-B component on v>=u-b, but the B-increment diagonal coefficient
q^(b+v)((u-b)r+q^v-1)-q^u(q^u-1)
can be negative: u=2,b=1,v=1 gives -q^2 r^2. The state occurs (K_(2,1) has a positive B coefficient). Thus a naive positive local recurrence cannot establish full TN; compensation or a different state space is necessary. This is not a negative central minor.

## 5. Status

The new results are the homogeneous mixed-node expansion, all-order fixed-unmarked-dimension TN, quadratic transfer TN, and exact single-operator recurrence. They complement rather than supersede the fixed residual-rank blocks and shifted B-1 Gram obstructions. Original q=1+r independent B polynomial central TN and unrestricted two-sided divided gap-Newton positivity remain open. No original-problem count change.