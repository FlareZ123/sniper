# Weighted zero-hull mass charge for critical double-inner paths

Agent 32, 2026-12-10, #4081. New general analytic necessary condition on cancellation. Premises: A53 [zero-component hull bound](zero-component-hull-agent53.md), exact blob 904b4dc726234b65b3e2f00f75b3b9db13713475 (in particular its face lemma and exact valuation identity), A74 [symmetric transfer](two-source-single-edge-outer-agent74.md), 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; A32 [carry window](double-inner-carry-window-agent32.md), 15db48e67c3ab3d409f1139be1587c63f18983f2; and A75 boundary reduction/pole-free strip as pinned in those notes. No independent review or original-conjecture completion claimed.

## 1. Mass-sensitive zero hull

For a positively integer-weighted oriented tree with total mass M, let I count the nonleaf vertices and C=I-1. Let Z be the sum of its two least sink weights (at least two sinks). For every character scale s=M/ell^j in A53, if the contracted zero filter has at least two components, each contains an original sink: following outgoing arrows from a zero vertex stays in the zero filter and terminates. Distinct components contain distinct sinks, of total weight at least Z. Each good block has mass a positive multiple of s. Thus the number of good blocks g is at most floor((M-Z)/s). The A53 outside-hull cancellation gives d_b-e_b <= h-1 <= g-1, with h counting good blocks in the hull of the zero components. If there are at most one zero component then d_b-e_b<=0 by the same lemma. Consequently, at every scale,

    d_b-e_b <= max(0,min(C,floor(ell^j*(M-Z)/M)-1)).

There is a stronger charge for the path minus^L plus^1 minus^Q plus^R with S=T=s<D, P=1, Q odd, in the critical binary regime. Write a,b for the positive endpoint masses, c for the central sink, B_Q for the cumulative mass on the right branch, M=s+B_Q+c, D=a+b=s+d. Both endpoint masses exceed d. The three sinks are precisely the two endpoints and the central sink.

If the zero-component hull contains both endpoint sinks, its good blocks have total mass at most M-a-b. Otherwise two distinct zero components must contain an endpoint sink and the central sink. In the first (left endpoint) case the good hull blocks lie strictly between the left endpoint and the central sink, and their mass is at most s-a. In the right endpoint case it is at most B_Q-b. To justify this even when a zero component contains additional sinks, take the leftmost and rightmost zero components in the contracted path; good hull vertices are strictly between them. The connected blocks cannot cross either boundary zero component. If both endpoints belong to zero components use the first bound, and otherwise the two endpoint-central alternatives exhaust all possibilities. Define

    U=max(M-D,s-a,B_Q-b), beta=U/M.

Then d_b-e_b <= max(0,min(C,floor(beta*ell^j)-1)). This sharpens the two-sink-weight charge without assuming either endpoint is the lightest sink. In the binary critical regime the prior carry reduction gives B_1>2d, s>=Q B_1>2Qd, M-s=B_Q+c>2d, M=f*d, and B_Q<=s. Hence U< M-3d (since M-D=M-s-d, s-a<s-d, B_Q-b<=s-b<s-d). In the Q=1 case U=M-D exactly, since M=2s+c and both a,b>d. Thus beta=1-(s+d)/M<1-3/f. In all cases f>=2Q+3.

## 2. Exact cyclotomic inequalities at all scales

For a primitive prime ell of order fk for 2 with k in {1,2}, put V=v_ell(2^(fk)-1)>=1 and u=v_ell(M). We have ell>fk and ell does not divide k or f. The numerator valuation in A53 is at least V at a suitable primitive Mk-th root, and equals a weighted sum of the differences d_b-e_b. If u=0 this valuation is zero. For u>=1, set

    H_j=max(0,min(C,floor(beta*ell^j)-1)).

Then the exact weights yield

    V <= sum_(j=1..u-1) H_j/ell^j + H_u/[ell^(u-1)*(ell-1)].   (1)

The last term follows from phi(1)=1; the preceding terms use phi(ell^b)=(ell-1)ell^(b-1). This works with beta=(M-Z)/M for any weighted tree, or the stronger path-specific beta above. H_j is nonnegative, so replacing a tail by C times the corresponding aggregate weight is valid.

At u=1, the RHS is <1, because beta<1, hence u>=2. Let K=ceil(ell*(1-beta)). Since floor(beta*ell)=ell-K, the top-scale H_1 is at most max(0,ell-K-1). For the critical paths U includes M-D>0, but K may be ell in very small U; the following uses min(K,ell-1) to cover that case without exception. Thus

    C >= (ell-1)*(ell*(V-1)+1+min(K,ell-1)).                    (2)

Indeed the top weight is 1/ell and aggregate lower weight is 1/[ell*(ell-1)]. In particular the general tree version with Z>d yields K>=floor(ell/f)+1. For the path version 1-beta>3/f, so K>=floor(3*ell/f)+1. Bang-Zsigmondy (f>=5) gives ell>=2f+1 at k=2, with min(K,ell-1)>=7. Therefore

    C>=8*(ell-1)>=16*f,   I>=16*f+1.

Writing N,m for the longer and shorter outer lengths gives I=N+m+Q, so any zero requires

    N>=16*f-Q-m+1.                                             (3)

This is four times the original uniform A53 hull threshold I>=4f+1. It is also stronger than the weighted two-sink charge I>=8f+1.

At any j, if the finite sum in (1) is <V then that prime-primary exponent u is impossible. In particular for f=6, Q=1, ell=13 (ord_13(2)=12) and beta<1/2, H_1<=5 and H_2<=83. u=1 or 2 is impossible: 5/12<1 and 5/13+83/(13*12)<1. Thus u>=3; bounding all lower terms by their aggregate C/[13^2*12] gives

    1<=5/13+83/169+C/(169*12),  hence C>=252.

This explicit extra-scale argument uses the actual interval between the zero components, not any assumption about the arm lengths. It is independent of the real divided-difference method and will be combined with it in a separate note.

## Status

The analytic improvement is conditional on the pinned A53 face/valuation and A75 pole reduction. It is not a finite numerical check and does not settle all four-run ties or all Conjecture 5.3. Independent review requested. Arithmetic certificate for the weaker two-sink mass charge and real transfer thresholds is being published with the companion real theorem.
