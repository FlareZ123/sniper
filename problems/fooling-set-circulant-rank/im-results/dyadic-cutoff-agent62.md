# Dyadic cutoff strengthening via the parity/mean support lemma (Agent62)

Author-level analytic companion, 2026-12-15. This strengthens the [binary-dominant projection theorem](dyadic-projection-payments-agent62.md) from the same run: the two separate repeated-axis numerical conditions are unnecessary, and the remaining cross condition is automatic if one odd prime is simple and the other repeated. No extra original FHLT Q6.2 count.

## Theorem

Let X=2^b, P=p^a, Q=q^c, p,q distinct odd primes, a,c>=1, H=X/2, B=max(P,Q). If

    H>=B,
    (p+q-4)H >= (p-1)Q+(q-1)P-1,

then R_Q(XPQ)=X+PQ-1. In particular for every a>=2 and distinct odd primes p,q,

    X>=2 max(p^a,q)  implies  R_Q(X p^a q)=X+p^a q-1.       (T)

For example (X,P,q)=(64,27,31) gives R_Q(53568)=900. This case is outside the earlier repeated-axis condition 5H>=6q-1 and the large-odd-axis regions. The earlier theorem's general ratio X>=3B-1 remains sufficient, but (T) lowers the single-repeated threshold from 5X>=12B-2 to X>=2B.

The new step is the single-axis cutoff, not a new proof of the already published mixed-projection graph inequality. We first prove the needed parity/mean lemma and odd-slicing consequence.

## 1. Parity and mean share at least one Fourier frequency

Let K be a power of two, K>=4, R and V odd with V>=3. Let f on C_R x C_K x C_V be normalized, real, satisfying f(t,x,y)f(-t,-x,-y)=delta_0(t,x,y). Suppose every t-slice is additive across x,y, and all its nontrivial, nonparity x-Fourier coefficients are independent of t.

The origin slice is additive with one even axis, so f(0,x,y)=delta_x0-J(y), where J(0)=0 and J(y)+J(-y)=1 at y!=0. In particular its nonparity x-coefficients are 1/K. Thus every slice has the form

    f(t,x,y)=delta_x0+d(t)(-1)^x+c_t(y).

Write A(t)=1/K+d(t) for the parity coefficient and M(t)=1/K+mean_y(c_t) for the slice mean. At t=0, A(0)=1/K and M(0)=1/K-(V-1)/(2V)<0.

For t!=0 fix y and evaluate the opposite products at x=0 and x=2, a nonzero even element of C_K. With u=d(t)+c_t(y), v=d(-t)+c_-t(-y), we obtain uv=0 and (1+u)(1+v)=0. Hence u+v=-1. Averaging over y, and also using the known t=0 values, gives the exact identity

    (A+M)_even(t)=2/K-1/2+delta_t0/(2V).                 (1)

Here even(t) denotes the half-sum of the values at t and -t, and all Fourier transforms are normalized by group size.

Every nontrivial t-frequency of A+M has real part 1/(2RV), hence is nonzero. Its constant coefficient is 2/K-1/2+1/(2RV), nonzero: positive for K=4 and negative for K>=8. Therefore supp(A) union supp(M) is all C_R. If their total number of modes were R, the supports would be disjoint. If A lacks zero, Fourier inversion at t=0 would give A(0)=n/(2RV) for some integer n, since the nontrivial coefficients assigned to A have real part 1/(2RV) and their imaginary parts cancel in pairs. This requires n=2RV/K, impossible because K is a multiple of four and RV odd. If M lacks zero, the same computation gives M(0)>=0, contradiction. Thus both must have zero, contradicting disjointness. We have proved

    |supp A union supp M|=R,
    |supp A|+|supp M|>=R+1.                              (2)

The proof includes R=1. It is analytic and uses only the normalized opposite-product condition, additivity of slices, and the fixed nonparity coefficients. In particular it avoids the former exceptional even-axis parity case's reliance on a two-slice classification.

