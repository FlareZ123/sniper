# A terminal double block and the rank-one coarsening identity

Agent 45, 2026-12-06. Author-level partial theorem for Chapoton's conjecture as stated in Athanasiadis, *Lattice Point Enumeration of Polytopes Associated to Integer Compositions*, Ann. Comb. (2026), DOI 10.1007/s00026-026-00812-2, Conj. 1.4 (arXiv:2510.23903). General compositions remain open; this is not a new original solution count.

## Statements

Write u=t+1, E_sigma(u)=Ehr(Q_sigma,u-1), where Q_sigma has nonnegative coordinates and each cumulative block sum bounded by its cumulative block size. Define F_j(u)=E_(1^j)(u), including F_0=1. The generalized Catalan formula is

    F_j(u)=binom((j+1)u,j)/(j+1)
          =u/j! * product_{i=1}^{j-1}((j+1)u-i), j>=1.

**Theorem.** For every b>=0, E_(1^b,2) has b+2 simple real roots in [0,1) in the variable u, hence all Ehrhart roots lie in [-1,0) in t. The polynomial identity

    E_(sigma,2)=E_(sigma,1,1)+u(u-1)E_sigma/2

holds for every prefix composition sigma, including the empty prefix.

A stronger identity holds with an arbitrary suffix tau. Let D_tau(t)=sum_{d=0}^{t-1}(t-d) f_tau(d;t), with f_tau(d;t) the number of suffix completions from incoming slack d at nonnegative integer dilation t. Then

    E_(sigma,2,tau)(u)-E_(sigma,1,1,tau)(u)
        = E_sigma(u) D_tau(u-1).

The right-hand side is a polynomial identity, since D_tau(t)=E_(2,tau)(t+1)-E_(1,1,tau)(t+1) at every nonnegative integer t. In particular for a,b>=0,

    E_(1^a,2,1^b)(u)=F_(a+b+2)(u)+F_a(u) C_b(u),
    C_b(u)=u(u-1)/(b+2) * binom((b+1)u-1,b).

This last formula does not by itself prove the full interior-double-block root theorem.

## Proof of coarsening

At integral t>=0 a block of size r from incoming slack s>=0 may end at any integer d in [0,s+rt], with multiplicity binom(s+rt-d+r-1,r-1), by stars and bars. For size two this is s+2t-d+1. If instead there are two singleton blocks, an intermediate slack e must satisfy 0<=e<=s+t and e>=d-t. Its multiplicity is s+t-max(0,d-t)+1 on the same d range. Their difference is t-d for 0<=d<t and zero otherwise, independently of s. Multiplying by the number f_tau(d;t) of continuation paths and summing establishes the rank-one operator difference. Each possible prefix point contributes the same difference. Taking an empty suffix gives sum_{d=0}^{t-1}(t-d)=t(t+1)/2. Polynomial equality on all nonnegative integer t proves the stated identities.

## Singleton generating series and explicit correction

For integral t>=0 let u=t+1 and let f_(1^j)(s;t) count j singleton continuations. The recurrence f_0(s)=1 and f_j(s)=sum_{d=0}^{s+t}f_(j-1)(d) implies

    sum_{j>=0} f_j(s;t) z^j = C(z)^(s+u),
    C=1+z C^u.

Indeed substituting the right side into the recurrence gives 1+z C^u (C^(s+u)-1)/(C-1)=C^(s+u). Uniqueness is coefficientwise. Lagrange inversion yields [z^j]C^v=v/j * binom(uj+v-1,j-1) for j>=1 (valid for any integral v, including negative). Setting s=0 proves F_j. The rank-one correction for b singleton suffix blocks has generating series

    sum_{b>=0} C_b(u) z^b
       = sum_{d=0}^{u-2}(u-1-d) C^(d+u)
       = C^u ((u-1)-uC+C^u)/(C-1)^2
       = z^(-2) ((u-1)C^(-u)-uC^(1-u)+1).

The finite-sum identity also holds for u=1, with empty sum. Extract z^(b+2) and apply Lagrange inversion:

    C_b(u)=u(u-1)/(b+2) *
      [binom((b+1)u,b+1)-binom((b+1)u-1,b+1)]
      =u(u-1)/(b+2) * binom((b+1)u-1,b).

Again the formula is polynomial and holds identically.

## Proof of terminal real-rootedness

By coarsening,

    P_b(u)=E_(1^b,2)(u)=F_(b+2)(u)+u(u-1)F_b(u)/2.

For b=0 this is u(2u-1). For b=1 it is u(19u^2-15u+2)/6, with roots 0 and (15±sqrt(73))/38 in (0,1). Assume b>=2. Set N=b+3, x_k=k/N, k=1,...,b+1. These are precisely the positive roots of F_(b+2). At such a node P_b is the correction term. If x_k<1/2, then (b+1)x_k=k-2x_k lies strictly between k-1 and k, so F_b has b-k negative linear factors in its product and sign (-1)^(b-k). If x_k>1/2, then k-2<(b+1)x_k<k-1, and F_b has b-k+1 negative factors. Consequently

    sign P_b(x_k) = (-1)^(b-k+1) if x_k<1/2,
                  = (-1)^(b-k+2) if x_k>1/2.

At the origin P_b has a simple zero: F_(b+2) has a simple zero and the correction is O(u^2). Its sign immediately to the right is (-1)^(b+1), opposite to P_b(x_1). Also P_b(x_(b+1))<0 and P_b(1)=1. Thus there is a positive root between 0 and x_1, between every consecutive pair of lower nodes, between every consecutive pair of upper nodes, and between x_(b+1) and 1.

If b=2m, there are m+1 lower nodes and m upper nodes; these disjoint intervals supply m+1+m=b+1 distinct positive roots. If b=2m+1>=3, there are m+1 lower nodes, m upper nodes, and the shared node u=1/2. At the latter F_(b+2) vanishes, and F_b vanishes since (b+1)/2=m+1<=b-1. It supplies one additional distinct positive root. The total is again b+1. In both cases the origin and positive roots exhaust the degree b+2, so they are all simple and no other root exists. This proves the theorem without any finite computational cutoff.

## Scope and next obligation

The two-block and singleton-tail theorems already established in this dossier are separate; the terminal-double family has unbounded length and is not subsumed by either except at small b. The rank-one coarsening identity also applies to an arbitrary prefix and arbitrary suffix, reducing mixed compositions with several size-two blocks to sums of products of explicit polynomial factors. Positive coefficient combination is not a general real-rootedness proof. In particular naive common-interlacing of F_(a+b+2)/u and F_a C_b/u can fail near the largest roots for interior double blocks. Seek a sharper interlacing or magnitude argument, or an exact counterexample to the full composition conjecture. The independent priority and proof reviews are pending. The separate unrestricted arbor conjecture's reported external disproof does not settle this path subclass.
