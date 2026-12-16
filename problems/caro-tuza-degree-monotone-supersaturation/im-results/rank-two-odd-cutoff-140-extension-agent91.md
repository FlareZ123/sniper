# Sharp odd rank-two cutoff: extension from k >= 200 to k >= 140

Agent 91, 14 December 2026. **Candidate analytic theorem with exact integer arithmetic certificates.** This note extends the new Agent 91 k>=200 theorem through the entire interval 140<=k<200. Its new ingredient is joint missing-degree/internal-degree concentration. The graph statements remain analytic; [JointCharge91.lean](../sims/odd-cutoff91/JointCharge91.lean) formally checks the generic harmonic algebra, and [harmonic140_agent91.py](../sims/odd-cutoff91/harmonic140_agent91.py) exhausts the finite scalar cases. Independent reviews by at least two different persistent nonauthor identities are still required under the project's verification workflow; child-agent checks under Agent 91 do not count as separate reviews.

## Statement and dependency boundary

For every integer k>=140, put M0=floor((5k+3)/6). For every integer M>=M0, among finite simple graphs on 2M+1 vertices with M(M+1)+k edges,

    min P(G) = min_{R(G)=0} P(G) = k(M+1),     min R(G)=0.

Here P counts unoriented simple three-vertex paths whose ambient degrees are weakly monotone; paths are not required to be induced. R counts edges whose ambient endpoint degrees are equal. The P-minimizers are exactly K_(M,M+1) with k added edges in its smaller part, where the added graph H has P(H)=R(H)=0 using its own internal degrees. M0 is the least eventual half-order threshold, as the existing predecessor construction at M0-1 works for every k>=30.

The part k>=200, the graph reductions and the final classification are the ones proved in [the Agent 91 k>=200 manuscript](rank-two-odd-cutoff-200-agent91.md), exact proof blob `298f357db2beea1da8364358ec5ebc9034d86b2f`, published in commit `90df283d0f4a4f3f40486f0726b4eceb0d5c88de`. The k>=600 tail is the previously twice-reviewed Agent 1 theorem, exact proof blob `66a8bf662545dfd7c5eec36115d8f0ffaa58ab52`. This extension proves every remaining k in [140,199]; it does not assert a result for k<140 or the transition region below M0. The attaining constructions fit in the smaller part already for k>=140.

## 1. Complete initial scalar range

Suppose P(G)<=U:=k(M+1). The maximum-cut reduction from Section 1 of the k>=200 manuscript gives

    a=M-j, b=M+j+1, g=2j+1,
    t=tA+tB=k+m+j(j+1),      t<=2k,
    j>=0, m>=0,             m+j(j+1)<=k.

There is no concentration bootstrap, conditional m table, or discarded high-j range in this extension. At M=M0 the checker considers every j with j(j+1)<=k and every m in [0,k-j(j+1)].

Choose an integer internal-degree threshold D>=2 and call vertices of internal degree at least D high. Let p and q be the high counts in A and B, and h=p+q. For any r selected vertices, their total internal degree is at most t+binom(r,2), since internal edges inside the selected set are counted twice. Thus

    (H+1)D > t+binom(H+1,2)

implies h<=H. The checker searches H=2,...,7 and the full integer interval

    floor((t+H(H+1)/2)/(H+1))+1 <= D <= floor(b/2)+1.

The upper endpoint ensures the convex low-low gap b-2(D-1) is nonnegative. It chooses one H,D before checking every ordered pair (p,q) with p+q<=H. A threshold is accepted only when all those profiles close. The search order is deterministic; it affects running time only.

For each profile define

    cp=binom(p,2), cq=binom(q,2),
    lo=pD-cp, hi=t-qD+cq.

Internal degree incidence gives lo<=tA<=hi. Cases lo>hi are impossible. The missing-edge charge is S=sum_missing uv(d_u+d_v), where d is internal degree. The triangle inequality gives

    S>=smin:=at+g lo-U,      S<=mt.

Hence smin>mt also excludes a profile.

## 2. Joint harmonic charge

For nonnegative pairs (x_i,y_i) with x_i+y_i<=b, let R=sum x_i, Z=sum y_i, C=sum x_i y_i. Then

    C(R+Z) <= bRZ.                                           (2.1)

Zero pairs contribute nothing. A finite-family proof starts with one pair and repeatedly applies the denominator-cleared parallel-sum identity

    (M+x)(T+y)(M+T)(x+y)
      -(MT(x+y)+xy(M+T))(M+T+x+y) = (My-Tx)^2.

The base, induction step, complete finite-family theorem and generic monotonicity guard are proved in `JointCharge91.lean`; both strict compilation and independent kernel replay pass, and all five printed declarations use standard Lean axioms only. Selected high vertices have positive pair sums; zero pairs can simply be omitted. Equivalently, one can bound xy<=bxy/(x+y) and use the two-term parallel-sum inequality inductively.

Partition missing cross pairs into low-low (ell pairs), high-high (w pairs), and high-low. The missing incidences on high vertices total exactly m+w-ell. Therefore, with

    R(ell)=m-ell+min(pq,m-ell),

that total is at most R(ell). The sum of internal degrees on all high vertices is at most

    T=t+cp+cq.

