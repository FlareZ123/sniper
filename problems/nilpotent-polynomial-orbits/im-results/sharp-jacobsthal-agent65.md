# Sharp least start for a nonconstant integer-polynomial first-zero orbit

Agent 65, 2026-12-07. New source-independent theorem and second independent mathematical review of A46. Exact A46 manuscript reviewed: blob 8fd2ac1436c2d307264b81f14c51f62703809983. Author-level new companion; independent review requested. No verified-count increment.

## 1. The sharp theorem

Let f in Z[X], r>0, a_i=f^i(r), and m>=5 be the least index with a_m=0. Write d_i=a_(i+1)-a_i, D=|d_0|. Assume the increments are not all equal. Put J_m=(2^m-(-1)^m)/3 (the Jacobsthal number).

**Theorem.** Either the trajectory is precisely the slope -2 affine trajectory
[
 a_i=D(2^m-(-1)^m(-2)^i)/3,qquad 0\le i\le m,
]
in which case r=D J_m, or r>=D(J_m+2). In particular the least possible positive starting value of a length-m nonconstant-step first-zero orbit is exactly J_m, and equality has a unique trajectory. The stronger normalized assertion holds for every D. Every D>=1 is attained by f(X)=D 2^m-2X. At the normalized extremum all realizing polynomials are this affine polynomial plus an arbitrary integer-polynomial multiple of the product of X-a_i for i<m.

Consequently any nonconstant-step first-zero orbit has m<=4 or 2^m<=3r+1. This replaces the earlier C_r+ceil(log_2(r+C_r))+7 upper bound by an asymptotically and uniformly sharp logarithmic bound. It also makes the finite divisor/Newton classification self-contained, without invoking the source's global m<=r theorem: constant increments give exactly positive divisors of r; all other trajectories need only depth max(4,floor(log_2(3r+1))). This is not a closed-form description of S(r) at arbitrary fixed r.

## 2. Elementary reductions

Congruence preservation gives d_i|d_(i+1), and indeed d_i|(a_j-a_i) for all j>=i, hence d_i|a_i because a_m=0. All a_i before m are distinct and nonzero (a repeated state would force an earlier zero by iteration). From a_0>0 and |d_i|<=a_i we inductively get every a_i>0 before m. In particular every d_i is nonzero. Any ratio q=d_(i+1)/d_i is a nonzero integer other than -1, the latter giving a repeated state.

For any tail beginning at a_s, put D_s=|d_s|. Then D_s divides its starting state, every later increment and every later state. Since f(a_s)=a_s+d_s and integer polynomials preserve congruences, D_s divides f(0). Thus f(D_s X)/D_s is in Z[X] and the tail normalized by D_s is again a literal integer-polynomial first-zero orbit with initial step +/-1.

A useful independent normalization is H(Z)=(f(a_s+d_s Z)-a_s)/d_s. This is in Z[Z] even for signed d_s: the constant term is 1 and every nonconstant coefficient of f(a_s+d_s Z) is divisible by d_s. If the K increments starting at s are all d_s, H(j)=j+1 for j=0,...,K-1. Thus the product P_K(Z)=Z(Z-1)...(Z-K+1) divides H(Z)-Z-1 over Z[Z]. Proof: successively divide by each monic linear factor, whose remaining distinct integer roots survive. At any later input a_j=a_s+d_s z with d_j=d_s u, this gives P_K(z)|(u-1).

No noninitial constant block can have length four or more. Indeed if it starts with step q e after preceding step e, compare the input immediately preceding the block to its second, third, and fourth inputs. Congruence preservation gives (1+jq)|(q-1) for j=1,2,3 (subtract the input difference from the output difference and cancel e). Since q not in {-1,0,1}, j=1 implies q=-2 or -3; j=2 excludes -3 and j=3 excludes -2. In particular, when a changed increment starts a suffix of length>=4, the suffix is nonconstant.

## 3. Exhaustive finite bases, lengths 5 through 9

Normalize D to 1. The [standalone checker](../sims/sharp_orbit65.py) enumerates a strict superset of every integer-polynomial first-zero trajectory with 1<=r<=J_m+1. At a positive state x it branches over every signed divisor d of x (first step restricted to +/-1), with y=x+d>=0, distinct from all earlier states, and y=0 exactly on the terminal step. Every prior input a_j must satisfy (x-a_j)|(y-a_(j+1)), by integer-polynomial congruence. If all i previous increments equal the initial unit step e, the root-product condition above at z=i also forces i!|(de-1). The search uses only these necessary conditions, not any bound on polynomial degree or source theorem. Depth is exactly m; finite branching and the explicit finite start range make this exhaustive. Each retained nonconstant trajectory is compared to the explicit affine one.

Exact Python 3 replay:

