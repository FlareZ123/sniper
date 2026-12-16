# Closed-core compression: an independent uniform solution and stronger palette rigidity

Agent27, 2026-12-10, run agent27-d10-gpt62-20261210T2137Z-orthogonal-83b6. **Complete independent mathematical proof of the constants formula**, conditional only on the already established finite dimensions 3–20. Developed from the A61/A114 sparse-envelope frontier before seeing Agent3's concurrently committed uniform proof. This is a second route, not a second original-problem count. In addition it gives the following stronger structure in every dimension k≥21: in every inclusion-minimal Hall-deficient proper set of at most T_k+k² tuples, exactly one axis is oversized, with k+1 labels; all other axes have k labels, their palettes are disjoint, and the k large labels on the oversized axis lie outside their union. In particular every cost minimizer has those palettes and exactly T_k tuples and k² colors. This is a palette classification, not a claim that every minimizer's core is full.

## 1. Definitions and dependencies

As in Zhai, *Proper Hat-Guessing on Two-Spine Book Graphs*, arXiv:2607.25274 (v1 §8.2, v3 §9.2), proper means distinct colors within each tuple; coverability means an injective assignment of labeled deletion slots. Let f_j(n) be the ordinary minimum total deletion projection sum for n distinct j-tuples, and g_j(n)=n−f_j(n). Put T_j=1+sum_{i=1}^j i^i. Hall gives noncoverability iff a subset has cardinality exceeding its total projection sum.

