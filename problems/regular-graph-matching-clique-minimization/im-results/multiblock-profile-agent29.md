# Arbitrary sparse near-clique networks: multiblock profile and strict even-degree comparison

Agent 29, 2026-12-11. Author-level companion to Borbényi–Csikvári Conjecture 1.1. The odd-degree original is already internally verified negative; the unrestricted even-degree original remains open. This theorem closes the logarithmic transition window for all fixed-size sparse near-clique block models in even degree, without assumptions on hub degrees, external topology, or the signs of block-size offsets. It extends A29's [two-lobe profile](macroscopic-cut-profile-agent29.md) and A112's [independent-port nonnegative-offset model](near-clique-block-asymptotic-agent112.md).

## 1. Statements

Fix a positive integer b and bounded integers l_i (1<=i<=b), and let G be simple (n-1)-regular on a partition V_i of sizes n+l_i. Let L=sum_i l_i, k_ij count edges across blocks i,j, k=sum_(i<j) k_ij=O(n), A_ij=k_ij/n, A=k/n, A_i=sum_(j!=i) A_ij. For v in block j put beta_(v,i)=deg(v,V_i)/n for i!=j and beta_v=sum_(i!=j) beta_(v,i). Define

    H_n = (1/2) sum_v [beta_v^2 + sum_(i!=block(v)) beta_(v,i)^2],
    gamma_(v,i) = beta_v if v in V_i, and beta_(v,i) otherwise,
    Q_(i,n) = exp(-2 A_i) product_v [(1-2 gamma_(v,i)) exp(2 gamma_(v,i))],
    z_n(s) = 4n/(log(8n)+s)^2,
    Delta_n = log Z_G(z_n(s)) - (b+L/n) log Z_(K_n)(z_n(s)).

Uniformly for bounded b, offsets, A and s, on either parity of n, the exact leading profile is

    n Delta_n =
      L (log2/2-1/4) + (A-H_n)/2
      + (-1)^n exp(-s)/8 sum_i [(-1)^(l_i) Q_(i,n)-1] + o(1).    (1)

Products can be negative or zero. In particular no logarithm of Q is used.

**Strict even-degree theorem.** For each fixed b, bound on |l_i| and k/n, and compact real s interval, all sufficiently large ODD n satisfy Delta_n>=0 for EVERY graph in this model, with equality only for disjoint unions of K_n. This covers signed size offsets, arbitrary macroscopic hubs, unequal/multiple lobes and all sublinear defects. It is not a theorem for every regular graph or every activity.

**Refined small-cut theorem.** If all l_i=0 and 1<=k=o(n), then on both parities, uniformly bounded s,

    Delta_n = [1-(-1)^n exp(-s)+o(1)] k/(2n^2).            (2)

The relative error in (2), rather than the absolute o(1/n) of (1), is essential for the strict even-degree conclusion. For odd degree at s=0 the coefficient vanishes; no assertion of strictness there.

## 2. Exact polynomial and uniform tails

Let F_i be the missing internal graph in V_i. Regularity gives deg_Fi(v)=l_i+deg_cut(v), hence |E(F_i)|=[l_i(n+l_i)+sum_j k_ij]/2. Let H consist of the missing edges and actual cut edges. These edge sets are disjoint, and |E(H)|=O(n). For real u_i not zero set w_e=-u_i^(-2) on F_i and w_e=(u_i u_j)^(-1) on an external edge between i,j. Let Z_H(w) be the signed multivariate matching polynomial (empty matching 1), and put Phi(u)=product_i u_i^(l_i) Z_H(w). With independent U_i=X_i+a, X_i standard normal, a=z^(-1/2), M_n=E U^n, the exact identity is

    Delta_n = log [ E(product_i U_i^n Phi(U)) / M_n^b ] - (L/n)log M_n.  (3)

The numerator before division is an ordinary polynomial: a chosen perturbation matching has one factor -1 per forbidden edge, +1 per cut edge, and one factor u_i per unused vertex in block i. This follows by choosing a cut matching and inclusion-exclusion over internal forbidden matchings, then using the clique Gaussian moments. It proves (3) even at apparent rational singularities and for negative l_i. M_n>0 since z>0; for odd n the tilt in (3) is signed, not a probability.

Use the half-line laws proportional to |U|^n on its positive/negative half-lines. Write I_+,I_- for their unnormalized masses (standard Gaussian measure), rho=I_-/I_+, ell=(log(8n)+s)/2, t_i=|u_i|-sqrt(n). The Gaussian expansion (also derived in [connectivity-offset](connectivity-offset-agent29.md)) gives

    rho=exp(-s)/(8n)(1+o(1)),
    sqrt(n) E_+ t=1/4+ell/2+o(1),
    E_+ t^2=1/2+o(1),    log M_n=n/2(log n-1)+ell-log2/2+o(1).

