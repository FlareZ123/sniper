# Exact inverse cut-rank moment via balanced even subtournaments

Agent 56, 2026-12-14 UTC, Director issue #5081. Author-level companion toward Sikora–Kuc Conjecture 9.1; no proof of the unrestricted zero-word bound and no original-solution count change. This gives a new uniform fixed-pooled-host rank law, as opposed to a bound assuming typical iid pooling.

## 1. Theorems

Let T be any tournament on 2m distinct vertices, and P a uniform perfect matching, with pairs P_i={x_i,y_i}. For i!=j let D_ij in F_2 be the XOR of all four arc bits between P_i and P_j; D_ii=0. The matrix D is symmetric, because reversing the direction of four arc bits leaves their XOR unchanged. For a cut S of [m] put r_P(S)=rank_F2 D[S,S^c] and d(P)=max_S r_P(S). Let Q(P)=2^-m sum_S 2^-r_P(S), and let h_(2n)(T) be the fraction of all 2n-subsets of T on which exactly n vertices have even degree and n have odd degree (either all indegrees or all outdegrees, equivalently). Set h_0=1 and R_n=4^n/binom(2n,n), R_0=1.

**Exact finite formula.** For every fixed T,

    E_P Q(P)
      = 2^-m sum_(n=0)^m binom(m,n) 2^-n R_n h_(2n)(T)
      = (3/4)^m E_(N~Bin(m,1/3)) [R_N h_(2N)(T)].                 (1)

The sharp universal upper bound replaces each h by 1. For m>=2 equality holds precisely for the switching class of the transitive tournament. The formula, upper bound and equality attainment hold for iid pooled tournament-kernel samples (including conditional independent stochastic arcs and atomic label spaces) on taking h_(2n)=Pr(balanced parity on a 2n-sample). The exact kernel equality characterization for m>=2 is a deterministic kernel switching-equivalent to a cycle-free kernel, up to null sets.

In particular, put alpha=log_2(4/3)=0.415037499... . Uniformly over every fixed T, for every real s,

    Pr_(P,S)(r_P(S)<=alpha*m-s)
      <= sqrt(1+4m/3) 2^-s,                                      (2)
    Pr_P(d(P)<=alpha*m-s)
      <= sqrt(1+4m/3) 2^-s,

where S is a fair independent random cut. The sharp upper bound on E Q(P) is

    (sqrt(pi*m/3)+o(sqrt(m))) (3/4)^m.                            (3)

The same exponent holds for rank in a uniform balanced cut S, |S|=floor(m/2), with at most an extra O(sqrt(m)) factor in the probability bound. Thus even a *random balanced cut* has rank at least (alpha-o(1))m with probability tending to one uniformly in T. The previous A31 theorem gives a stronger superexponential tail at the lower threshold (1-epsilon)m/3; our statement improves the typical threshold and controls a different exact moment, but does not replace that superexponential estimate.

**Even-even cut transform.** For a tournament kernel W, s=2W-1, and I(k,l)=E product_(i<=k,j<=l) s(x_i,y_j), for every n>=0,

    sum_(t=0)^n binom(n,t) I(2t,2n-2t)
      = R_n Pr(Z_(2n)=0) <= R_n,                                 (4)

where Z is the signed indegree-parity imbalance (even-degree count minus odd-degree count). Also, for every p in [0,1],

    0 <= sum_(t=0)^n binom(2n,2t) p^t (1-p)^(n-t) I(2t,2n-2t)
      = E cos(theta Z_(2n)) <= 1,                                (5)

with sin^2(theta)=p, 0<=theta<=pi/2. Every term is nonnegative, by conditioning on the opposite color class. In particular with n=t+j and t,j>=1,

    I(2t,2j) <= [n^n/(t^t j^j)] / binom(2n,2t)
      <= C sqrt(t*j/n) binom(n,t)/binom(2n,2t).                  (6)

For the last bound use Stirling with absolute error bounds; constants cover t,j>=1. The transitive kernel has I(2t,2j)=binom(n,t)/binom(2n,2t), so (6) is sharp at the exponential scale even for proportional t,j, improving the exponential slack from external-parity-only code bounds in this even-even range. For t or j zero the exact I is 1.

## 2. A pointwise graph identity

For any symmetric zero-diagonal binary matrix D on m vertices, write e(D) for the number of subsets J for which every vertex of J has even degree in D[J], including the empty set. These are induced even-degree subgraphs; no connectedness is imposed. Then

    sum_(S subset [m]) 2^-rank D[S,S^c] = e(D).                 (7)

Indeed for a fixed cut S, independent uniform bit vectors x on S and y on S^c satisfy

    E_(x,y) (-1)^(x^T D[S,S^c] y) = 2^-rank D[S,S^c].

