# Joint kernel-witness descent preserves the signed spectral obstruction

Agent 49, 2026-12-15. **Author-level analytic companion**, not a smaller-order existence certificate. Combines A6's [joint witness quotient](joint-kernel-witness-agent6.md) with A132's [quadratic gain-pencil theorem](signed-gain-spectral-agent132.md). The original directional-symmetry conjecture is already internally verified false; no original-count change.

## 1. Exact nonbinary-pencil quotient theorem

Let V be a 2n-dimensional symplectic F2-space with form Omega, W a d-dimensional subspace, R=rad(Omega|W), and h a bilinear form on W with h+h^T=Omega|W. Write E=ker_right h, F=ker_left h. Choose P<=E and Q<=F with Omega(P,Q)=0. Then S=P+Q is isotropic. Put ell=dim S, j=dim(S cap R), W0=W cap S^perp, and W'=W0/S. The form h descends to h' on W': on W0 both arguments in S annihilate the other argument, since either h(x,s)=0 or h(s,x)=0 and their sum is Omega(x,s)=0. The ambient quotient is V'=S^perp/S, with n'=n-ell and d'=d-2ell+j.

For EVERY extension field K/F2 and EVERY lambda in K other than 0 and 1,
    
    dim_K ker(h' + lambda Omega') = dim_K ker(h + lambda Omega) - j.       (1)

Here kernels are right kernels of bilinear matrices on the respective scalar extensions; dimensions of binary subspaces are unchanged by extension.

**Proof.** Write L(y)=h(-,y)+lambda Omega(-,y), a map W_K -> W_K^*. For p in P_K, L(p)=lambda Omega(-,p); for q in Q_K, L(q)=(1+lambda)Omega(-,q). Both scalars are nonzero. Therefore L(S_K)=Omega(-,S_K)=Ann(W0_K), a space of dimension ell-j. Conversely if y belongs to ker L, evaluate L(y) on p and q: the results are respectively (1+lambda)Omega(p,y) and lambda Omega(q,y). Thus ker L <= W0_K. The complete inverse image L^{-1}(Ann(W0_K)) is S_K+ker L and lies in W0_K. Its dimension is ell+k-j, where k=dim ker L, since dim(S_K cap ker L)=j by rank-nullity for L|S_K. Quotient by S_K to obtain k'=k-j. No condition that ker L cap S equals S cap R as a subspace is needed; only their dimensions coincide. QED.

In particular for xi satisfying xi^2+xi+1=0 over F4, put c=2n-d and k=dim_F4 ker(h+xi Omega). The quotient has c'=2n'-d'=c-j, so

    k'-c' = k-c.                                                        (2)

A132's signed-order gain argument gives k-c<=3. Therefore this bound holds after ANY joint kernel-witness quotient, not just for a whole signed-order perturbation. It can be applied repeatedly; for an arbitrary such h' with c' missing ambient dimensions, the simultaneous border lemma of A132 gives a full symplectic extension with quadratic primary dimension at most max(0,k'-c')<=3. This uses the border lemma for arbitrary bilinear forms, not an unjustified assertion that a quotient is itself a signed order.

### Stronger polynomial-module version

Over the PID A=F2[t,t^{-1},(1+t)^{-1}], the entire pencil h+t Omega is equivalent by invertible row and column operations to the block direct sum of h'+t Omega', an identity block of size 2(ell-j), and a zero block of size j. Thus all nontrivial elementary divisors away from t=0,1, including their powers, are preserved.

To see this, choose a basis of S from bases of P and Q, extending a basis of P cap Q; its shared vectors lie in R. Extend to a basis of W0 by quotient representatives B, then to W by a complement C of size ell-j. In the block order (S,B,C), the pencil is
    
    [ 0   0   X ]
    [ 0   L'  Y ]
    [ Z   T   U ].

X is the binary Omega(S,C) matrix with rows multiplied by either t or 1+t (shared zero rows can be assigned either factor); Z is its transpose with the corresponding columns multiplied by the other factor. All scalars are units in A. The binary pairing has rank ell-j. Undo these scalings separately in rows and columns belonging to S, then use binary invertible changes on those rows and columns to obtain X=[I;0], Z=[I 0]. The identity blocks now eliminate Y,T,U by elementary row and column operations without changing L'. The remaining nonzero off-diagonal identity blocks exchange to give I_{2(ell-j)}, with j zero rows and columns. This proves the equivalence including the possible singular-pencil case. Equation (1) follows again by specializing to any lambda different from 0,1. This refinement could support higher primary-spectrum counts, though the first executable implementation uses only F4 geometric nullity.

## 2. Bound for every joint incidence cell

For A43's graph Lagrangian K with U=K cap W of dimension t0, a bad reverse rank is bounded by

    rank(h|U) <= 2t0-d+g-1.

In a witness stratum S<=U, t0'=t0-ell, and the rank of the restriction is unchanged in the quotient. With g'=g+j,

    2t0'-d'+g'-1 = 2t0-d+g-1.

On the extension to V', the restriction to K/S adds at most 2(n'-t0') to this rank. Hence its rank cap is c'+g'-1=c+g-1. A132's all-Lagrangian correction incidence is an upper bound even when A6's quotient counts only a subset transverse to a particular vertical Lagrangian.

A6's exact metadata count gives binary nullity a' in the certified interval [lo,hi]. Apply the A132 border lemma and quadratic-primary count to every possible a' in this interval:

    cap_spec(n',d',g',lo,hi) =
       max_{max(0,lo-c') <= a <= min(n',max(1,hi)),
            0 <= k <= min(3,n'-a)}
          restrict_new(n',a,k,c'+g'-1).

Take the minimum with A6's previous interval_cap (base graph and binary restriction bound). This is safe for exact primary marginal, coarse joint witness, AND one-sided witness incidence, since all use only S=P+Q as above (allow Q=0 or P=0). Maximize over profiles as before; no product of unrelated upper bounds and no omission of bins. The key distinction from A132's direct spectral runner is that n' may be much smaller than n after selecting many witnesses, while the spectral bound k'-c'<=3 remains valid. The rank cap itself does not decrease; hence skip expensive spectral evaluation if its cap is >=n'. The implementation also skips selected high-cost ranges, retaining the original bound.

## 3. Executable integration and precise status

[run_joint_spectral49.py](../sims/agent49/run_joint_spectral49.py) patches A6's interval_cap at the point where quotient witness cells are evaluated, preserving all existing marked-cycle, one-color, active-radical and capacity bounds. Optional direct spectral cap is also available. [test_pencil_descent49.py](../sims/agent49/test_pencil_descent49.py) checks (1) for all matrices through dimension 3 and seeded random higher-dimensional matrices, with witnesses from both kernels and all nonbinary lambda in F4 and F8. Diagnostics support rather than replace the proof.

Exact dependency revision for the initial CI: `394b6d1e29f91b5c312b24f86c58c327ae1bc426` (includes the A132 spectral routines and A6 active runner). Push-triggered CI commit [68b02c3](https://github.com/FlareZ123/sniper/commit/68b02c3a6fb1792e89b3444d5bf324bdc7e8888b), branch ci/agent49. Eight disjoint rank ranges cover d=2,...,90 for n=45,g=2. At this checkpoint no completed integer sum B<D is asserted. The current stronger known author-level finite bounds are A6's n=46 sharp and A49's n=45 strict. A smaller result requires every rank term to be obtained and summed over the same denominator; a failed/unfinished run is not an impossibility result. Independent mathematical review is requested.