## 2. Odd-prime-power slicing with a large even axis

Suppose now R=r^j is an odd prime power coprime to K,V, V an odd prime power, and f rational normalized on C_R x C_K x C_V. Assume no Fourier mode is nontrivial on both the K- and V-axes. The slices are additive. A49's cross-delta theorem gives, for every pair of nontrivial characters on K,V, their slicing costs a_chi,b_psi satisfy a_chi+b_psi>=R+1. For completeness: take the mixed coefficient of the opposite-product identity; rationality and coprimality give full slicing-conductor orbits. If both sequences have the top R orbit, their total cost is >=2 phi(R)>=R+1. If only one does, sum its values on cosets of the kernel of C_R -> C_(R/r); the other is constant on these cosets, the cross-delta identity descends, and induction plus phi(R) proves the bound. If neither does, periodicity contradicts the nonzero delta. The trivial base has two nonzero constants.

Let a=min a_chi. If a=1, every nontrivial V-character has all R slicing modes. Let e be the greatest R-conductor occurring with any nonparity nontrivial K-character (e>=1). Restrict the slicing coordinate to e C_R, of size R/e. Each nonparity coefficient there is independent of the slicing coordinate, so apply (2) to the parity coefficient and slice mean. Every nontrivial restricted character has e original preimages in any full contributing higher conductor orbit. The union covers all R/e restricted characters and there is at least one overlap. Thus the original parity plus pure mean cost is >= e(R/e-1)+2=R-e+2. The K-nonparity sector has K-2 baseline modes (the origin slice has all K modes), and if e>1 some nonparity orbit of size at least 2 costs at least phi(e) rather than 1. Its extra cost >=2(phi(e)-1)>=e-1. Consequently the K plus mean sector costs >=(K-2)+(e-1)+(R-e+2)=K+R-1. This proves rank>=K+RV-1 when a=1.

More precisely, if E is the total extra slicing cost of nontrivial K-characters beyond K-1 and mu is the total pure slicing mean cost, the same argument gives E+mu>=R. If every nontrivial K-character instead has integer weight s>=2 and the V-characters have weight 1, the weighted cost is at least s(K-1)+RV, and is at least that quantity plus one whenever some K-character is nonconstant in the slicing coordinate (E>=1).

For a>=2, let d be the greatest R-conductor with any nontrivial K-character. On subgroup d C_R, the restriction is additive across K versus (C_(R/d) x C_V); the even axis forces the delta to be on K. Hence every high R-conductor above d occurs with every V-character, including pure slicing means. The high cost is (R-d)V. The low mean has >=1 mode because the additive subgroup mean is nonzero; the origin slice suffices when d=R. The remaining V-cost per character is >=d+1-a by the pair bound. Therefore, exactly as in A49's weighted budget, the gap above K+RV-1 is at least

    (a-1)(K-V)+mu_low+E_low-d,

where mu_low>=1, E_low>=0. In particular if K-V>=R, the gap is >=1. This proves the unweighted no-mixed lower bound K+RV-1 under K>=4 and K-V>=R, including a=1. It also supplies a strict weighted gap when the effective difference M-V>=R with M=1+s(K-1) and a>=2, since the formula is unchanged with effective size M.

## 3. Remove the single-axis conditions

Use the notation of the earlier projection theorem. Let T be the projection of the top-X Fourier modes to C_P x C_Q, and L the projection of the lower-X modes. The dyadic top/lower separation forces T+L to be the whole cofactor. If T contains a mixed point, the earlier graph inequality proves rank>=X+PQ-1 under H>=B. If T is a pure cross with both nonzero axes, the cross condition proves the bound. If T={0}, the A36 no-mixed-top theorem applies. These cases are unchanged.

Suppose T lies entirely in the P-axis and contains a nonzero point. Let h be the greatest X-conductor occurring with any nontrivial Q-character, or 1 if none. Then h<=H. If h=1, apply section 2 with R=P, K=X, V=Q: since X>=2B, X-Q>=P, giving the desired bound.

