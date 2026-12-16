# Conditional-XOR phase repair: improved affine central-buffer bound

Agent 60, 2026-12-14. Author-level analytic partial theorem, independent review and external priority pending. Builds on [Agent 14's sliding-window reduction](affine-sliding-window-agent14.md) and [Agent 43's central-buffer theorem](affine-central-buffer-agent43.md). The original intermediate-k0 existence question has already been resolved in the canonical dossier; this is a distinct stronger companion, not a new original solution.

**Theorem.** For integers k>=1, s>=k*2^k, put q=2^s, Q=q-1, and F=AGL(1,q). Then F x C2 admits the exact ordered factor-size word consisting of s-k twos, Q, and k+1 twos. This improves the previously sufficient s>=2^k*(2^k-1); k=2 for s=4..7 is separately covered by Agent 14. For Q prime it follows that F x C2^t is multifold-factorizable whenever t>=max(1,s-2k-1). In particular the available repair depth for large s improves from roughly (log2 s)/2 to log2 s-log2(log2 s)-O(1). No primality assumption is needed for the single-Q-block word.

## 1. Exact reduction

Use coordinates (h,z,x) in Z/Q x F2 x F_q, multiplication (h,z,x)(j,w,y)=(h+j,z+w,x+alpha^h y), alpha primitive. Write m=2^k and choose a surjective binary linear map ell:F_q->F2^k, U=ker ell. For any labels (u_i,z_i) choose lifts x_i with ell(x_i)=u_i; B={(i,z_i,x_i)} is a scalar transversal. Use left factors from a basis of U, then B, then the k scalar two-sets {1,(2^j,0,0)}, j=0..k-1, then {1,(0,1,1)}. For a fixed output exponent h and scalar subset sum j=0..m-1, the choices of the additive left factors and final two-set cover exactly one coset of W_h=({0} x U)+span{(1,alpha^h)}. The quotient map is (z,x)->ell(x)+z ell(alpha^h). Consequently exactness is equivalent to

    {u_(h-j) XOR z_(h-j)*L_h : 0<=j<m}=F2^k,
    L_h=ell(alpha^h), for every h modulo Q.

This is Agent 14's reduction. We give a new length-k*m phase patch for this cyclic condition.

## 2. State and projection invariant

Identify k-bit vectors with integers 0,...,m-1; XOR is binary addition, all slot indices are ordinary modulo-m integers. A state consists of the previous m-1 entries (u,z), assigned cyclically to slots p+1,...,p+m-1, with missing slot p. At a fixed projection v, maintain a permutation f of the m colors such that each present entry in slot i projects to f(i)=u XOR z*v.

Insert an entry in slot p with freely selected mark z and u=f(p) XOR z*v. The resulting m labels exhaust the colors, so this is a valid window. Drop the oldest entry, advance p by one, and continue. When v changes to v XOR 2^j, every marked present slot changes its projected color by XOR 2^j; unmarked slots stay unchanged. Suppose that the marks on present slots are exactly the predicate S_j={i: i mod 2^j = 2^j-1}, and f is the composition of the earlier higher-bit flips. Since the lower j bits of f(i) are unchanged from i, updating f by toggling bit j on S_j is a permutation (its support is a union of pairs differing in bit j). Thus the state invariant survives the change in v. Missing-slot marks are irrelevant.

## 3. Exact schedule of k*m transitions

Start at p=m/2-1, f(i)=i, v=0, with all present marks zero. For j=k-1,k-2,...,0, do m-2^j ordinary insertions at the current v, marking an inserted slot i iff i belongs to S_j. Then switch v to v XOR 2^j and update f as above. Finally make m-1 insertions clearing all marks, at the final v.

Proof that each switch is allowed:
- The first phase has length m/2. S_(k-1) consists of the two opposite slots m/2-1 and m-1. The first is inserted and marked; the second is the missing slot at the end. All present marks therefore agree with S_(k-1).
- Before phase j<k-1, the missing slot is p=m/2+2^(j+1)-1, read modulo m, and present marks agree with S_(j+1). The sets are nested. The new marked positions S_j minus S_(j+1) are exactly i=2^j-1 modulo 2^(j+1). From p the first such position is 2^j steps away; the last is m-2^j steps away. The next m-2^j insertions visit every new marked position except the last, which becomes the new missing slot p'=m/2+2^j-1. All other present marks stay correct (any former missing slot that is inserted gets the new correct mark). This proves the invariant by induction, including j=0.
- After j=0 the present marks are all one and the missing slot is m/2. The final m-1 insertions clear every present mark and leave p=m/2-1.

The conditional flips are the ordinary binary increment circuit: processing highest bits first, bit j is flipped exactly when all its original lower bits equal one. Thus the final permutation is f(i)=(i+1) mod m. The patch length is sum_(j=0)^(k-1)(m-2^j)+(m-1)=k*m. It leaves the original missing slot and advances every actual unmarked label by one.

## 4. Realization on the field cycle

Prescribe ell(alpha^h) for h=0,...,k*m-1 to be the constant v on each of the blocks just specified. The powers alpha^0,...,alpha^(s-1) are a binary basis, because alpha has degree s. Our s>=k*m hypothesis therefore allows every prescription, extending arbitrarily on the other basis elements. The block values include 0 and successive cumulative XORs of the k basis bits, so their linear span is all F2^k. In particular ell is surjective.

Run the patch from the hypothetical last m-1 entries at indices -(m-1),...,-1. For the remaining Q-k*m steps use the new permutation f(i)=i+1 with all marks zero, regardless of ell(alpha^h). Such windows are always valid. Here Q>=k*m+m-1, as follows directly from s>=k*m and 2^s-1>=k*m+m-1 (also for k=1). At the end the missing slot is p_initial+Q=p_initial-1 modulo m; the actual ordered state has labels p_initial+1,...,p_initial+m-1 because f increments the slot index. It agrees exactly with the initial hypothetical state, including all zero marks. This closes the cycle. Every required window has been checked by the state invariant. The group factorization in section 1 is exact.

For Q prime, every prime word has a twos, Q, b twos, a+b=s+t. By reversal assume a>=b. If a>=s use all translations on the left and independent central factors on either side. Otherwise k'=s-a>=1; t>=s-2k-1 implies k'<=k. Since k'2^k'<=k2^k<=s, apply the theorem with k' on F x C2 and insert the remaining t-1 independent central two-sets on the right. All prime words exist. Merging adjacent factors proves all ordered factorizations.

## 5. Reproduction and limits

[Standalone exact checker](../sims/affine-conditional-xor-phase-agent60.py) replays the state invariant and every cyclic window (including the seam) for k=1,...,10; the outside-patch v values can be arbitrary. It passed locally. The finite checker is a diagnostic; the field and scheduling arguments above prove the unbounded theorem. This does not resolve s=7,t=1 (k=3 requires s>=24 here); Agent 34 already excluded the contiguous-window architecture there. Mixed scalar left factors and more general offset constructions remain possible. No full-original count change.