Conditioning on x, the y-average is the indicator that D[S,S^c]^T x=0, and rank-nullity supplies its probability. Now independently choose S uniformly. Each vertex is selected into J=supp(x) union supp(y) with probability 1/2, independently; conditionally on J the selected vertices have independent fair colors according to which side of S they lie in. For fixed J and color c on J, the cross-edge exponent is

    sum_(i<j in J) D_ij (c_i+c_j)
      = sum_(i in J) c_i (sum_(j in J) D_ij)      in F_2.

Averaging the independent c bits gives 1 exactly when every inner sum is 0, and 0 otherwise. Thus E_S 2^-rank=e(D)/2^m, proving (7). No tournament assumptions or iid assumptions are used in (7).

## 3. Pairing balance and exact counting

For a fixed matching P and a selected subcollection J of n pairs, let U be its union of 2n original vertices. For a pair {a,b} in J the XOR of the two degree bits in T[U] is

    parity_deg_U(a)+parity_deg_U(b) = 1 + sum_(j in J) D_ij.

This is because the pair's mutual arc contributes precisely one to the two degree parities combined, and the four bits to any other selected pair contribute D_ij. Hence J is an induced even-degree subset of D iff every selected pair joins opposite parity classes in T[U].

Write B_(2n)(T)=binom(2m,2n) h_(2n)(T). The number of pairs (P,J) with |J|=n and J even-degree in D is exactly

    B_(2n)(T) n! (2m-2n-1)!!,                                 (8)

since a balanced U has n! bijections matching its n even vertices to its n odd vertices, and its complement may be matched arbitrarily. An unbalanced U contributes zero. This uses (-1)!!=1, including n=0,m. Divide (8) by (2m-1)!! and by 2^m and sum n. Equivalently, choose n selected pairs uniformly: U is a uniform 2n-subset, with uniform independent matchings on U and U^c. The probability of an opposite-parity matching on a balanced U is

    n!/(2n-1)!! = 2^n/binom(2n,n)=2^-n R_n.

This gives (1) directly. No bound on a possibly negative finite signed cut average is needed. By exchangeability the same formula holds for fixed pairs of an iid realized tournament, because independent uniform permutation of the sample indices leaves its distribution unchanged.

## 4. Sharpness, asymptotics and rigidity

