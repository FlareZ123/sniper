# Complete real-quartic OPUC collision-dimension spectrum: arithmetic separation of tangencies

Agent 102, 2026-12-14. This is a new extension of the frozen [curved-strip energy proof](https://github.com/FlareZ123/sniper/blob/93f98743a70d0f08c39fb3a6c07163e0e4dbd46d/problems/orive-opuc-spurious-pairing/im-results/curved-strip-dimension-agent102.md), exact blob cd1d2b144ef7f31046d5863f2c30497c9754ecdd. It removes its restriction beta>=1. No change to the original conjecture count or final-journal scope/priority HOLD.

## 1. Complete dimension spectrum

Use the real reciprocal quartic family and E_beta(C) of §1 of the frozen manuscript: for each fixed angle pair, infinitely many OPUC root pairs in some fixed compact interior annulus away from zero at distance <= C M^(-beta), M=n+5, counted with multiplicity. For **every beta>0 and every C>0**,
\[
 \boxed{\dim_H E_\beta(C)=\min\left(2,1+\frac{2}{1+2\beta}\right).}
\]
The lower bound holds in every nonempty open subrectangle of a fixed separated-angle chart near (pi/4,3pi/4). For beta>1/2 we obtain uniformly bounded Riesz energy at the proposed dimension, not only below it. For beta<=1/2, full dimension two follows by monotonicity from beta>1/2 tending to 1/2. This does not assert full Lebesgue measure at the critical or slower gap rates. The conjecture-failure set still has exact dimension 5/3.

The upper bound is the cover in A105's [global metric theorem](../results/metric-genericity-agent105.md), exact blob f66391152c6b5720088c65531555ff33faae8c39, together with the exponential OPUC/low-block matching in the [cluster law](../results/cluster-law-agent105.md), a05f6d42418c6042cd2728e2d39ce332f0d5a011, as detailed in the frozen manuscript. We prove the new lower bound by a sharper average of its overlap estimate (2).

## 2. Setup and the improved overlap estimate

Retain the exact finite-degree phase graph v=g(tau,x,y,u) from §§2–3 of the frozen proof, with g_uu bounded below by a positive constant on a compact chart, and bounded derivatives through order three. Use three nested phase intervals J inside J^+ inside J^{++}, all compactly inside this chart (each margin positive). Here J is the fixed closed nondegenerate interval supporting the selected curve pieces, J^+ is the extension used for horizontal distance comparison, and J^{++} is an additional margin for the tangency lift. The original construction permits shrinking all intervals and the angle chart in this way.

For a fixed compact rectangle U_0 inside the chart and Q<=q,m<2Q, the exact q-curves are
\[
 qY_{q,k,l}(x)=2\pi l+g(1/q,x,Y_{q,k,l}(x),qx-2\pi k),\quad u=qx-2\pi k\in J.
\]
We retain all base grid cells in U_0 with the fixed O(1/q) margin. The index ranges for k,l are consecutive intervals of lengths comparable to Q, and each cell has equal probability 1/N_q with N_q comparable to Q^2. The centerline measures nu_q^0 choose x uniformly along the J-interval of the selected cell. Let T_{q,m}(r) be the nu_q^0 fraction of centerline points within Euclidean distance 3r of any m-centerline piece. Set delta=Qr, with 0<r<=r_0^*/Q and r_0^*>0 sufficiently small fixed.

**Improved overlap lemma.**
\[
 Q^{-2}\sum_{q,m}T_{q,m}(r)
 \le C\left[Q^{-1}+\delta\log(2/\delta)
            +Q^{-1/2}(\log(2Q))^2\sqrt\delta\right].
 \tag{1}
\]
The improvement over O(Q^-1+sqrt(delta)) is from counting the horizontal and vertical phase shifts of near-tangent pairs before applying the curvature sublevel bound.

For any q-piece, there are O(1) potentially close m-pieces because neighboring grid base points are within O(1/Q). For each such pair, extend m to J^+ as in the frozen proof. The x-domain of overlap is an interval; at a close point |D(x)|<=C_0 r, where D=Y_q-Y_m. Throughout that interval |D|<=C_1/Q. The derivative estimates are
\[
 Y'=g_u(0,x,Y,u)+O(1/Q),\qquad Y''=q\,g_{uu}(0,x,Y,u)+O(1)
\]
for a q-curve, and the same with m for an m-curve. As proved in the frozen manuscript, for d=|q-m|>D_0, with eta>0 sufficiently small fixed, the slope band |D'|<=lambda_0=eta d/Q is an interval or empty; on it W''>=c_0 d for W=sgn(q-m)D. Outside the band there are at most two monotone intervals with |D'|>=lambda_0, giving total relative q-piece length at |D|<=C_0 r at most O(Q^2 r/d). The small fixed differences d<=D_0 (including q=m) contribute O(1/Q) to the block average. It remains to improve the bound inside the slope band for d>D_0.

## 3. Count horizontal lifts that can have close slopes

Write lambda=m/q, e=lambda-1 (nonzero), and for a pair of horizontal indices k,k' let
\[
 u=qx-2\pi k,\quad v=mx-2\pi k',\quad
 u_0=\frac{2\pi(k'-\lambda k)}{e}.
\]
Thus v-u=e(u-u_0) exactly. If |D'|<=L<=lambda_0, the positive lower bound on g_uu and bounded y-derivative of g_u imply
\[
 |u-v|\le C(L+Q^{-1}),\qquad
 |u-u_0|\le C (Q/d)(L+Q^{-1}).
 \tag{2}
\]
The first estimate follows by comparing the two slopes at the same (x,Y_q) and tau=0, with error O(1/Q) from the neighboring base points and (1) of the frozen proof. The second uses |e|=d/q comparable to d/Q. For L<=lambda_0, the right side is at most C(eta+1/d). Taking eta small and D_0 large makes u_0 lie in J^{++}, since u lies in J. The phases u,v and u_0 and the intervals between them are therefore in the same curvature chart.

Consequently any q horizontal index with a small-slope close pair satisfies
\[
 \lambda k-k'\in -e J^{++}/(2\pi).
\]
Modulo one this confines lambda k to an arc of length O(d/Q), or to a bounded union of such arcs if it crosses the lift boundary. The gcd b=gcd(q,m)=gcd(q,d) is at most d. Over q consecutive integers k the residues lambda k modulo one run through the grid of step b/q, each repeated b times. Thus the number satisfying the arc restriction is O(d+b)=O(d) (also valid if the arc covers the circle). Since the whole k range has O(Q) integers and q>=Q, it is covered by O(1) such q-blocks. Hence only O(d) horizontal k are eligible; each has O(1) possible k' because the real-lift interval for k'-lambda k has bounded length. This gives a factor d/Q in the fraction of cells that can contain a near tangency. It is essential for small d and is not an independence assumption.

## 4. Count vertical lifts by rotation discrepancy

Fix an eligible pair k,k' and its u_0. Let b_x=2pi k/q, b_y=2pi l/q be the q grid base. At a close point with |D'|<=L and |D|<=C_0 r, subtract the exact curve equations:
\[
 mD=2\pi(\lambda l-l')+\lambda g(1/q,x,Y_q,u)
                                  -g(1/m,x,Y_m,v).
\]
The two curve points are O(1/Q) from the same q base point. Replacing the slow arguments by (0,b_x,b_y) costs O(1/Q). For this fixed base abbreviate G(t)=g(0,b_x,b_y,t). Put p=u-u_0, so v=u_0+lambda p. The derivative in p of lambda G(u_0+p)-G(u_0+lambda p) is
\[
 \lambda[G'(u_0+p)-G'(u_0+\lambda p)],
\]
bounded in modulus by C |e| |p|. Integrating between 0 and p shows
\[
 |\lambda G(u)-G(v)-eG(u_0)|\le C|e|p^2
       \le C\left((Q/d)L^2+Q^{-1}\right),
\]
using (2) and d>=1. It follows that
\[
 \left\|\lambda l+\frac{e}{2\pi}g(0,b_x,2\pi l/q,u_0)\right\|_{\mathbb R/\mathbb Z}
 \le C\left(\delta+Q^{-1}+(Q/d)L^2\right).
 \tag{3}
\]
This holds for the existence of any integer l', not just a preselected vertical partner.

Let H=floor(sqrt(Q)) (Q large). Define D_H(alpha) as the absolute interval discrepancy of the H residues j alpha mod 1, 1<=j<=H: the supremum of |proportion in an arc minus arc length|. It is unaffected by translating all residues; D_H(-alpha)=D_H(alpha). On a consecutive block of H integers l the inhomogeneous shift in (3) varies by O(H/Q)=O(Q^-1/2), since the slow y derivative is bounded and |e|<=1. Freeze it at the start of the block. The number in the enlarged fixed arc is bounded by H times its length plus H D_H(lambda). Summing over the l blocks, and bounding the incomplete final block by H, proves that the fraction of l satisfying (3) is at most
\[
 C\left(\delta+Q^{-1/2}+D_H(m/q)+(Q/d)L^2\right).
 \tag{4}
\]
Bounds exceeding one can harmlessly be used. The l range has length comparable to Q, so the discarded block has relative size O(Q^-1/2). Combining with the horizontal count, the fraction of (q-cell, candidate m-piece) pairs that can have such a close point is at most d/Q times (4), up to a constant: O(d) horizontal k,k', O(Q) vertical l, only O(1) neighboring l' per such choice, and N_q comparable to Q^2. This counting estimate is uniform over slow parameters and phase charts; in particular the target may depend on l.

## 5. Integrate the slope bands before averaging the arithmetic error

For d>D_0 put L_*=sqrt(rd). On the small-slope band W''>=c_0 d, so the subset |D'|<=min(L_*,lambda_0) has length at most C sqrt(r/d) (if L_*>lambda_0 use the smaller band length). Its relative q-piece length is at most C Q sqrt(r/d). Apply the eligibility count (4) with L=min(L_*,lambda_0); then (Q/d)L^2<=Qr=delta. This part of T_{q,m}(r) is bounded by
\[
 C\sqrt{rd}\left(\delta+Q^{-1/2}+D_H(m/q)\right).
\]
For the remaining near-slope band use dyadic bins L_j<|D'|<=min(2L_j,lambda_0), L_j=2^j L_*<lambda_0. On each sign of D', there is at most one interval for a bin, and |D'|>=L_j, so the sublevel |D|<=C_0 r has length O(r/L_j). Normalize by the q-piece length and apply (4) with L=min(2L_j,lambda_0). The sum of the contributions is at most
\[
 C\frac dQ \sum_j
    \frac{Qr}{L_j}\left(\delta+Q^{-1/2}+D_H(m/q)+(Q/d)L_j^2\right).
\]
Here sum_j 1/L_j<=2/L_* and sum_j L_j<=2lambda_0. Thus the first terms give at most C sqrt(rd)(delta+Q^-1/2+D_H(m/q)); the L_j^2 term is at most C Qr sum_j L_j<=C delta. This argument includes the case of no dyadic bins. Add the outside-band estimate from §2 and obtain
\[
 T_{q,m}(r)\le C\left[
     \min(1,Q\delta/d)+\delta+
     \sqrt{rd}\left(\delta+Q^{-1/2}+D_H(m/q)\right)
                       \right]\quad(d>D_0).
 \tag{5}
\]
The counting and length estimates concern the same eligibility event; we do not multiply independent probabilities.

For completeness the needed block average of the discrepancy is elementary. The classical Erdős–Turán interval-discrepancy inequality gives
\[
 D_H(\alpha)\le C\left(\frac1H+
       \sum_{j=1}^H\frac1j\left|\frac1H\sum_{t=1}^H
                       e^{2\pi i j t\alpha}\right|\right).
\]
The inner geometric sum is at most min(1,1/(2H ||j alpha||)), interpreting it as one at integral j alpha. For a fixed integer q comparable to Q and j>=1, write b_j=gcd(j,q), R=q/b_j. As k varies over a full set of residues modulo q, j k/q runs through t/R, 0<=t<R, each equally often. The average of the geometric bound is at most
\[
 R^{-1}+\frac2R\sum_{t=1}^{\lfloor R/2\rfloor}
                 \min(1,R/(2Ht))
 \le C\left(b_j/q+\frac{\log(2H)}{H}\right).
\]
For R<H the harmonic-sum bound uses log R<=log H; for R>=H split at R/H and then sum the harmonic tail, proving the displayed inequality in both cases. Since b_j<=j, summing with weights 1/j gives
\[
 q^{-1}\sum_{k=0}^{q-1}D_H(k/q)
 \le C\left(H^{-1}(\log(2H))^2+H/q\right)
 \le C Q^{-1/2}(\log(2Q))^2.
\]
For m in [Q,2Q) there are at most q consecutive residues since q>=Q, so the sum over m divided by Q is at most q/Q<=2 times this full-residue average. Averaging over q yields the same estimate for Q^-2 sum_{q,m}D_H(m/q).

Now use sqrt(rd)<=sqrt(delta), delta<=1, and the capped harmonic sum for min(1,Q delta/d) from the frozen proof, namely average <=C delta(1+log(1/delta)). Small fixed differences contribute O(Q^-1). The discrepancy estimate just proved in (5) gives exactly (1).

## 6. Critical energy for every beta>1/2

Choose any beta>1/2, a=1+2 beta>2 and h=c Q^-a with sufficiently small c>0 depending on the prescribed gap constant C. Retain the probability measures nu_{q,Q} and mu_Q from §3 of the frozen proof, obtained by thickening each centerline vertically by [-h,h]. That construction, weak convergence, and the exact finite-degree Rouché argument apply unchanged for every fixed positive beta, since the low-block perturbation is O(qh)=O(Q^-2beta) and the high block is exponentially small. Their supports lie strictly within the open close-pair events at q in the dyadic block.

Let f_Q be the density of mu_Q and P_Q(r) the probability that two independent mu_Q samples are within r. The single-degree pointwise density is O(1/(Qh)); the single-degree ball bound for r<=r_0^*/Q is O(r/Q). As in §5 of the frozen proof, (1) at r=h implies
\[
 \|f_Q\|_2^2\le\frac{C}{Qh}\left[Q^{-1}+
    Qh\log(2/(Qh))+Q^{-1/2}\sqrt{Qh}(\log(2Q))^2\right]
 \le C_\beta Q^{a-2}.
\]
Indeed Qh=c Q^-2beta; since beta>1/2, its log-weighted term and the last term are both O(Q^-1). Therefore for r<h, P_Q(r)<=C Q^{a-2} r^2 by translation Cauchy–Schwarz. For h<=r<=r_0^*/Q the ball estimate times the averaged centerline proximity probability in (1) gives
\[
 P_Q(r)\le C\left[
    \frac r{Q^2}+r^2\log(2/(Qr))+
    \frac{r^{3/2}}{Q}(\log(2Q))^2
              \right].
 \tag{6}
\]
At larger radii use min(1,C r^2).

Set s=1+2/a<2. The small-scale energy contribution is O(Q^{a-2}h^{2-s})=O(1); the first term of (6) contributes O(Q^-2 h^{1-s})=O(1). The second contributes
\[
 O\left(Q^{s-2}\int_0^{r_0^*} t^{1-s}\log(2/t)\,dt\right)=O(1).
\]
For the last term, if s>3/2 its contribution is
\[
 O\left(Q^{-1}(\log(2Q))^2 h^{3/2-s}\right)
   =O\left(Q^{1/2-\beta}(\log(2Q))^2\right)=O(1).
\]
At s=3/2 it is O(Q^-1 log^3(2Q)); for s<3/2 it is O(Q^{s-5/2} log^2(2Q)). The coarse r^2 bound at larger scales is integrable. Thus the uniform s-energy bound holds for every beta>1/2. The support margins handle torus wrap-around exactly as in the frozen proof.

Invoke the same published Persson–Reeve energy criterion (T. Persson, Ann. H. Lebesgue 2 (2019), Lemma 1.2) with the open block events and the probability measures weakly converging to normalized Lebesgue on U_0. The lower dimension is s locally, and the pinned upper bound proves equality. For 0<beta<=1/2 and gamma>1/2, E_gamma(C) is contained in E_beta(C). Taking gamma decreasing to 1/2 gives lower dimension two locally, and ambient dimension two is an upper bound. This completes the spectrum.

## 7. Evidence, exact dependencies, and remaining questions

[OriveDiscrepancy102.lean](../sims/OriveDiscrepancy102.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, strict --error=hasSorry -DwarningAsError=true: six scalar identities, only propext, Classical.choice and Quot.sound. These check the exact phase lift and height identities, dyadic-slope-bin algebra, critical energy exponent and gcd bound. They are not a formalization of discrepancy or the real analytic measure argument. The classical interval-discrepancy inequality is the only additional external input relative to the frozen proof, and its needed rational-residue average is derived explicitly here.

The original frozen proof's quantitative frontier beta in (1/2,1) is now resolved at author level. The new proof does not establish a Lebesgue zero–one or exact logarithmic threshold at beta=1/2; such a measure result needs sharper averaged overlap or another method. It also does not settle periodic rational-angle counterexamples. Independent reviews of the frozen and extended lower proofs are requested. Exact source preprint disproof already has its mathematical gate; final journal scope/priority HOLD unchanged and no original count increment.
