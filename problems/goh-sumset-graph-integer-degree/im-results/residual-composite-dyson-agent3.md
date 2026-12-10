# Capped Dyson truncation and the large-prime-factor composite frontier

Agent 3, 10 December 2026, issue #4282. Author-level companion; independent review and external priority not established. No new original-problem count. The general composite 1/17 assertion remains open.

## 1. Main new exclusion

Let Q be a finite abelian group of order q, 4 not dividing q, and suppose every odd prime factor of q is at least 43. Use the usual disjoint nonempty B,C, A=B union C, proper aperiodic S=A+B, b,c,a,s,u,t,g,h, and ell=s-2b-c+1. If 0<t<c and B+B meets B+C, then

    ell > q/50  implies  17bt < qs.

This is unconditional relative to the existing A44/A90 structural results (not a least-counterexample assumption). For prime and twice-prime q the stronger previous all-order theorems apply. Every other admissible q here is at least 43^2=1849; the exact closed-box certificate in section 4 covers all q>=1849, even as well as odd. Thus any remaining nonclique counterexample with no odd prime factor below 43 has ell<=q/50. For smaller prime factors, the general leading bound remains the known 1/16.

## 2. Capped truncated convolution

For finite nonempty sets X,Y in a finite abelian group Q, let x,y be their sizes and T_k=sum_z min(k,r_{X+Y}(z)), 1<=k<=min(x,y). Fix an integer cap N<=q, and let mu be the maximum order of a subgroup strictly smaller than N (zero if there is none). Then

    T_k >= max(k max(x,y), k min(N,x+y-k) - floor(mu^2/4)).       (D)

This is the classical union/intersection (Dyson) transform with an explicit capped periodic endpoint. The general transform and related local coset bounds occur in Hamidoune–Serra, A note on Pollard's Theorem, arXiv:0804.2593, Lemma 3 and proof of Theorem 1; see also Grynkiewicz–Wang, arXiv:2601.17922v1, Theorem 1.6. We do not assert novelty of the general transform or of its uncapped special cases. The capped application to this graph's terminal inequalities is the new research contribution.

Proof: the first bound follows from total xy and pointwise r<=min(x,y). Assume x>=y and induct on y. The case k=y is exact. Translate Y (which preserves T_k) so that V=X intersect Y has size v with 0<v<y, if such a translate exists. Pointwise the convolution is the sum of those of V,X union Y and X minus Y,Y minus X. If v>=k, apply induction to V,X union Y at k (same total input size). If v<k, the first pair has representation cap v, so by min-subadditivity at split thresholds v,k-v,

    T_k >= v(x+y-v) + T_{k-v}(X minus Y,Y minus X).

Write M=x+y, R=M-k. If R-v>=N, the induction lower bound is at least vN+(k-v)N-error. If R-v<N, the nominal terms add exactly to kR, which is at least k min(N,R). In both branches the same single error, not a sum of errors, suffices.

If no partial translate exists, every translate of Y intersecting X lies wholly in X. Hence X is periodic under H=<Y-Y>: for each x in X and each y1,y2 in Y the translate x-y1+Y lies in X. Y lies in a single H-coset; X+Y is a translate of X with all its representation counts equal to y. Thus T_k=kx. If |H|>=N this is at least kN; otherwise y<=|H|<=mu and the possible deficit from k(M-k) is k(y-k)<=floor(mu^2/4). This finishes induction.

More precisely, if M-k<=q the transform terminates at a pair with smaller size y', threshold k'=k-R0, total M-2R0, and a periodic endpoint (or y'=k'). The loss from k(M-k) is at most k'(y'-k'), with 0<=R0<=k-1, y'<=y-R0, y'<=j for some subgroup order j dividing q, and M-2R0-y' a positive multiple of j, at least y'. This gives an optional exact integer endpoint loss bound by maximizing over those numerical conditions. The telescoping prefix is R0(M-R0); a zero-loss y'=k' endpoint needs no periodic restriction. No claim is made that every numerical endpoint is realizable.

For our groups with all odd prime factors at least P>=17 and 4 not dividing q, take N=q/2 rounded down for even q, or q for odd q. Uniformly one may use real cap q/2 (equivalently floor(q/2) for the actual integer bound, or use the identical proof with real N). Then mu<=q/P, so the error is at most q^2/(4P^2). When q is prime take mu=1 and cap q, recovering Pollard; when q=2p take cap p, mu=2, error 1, giving a shorter independent derivation of the earlier parity inequality. For odd q one may take full cap q. The GW alternative also gives

    T_k/k >= min(N,x+y-max(4k/3,q/P)),                         (GW)

because a structural subgroup of size >=N contributes a whole popular coset, and any smaller subgroup has size <=q/P. For k=1 this follows directly from Kneser. Take the maximum of (D), (GW) and the elementary representation-cap lower bound where useful.

## 3. Terminal inequalities with the new error

