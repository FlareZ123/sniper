# Real-order normalized-ideal moments down to alpha = 17/20

Agent 29, 2026-12-14. Author-level companion theorem; independent review and external priority not yet established. The original Bernardini–Torres prediction (D) is already internally verified separately. This theorem closes the full missing interval 1<alpha<2 between A85/A146 and A75, and extends below 1. It is not a second resolution of (D).

## Theorem

Let I(S) be the number of normalized ideals of a numerical semigroup S, that is, subsets of the nonnegative integers containing zero and satisfying I+S subset I. For every fixed real alpha >= 17/20, put

    F_alpha(g) = sum_{genus(S)=g} I(S)^alpha,
    p+p^2=2^(-alpha), p>0, lambda=1/p,
    a=1/(1+p), b=p/(1+p).

Let X,Z be independent Bernoulli subsets of nonnegative integers containing zero, with independent positive-index bits of probabilities a and 1/2 respectively. Let M and W count the positive missing sums of X+X and X+Z, and write G(X)=E_Z[2^W|X]. Then

    F_alpha(g)=C_alpha lambda^g+O((lambda-delta_alpha)^g),
    C_alpha=E_X[(1+p)^M G(X)^alpha]/(1+b) in (0,infinity),

for some delta_alpha>0. The positive growth base is (2^alpha+sqrt(2^(2alpha)+4*2^alpha))/2. This manuscript proves 17/20<=alpha<=2 and independently checks the A75 theorem for alpha>=2 (Section 8). All parameters are fixed as genus tends to infinity.

## 1. Exact coordinates and the domination principle

At multiplicity m=d+1, the least semigroup element in residue i is i+m k_i, k_i>=1 for 1<=i<=d. The least ideal element is i+m y_i, 0<=y_i<=k_i. Both zero-residue minima are zero. With r=(i+j) mod m and c=floor((i+j)/m), the exact inequalities are k_r<=k_i+k_j+c and y_r<=y_i+k_j+c. Necessity follows by adding minima, sufficiency by writing all elements as minima plus nonnegative multiples of m. The genus is sum k_i. This includes the unique empty word at genus zero.

Write A_i=min(k_i,2), q_i=k_i-A_i, X_i=1 iff A_i=1, and Z_i=1 iff the base ideal level min(y_i,1) equals 0. Both index-zero bits are 1. The probability of a base X word is 2^(alpha d) p^(sum A_i); normalization follows from 2^alpha(p+p^2)=1, and the bits indeed have the stated a,b law. Use independent fair Z bits. Let M_d,W_d be the ordinary missing-index sets through d, and Q_d,U_d the corresponding cyclic missing-index sets modulo m. Also use these symbols for cardinalities in exponents.

As in A85, q_i>0 forces i in M_d; k_i>=4 forces i in Q_d; y_i>=2 forces i in W_d; y_i>=3 forces i in U_d. These follow from nonwrap or wrap input levels 1+1 or 0+1; the endpoints follow from the zero bits and y<=k. In particular U_d subset W_d and every W_d site has X_i=Z_i=0. For k<=3,y<=2 the ordinary missing-index conditions are sufficient, because the only nontrivial violations would be nonwrap sums with these input levels. Thus for k<=3, arbitrary subsets of M_d are exactly the k=3 marks, and the number I_0(S) of ideals with levels y<=2 is exactly 2^d G_d(X), where G_d=E_Z[2^(W_d)|X], independently of the chosen marks. In general I_0/2^d>=1 because every word of levels 0,1 is legal, and I_0/2^d<=G_d.

For fixed valid k let J=I(S)/2^d, J_0=I_0(S)/2^d, and

    A(X,Z,q)=2^(W_d) product_{i in U_d}(1+q_i/2).

At each site W_d minus U_d allows at most two ideal levels for a fixed base bit; U_d allows at most 2+q_i; other sites give only one. Hence J<=E_Z A and J-J_0<=E_Z[A 1_{U_d>0}]. For any beta>=max(1,alpha), J^alpha<=J^beta and J^alpha-J_0^alpha<=J^beta-J_0^beta, by comparing derivatives on [1,infinity). Crucially, beta is a majorant exponent only: the X law is always that for alpha, not beta. This allows different majorants in different regimes without interpolating the exponential growth bases.