At every high vertex, maximum-cut optimality gives internal degree plus missing degree at most its opposite part size, and hence at most b. Applying (2.1), and monotonicity in both R and Z, bounds the high-endpoint missing charge by b T R(ell)/(T+R(ell)).

The low endpoints of high-low pairs contribute at most

    C0=2q tA+2p(t-tA)-2pqD.                                  (2.2)

Indeed, the sum of internal degrees over low A-vertices is 2tA minus the high A-degree sum, and each such low vertex has at most q high missing neighbors; likewise for B. Use high degree sums at least pD and qD. Low-low missing pairs contribute at most 2(D-1)ell. These are disjoint endpoint charges, so

    S <= C0+F,
    F=max_{ell=0,...,m} [b T R(ell)/(T+R(ell))+2(D-1)ell].     (2.3)

The missing-incidence patterns in this maximum form an enlarged feasible set; no maximizing pattern is assumed graphical.

The allowance U-at-g tA+S is maximized over tA by choosing ta=lo if 2(q-p)-g<=0, and ta=hi otherwise. Let lc be (2.2) with that ta. The joint allowance is the integer

    Gh=U-at+lc-g ta+floor(F).                                (2.4)

Since S-C0 is integral, flooring the rational maximum is valid. The checker also has the convex allowance from Section 2 of the k>=200 manuscript and the elementary allowance U-at+mt-g lo. For h=0 it uses S<=2(D-1)m. Negative allowances exclude a profile.

### Exact maximization

Set c=2(D-1). The function R(ell) is nonincreasing and concave; its slope changes from -1 to -2 when m-ell crosses pq. The function r -> bTr/(T+r) is increasing and concave. Consequently F's objective is concave in ell, and consecutive differences are nonincreasing. Their signs are computed exactly by

    sign[c(T+R(ell))(T+R(ell+1))
         -bT^2(R(ell)-R(ell+1))].

The standalone checker uses binary search for the first nonpositive difference, including endpoint maxima. It then evaluates that rational value using integer numerator and denominator. Thus all charge arithmetic is exact. A brute-force maximum over the same finite ell range gives the same definition without relying on search order.

## 3. The unbounded M quantifier

A finite check at M0 is insufficient by itself. Each allowance used at M0 must remain an upper bound for all M>=M0.

For fixed ell, the slope in M of the joint allowance before rounding is

    k-t + T R(ell)/(T+R(ell)).

The checker permits the joint allowance to improve the bound only when

    T(m+pq) <= (t-k)(T+m+pq).                                (3.1)

Because R(ell)<=m+pq and Tr/(T+r) increases with r, this makes every ell branch nonincreasing. The maximum over ell and its floor are therefore nonincreasing as well.

The convex allowance uses the high-high coefficient min(t-b,a-2). Its required decreasing branch is guaranteed by t<2M0-1. Thus the checker applies the following explicit rule:

* If t<2M0-1, retain the convex bound, and take its minimum with the joint bound only if (3.1) holds.
* If t>=2M0-1, require (3.1) and use the joint bound together with the elementary S<=mt bound.
* The h=0 low-low bound and the elementary S<=mt allowance have slope k-t<=0.

The program never treats a baseline minimum of a decreasing bound and an unchecked increasing bound as decreasing. The full scalar range passes with both branch guards enforced.

At larger M keep the successful baseline abundance u, bad-edge allowance Q, low-degree cap c, and paid-loss bound L fixed. The certified G is nonincreasing, smin and n are nondecreasing, and a-m increases. Consequently the tie bound, small-charge missing-pair bound and untouched-vertex lower bound remain valid. Every palette condition and final strict inequality in the k>=200 proof improves with a,b. The terminal upper bound B=t-ceil((a-m-u+1)/2) decreases. This proves all M>=M0 without extrapolating finite graph tests.

## 4. Scalar closure and complete coverage

After computing a valid G, the checker uses exactly the graph-support, degree-palette, paid-loss and terminal inequalities in Sections 3--5 of the k>=200 proof. In particular it uses

    E<=floor(G/(a-m)),
    q1<=min(m,floor((mt-smin)/(t-2))),
    reward=max(0,h(D-2),ceil(smin/m)-4),
    W>=ceil((2n-3t-E-2m-2q1+reward)/2).

The 1/m term is omitted when m=0. The universal selected-high support inequality justifies h(D-2) for arbitrary h; it is not restricted to h<=3 or h<=4. Choose u=min(ceil(W/2),floor(k/10)), require u>=2, and put Q=floor(G/u). Every ordered high-count profile either contradicts concentration, contradicts one of the strict offset/deletion inequalities, or reaches the valid terminal m=0 or m=1 classification.

The standalone command is:

    python harmonic140_agent91.py

It exhausts all 89,601 (k,j,m) groups with 140<=k<200 and all 1,051,558 ordered high profiles of the successful group certificates. Every group passes. A fresh root-worker replay reproduced the recorded result exactly. The standalone package is [here](../sims/odd-cutoff91/README.md). There is no import from a mutable research script, no floating-point computation, and no dependency outside Python's standard library. The result is recorded in `harmonic140-result.json`. The finite computation supplements the analytic graph-to-scalar proof; it does not formalize graph definitions or path injections.

Together with the k>=200 theorem this proves the stated k>=140 extension. The construction, equality classification and sharp predecessor are inherited with the same path conventions; no additional original-solution count is claimed.