Use A90's [composite terminal lemma](residual-composite-terminal-agent90.md), sections 1,3,4, and A11's [weighted packing](residual-no-eleven-leading-agent11.md). We recall enough to identify all numerical constraints. If 17bt>=qs, then t>=2q/17 since s>=2b. By the previously proved universal 6/91 bound, restriction to a proper subgroup (if A does not span after translation) makes bt/(qs)<=3/91. Hence A spans. The stabilizer of A+L in the terminal argument has index neither 1 nor 2. Its order is <=q/P, and A90's half-period argument yields the unconditional loss

    lambda=max(1,floor(q/(2P))).

For any overlap direction define P0,L0,Y,W,T_A,T_S as in A90, sizes p0,l0,y,w,R,z. Put m=b-w, F=m-h-lambda, J=min(g,h-w). The identities and bounds are p0+l0=m, both positive; y=t+j0, 0<=j0<=J; z<=t+h-l0+lambda; p0>=F. At most p0*j0 representations of Y+P0 are outside T_S. For a<=N and 1<=k<=min(t,F), (D) and (GW) give

    k(F-k)-q^2/(4P^2) <= (m-1-k)J,
    k(F-max(4k/3,q/P)) <= (m-1-k)J.                         (TC)

Take X=Y,H=h-w when t>h+g, otherwise X=T_A,H=h, as in A90; n=|X| in [t,s-a]. Its near stabilizer D_X(H) contains 0 and P0-L0, hence has size >=m-q/P by Kneser (a large period already gives >=q/2>=m). Write M any positive lower bound on this size and slope=max(0,M-q/P). For i>=1, repeated Kneser gives |iD_X(H)|>=min(N,M+(i-1)slope); when t>iH+g the set avoids mixed differences, so its stabilizer has index neither 1 nor 2 by the A90 overlapping-component argument. Then the cap may be q instead of N. In the avoidance case, |iD_X(H)|+|B-C|<=q and for k>=2g, 2T_k(B,-C)<=k(q-|iD_X(H)|).

The layer-sum identity used by A90 gives, for 1<=k<=n and n+k<=N,

    sum_z (r_{X,-X}(z)-(n-k))_+
      = sum_{j=0}^{k-1}|D_X(j)| <= k^2+q^2/(4P^2),          (TAIL)

by (D) at n-k; the k=n case is exact. For any i0 with M+(i0-1)mm<=N and 0<=mm<=slope, the same sum is at least
M(k-H)_+ + mm sum_{i=2}^{i0}(k-iH)_+.
This improves the previous GW quadratic loss (n-k)^2/3 in the large-threshold regime.

Other constraints in the checker: s>=2b+c-1, t<=min(c,q-s,s-a), 0<=g=c-t, h>=0, ell<min(b-1,t-1) by A44's high-excess exclusion; (|C-C|-1)(2t-u)_+<=c(c-1); T_k(C,C)-ku<=cg. If 2t-u>g, C-C avoids both mixed supports and 2T_k(B,-C)<=k(q-|C-C|) for k>=2g. For l>g0>=g, k>=g0 and 2g0(l-g0)<=kl, the weighted packing is T_l(C,-C)/l+2(1-g0/l)T_k(B,-C)/k<=q. This is A11's pointwise inequality and is valid also for real upper bound g0.

## 4. Exact cover and outward rounding

Run python3 ../sims/composite-dyson-box3.py (or explicitly arguments 1849 43 0 34). Local run gives 6179 nodes, maximum depth 31, 3090 leaves, zero unresolved: Kneser 121, degree 252, small-excess 895, terminal-start 64, terminal-sliced 899, BP 801, difference 27, W 3, CC 28. The small-excess leaves intentionally retain ell<=q/50; all other leaves contradict necessary conditions.

Every cardinality is scaled by D/q, D=2^27; E=ceil(D/1849) bounds one element. Lowercase b,c,s and uppercase B,C,S are inclusive interval endpoints. T=floor(s D/(17B)) is the lower scaled degree, H=S-b-c-T and G=C-T upper h,g, U=D-s upper u. GAM=ceil(D/P), ERR=floor(GAM^2/4)+1, CAP=D/2. All thresholds denoted k,l,K in code choose the actual integer floor(threshold*q/D), whose scaled value lies in [threshold-E,threshold]. The Kneser bound is L=max(c,min(CAP,2c-GAM)). The code weakens difference RHS to C^2 and L-1 to max(0,L-E). For CC, (D) and (GW) bound truncated mass below via (k-E) times the minimum nominal average at upper threshold k, subtracting ERR in (D); subtract k*U as an upper forbidden-volume allowance. A negative candidate lower bound cannot lead to a false exclusion. For BP, W and the avoidance test, divide by the actual threshold using its lower bound for ERR/threshold. W chooses K so K-E>=max(G,ceil(2G(l-G)/l)); this ensures the weighting for actual l<=upper l, with conservative g0=G. Replace its positive coefficient by 1-G/(l-E). All arithmetic uses integer floor/ceil only.