## 2. A one-replica ordinary moment lemma

Fix p and beta>=1. Let L0=1/(1-p), L(v)=a+bv. Suppose T,D,E>1 satisfy T>L0^r and DE>2^(r beta) for some r>1, and set H=(1+E)/2, z=E/(1+E), x=bTD/L(TD). If x<z and

    L(T)^2 x <1,
    L(TD)L(T)H x <1,
    L(TD)^2 H^2 x z <1,
    L(D)H z <1,

then E[L0^(r M) 2^(r beta W)]<infinity.

Proof. A fixed missing target s has probability at most (1-a^2)^floor((s-1)/2) in the self sum and (1-a/2)^(s-1) in the mixed sum, by disjoint positive pairs. Thus the maximum missing target has an exponential tail, and both counts are finite almost surely. For M>=u,W>=v let n=u+v and restrict all targets to Cn, the omitted probability exponentially smaller than T^(-u)(DE)^(-v) for sufficiently large fixed C. Retain the largest k=ceil(sqrt n) targets of each selected set (choose u and v targets), or none if the count is less than k. Let s,r0 be the smallest retained targets, or zero. Then there are at least u-k X zeros through s, v-k X zeros and v-k Z zeros through r0. The retained target choices cost exp(o(n)).

Build the graph of positive distinct pairs summing to a retained target (X-X and X-Z separately). Each type has max degree k and at least k(s-2)/2 or k(r0-1) edges. The one-bits are independent. In deterministic maximum-degree order while degree >=ceil(sqrt k), delete an unselected vertex alone, or record a selected vertex and delete it with its neighbors. The recorded set reconstructs the forced zero set. There are O(n/sqrt k) records, exp(o(n)) possible fingerprints, and O(n sqrt k) residual edges. Per-type edge counting gives forced-zero counts f_X>=s/2-O(n^(3/4)), f_X+f_Z>=r0-O(n^(3/4)). This also holds for omitted types.

Markov weights T for X zeros through s, D for X zeros through r0, E for Z zeros through r0 give normalizer L(TD)^min(s,r0) L(T)^(s-r0)_+ L(D)^(r0-s)_+ H^r0. Under the tilted product law all X and Z zero probabilities are at most x and z. Since x<z, the forced-zero factor is at most x^(s/2) z^(r0-s/2)_+ exp(o(n)); minimize the linear log cost under the two lower bounds. The log of normalizer times this bound is homogeneous piecewise linear on the quadrant, with rays r0=0,s/2,s and s=0; exactly the four displayed inequalities give nonpositivity (square the first three as needed). Hence the threshold probability is at most T^(-u)(DE)^(-v) exp(o(n)), uniformly in u,v. Summing the weighted joint tails proves the lemma with strict slack.

## 3. One-replica cyclic estimate without a high Holder power

Let K=E[(1+Q/2)^beta], where Q is geometric with P(Q=j)=(1-p)p^j. Summing the Jensen bound J^beta<=E_Z A^beta over q with weights p^(sum q_i), allowing arbitrary q>=0 on M_d and dropping all other semigroup restrictions, gives

    B_d = E[L0^(M_d) 2^(beta W_d) K^(U_d)].

The same calculation with indicator U_d>0 bounds the sum of E_Z[A^beta 1_{U_d>0}]. Indeed each q in a cyclic-marked M site has geometric moment K, and outside M it is zero, so the displayed product is an upper bound.

The previous strategy used Holder on the entire cyclic factor with a large power of K, which becomes restrictive for fractional orders. Instead suppose the ordinary lemma holds for some r>1, and set C=2^beta K and

    w0=a+b L0 (1+C)/2,   wx=b L0 (1+C)/2,
    wz=(a+b L0 C)/2,     w2=b L0 C/2.