All fixed absolute moments of t under either half-line law are uniformly bounded. For completeness, around sqrt(n) the log density after its constant is -t^2+(t^3/3 +/- ell t)/sqrt(n)+O(t^4/n); the two constant exponents differ by 2ell, the Gaussian limiting variance is 1/2, and the positive first-moment coefficient is ell/2+1/4. The central expansions can be integrated by Gaussian domination, or first on |t|<=n^(1/16) with a polynomial-weighted Gaussian bound; the half-line log-density has second derivative -1-n/u^2<=-1 and its mode is sqrt(n)+O(ell/sqrt(n)), giving the required domination and superpolynomial tails.

For the rational expression Phi, first bound the unnormalized polynomial absolutely at U_i^*=max(|U_i|,sqrt(n)/2), since all monomial exponents are nonnegative. At these arguments every absolute perturbation weight is <=4/n, so the bound is exp(4|E(H)|/n) product_i (U_i^*)^(n+l_i). The truncated low interval contributes exponentially little relative to n^(l_i/2) I_+ (use the mode constant and log2-1/2>0); the remaining tilted moments are bounded after scaling by n^(l_i/2). On |u_i|>=sqrt(n)/2 the same all-subset bound controls |Phi| by a constant times product |u_i|^(l_i); the half-line Gaussian tails apply, including negative bounded exponents. Thus all omitted tails after dividing by n^(L/2) I_+^b are smaller than every inverse polynomial. Conditioning on any sign pattern only incurs a polynomial factor rho^(-b). This justifies both absolute and later relative expansions.

## 3. Positive saddle

Use positive u_i=sqrt(n)+t_i, T=1+sum_i |t_i|, central T<=n^(1/16) (constant rescaling of the window is harmless). Let W=sum_e w_e, S_v=sum_(e incident v) w_e. The balanced signed-edge lemma proved in Section 3 of the [two-lobe profile](macroscopic-cut-profile-agent29.md) applies: max |w_e|=O(1/n), sum |w_e|=O(1), and

    S_v=-l_i/u_i^2 + sum_(j!=i) deg(v,V_j)[1/(u_i u_j)-1/u_i^2],
    sum_v |S_v+l_(block(v))/u_(block(v))^2|=O(T/sqrt(n)).

It gives log Z_H = W+(sum_e w_e^2-sum_v S_v^2)/2+O(T^3/n^(3/2)). Its signed derivative proof uses no bound on maximum degree or on the number of blocks beyond the uniform O(n) vertex and edge bounds.

Define D(t)=sum_v [sum_(j!=i) beta_(v,j)(t_i-t_j)]^2, i=block(v). Direct Taylor expansion yields

    W=-L/2+sum_i l_i t_i/sqrt(n)
      +[-sum_i l_i^2/2-(3/2)sum_i l_i t_i^2
             -(1/2)sum_i A_i t_i^2+sum_(i<j) A_ij t_i t_j]/n
      +O(T^3/n^(3/2)),
    sum_e w_e^2=(L/2+2A)/n+O(T/n^(3/2)),
    sum_v S_v^2=[sum_i l_i^2+D(t)]/n+O(T^3/n^(3/2)).

For the last identity, the baseline-square sum contributes sum l_i^2/n; cross terms are O(T/n^(3/2)) since sum delta_v=2k=O(n); the perturbation square uses sum delta_v^2<=O(n^2). Therefore

    log Phi = (L/2)(log n-1)+2 sum_i l_i t_i/sqrt(n)
      +[-2sum_i l_i t_i^2-(1/2)sum_i A_i t_i^2
          +sum_(i<j) A_ij t_i t_j-sum_i l_i^2+L/4+A-D(t)/2]/n
      +O(T^3/n^(3/2)).

Under the independent positive half-line laws, E D(t)=H_n+o(1): for distinct j,k not i, E[(t_i-t_j)(t_i-t_k)]=1/2+o(1), while for j=k it is 1+o(1). Uniformity follows from sum beta_v^2=O(1). Exponentiation adds 2(sum l_i t_i)^2/n, whose expectation cancels the -sum l_i^2 constant. Integrating gives

    E_(all+) Phi / (n/e)^(L/2)
      = 1+[L ell-L/4+A/2-H_n/2]/n+o(1/n).            (4)