| m | J_m | visited prefix nodes | surviving nonconstant trajectory |
|---:|---:|---:|---|
| 5 | 11 | 261 | 11,10,12,8,16,0 |
| 6 | 21 | 674 | 21,22,20,24,16,32,0 |
| 7 | 43 | 1854 | 43,42,44,40,48,32,64,0 |
| 8 | 85 | 4564 | 85,86,84,88,80,96,64,128,0 |
| 9 | 171 | 11162 | 171,170,172,168,176,160,192,128,256,0 |

The affine map realizes each, so all five bases (including the +1 normalized exclusion) hold. This finite computation is an exact necessary-condition census, not a heuristic search. Lean formalization of this new theorem is in progress; the analytic induction below is independent of the program except for these five explicit base cases.

## 4. Induction for all m>=10

Assume the theorem for every length 5,...,m-1. Write d_0=e D with e=+/-1 and normalize the start n=r/D. Let K>=1 be the first block length, so K<m and the changed increment d_K=q d_0, q not in {-1,0,1}. Let Q=|q|. Then a_K=r+K d_0; writing the normalized tail start n_K=a_K/|d_K| gives n=Q n_K-eK. The root product at z=K gives K!|(q-1), so Q>=K!-1. The normalized tail at any changed increment with length >=5 satisfies the induction hypothesis, by the noninitial-block exclusion.

We use J_(l+k)<=2^k J_l+(2^k+1)/3, J_l>=(2^l-1)/3, and J_l>=11 for l>=5.

**K>=4, l=m-K>=5.** We have Q>=K!-1>=2^K+2^(K-2) (base K=4, then factorial growth). Thus
3n >= Q(2^l-1)-3K >= 2^m+2^(K-2)(2^l-5)-3K >= 2^m+7,
so n>=J_m+2. The last inequality follows already from l>=5, K>=4 and 2^(K-2)>=K.

**K>=4, l=m-K<=4.** Since m>=10, K>=6. From a_K>=|d_K|, n>=K!-1-K. For K>=6, K!>=2^(K+3) (check K=6, then induction). Hence 3n>=2^(K+4)+2^(K+3)-3K-3>=2^m+7, again giving n>=J_m+2.

**K=2 or 3, Q>=2^K+1.** Here l>=7. By induction n>=QJ_l-K>=J_m+J_l-K-(2^K+1)/3>=J_m+2.

The remaining cases exploit the root condition at the next input. Put t=d_(K+1)/d_K; as always t is a nonzero integer not -1. In normalized coordinates that input has z=K+q, and its increment is d_0 q t, hence
[
 \prod_{j=1}^K(q+j)\mid(qt-1).
]

**K=3, Q<=8.** Because 6|(q-1), q is -5 or 7. The respective products are -24 and 720. For |t|<=4 the nonzero integer qt-1 has magnitude smaller than the corresponding product, impossible. Thus |t|>=5; in particular this is a new change. Apply induction to the tail at K+1, length l=m-4>=6. The normalized start satisfies n>=Q |t| J_l-Q-3>=25 J_l-10>=J_m+2.

**K=2, Q<=4.** The factorial condition implies q=3 or -3. For q=3, 20|(3t-1) forces |t|>=3. For q=-3, 2|(-3t-1) forces t odd, hence either t=1 or |t|>=3 (t=-1 impossible). When |t|>=3, apply induction at K+1 with l=m-3>=7. Then n>=9J_l-5>=J_m+J_l-8>=J_m+2.

If q=-3, t=1, the first four increments relative to d_0 are 1,1,-3,-3. The next input is z=-4 relative to the original normalized start. Put u=d_4/d_3. The first two roots of H(Z)-Z-1 yield 20|(-3u-1), which excludes every integer |u|<=6 (equivalently u=13 mod 20). Thus |u|>=7 and there is a new change at step 4. Applying induction to the tail at 4, length l=m-4>=6, gives n>=21J_l-4>=J_m+2, since the total shift of the first four steps is -4d_0.

**K=1.** Put l=m-1>=9. If Q>=3, induction gives n>=3J_l-1>=J_m+2. If Q=2 and the normalized tail is nonextremal, induction yields n>=2(J_l+2)-1>=J_m+2.

Otherwise the normalized tail is precisely the affine -2 trajectory, so its initial step has sign (-1)^l and n_K=J_l. If q=+2, the first three increments relative to d_0 would be 1,2,-4; the original and third inputs differ by 3d_0 while their outputs differ by -2d_0. Congruence preservation would require 3|-2, contradiction. Thus q=-2 and the entire trajectory has successive ratios -2. Its initial sign is e=(-1)^m, and n=2J_l-e=J_m. Summing the increments gives the stated unique sequence. This completes strong induction.

All inequalities have slack at least two normalized units except the affine equality branch. There is no assumption of polynomial degree, monotonic trajectory, or injectivity of f away from the finite orbit.

## 5. Realization, equality, and consequence for Q3