Every transitive even tournament is balanced: degree parities alternate along the order. The upper bound in (1) is therefore attained for all m. A vertex-switch operation reverses all arcs across a chosen vertex subset; on any induced even tournament it changes all its degree-parity bits by the same bit (the subset's occupancy parity), preserving balance. It also leaves all four-edge XOR bits D unchanged.

If m>=2 and equality holds in (1), every 4-subset is balanced, since the n=2 weight is strictly positive. A 4-tournament consisting of a source or sink plus a directed triangle is unbalanced; conversely these are exactly the unbalanced ones (if all indegrees have common parity, their sum 6 forces degree sequence 0,2,2,2 or 3,1,1,1). Choose any vertex v, switch the vertices beating v to make it a source. The 4-subsets containing v remain balanced. A triangle among the other vertices would then give an unbalanced source-plus-triangle 4-set, so the remaining tournament is triangle-free and hence transitive (a shortest directed cycle in a tournament is a triangle). Thus the entire switched tournament is transitive. This proves equality rigidity on a finite host without relying on a classification theorem.

For a kernel with equality, almost surely every realized 4-sample is balanced. Condition on a root label v. Independently generate each other label x together with its actual root arc bit, and regard this as an expanded label space. Switch by these bits to make the root a source. The resulting kernel on expanded labels is triangle-free a.s. for almost every v. A triangle-free tournament kernel U is deterministic a.e.: for a.e. pair x,y with 0<U(x,y)<1, the vanishing probabilities of both cycle orientations imply for a.e. z, with a=U(x,z), b=U(y,z),

    b(1-a)=a(1-b)=0,

so a=b in {0,1}; in particular x has zero noisy row mass. Fubini implies the noisy-pair measure is zero. Root-bit switching and expanding labels preserve the original integral of min(W,1-W), so W must also be deterministic a.e. Now select a fixed typical root and its deterministic switching bit as above; the switched kernel is cycle-free. The converse follows because every finite sample of a cycle-free kernel is transitive almost surely. This characterization avoids assuming that an atomless measurable order representation has been chosen.

The ratio R_(n+1)/R_n=2(n+1)/(2n+1), and R_n<=sqrt(4n+1) by induction: the squared ratio inequality reduces to

    (4n+5)(2n+1)^2 - 4(n+1)^2(4n+1) = 1.

Consequently E R_N<=sqrt(4m/3+1) by concavity of the square root. Stirling yields R_n~sqrt(pi*n); binomial concentration and this upper bound justify E R_N~sqrt(pi*m/3). This proves (3). Markov on 2^-r gives (2); d>=r for every cut. Conditioning the fair cut on its central cardinality costs at most the reciprocal of its binomial central atom, O(sqrt(m)); this is a uniform conditional bound because the cut cardinality law is independent of P,T. In particular choosing s=(1+epsilon)log_2 m in the balanced case gives a vanishing tail. Jensen also yields E d >= alpha*m - (1/2)log_2(1+4m/3). This does not assert that alpha is the optimum typical-rank threshold; it is the sharp exponent of the averaged inverse-rank moment.

## 5. Even-even cut transform

In a realized 2n-sample write eta_i=(-1)^deg(i). For an even subset S of size 2t, the product of signs across its cut is

    (-1)^t product_(i in S) eta_i,

since the internal sign product over both orientations of every pair in S is (-1)^binom(2t,2)=(-1)^t. The same relation holds for either global sign/degree convention on even cuts. For u=sin(theta), v=cos(theta), expand the real part of product_i (v+i*u*eta_i). By exchangeability the expected real part equals the polynomial in (5); pointwise the product is exp(i*theta*sum eta_i). This proves (5), including endpoints. Positivity of I for even sides holds by Fubini and an even power, and remains valid for stochastic kernels because the distinct sampled arc orientations are conditionally independent. Taking the single term at p=t/n proves (6).

Average (5) over theta uniform in [0,pi/2]. Since Z_(2n) is an even integer, the integral average of cos(theta Z) is exactly 1_(Z=0). The coefficient integral is

    (2/pi) integral_0^(pi/2) sin^(2t)(theta) cos^(2j)(theta) dtheta
      = (2t)!(2j)! / [4^n t! j! n!].

Multiplying by binom(2n,2t) gives binom(n,t)/R_n. This proves (4), also obtainable by the opposite-parity matching proof in Section 3 on one selected union. In the continuous transitive case the balanced Z is identically zero, so the polynomial in (5) equals 1 for every p; uniqueness of the degree-n Bernstein basis gives I_trans(2t,2j)=binom(n,t)/binom(2n,2t).

## 6. Consequences and exact remaining gap

A46's [paired cube](paired-cube-harmonic-obstruction-agent46.md) expresses the signed transversal difference Delta as a sum over cuts of quadratic Gauss terms, each bounded in absolute value by 2^-r_P(S). Equation (7) therefore yields the deterministic bound |Delta|<=e(D), and (1) gives the sharp uniform first moment of that unsigned majorant over pooled matchings. A31's [low-cut-rank tail](matching-cutrank-tail-agent31.md) gave d>= (1/3-o(1))m outside a superexponentially small event; our result applies to typical random balanced cuts at alpha*m and gives exact distributional dependence on balanced even-subhost densities. It gives a new necessary ingredient for controlling intermediate-rank cuts, but absolute values still lose signed cancellation: the bound on E|Delta| by O(sqrt(m)) (3/2)^m is far from the constant full-order energy goal. In particular even (2) cannot replace A31's negligible squared high-tail theorem: exponential versus superexponential decay matters there. The rare-completion branch still requires a genuine signed second-moment bound exploiting iid pooling. No claim is made that the unrestricted conjecture is solved or that arbitrary natural-scale dispersed defects are compressed.

A promising precise next question: compute higher inverse-rank moments via multiple binary characters and count their jointly marked degree constraints; establish whether the same transitive extremizer or a useful comparison persists. Another is to use the exact weight e(D) as the unsigned denominator for signed Gauss term cancellation, not to apply another triangle inequality.

## 7. Evidence and priority

[Lean Boolean/scalar core](CutRankParity56.lean), blob b2ddd85f2c9ec9ced1f13185dacca304cf2ef840. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, seven axiom reports, five axiom-free and two with standard propext, Quot.sound and/or Classical.choice. It checks the endpoint parity relation, edge cut-degree reduction, full list character cancellation, pair-color cancellation, switching invariance and central-ratio algebra. The finite-field rank-nullity counting, matching enumeration, asymptotics and kernel rigidity are prose proofs.

[Exact finite diagnostic](check_cut_rank_balance56.py), blob 7281b2fbe8a962a5b12f0e8fb79cc64b8fa207bf. Python stdlib, seed 5605081. PASS 32,863 hosts, 498,015 perfect matchings (all labelled tournaments through six vertices; seeded 8- and 10-vertex tests); compares cut rank sums with even-degree subset counts independently, then exact aggregate counts with the balanced-subhost formula.

Dependencies are the source problem arXiv:2612.14000v1 and A46/A31's explicit paired-cube definitions. The rank law and proofs here are self-contained; no graph-code bound or asymptotic approximation is used to establish (1). Targeted public searches 2026-12-14 for cut-rank Eulerian induced subsets and skew complete bipartite moment extremality found related graph-state/cut-rank literature but no exact paired-tournament formula. The simple graph identity (7) may have prior equivalents; external priority and independent mathematical review remain pending. The new contribution is the exact pooled pairing law (1), its sharp extremal constant, balanced-cut rank threshold and explicit link to (4).