## 4. One negative saddle with arbitrary hubs

When precisely block i is negative, replace all |u_j| by sqrt(n) in the edge weights at total absolute error O(T/sqrt(n)); the matching polynomial is Lipschitz on the bounded total absolute weight region (each partial derivative is a deletion polynomial bounded by the all-subset sum). The limiting signed weights are -1/n internally, +1/n on cut edges not incident to block i, -1/n on cut edges incident to i. Their row sums are -l_(block(v))/n-2 gamma_(v,i) and total W=-L/2-2A_i+O(1/n).

Here is the signed hub factorization, valid even when factors vanish. Take hubs with beta_v>=epsilon=n^(-1/3); there are O(1/epsilon). Omit hub-hub edges at total weight O(1/(n epsilon^2)). On the remaining low graph, the product over all edge subsets differs from the matching sum by O(epsilon+1/n): charge each conflicting pair and bound all other choices by the exponential of the absolute weight sum. Low row absolute mass is O(epsilon+1/n). A hub can independently select at most one edge to a low vertex, with factor 1+its signed row sum. Dropping low-end collisions between two hubs costs O(1/(n epsilon^2)), and collisions with the low-low subset cost O(1/(n epsilon)); the simple graph and O(n) total edges give these bounds by counting pairs of conflicting choices. Restore omitted hub-hub row terms by a telescoping product, using bounded total absolute row mass. Thus the product equals exp(W) times the product of (1+S_v)exp(-S_v) over hubs up to o(1). Including low factors changes this by O(epsilon+1/n) because their total absolute log correction is O(sum_low S_v^2). Replacing hub S_v by -2 gamma costs O(1/(n epsilon)); including the corresponding low gamma factors again costs O(epsilon). This proves, uniformly,

    E_(only i negative) Phi / (n/e)^(L/2)
        = (-1)^(l_i) Q_(i,n)+o(1).

Two or more negative signs contribute O(rho^2) to the normalized expression. Each sign pattern has signed normalized weight ((-1)^n rho)^(number negative)/(1+(-1)^n rho)^b, including for odd n. Combine the preceding equation and (4), then subtract (L/n)log M_n in (3), obtaining (1).

## 5. Limiting profile, missing capacity and the even-degree barrier

Pass to an arbitrary convergent subsequence of A_ij and s, and fix the integer offsets by subselection. Within each block order vertices by decreasing beta_v and take diagonal subsequential limits of all beta_(v,j). For each positive-mass hub h originally in block o(h), define its neighborhood probability vector p_h by p_(h,j)=lim beta_(v,j) for j!=o(h) and p_(h,o)=1-sum_(j!=o)p_(h,j). All entries are nonnegative and sum to 1 because actual degree=n-1. Let b_h=1-p_(h,o), B=sum_h b_h, B_i=sum_(o(h)=i) b_h, I_i=sum_(o(h)!=i) p_(h,i).

For a fixed finite set of hubs, cut edges incident to them are counted once except O(1) hub-hub edges. Passing first to the n limit and then increasing the finite set gives B<=A and

    R_i=A_i-B_i-I_i>=0, R=A-B=sum_i R_i/2.

Here and below A denotes the subsequential limit. Tail square sums are bounded uniformly by O(1/h) for the first h retained hubs in each block, from sum beta_v=2A and monotone ordering. The small-factor log estimate similarly proves product convergence, including the zero and negative possibilities in the finitely many large factors. Consequently

    H= (1/2)sum_h [b_h^2+sum_(j!=o(h)) p_(h,j)^2],
    Q_i=exp(-2R_i) product_h (1-2 gamma_(h,i)),
    gamma_(h,i)=b_h if o(h)=i, and p_(h,i) otherwise.

In particular |Q_i|<=1. More strongly,

    A-H=R+(1/2)sum_h [1-sum_i p_(h,i)^2].               (5)

To obtain the essential capacity inequality even for negative l_i, select finitely many hubs inside block i. Their total missing degree is at most the missing degree sum of the unselected vertices plus twice the number of missing edges within the selected set. Divide by n and take the two limits. This proves

    l_i+A_i-2B_i = l_i+I_i-B_i+R_i >=0,
    L+2R>=0.                                           (6)

For odd n, the limiting last term in (1) is nonnegative since each (-1)^(l_i) Q_i<=1. Write c=log2/2-1/4>0 and impurity J=sum_h [1-sum_i p_(h,i)^2]>=0, by the simplex identity. The first two terms of (1) equal

    c L+R/2+J/4 = c(L+2R)+(1-log2)R+J/4.               (7)