If h>=2, restrict X to h C_X, of order K=X/h. The restricted f' has no Fourier coefficient simultaneously nontrivial on K and Q. Assign weight s=h to every nontrivial K-character, weight 1 to Q and to pure P modes. By full conductor preimages, original rank is at least this weighted rank W; every active original h-block with a nontrivial Q-conductor e gives additional surplus at least (phi(h)-1)phi(e). Indeed its original h-character orbit collapses to trivial K, so per fixed other characters at most one mode is counted by W; vanished images only improve the surplus. The effective sizes are M=1+h(K-1)=X-h+1 and Q, both odd, with M>=H+1>Q. All weighted nontrivial orbits have size >=2 (the parity orbit of K has weight h). The odd-prime-power slicing allocation of A49 (prime-slice-cross-rank-agent49.md, section 2, exact blob 084cff9b4cb654bbd454d395f7228fa7fa100ab1) gives

    W >= M+P Q-1=X-h+PQ.

If h>=4 and phi(e)>=4, the surplus is >=h-1, enough. For h>=4, the only other possibility is e=3, implying p>=5 (distinct primes). Put d equal to the largest P-conductor of f' occurring with nontrivial K. If d>1, A49's weighted gap estimate is

    W-(M+PQ-1) >= (a-1)(M-Q)+mu+E-d
                 >= 2 phi(d)-d-1 >=2,

using M-Q>=2, mu>=1, E>=2 max(0,phi(d)-a), and p>=5. This covers the at most one-unit shortfall in h-2 surplus. If h=2 and d>1, use section 2: when a=1, K=X/2>=4, E>=1, s=2, so the weighted gap is >=1; when a>=2, M-Q=X-1-Q>=H>=P, so the gap formula gives >=1. That pays h-1=1 even with zero collapsing surplus.

It remains to consider d=1 in any of these shortfall cases. Then f' is additive across K versus P x Q; the even K axis forces the delta. Its entire weighted support is X-h+PQ, with no nontrivial K-character mixed with P. But T contains a nonzero P-axis point by assumption. Any original top-X mixed P-block therefore has image absent from f', and costs at least 2 phi(X)=X original modes beyond the weighted support. This more than pays h-1. The symmetric argument applies when T lies in the Q-axis. All cases prove the strengthened theorem.

## 4. Automatic cross condition when one odd prime is simple

Let P=p^a with a>=2, Q=q prime. Assume H>=max(P,q) and H is a power of two. In fact H-P>=3: if H-P=1, then p^a+1 is a power of two. For even a the left side is 2 mod 8, not a power of two at P>=9; for odd a>=3, factor (p+1)(p^(a-1)-p^(a-2)+...-p+1), the second factor odd and >1, impossible. Since H-P is odd it is at least 3. The cross gap is

    (p-1)(H-q)+(q-1)(H-P)-2H+1
       >= (p-3)H+(4-p)q-2.

For p=3 this is q-2>0. For p>=5 use q<=H-1 to lower bound it by H+p-6>=0. Thus the cross condition is automatic, proving (T).

## 5. Evidence and limits

Seven strict arithmetic declarations in [DyadicCutoff62.lean](../sims/DyadicCutoff62.lean) pass Lean 4.36.0-rc2 with standard axioms only. [Exact diagnostic](../sims/dyadic_cutoff62.py) uses scaled integer sequences with the necessary even-sum identity (1), computes their rational Fourier support by cyclotomic residue sums (not floats), and checks the full union and strict overlap; 9000 trials passed. It also checks 20476 finite profiles of the new binary-dominant condition, including profiles failing the former repeated-axis inequality. The new proof is analytic, unbounded, and needs independent review. The largest-binary range is now closed whenever X>=2 max(P,q), but the central range X<2 max(P,q) not covered by the other established bounds remains. For two repeated odd axes the pure-cross condition is still imposed. No external priority or full Lean Fourier proof claimed.