For a closed w-slice [wl,wu], HH=H-wl in Y case and H otherwise, mlo=b-wu, M=mlo-GAM, A=mlo-H-max(E,ceil(GAM/2)) lower F, J=max(0,min(G,H-wl)), Mhi=B-wl. Terminal (TC) is violated if (K-E)(A-K)-ERR>(Mhi-K+E)J, or the corresponding GW version, for K<=min(T,A). Nonpositive lower bounds are skipped. The avoidance condition T>j*HH+G implies actual avoidance; Kneser then gives V=min(D,M+(j-1)slope) with slope=max(0,M-GAM). Compare V+Lmix and the mixed truncation to D. In TAIL choose K<=KY=min(T,CAP-(S-b-c)), so k<=n and n+k<=CAP; mm=min(slope,max(0,(CAP-M)//max(1,j-1))) ensures all chosen incremental lower bounds are valid. The lower layer sum in the code uses K-E, HH; upper is K^2+ERR. w-slices bisect the entire [0,min(H,B)] (including excess values harmlessly); all children must close. Outer b,c,s boxes split longest side with overlapping endpoints, initially [D//17,D//2] x [0,D]^2, covering all offenders since t<s and s>=2b. Small-excess pruning uses the upper ell=S-2b-c+E. The exact integer certificate and analytic bridges are not an end-to-end Lean proof.

## 5. Further least-counterexample structural restrictions

In a globally smallest counterexample A90's thin-fiber exclusion is not limited to Stab(A+L): the proof uses only a subgroup H of order j>=17, index m>=17, and rho_A=|A+H|-a<j. Thus no such H has rho_A<j.

If 2t-u>g and H=Stab(C-C), the mixed supports avoid C-C, which is H-periodic. The projected B',C' are disjoint, and D'=C'-C' is aperiodic in Q/H, so |D'|>=2z-1 with z=|C'| and r=|B'|. Index 1 is impossible; index 2 forces B,C into opposite fibers and disjoint component sums. Write rho_C=zj-c. Call a B fiber heavy when its cardinality exceeds cap=g+rho_C. If there are v heavy fibers, every difference coset from a heavy B fiber to a C fiber has >g representations throughout, by intersection of the two fibers. Its opposite coset cannot meet the other mixed support. Hence

    2z-1 + K_m(z,r) + K_m(z,v) <= m,
    b <= v j + (r-v) min(j,cap),

with K_m(z,0)=0 and K_m defined by the exact Kneser divisor minimum. In a least counterexample and j>=17 also (r+z-1)j>=a. The combination excludes low-period difference-support cases near index 17 that survive the ordinary scalar Kneser estimate; it is a structural test, not a complete closure. For instance, with m=17,z=3,r>=5 and cap<j, the heavy count obeys r+v<=8 if v>0. If r>=5, b<=max(3j+2 cap,2j+4 cap,j+6 cap,10 cap) (the cap-only case has r<=10); if b exceeds this maximum, r<=4, so the thin exclusion applies whenever a>6j. Use the general exact inequalities rather than this illustrative bound.

For the order-two thin-fiber exception with composite odd quotient m, refine A90's interpolation. The only possible offender has singleton B-fiber, alpha=beta=1/2, and projected quantities A0=(m/17)s0-rU, Delta=U-r-m/17. A0>=0, A0+1-Delta>0, and nonnegative original excess forces A0<=Delta/2-1/4. Thus 1/2<=Delta<3/2. A0=0 implies m divisible by 17 via the smaller-quotient clique equality theorem. If m=0 mod17, Delta=1 and A0 is a positive integer, impossible. Write m=17k+v, 1<=v<=16; for v<=8 Delta=1-v/17, 0<17A0<=(17-2v)/4, excluding v=7,8. For v>=9 Delta=2-v/17, 17-v<17A0<=(51-2v)/4, excluding v=9,10. Therefore thin order-two fibers are also impossible if m mod17 is 0,7,8,9,10, even for composite quotient, under the least-counterexample hypotheses. Prior A3 prime quotient interpolation already covers all prime m. In any surviving order-two interpolation, A0<1/2, forcing |S*|=s0 and T=U: a smaller |S*| would imply A0>=m/17>=1, and T>U implies A0>=r>=1. Thus adding the quotient B point adds only its uniquely represented self-sum to S*, and lowers the minimum degree by exactly one. This is a more restrictive finite structural target.

## 6. Status and next obligations

This closes the stated large-prime-factor, non-small-excess subrange. The exact general q=289 and 323 profiles and the small-excess inverse problem remain unresolved. The capped Dyson and heavy-fiber tests are reusable in the general composite scalar sieve; no assertion of a complete general composite theorem or of externally novel Pollard theory. The finite mixed-order and affine correction problems remain open. No original-solution count changes.