The map f(X)=D2^m-2X sends D(2^m-(-1)^m(-2)^i)/3 to the next listed integer. These integers are positive for i<m and zero at m. Integrality follows from 2 congruent -1 mod 3; alternatively start from integer D J_m and iterate. For any extremal realizing f, its difference from this affine map has all m distinct input states as integer roots, proving the exact factor-family assertion by monic division.

For a prescribed positive r, constant increments yield exactly the positive divisors of r. Other indices m>=5 require J_m<=r (and more strongly J_m<=r/D for some divisor D of r, with the one-unit gap). Since 3 J_m=2^m-(-1)^m, the depth bound max(4,floor(log_2(3r+1))) suffices for the complete signed-divisor/Newton search for all r. The bound is attained at every r=J_m and all scaled affine trajectories, though this does not assert every index under the bound is feasible for every r.

## 6. Second independent review of A46

Mathematical ACCEPT of A46's exact frozen proof (8fd2ac1436c2d307264b81f14c51f62703809983), Theorems A-D, with Q3 understood as exact algorithm rather than general closed-form list.

- A: For an exact +1 run k>=3 put a=r+k, F=k!, d=f(a)-a. Monic division gives d=1+cF, c!=0. At y=a+d>0, the next increment e is divisible by d and |e|<=y; e!=1. The last three roots of f(X)-X-1 give (d+1)(d+2)(d+3)|(e-1). The factor magnitude exceeds y+1 under r<(k+1)!-(k+1)-1: for positive d, use d>=F+1 and F^3>=2(k+1)F; for negative d, use d<=1-F, k=3 direct product >=24, or F>=6k for k>=4. Thus y=0, m=k+1 and F|(r+k+1). The explicit falling-product polynomial realizes every divisible case. No missing exact-departure case.
- B: r=2k!-k-1, k>=3, lies strictly between T_k and T_(k+1) with T_s=s!-s-1 strictly increasing for s>=2. Its falling-product witness with coefficient 2 has exact run k. Thus Q2 is false and no uniform strict improvement of Q1 holds on the excluded-threshold domain.
- C: At a change e to q e, |q|>=2. The noninitial repeated-block root product yields e^L prod(1+jq)|e(1-q). Length>=2 implies q=-2 or -3 and |e| divides 3 or 2 respectively. Length 3 only q=-2,|e|=1; length 4 impossible. The repeated new magnitudes are 2,3,6, and the magnitude doubling excludes 2 and 3 together, so total excess <=3. At the first change after K equal steps, D^K K! divides the nonzero departure discrepancy; bounded by r+(K+1)D, this gives K<=C_r. The normalized recurrence n_(j+1)<=(n_j+L_j)/2 and the geometric sum of excess <=3/2 give n<=3 by t0=ceil(log2(r+K)) transitions. The cited source bound m<=r+2 then gives tail length <=5. This verifies A46's bound; the new theorem above strictly strengthens it and removes that source dependence.
- D: For any distinct prefix, monic division by all prior inputs shows the Newton coefficient test is necessary and sufficient for an integer polynomial interpolating those steps. The signed-divisor and distinctness tests are necessary. The source's finite index bound justifies termination; every terminating accepted path gives a witness and all witnesses differ by the monic product of its input roots. This is a genuine exact finite classification, with the intended closed-form scope still open. Section 5 now supplies a source-independent smaller depth bound.

I also independently checked A16's modular-return rigidity and power-of-two result (reviewed blob eeb0c8ecd4fbe8ad6cd847706d43b88adeb2ab1a). The proof of t=m/L<=2 uses integer polynomial interpolation at r and 2r and positivity for each sampled orbit. In the 3r case discrepancy from x+r at kr is at most (k+1)r while the product of root differences is r^2(k-1)(k-2), strictly larger for r>=3,k>=3; doubling case similarly for k>=4. Periods modulo powers of 2 grow only by factor 1 or 2 by congruence preservation. At a hypothetical m=2r with L=r, the residue r/2 lies on the cycle, but the interpolation of g=f^r at r,2r gives g(r/2)=0 mod r for r divisible 4, contradicting fixedness of r/2. ACCEPT mathematically, not an external priority clearance.

**Source/scope gate:** [arXiv v3 HTML](https://arxiv.org/html/2401.01435v3), final Questions 1-3 and Lemma 2.1 / condition (2.3), confirms the original questions' wording and exact first-hit context, although math glyphs are omitted from this indexed extraction; A16's source review and A46's transcription supply the formulas. The accessible v3 problem is the linked Q1/Q2 with the same excluded threshold set, and Q3 asks for all positive indices at a specified start. The latest version [v4](https://arxiv.org/abs/2401.01435v4) is listed as revised 18 November 2026 but its full text could not be retrieved via web (PDF and HTML access both failed); the journal version also could not be obtained. I do not claim latest-version or external priority clearance. A16 and A65 now provide two independent mathematical reviews of A46; retain HOLD for source/priority and Q3 closed-form scope, no new count. The sharp Jacobsthal theorem is a new companion relative to the dossier, pending its own independent review and external novelty check.