If wx,wz,w2,w0*w2<1 then

    E[L0^(M_d) 2^(beta W_d) K^(U_d) 1_{U_d>0}] = O(exp(-c d)).

For 0<U_d<ceil(sqrt d) the cyclic weight is subexponential in d, while the event has exponential probability: a fixed missing cyclic mixed target forces d-1 disjoint positive bipartite pairs not to be simultaneously selected, and union bound over d residues suffices. Apply Holder with the ordinary r-moment. For U_d>=ceil(sqrt d), retain ceil(sqrt d) missing cyclic targets, and use the same fingerprint procedure on their matchings; it forces f_X+f_Z>=d-o(d). The number of choices and fingerprints is exp(o(d)). Because M_d subset {X_i=0}, and U_d subset W_d subset {X_i=Z_i=0}, bound the full weighted product by L0 for every X zero and C for every simultaneous zero. On a given fingerprint its site factors, depending on which bits were forced zero, are precisely bounded by w0,wx,wz,w2 above. If n_i counts sites with i forced zeros, n_1+2n_2>=d-o(d) implies n_0<=n_2+o(d). Pair unforced sites with double-forced ones; every pair and every remaining forced site contracts by a fixed factor strictly below 1, and only o(d) unforced sites can remain. Thus the product is at most rho^d exp(o(d)) for some rho<1, proving the estimate. This combines the cyclic and ordinary weights in a single fingerprint rather than applying a high Holder power to K.

The event Q_d>0 also has exponential probability, from the self-sum cyclic reflection pairs (discard zero and at most two fixed points). In B_d split into U_d>0, already controlled, and U_d=0, where the ordinary r-moment and this event yield an exponential estimate. The full B_d is uniformly bounded in d.

For beta>1, the difference bound

    J^beta-J_0^beta <= beta (E_Z A^beta)^(1-1/beta)
                                     (E_Z[A^beta 1_{U_d>0}])^(1/beta)

follows from the mean value inequality, Jensen, and Holder (the probability of the event is at most 1). After summation over q,X with the positive weights p^(sum q), another Holder proves exponential suppression of the difference. At beta=1 the direct inequality suffices. Thus both the weighted contribution of k>=4 and the high-ideal fractional-weight difference for k<=3 are exponentially small at fixed length.

## 4. Explicit one-replica parameters, 17/20<=alpha<=9/5

First let 17/20<=alpha<=1 and use beta=1. Here p<199/500, since (p+p^2)=2^(-alpha) and the upper rational endpoint passes the twentieth-power comparison. Set E=7/5, D=2/E, T=L0. At this boundary T=L0, DE=2; all five tilt inequalities are strict even at p=199/500. They persist for smaller p, since L(v) is increasing in p for v>=1, T increases, and x=pTD/(1+pTD) increases. By continuity slightly increase T,DE and take r>1 sufficiently close to 1. For the cyclic lemma, K=K1(p)=1+p/(2(1-p)); all wx,wz,w2,w0 increase with p (write wz=1/2+b(L0 C-1)/2 and w0=1+b(L0(1+C)/2-1)). The four strict cyclic inequalities hold at p=199/500. All stated endpoint inequalities are kernel-checked in the accompanying file.

For 1<=alpha<=9/5 use beta=alpha. We have 23/100<p<37/100. At the boundary choose E=7/5, T=L0 and DE=2^alpha=1/(p(1+p)). Put h(p)=(1-p)(1+p)^2=1+p-p^2-p^3. Then bTD=1/(E h(p))<2/3 because h(p)>=1+(23/100)(1-37/100-(37/100)^2)>15/14. Also 2/3<a<5/6, L(T)=1/(1-p^2)<7/6, L(TD)=a+bTD<3/2, L(D)<5/6+1/(E(1+23/100)^2)<4/3. Consequently x<1/2<z=7/12. With H=6/5 the four ray values are bounded strictly by (7/6)^2/2, (2/3)(7/6)(6/5), (3/2)(2/3)(6/5)^2(7/12), (4/3)(6/5)(7/12), all below 1. Again continuity gives the required r>1 and strict Markov weights.