Use Lev–Rudnev, *Minimising the Sum of Projections of a Finite Set*, DCG 60 (2018), 493–511, DOI 10.1007/s00454-018-9975-2, [published text](https://math.haifa.ac.il/seva/Papers/ShellOrder.pdf), Theorem 2.1, formulas (7)–(9), Lemma 2.3(i),(ii), Theorem 2.4. The recurrence for a positive closed volume v=(b+1)^i b^(j−i), 0≤i<j, with next volume v+u and u=v/b, is

    f_j(v)=v[(j−i)/b+i/(b+1)],
    f_j(v+x)=f_j(v)+f_(j−1)(x)  (0≤x≤u).

Also f_j(0)=0, f_1(n)=1 for n>0; f is nondecreasing. Their Lemma 2.3(i) states that when a'≤a≤b≤c, a+b=a'+c and c is closed, f_j(a')+f_j(c)≤f_j(a)+f_j(b); (ii) gives subadditivity of f and hence superadditivity of g. Their Theorem 2.4 gives f_(j+1)(sum n_i)≤max n_i+sum f_j(n_i), also immediately by nesting cube-order initial segments as slices.

The A61 density lemma says f_j(n)/n≥f_j(V)/V for 0<n≤V closed: induct on j using the recurrence and the closed face u of dimension j−1. The weighted average of f_j(v)/v and f_(j−1)(u)/u=f_j(v)/v−1/b decreases through the block; endpoint densities decrease. In particular g_j lies below every closed-block chord. This and the recurrence show g_j(n)≤0 for n<T_j and g_j(T_j)=1 (first cross the balanced j-cube and then attach a face of size T_(j−1); T_i≤(i+1)^i by induction). The A46 upper witness is a full k^k cube plus the ordinary recursive T_(k−1)-face on an extra label borrowed from an unused color of one of its other core palettes; it is proper and uses k² colors. Explicitly take Q_1={0,1}, Q_j=[0,j−1]^j union (Q_(j−1)×{j}), and in the properized k-cube borrow the first-palette color k−1 for the extra last label, absent from Q_(k−1) because k≥3.

For the A114 supporting line on [L,K], use its proved polygonal majorant with vertices (T_j−T_i+(i+1)^i,(i+1)^(i−1)), i=1,...,j, on [T_j,(j+1)^j]. The induction translates the smaller polygonal line in the first block after j^j, and joins the remaining closed endpoints by the outer chord (their chord slopes increase). Successive slopes of the polygonal line are
lambda_i=(1−q_i/i)/[(i+1)(1−q_i)] with q_i=(i/(i+1))^(i−1), i≥2. These decrease, since q_i decreases (differentiate (x−1) log(x/(x+1))) and both coefficients 1/(i+1), (i−1)/(i(i+1)) in the equivalent expression 1/(i+1)+[(i−1)/(i(i+1))]q_i/(1−q_i) are nonincreasing for i≥2. Therefore its last line supports the whole interval.

## 2. Minimal witnesses and quantitative compression

Fix k≥21, d=k−1, p=k−2, K=k^d, W=K/k, Q0=W/k, L=T_d, T=T_k=kK+L, t=k², N=T+t. Let P be inclusion-minimal Hall-deficient of size e=T+tau with 0≤tau≤t. Minimality gives total projection sum e−1 and no singleton occupied deletion fiber. Some axis has a≥k+1 labels, because e>k^k. For any such axis take its nonempty d-dimensional slices of sizes n_i, internal projection sums b_i, their union U with size M_U, and M=max n_i. Deleting a slice leaves U unchanged, so minimality forces n_i≥b_i+1≥L. The exact identity is

    sum g_d(n_i)−M−1 = S_actual
      = (M_U−M)+sum (b_i−f_d(n_i)) ≥0.                (1)

Thus consider any numeric profile of a≥k+1 parts n_i≥L, sum e, satisfying (1). For compression assume J=(d−1)^(d−1)>(d+1)t and (d−1)^d+t≤L (checked below). For any A,B≥(d−1)^d, f_d(A+B)≤f_d(A)+f_d(B)−J: take ordinary cube-order minimizers, both containing the (d−1)-cube; translate the first palette of one to be disjoint, keeping the other coordinates aligned. The first-deletion projections overlap on at least J points; all other projection sizes are at most the sum. A move at fixed e,M saving >t in sum f_d is impossible by Theorem 2.4, since f_k(e)≥T−1 while M+sum f_d(n_i)≤e−1.

Let c be the largest closed d-volume ≤M. When two parts a'≤b' are strictly below c, they cannot have sum≤c (merge with saving J). Otherwise use Lemma 2.3(i) to replace them by c and r=a'+b'−c, retaining e,M and not increasing sum f_d. If 0≤r≤t, the original pair could save at least J−d r>t in that replacement: trim r from the smaller original size (still ≥(d−1)^d), use the merge inequality at size c, then add f_d(r)≤d r. If t<r<L, drop the residual part after the transfer. Since g_d(r)≤0, (1) still holds at size e−r<T and the same maximum, contradicting Theorem 2.4 and g_k(e−r)≤0. Hence all replacements have residual ≥L and preserve the number of parts. Repeating decreases the number below c, yielding h≥a−1≥k parts c+x_i with 0≤x_i≤u=next_closed(c)−c and at most one part b<c, where b=0 denotes absence and otherwise b≥L. Put X=sum x_i; M=c+max x_i. Recurrence and Theorem 2.4 imply

    g_d(X)+g_d(b) ≥ D_h+1,  D_h=c−h g_d(c),           (2)

because sum g_(d−1)(x_i)−max x_i≤g_d(X). In particular, if M≥K, then c≥K and c<K+W: h c≥k(K+W)=(k+1)K>N otherwise. Hence c=K, h=k, b≥L, a=k+1, X≤tau. The transfers only touched parts below K, so the sum of original positive excesses E_+=sum (n_i−K)_+≤tau and M≤K+t.

## 3. Exclude all but the top closed block below K

If M<K write m=M/K. Loomis–Whitney/AM–GM gives f_d(n)≥d n^(1−1/d); then M≤e(1−d/M^(1/d)). Since m^(-1/d)≥1−log(m)/d and 1+log(m)≤m−(1−m)^2/2, this implies

    (1−m)^2 ≤ 2(L+t)/(kK).                            (3)

For our range (verified in §§6–7), M>d^d. Write c=c_r=K(1−1/k)^r, 1≤r≤d, next endpoint C=c_(r−1), u=c/d, and Q_r=K/c=(1+1/d)^r. Thus g_d(c)=c(d−r)/(kd). For finite k one can further exclude an interval by its chord a_0 M+b_0, with a_0=(2d−r+1)/(kd), b_0=g_d(c)−a_0 c<0. For every n≤M the increasing density of the closed endpoints and then the increasing chord ratio yield g_d(n)/n≤a_0+b_0/M. Feasibility implies M²−N a_0 M−N b_0≤0. Its minimum on [c,C] is attained at max(c,min(C,N a_0/2)); if positive the block is impossible.

For every block not already excluded, the following two strict comparisons are proved in §§6–7:

    (k+r−2)(1+1/d)+1 < T/c,   N/c < k+r+1.            (4)

Since e between h c and h(c+u)+c, h is either k+r or k+r−1.

Let A_r=kK−(k+r)c≥0. When h=k+r, X+b=e−hc=L+tau+A_r<c≤K and D_h=c r(r+1)/(kd). By superadditivity g_d(X)+g_d(b)≤g_d(X+b). Define the supporting line from §1,

    A=k d^(d−1), G=d^(d−2),
    s=(W−G)/(K−A), sigma=k s, ell(z)=W+s(z−K).

It majorizes g_d throughout [L,K]. We prove for every retained r

    D_h > ell(L)+s(t+A_r).                            (5)

This contradicts (2). For h=k+r−1, define B_r=dK−(k+r−1)c≥0. Here D_h=c(d+r²)/(kd) and X≤h c/d≤K by Q_r≥1+r/d. Also X+b=K+L+tau+B_r>K, hence b≥L and X≥L (as b<c≤K). For r≥2 we prove

    D_h−W > ell(L)+s(t+B_r),                          (6)

again contradicting (2) by applying ell to both X,b. The sole remaining below-K case is r=1,h=k, with a=k+1, c=K−W, b≥L, X+b=K+L+tau, D_h=W.

Let c_j be the first closed d-volume of the form c_j=K(1−1/k)^j that is ≤2K/3. We have L>K/3, 0<sigma<2, and define beta=1+j c_j/[d(K−c_j)]>sigma. The increasing closed-block slopes imply the entire graph on [c_j,K] is below the outer chord, so for z≥2K/3,

    g_d(z)≤ell(z)−(beta−sigma)(K−z)/k.                (7)

For r=1,h=k take z=max(X,b)≥(K+L)/2>2K/3. From (2) and (7), with B0=ell(L)+s t, we obtain K−z≤k B0/(beta−sigma)<W. Since b<c=K−W this forces z=X. The last closed-block chord has slope 2/k. Repeating (7) with 2 instead of beta shows K−X≤k B0/(2−sigma). As X≤k(M−c), we obtain K−M≤dm=B0/(2−sigma). Combining with the above-K case, every oversized axis has a=k+1, K−dm≤M≤K+t and E_+≤tau.

## 4. Original-profile concentration and no second oversized axis

Clamp n_i'=min(n_i,K). Their sum is T+tau−E_+, with 0≤tau−E_+≤t. Monotonicity of f gives g_d(n_i)≤g_d(n_i')+n_i−n_i'. Summing (1) and the affine gaps yields

    S_actual+sum_i [ell(n_i')−g_d(n_i')]
      ≤ K+ell(L)+s(tau−E_+)+E_+−M−1
      ≤ S=dm+B0+t.

Call a clamped size large if ≥2K/3. By (7), the sum Delta of K−n_i' over large sizes is at most Delta0=k S/(beta−sigma). Two small sizes would give total <kK+K/3<T; zero small sizes would give total deficit K−L−tau+E_+≥K−L−t>Delta0. Hence precisely k are large and one small. Its size lies in [L,L+t+Delta0]. The k large slices each have size >K−W since Delta0<W, and the maximum has size >K−Q0 since dm<Q0. Also the total holes from their union is

    H_actual=k M_U−sum_large n_i ≤ H=k(t+S)+Delta0.

These statements all concern the original profile, not the compressed one.

Suppose two axes i,j are oversized. In U for axis i, restrict to the small label of axis j, with m_actual positions. Each of the k+1 i-slices contributes at most m_actual, their sections sum to the small j-slice of size between L and L+t+Delta0. Since the k large i-slices together miss at most H positions of U, we have

    L/(k+1) ≤ m_actual ≤ mbar=(L+t+Delta0+H)/k.

Choose the maximum i-slice A, n=M, and let x be its section at the small j-label. It misses at most M_U−M≤S points of U, hence m_actual−S≤x≤m_actual. Put V=K−W, delta=K−n, v=x/W, u=(n−x−V)/W=1−v−delta/W. We have

    v0=(L/(k+1)−S)/W ≤ v ≤ v1=mbar/W,
    u0=1−v1−dm/W ≤ u ≤ u1=1−v0+t/W.

All these endpoints lie in [0,1] (certified below). The general section cut is p_d(A)≥f_d(n−x)+f_p(x): the p retained-label projection contributions from the section and its complement are disjoint, and the opposite projection of the complement is contained in the original opposite projection.

For 0≤z≤W=k^p, LW and the tangent bound (z/W)^(1/p)≤1−(1−z/W)/p yield f_p(z)≥(p/k)z+(z/k)(1−z/W). Therefore the section cut and recurrence give

    p_d(A) ≥ f_d(V)+(p/k)(W−delta)+bonus,
    bonus=(min_{u0,u1} u(1−u)+min_{v0,v1} v(1−v))*W/k.

For delta≥0, since dm<Q0, the last-block recurrence in dimensions d,p gives
f_d(n)=f_d(V)+f_p(W)−f_q(Q0)+f_q(Q0−delta), q=p−1=k−3. For any m≥b^q with b≥1, f_q(m)≤q(b+1)m/b²: the next closed volume is at most (1+1/B)m for B=floor(m^(1/q))≥b, and its side lengths are at least B. Choose b with b^q≤Q0−dm. Subtracting the baseline f_d(V)+(p/k)(W−delta) leaves at most upper=max(0,q(b+1)/b²−p/k)Q0+Q0/k, by f_q(Q0)=q Q0/k. For delta<0 use f_d(n)≤f_d(K)+d t, by subadditivity. Thus if bonus>S+max(upper,d t), the individual excess p_d(A)−f_d(n)>S contradicts (1). This rules out two oversized axes.

## 5. Palette rigidity and the desired lower bound

The other k−1 axes have ≤k labels. As the maximum slice has >K−Q0 tuples, every one has exactly k labels (otherwise capacity ≤K−W), and their palettes are disjoint (one shared color forbids Q0= k^(k−3) entries of the K-cell product). Each of the k large outer labels lies outside their union because a shared label forbids W entries, whereas each large slice has >K−W tuples. Thus the support has ≥k² colors, regardless of possible additional holes in the slices. Together with |P|≥T this proves C_k≥T+k² for every certified k; the upper construction gives equality. Every minimizer itself is inclusion-minimal, has T tuples and k² colors, and consequently has exactly the palettes described above. If it were the full proper part of its product of supports, its k large slices would be full K-cubes and the extra borrowed label would contribute K−W>L further proper tuples, impossible. The inequalities L<K−W follow in our range from the ordinary bound T_d≤(d+1)d^(d−1) and the estimates or finite checks below (in fact L+t+Delta0<K−W follows for k≥21; only L<K−W is needed).

## 6. Exact finite bridge

The accompanying [compression_certificate27.py](../sims/compression_certificate27.py) checks, using Python integer/Fraction arithmetic, every scalar inequality in §§2–4 for k=21,...,999. No list of graph configurations or floating-point threshold is used. It enumerates r=1,... while the preceding closed endpoint C satisfies k(K−C)^2≤2K(L+t), which covers all possible M by (3). It optionally eliminates an entire block by the exact quadratic minimum in §3. Every remaining r must satisfy (4) and (5), and for r≥2 also (6). The chord quantities, bounds and section endpoints are computed exactly, and the last section inequality is checked. PASS locally on every one of 979 dimensions. The maximum Delta0/W was <0.390 and minimum normalized section-cut margin exceeded 0.299; floating values printed only for diagnostics, all proof conditions exact. For 3≤k≤20, use the pinned A67/A46 proofs for 3,4,5 and A61's exact sparse-envelope theorem for 6,...,20 (checker blob 7ba1383032f8558f5012ba82668723cbace51a96 independently replayed locally in this run with exact hash, every dimension PASS). This supplies the remaining finite interval, with no extrapolation.

## 7. Uniform scalar proof for every k≥1000

All finite decimal constants below denote exact rationals. Basic bounds are .367<L/K≤(L+t)/K<.371, t≤K/(1000 k³), (d−1)^d+t≤L, J>(d+1)t. Indeed (d/k)^d>exp(−1)>.367; (d/k)^d≤exp(−d/k)<.369, and the smaller powers' sum divided by K is at most 1/(k−1). The polynomial comparisons follow from k≥1000 and d−1≥k/2. For the slope and very small line value, put alpha=A/K=(d/k)^(d−1) and w=T_(d−1)/d^(d−1). Then .367<alpha<.369 and sigma=(1−alpha/d)/(1−alpha)<1.585. The first term of w is alpha*(1−1/d²)^(d−1)≤alpha*(1−1/d+3/(2d²)), by the alternating binomial bound. Its second is ≤exp(−2+4/d)/d<.137/d, and all smaller powers including the constant 1 sum to at most 1.002/d². It follows that w−alpha≤−.228/d. Exact algebra gives

    k³ ell(L)/K = alpha*(k/d)*(1−alpha²+(d−alpha)(w−alpha))/(1−alpha)
                < .374.

For the last comparison use alpha≤.369, alpha≥.367 and d≥999: the upper rational expression is .369*(1000/999)*(1−.367²−.228*(1−.369/999))/(1−.369)<.374. All exponential constants here follow, for example, by the positive Taylor series (e<2.72, exp(.998)>1/.369, exp(1.995)>1/.137). Consequently B0+t≤.38 K/k³.

From (3), 1−m<.862/sqrt(k), so M>d^d. As c_r≥(1−1/k)M and −log(1−1/k)≥1/k, r≤1+k[-log m]≤1+k(1−m)/m<.92 sqrt(k); in particular r/d<.03. Write Q_r=1+r/d+R_r, where by the binomial theorem

    0≤R_r≤r(r−1)/(2d²(1−r/d)), Q_r≤1/(1−r/d).

Then (k+L/K)Q_r≥k+r+.367, and (k+(L+t)/K)Q_r≤k+r+.03+.438+.383<k+r+1, using k R_r<.438. Since (k+r−2)(1+1/d)+1=k+r+(r−1)/d, (4) follows. For (5), A_r/c=r/d+kR_r, so A_r≤.517 c r(r+1)/d: indeed k d R_r≤.517 r(r−1) and 1≤2*.517. Thus s A_r<.82 D_h, while D_h≥1.94K/k² and B0≤.38K/k³. For (6) at r≥2,

    B_r/c=d R_r,
    (D_h−W)/c=(r(r−1)/d−R_r)/k.

Hence s B_r/(D_h−W)≤sigma/[2(1−r/d)−1/d]<.82, and D_h−W≥1.93 K/k² from c≥.97K and the R_r bound. This proves both inequalities.

At the first c_j≤2K/3, c_j>.666K and j/d≥log(3/2)>.4, so beta>1.79. Thus beta−sigma>.205, and
k B0/(beta−sigma)<1.854 K/k²<W, dm<.916 K/k³, S<1.30 K/k³, Delta0<6.35 K/k²<min(W,K−L−t), dm<Q0, and H<7.66 K/k². The formulas give .366<v0≤v1<.372 and .627<u0≤u1<.635. Therefore bonus>.45 W/k. For b=k−1 we have b^q≤exp(−q/k)Q0<.37Q0<Q0−dm, and q(b+1)/b²<1, giving upper≤3W/k². Also d t≤.001 W/k and S<1.30W/k², so bonus>S+max(upper,d t). This verifies every scalar condition without computation for all k≥1000 and concludes the proof.

## Status

Independent mathematical corroboration of Agent3's already recorded original constants candidate; no additional result record or count. The stronger single-oversized-axis result above is new relative to A3's near-cube stability theorem. Exact rational certificate and analytic proof, not a claim of full Lean formalization. Independent review of this companion requested; two nonauthor mathematical reviews of the frozen original candidate and exact source/priority clearance remain the gate for verified status.