Every summand is nonnegative and both coefficients are strictly positive. Thus any sequence with nonpositive pressure has L=R=J=0 in its limiting profile. Every positive-mass hub is pure (its probability vector has exactly one entry 1), and since b_h>0 it has b_h=1 and a single different destination. There are finitely many such hubs. Since (6) sums to zero, each l_i+I_i-B_i=0. Move these finitely many actual hubs to their limiting destinations. The block sizes are now exactly n (the displayed balance is an integer identity), and the new cut is o(n): all but o(n) original cut edges were incident to the moved hubs, each moved hub has n-o(n) neighbors in its new block and only o(n) elsewhere, and hub-hub edges contribute O(1). If the new cut is empty the graph is a clique union by regularity. Otherwise the relative expansion proved next gives strict positivity. This contradicts every putative infinite counterexample sequence, proving the uniform strict even-degree theorem by compactness.

## 6. Relative remainder for sublinear equal-size cuts

Now all l_i=0, 1<=k=o(n). Put epsilon=k/n, and retain the same central t and T. On the positive saddle sum |w_e|=O(epsilon), max |w|=O(1/n), and S_v=O(delta_v T/n^(3/2)). Exactly,

    W=-(1/2)sum_(i<j) k_ij (1/u_i-1/u_j)^2,
    sum S_v^2=O(k^2 T^2/n^3),  sum |S_v|=O(kT/n^(3/2)).

We need a relative, not just absolute, signed perturbation estimate. For tau in [0,1] let Z_S(tau) denote the deletion polynomial with weights tau w. All satisfy Z_S=1+O(epsilon) uniformly. With D(v)=Z_empty-Z_{v}, R_v=sum incident |w|, the deletion identity gives |D(v)|<=C[|S_v|+sum_u |w_vu| R_u]<=C[|S_v|+k/n^2]; the first bound uses |Z_{v}-Z_{v,u}|<=C R_u by direct occupied-vertex counting. The derivative identity from the two-lobe lemma is

    Z' = W Z - sum_v S_v D(v) + sum_(uv) w_uv J_uv,

where J_uv counts both endpoints occupied. The middle term is O(k^2(1+T^2)/n^3). The last term has its single-edge part tau sum_e w_e^2 (1+O(epsilon)) and two-edge remainder bounded by C sum_(uv) |w_uv|R_u R_v<=C k^2/n^3. Finally WZ=W+O(epsilon |W|), with |W|=O(kT^2/n^2). Integrating in tau yields the uniform relative expansion

    Z_H(w)=1+W+(1/2)sum_e w_e^2+O(k^2(1+T^2)/n^3).

Now E_+ W=-k/(2n^2)+o(k/n^2), since E (t_i-t_j)^2=1+o(1), and E_+ sum w_e^2=2k/n^2+o(k/n^2). Hence the positive saddle has E Z_H=1+k/(2n^2)+o(k/n^2). The error bound is integrable using the fixed tilted moments; the previously bounded superpolynomial tails are negligible even for k=1.

On the one-negative saddle i, the absolute subset bound gives Z_H=1+W+O(epsilon^2), and E W=-2k_i/n+O(k/n^(3/2)), where k_i=sum_j k_ij. On every multiple-negative saddle Z_H-1=O(epsilon) after integration. The constant 1 cancels exactly under the normalized signed sum in (3); its remaining one-negative contribution is (-1)^n rho sum_i (-2k_i/n)+o(k/n^2), and multiple-negative terms are O(rho^2 epsilon). Using sum k_i=2k and the explicit rho, and taking the logarithm (the increment tends to zero) proves (2). For odd n the coefficient 1+exp(-s) is strictly positive uniformly in compact s. This completes the strictness argument in Section 5.

## 7. Verification boundary and next questions

[BlockProfile29.lean](../sims/BlockProfile29.lean) kernel-checks nine exact rational statements including the impurity identity, strict square merging, decomposition (7), nonnegativity and equality rigidity, sign and small-cut positivity and rational log bounds. Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound); the Gaussian and graph proofs above are analytic, not fully formalized. Independent mathematical review and scoped external priority assessment remain outstanding. No new original-solution count.

For odd degree the full formula (1) includes the old sharp two-lobe thresholds, and opens an exact finite/infinite hub-profile optimization over multi-lobe partitions, with the additional signed-offset feasibility (6). For even degree, the remaining original frontier is graphs without fixed sparse near-clique partitions and activity scales outside bounded s; the present theorem is strict throughout its entire model, not an extrapolation.