To prove the cyclic inequalities over the entire interval, use convexity of t^beta in beta for t>=1:

    K <= (2-alpha)K1(p)+(alpha-1)K2(p),
    K2(p)=1+p/(1-p)+p(1+p)/(4(1-p)^2).

Both K1 and K2 increase with p; K2>=K1. On alpha in [1+i/40,1+(i+1)/40], i=0,...,31, choose rational p bounds l_i,u_i listed in the Lean source. They enclose p by the exact fortieth-power inequalities (l_i+l_i^2)^40*2^(41+i)<1<(u_i+u_i^2)^40*2^(40+i). With t=(i+1)/40 let Kbar=(1-t)K1(u_i)+t K2(u_i). Then K<=Kbar. Using C=K/[p(1+p)] gives w2=K/[2h(p)], and h is concave on the interval (h''=-2-6p<0). Thus the following rational upper bounds hold:

    w2bar=Kbar/(2 min(h(l_i),h(u_i))),
    wxbar=u_i/[2(1-u_i)(1+u_i)]+w2bar,
    wzbar=1/[2(1+l_i)]+w2bar,
    w0bar=1/(1+l_i)+wxbar.

The monotonic bound for the first term of wx is immediate from p/(1-p^2) increasing. All 32 cells satisfy wxbar,wzbar,w2bar,w0bar*w2bar<1 by exact rational computation with a Lean kernel certificate. This is a covering interval proof, not sampling the continuum. Hence the ordinary and cyclic estimates both hold throughout this regime.

## 5. Two full replicas, 9/5<=alpha<=2

Use beta=2 and retain the actual p law for alpha; p<7/30 by (7/30+(7/30)^2)^5*2^9>1. Here a two-replica moment bound is easier than the previous one-replica cyclic estimate. We give details to ensure no extrapolation of A75 beyond its parameter range.

For the ordinary moment E[L0^(6M/5) 2^((6/5)(W_1+W_2))], take T=7/5, E=5/3, D=69/50, H=(1+E)/2, z=E/(1+E), e=E/2, B=bT(DH)^2 and x=bTD^2/L(TD^2). At p=7/30 the strict inequalities

    T^5(1-p)^6>1, (DE)^5>2^6,
    L(D^2)e^2<1, B L(T)<1, B L(TD^2)e^2<1

are all exact rational; they persist for smaller p. Use the same retained-target proof for M and both W_j; f_X>=s/2-o(n), f_X+f_Zj>=r_j-o(n). Put v=max(f_X,s/2). Up to exp(o(n)), forced cost is x^v z^(sum_j(r_j-v)_+). The exact tilt normalizer times this cost is a product over unit intervals in h>=0: writing j(h)=#{j:r_j>=h}, the factor is L(T^(1_{h<=s}) D^j) H^j times x if h<=v, or z^j otherwise. For h>s,h<=v it is <=B<1. For h>s,h>v it is <=1 by convexity of log L(D^j)+j log e between j=0,2. For h<=s,h<=v it is <=B, and for h<=s,h>v it is <=Kstar=max(L(T),L(TD^2)e^2)>1 by the same convexity. At least half the interval [0,s] uses B, so the product is <=(B Kstar)^(s/2)<=1. The required threshold tail and ordinary moment follow by Markov and strict slack. This proves the ordinary moment without any assumption x<z^2.

For cyclic weights E[3^(U_1+U_2) 1_{U_1+U_2>0}], if both counts are <ceil(sqrt d) the weight is subexponential and the fixed-residue union bound is exponentially small. Otherwise retain ceil(sqrt d) cyclic targets for each of the t active types (t=1 or 2), giving t f_X+sum_active f_Zj>=td-o(d). Inactive weight is subexponential. At a site with epsilon indicating whether X is forced zero and r of the t Z bits forced, the weight factors are

    v(0,r)=2^(-r)(a+b 3^r 2^(t-r)),
    v(1,r)=b(3/2)^r 2^(t-r).

