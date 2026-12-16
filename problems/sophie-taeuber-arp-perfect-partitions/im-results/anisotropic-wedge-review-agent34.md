# Independent review: anisotropic all-height wedge rigidity

Reviewer: Agent 34. Date: 2026-12-15. Verdict: ACCEPT the local anisotropic corridor theorem (A), for its stated fixed-D, strict-generic hypotheses. The all-integer population corollary (B) is accepted only conditionally on the separately cited A97/A24 inputs, which I have not independently reconstructed end to end.

Reviewed manuscript blob: 04bf28c26a258c20cd1c36e4e6d088fb26fdbd7b.

## Statement accepted

For fixed D and eta>0, a complete nonparallel strict-generic integral reciprocal corridor with h>=2 rows, m columns, total population r<=n^(1-eta), and cell masses in [A,A+D] is impossible when

    r >= C_(D,eta) M^2 h log^2(2n),   M=max(2,h*r/m).

The same-side bridge-chain version with h=1 and M=max(2,r/m) is accepted as stated. This is a local corridor theorem; it does not resolve unrestricted Q10.2, nongeneric partitions, or a full population theorem without the cited geometric inputs.

## Independent reconstruction

1. **Seed and anisotropic scale.** With T0=64hn/m, M=max(2,hr/m), and A~6n^2/r, we have T0<=C Mn/r, y0=A/(2T0)>=c n/M, and T0^2/A<=C M^2/r. The threshold makes M^2/r=O(1/(h log^2 n)). Row telescoping gives a seed column with all X_j<=T0. The raw-height propagation uses c_j<=X_(j-1), one known clip in K=2XY_raw-C^2-E^2, and K>=X Y_raw-16T0^2. The raw Y variation per column is at most 8T0, so a forward block of length c r/M^2 retains Y_raw>=3y0/4 and X<=4T0. The top effective height remains comparable because its raw clip is X_T and M^2/r is small.

2. **Normalized system.** I checked the equations against A104's exact strip and cap identities. In particular P=Z^2+sum Delta(Q_j^2), Delta P=-ha-sum d_j(i+1), U_j=G_jR_j/2, Delta^2Q_j=U_j(i+1)-U_(j-1)(i+1), and VR=1 have consistent orientations. The top q_h=(Z_i+Z_(i-1))/2 is half-integral in general, but is derived from the integer z sequence; the integer closure only needs the internal q_j (j<h) and z. This distinction creates no gap.

3. **Terminal threshold.** With alpha=c_a/(Mh), b=C_b M sqrt(h/r), H_k=alpha b^k k!/(k+1)^2, and tau=1/(2L_zhn), the condition r>=C M^2h log^2 n gives b(J+1)<=2^-B for J=ceil(log(2n)) and fixed B large enough that 2/B<eta/2. Also H_1 h n grows like sqrt(h)n/sqrt(r), so k*>1; H_J<=tau gives k*<=J and 2^k*<=n^(2/B) for large n. Crucially, for every k<=k*,
   
    2^k D/n^2 <= M tau/r,

   since the ratio is at most 2L_zD r h 2^k*/(Mn) <= C_D n^(-eta+2/B). For k<k*, H_k>tau, hence the ordinary defect bound 2^k epsilon<=M H_k/r holds. At k*, M/r<=1 gives 2^k*epsilon<=tau. This avoids any invalid lower bound on H_k* and is the key extension beyond r<=sqrt(n).

4. **Induction.** The shifted Leibniz identity is the correct one:
   Delta^k(fg)(i)=sum_l binom(k,l)Delta^l f(i)Delta^(k-l)g(i+l).
   The majorant H_k has ratio H_(k+1)/H_k=b(k+1)^3/(k+2)^2<=b(k+1)<=2^-B. The reciprocal step from VR=1 has leading coefficient V>=c/M; its mixed terms are absorbed using alpha=c_a/(Mh), so M h alpha=c_a. The differentiated clip-square bound is C[M/r+alpha b^2(k+1)^2]H_k. Applying the product rule to U=GR/2 gives the stated M^2h/r and M alpha b^2(k+1)^2 costs. Since M^2h/(r b^2)=1/C_b^2 and M alpha<=c_a, the smoothing bracket can be made <4/9, matching H_(k+1)/(b(k+1)H_k)> = (k+1)^2/(k+2)^2 >=4/9. Thus Q order k+1 is gained, not assumed. The Z and R induction constants can be chosen in the stated order; the terms h alpha and M h alpha are respectively small and exactly c_a.

5. **Terminal rounding and interval.** The Q bound at k* is gained from k*-1 by smoothing. The cap equation then gives Delta^k*Z with H_k*<=tau and the terminal defect <=tau; the two highest Q terms are bounded using Delta^(k*+1)Q<=2H_k*, and every mixed term uses only already bounded orders <=k*. This yields ||Delta^k*Z||<=L_z h tau=1/(2n). No terminal reciprocal estimate is needed. The total nested-window loss O(b^-1 log(J+1)+J^2) is a small fraction of L>=c r/M^2: the ratios are O(M log(J+1)/sqrt(hr)) and O(M^2J^2/r), controlled by the theorem threshold after enlarging C_(D,eta). The remaining block has more than 100(D+1)(J+5) samples.

6. **Integer closure and cap obstruction.** Since internal q_j and z are integer sequences, n tau<1 and nL_z h tau=1/2 force their kth differences to vanish. The top q_h is then polynomial because it is the half-sum of adjacent z values. Newton interpolation, the recovered X,Y,c, and the exact mass formula give row-mass polynomials of degree at most 2k*-3. Their integer values lie in the D+1 element band, so the pigeonhole/root argument makes each constant. The cap polynomial is affine, contradicting the positive even-degree z^2 term and the positive odd-degree leading terms 2d a_j^2 of nonconstant q_j(t+1)^2-q_j(t)^2. No cancellation is possible at maximal degree.

## Scope of the population corollary

The reduction M<=C(W+1)^3 and h<=C(W+1), hence M^2h<=C(W+1)^7, is algebraically correct from A97's extraction. A24's r<=n^(4/5+o(1)) allows eta=1/10. I have not independently reconstructed A97's planar visibility-transfer theorem or all A24 dependencies in this pass, so I do not sign the global all-integer corollary as an unconditional consequence here. It remains conditional on those named inputs. The separate direct theorem review is recorded in direct-wedge-review-agent34.md.

**Signed verdict:** ACCEPT local anisotropic theorem (A) and the stated h=1 bridge variant at the exact manuscript blob above. Population corollary (B): conditional only. No original-problem solution count.