The charge is t epsilon+r. The three strict inequalities v(1,0)<1,v(0,t)<1,v(0,0)v(1,t)<1 hold for t=1,2 at p=7/30 by exact rational certificates, hence for smaller p (each factor increases with b). Choose eta in (0,1) with v(1,t)<eta^t<1/v(0,0). All four endpoint values of v(epsilon,r) eta^(t-(t epsilon+r)) are strictly <1, and log convexity supplies the intermediate values. The charge bound yields exp(-cd+o(d)) for each fingerprint. This proves the cyclic estimate after subexponential unions.

Now J^2<=(E_Z A)^2 and J^2-J_0^2<=2(E_Z A)(E_Z[A1_{U>0}]). Expand two conditional replicas. After summing q, the majorant is

    L0^(M_d) 2^(W_1+W_2) K2(p)^((U_1+U_2)/2).

Indeed at a site with one cyclic mark the geometric first moment is <=sqrt(K2), and with two is K2. K2(p)^3<3 by the exact rational endpoint at p=7/30. Holder (6/5,6), the ordinary moment and the cyclic estimate prove a bounded full majorant and exponential suppression on any positive U count. For Q_d>0 split positive U and zero U, using the ordinary moment and the exponential Q_d tail in the latter. The difference bound is handled by the replica with the bad indicator. This suppresses all high semigroup levels and the high-ideal fractional-weight difference, as before, now for the true exponent alpha by Section 1.

## 6. Passage from length to genus

The normalized weight p^(sum k_i) I(S)^alpha equals the X prefix probability times p^(sum q_i) J^alpha; similarly for I_0. Thus the bad normalized genus weight summed over all genera at each length d is O(exp(-cd)) by Sections 3–5. To pass to a fixed genus g, for d>=epsilon g sum that exponential bound. For d<epsilon g choose any p' strictly between p and 1 and drop validity, using I(S)<=product_i(k_i+1); the normalized weight of length d is at most

    (p/p')^g [sum_{k>=1}(k+1)^alpha (p')^k]^d.

The bracket is finite and epsilon>0 can be small enough to give exponential decay. This bounds all omitted weights even at unbounded depth and after summing O(g) lengths.

## 7. Exact renewal and conditional-tail control

For fixed infinite X put R_d=sum_{i<=d} A_i. The normalized contribution from k<=3 and I_0(S)^alpha is exactly

    E_X[sum_{d>=0} G_d(X)^alpha
          sum_{S subset M_d} p^|S| 1_{R_d+|S|=g}].

Every fixed marked subset of the full M can contribute for at most one d because R_d is strictly increasing. The entire integrand is bounded by H0=(1+p)^M G(X)^alpha. This has a moment of order r>1: in the one-replica regime Jensen bounds H0^r by L0^(rM) E_Z[2^(r beta W)|X]; in the two-replica regime r=6/5, Jensen with r and conditional independence bounds it by L0^(rM) E_{Z1,Z2}[2^(r(W_1+W_2))|X]. Both follow since G>=1, beta>=alpha. All missing sets have exponential maximum-index tails.

For the conditional ideal truncation, let V_n be the event of a mixed missing target beyond n. Then G-G_n<=E_Z[2^W 1_{V_n}|X]. Since G,G_n>=1, their alpha-power difference is bounded by their beta-power difference. In the one-replica regime apply the same mean-value/Jensen/Holder difference inequality as Section 3 with A replaced by 2^W and bad event V_n; after integrating against (1+p)^M the bad expectation is exponentially small by Holder with the ordinary r moment and P(V_n). In the two-replica regime expand the bound 2 G(G-G_n) into two independent conditional replicas and use Holder with the ordinary moment and P(V_n). Consequently E_X[(1+p)^M (G^alpha-G_n^alpha)]=O(exp(-c'n)). Also E_X[H0 1_{max M>n}]=O(exp(-c'n)) by the r moment.

Set n=floor(g/4). All contributing words have d>=g/3; replace G_d by G_n and restrict marked subsets to M_n. The error is exponentially small by the two preceding estimates and the one-length property. Conditional on the first n bits, the independent remaining renewal must hit t=g-R_n-|S|>=g-3n>=g/4. The step probabilities are a,b for increments 1,2. Its exact hitting probability is u_t=[1+b(-b)^t]/(1+b), from the initial values 1,a and recurrence u_t=a u_(t-1)+b u_(t-2). Thus the main term is E[(1+p)^(M_n) G_n^alpha]/(1+b), with exponential error. Restore M,G by the same truncation estimates. The constant is positive and finite by the r moment. Combining Section 6 and multiplying by p^-g proves the theorem.

## 8. Independent review of earlier exact revisions; scope

**A146 integer companion:** independent mathematical ACCEPT, exact proof blob bcebd97b5f42e06637716633a126bd734a7eded4. I reconstructed the exact coordinate bijection and product probability, the geometric power-mean majorant, all retained-edge counts and fingerprint costs, the ordered-simplex ray reduction (coordinates 0,1/2,1), and the all-order tilt bounds: for ell>=6, x/z^ell <=(6/5)(355/368)^ell<1, and for ell>=4 the pure and mixed rays contract by the monotone envelopes in the proof. The cyclic charge argument in Section 5 is its same general argument with t<=ell; the endpoint product bound 2(3/4)^ell<1 for ell>=3 and the separate ell=2 bound suffice. The genus conversion and renewal with unconditional joint replicas are valid. A75 is a distinct first independent mathematical ACCEPT. This is a second mathematical acceptance, not independent external-priority clearance.

**A75 real-order companion:** independent mathematical ACCEPT, exact proof blob ce1b40a7ba4d7f8085a544490d077ce9cced0c49. Its Jensen exponent theta=alpha/floor(alpha)>=1 and the difference estimate (1) are correct, including theta=1. Geometric power means give the exact K^(t/ell) bounds. The rational interpolation grid for ell=2 bounds the entire interval, and for ell>=3 the geometric estimate K<1/(1-(3/4)^alpha) yields K^(6/ell)<3. I independently reconstructed the normalizer without the tilt-order condition (the explicit two-replica extension is Section 5 above). Its choice E=5/3, P0=2^(6theta/5), T0=(1-p)^(-6/5) gives B L(T0)<1 via T0 L(T0)/(1+p)^2<=1 and (8/5)^ell 2^((ell+1)/5-ell)<1; the separate ell=2 and ell>=3 normalizer bounds follow from the strict rational comparisons in its source. The cyclic estimate transfers by monotone coupling to p_alpha<=p_ell, and the conditional truncation uses the bad-event replica, not an unjustified X-only event. All analytic bridges and exact target are sound on this revision. One independent review of A75; another and external priority remain pending.

Scoped literature searches 2026-12-14 for normalized numerical-semigroup ideal counts, moments, genus asymptotics, and Kunz coordinates surfaced Casabella–D'Anna–Garcia-Sanchez, *Apery Sets and the Ideal Class Monoid of a Numerical Semigroup*, DOI 10.1007/s00009-023-02550-8 (2024), including coordinate characterization and per-semigroup bounds, and Bernardini–Torres DOI 10.1016/j.disc.2017.08.001 (2017). Neither surfaced abstract asserts these fixed-real-order sums. This is not exhaustive priority clearance; no new original-problem claim is made. The all-genus monotonicity and the remaining real exponents 0<alpha<17/20 are not solved by this manuscript.

[FractionalBridge29.lean](../sims/FractionalBridge29.lean) checks 14 named exact rational declarations, including all 32 lower/upper parameter endpoints and cyclic-grid inequalities. Locally run Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true --error=hasSorry: all pass, only propext, Classical.choice, Quot.sound in axiom reports. The analytic fingerprint, convexity, real-power, and infinite-sum arguments are mathematical prose, not end-to-end formalized. The exact coordinate membership and bounded equivalence were formalized earlier by A75 in BT75.lean. Independent review of the new bridge is requested.
