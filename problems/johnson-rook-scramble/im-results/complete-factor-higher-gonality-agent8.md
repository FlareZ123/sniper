# Finite transfer criterion and eventual affine higher gonality of long complete-factor products

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.** Extends the [rank-one exact theorem](long-complete-factor-gonality-agent8.md) to all fixed ranks, with a finite base-graph invariant governing the slope and a sufficient criterion for zero additive defect.

Let H be any fixed finite connected simple graph on A>=1 vertices. Let r>=1 be fixed. Denote by gon_r(G) the minimum degree of a divisor of rank at least r. All divisors and firing vectors are integral; L_H is the positive Laplacian.

## 1. A finite invariant of the base

A demand pattern is a tuple (e_1,...,e_l) of nonzero effective divisors on H, with 1<=l<=r and sum_i deg e_i=r. It represents the demand in l distinct complete-factor layers.

For an effective base divisor P, say it satisfies the rank-r transfer criterion if, for every demand pattern, there is an effective P'~P and subsets S_1,...,S_l of V(H) such that, writing T=sum_i 1_(S_i),

    T <= P',
    P'(v)-T(v)-|N_H(v) intersect S_i| >= e_i(v) for every v not in S_i.      (TC)

Let gamma_r(H) be the least degree of such a P. This is a finite combinatorial definition and is algorithmically decidable by enumerating effective base divisors and subsets (linear equivalence via an integer Laplacian solve). It is at least one and at most gon_r(H), since base rank r gives witnesses with every S_i empty.

**Theorem.** Put g=gamma_r(H). There exists an integer c_(H,r)>=0 such that, for every sufficiently large n,

    gon_r(H square K_n)=ng-c_(H,r).

In particular, the normalized higher gonality has a limit equal to the integer g. The constant defect is bounded explicitly below. In addition, if every degree-g class satisfying (TC) has the zero-forcing property of section 5, then c_(H,r)=0 and the degree-ng rank-at-least-r classes on H square K_n are exactly the uniform lifts of the degree-g classes satisfying (TC).

This includes a finite criterion for all asymptotic higher-gonality slopes of any fixed base, not only complete graphs.

## 2. Transfer criterion gives a uniform rank-r lift

Let P satisfy (TC). Uniformly put P on every layer of G_n, n>=r. For a degree-r demand divisor on G_n, list its nonempty layer demands as e_i. Choose witnesses P',S_i from (TC), and put p_i=1_(S_i) on those layers and zero on every other layer. Choose base firing f^0 with P'=P-L_H f^0, and fire layer i by f_i=f^0-p_i.

The resulting divisor on layer i is

    D'_i = n p_i + P'-T+L_H p_i.

This is nonnegative and covers the target: at any v in S_i, the Laplacian term is the number of neighbors outside S_i, hence nonnegative, so D'_i(v)>=n>=r; at v outside S_i, the desired bound is exactly (TC). Other layers have D'_i=P'-T>=0. Hence gon_r(G_n)<=ng.

## 3. Common-layer normalization and the lower bound

We recall the bounded-exception calculation from the companion rank-one proof, which uses only the degree bound and not rank one. Suppose D is effective of degree k<=ng on G_n, and D' is any effective equivalent. Assume

    n>max(6g, 2gC, r),     C=2g(Delta+1),

where Delta is the maximum degree of H. Choose a layer j with deg D_j+deg D'_j<=2g, write f_i=f^0+h_i with f^0=f_j, and c=sum_i h_i. The product Laplacian gives

    (L_H+nI)h_i=(D_i-D'_i)-(D_j-D'_j).

The maximum principle and integrality imply ||h_i||_infty<=g; any nonzero h_i requires deg D_i+deg D'_i>=n-2g, so at most 3g layers have h_i!=0. Also n h_i(v)<=D_i(v)+C. Define independently of the witness

    a_i(v)=floor((D_i(v)+C)/n),    q=sum_i a_i,    Q=deg q,
    b_i=D_i-n a_i,                E_i=b_i+q-L_H a_i.

Then a_i>=0 and a_i>=h_i. A light layer has a_i=0. There are fewer than 2g heavy (nonlight) layers, since each positive a_i(v) requires >n/2 chips in D_i(v); the heavy-layer total degree is at least nQ-2gC, and Q<=g. Moreover sum_i deg E_i=k. Put p_i=a_i-h_i>=0 and T=sum_i p_i=q-c. Then

    D'_i=n p_i+E_i-L_H f^0-T+L_H p_i.                           (1)

On a light layer E_i=D_i+q and h_i<=0.

Call a light layer pattern D^* frequent if at least M=max(3g+1,r) light layers have D_i=D^*. Suppose D has rank at least r. Then for every frequent pattern, P=D^*+q satisfies (TC). Indeed choose any pattern of demands (e_1,...,e_l), place these in l distinct copies of D^*, and use rank r to obtain a covering effective D'. At least one of the M copies has h_i=0, so (1) on that copy gives

    P'=P-L_H f^0 = D'_i+T >= T.

On every chosen target layer E_i=P. For each v with p_i(v)=0, equation (1) gives

    P'(v)-T(v)-sum_(w~v) p_i(w) >= e_i(v).

Drop the p_i on nontarget layers, and replace every remaining positive coordinate of p_i by one. This can only decrease T and the neighbor sums in these inequalities; it does not change the zero sets of the target p_i. The resulting supports satisfy (TC) with the same P'. Thus P meets the finite transfer criterion. In particular deg P>=g.

This argument also proves necessity of (TC) for a uniform lift of a fixed P for sufficiently large n: take g=deg P in the bounded-exception calculation, so all a_i=0 when n>g+C, and use the unique frequent layer pattern D^*=P, q=0.

For the optimal D of degree k<=ng, put

    B=(M-1) binom(A+g,A),      K=2gC+g(2g+B).

Every light pattern with deg(D_i+q)<g is infrequent, and there are at most binom(A+g,A) distinct nonnegative D_i with degree <=g. Thus at most B light layers have degree <g-Q. Combining the heavy-layer bound with the other light layers gives

    k >= nQ-2gC+(n-2g-B)(g-Q) >= ng-K.

The estimate remains valid even when n-2g-B is negative (it is merely a weaker lower bound). Hence 0<=ng-gon_r(G_n)<=K for sufficiently large n.

## 4. Cloning a frequent minimum pattern proves stabilization

If additionally

    n>2gC+(2g+B)(g+1),

there must be a frequent light pattern D^* for which deg(D^*+q)=g. Otherwise every frequent light pattern has degree at least g+1 after adding q, and all light patterns of degree <=g after adding q occupy at most B layers. This gives

    k >= nQ-2gC+(n-2g-B)(g+1-Q)
      >= ng+n-2gC-(2g+B)(g+1)>ng,

contradiction.

Extend D from n layers to n+1 as follows: add a_i to each old D_i and put D^* on the new layer. The resulting effective divisor D^+ has degree exactly k+Q+deg D^*=k+g. We prove it has rank at least r.

Take any degree-r target on G_(n+1). If there are no demands on the new layer, use a rank witness D' on the old graph for the same demands. Extend f^0,h_i by new h=0. The sum c stays unchanged. On each old layer the fired D^+ becomes D'_i+a_i-h_i=D'_i+p_i>=D'_i. On the new layer it becomes D^*-L_H f^0+c, which is effective because an old copy of D^* has h_i=0 (frequency >3g).

If there are demands on the new layer, choose an old copy j of D^* having no other target demands; this exists because the other target layers number at most r-1 and there are at least r copies. Place the new-layer demand on this copy j and choose a rank witness D' on the old graph. Since j is light, h_j<=0. Move the entire firing deviation h_j to the new layer, resetting old h_j to zero, and retain all other h_i and f^0. Again c stays unchanged. On each other old layer the resulting divisor is D'_i+p_i, covering its old demand. On old layer j it is the generic effective divisor D^*-L_H f^0+c, and this layer has no demands. On the new layer it is precisely D'_j-h_j>=D'_j, covering the displaced new-layer target. These formulas follow directly by replacing n by n+1 in the product Laplacian, using a_j=0.

Thus in all cases D^+ has rank at least r. For an optimal D,

    gon_r(G_(n+1)) <= gon_r(G_n)+g.

The nonnegative integer defect ng-gon_r(G_n) is therefore eventually nondecreasing and bounded by K, so it eventually stabilizes. This proves the theorem, with no claim of an explicit stabilization index.

## 5. Zero forcing and exact minimum classes

Say a degree-g class satisfying (TC) has the zero-forcing property when, for each vertex u of H, some demand pattern forces P'(u)=0 in *every* valid (TC) witness P',S_1,...,S_l of that class. (It suffices to require this only for occupied vertices of the chosen representative P.) Suppose every degree-g class satisfying (TC) has this property.

Take an optimal rank-r D at n above the thresholds, and its frequent minimum pattern D^* with P=D^*+q of degree g. For u in the support of P, place the zero-forcing demand pattern in copies of D^* and use an actual rank witness as in section 3. The reduction from p_i to support indicators retains the base P'=P-L_H f^0, so by zero forcing P'(u)=0. But even before reducing p_i we have P'>=T, and therefore p_i(u)=0 for every layer and T(u)=0. Equation (1) yields at u

    0<=D'_i(u)=E_i(u)-P(u)-sum_(w~u)p_i(w),

so E_i(u)>=P(u). If u is outside the support of P, then q(u)=0, all a_i(u)=0, and directly E_i(u)=D_i(u)+sum_(w~u)a_i(w)>=0=P(u).

Consequently E_i>=P for every i, hence k=sum_i deg E_i>=ng. Equality forces E_i=P throughout, which rearranges to D_i=P+(L_G a)_i. Thus D is equivalent to the uniform lift of P. The converse follows from section 2; uniform lifts of inequivalent base divisors remain inequivalent because subtracting two layer firing equations gives (L_H+nI)(f_i-f_j)=0 and therefore f_i=f_j. This proves the class bijection and exact zero-defect statement.

For r=1, gamma_1(H)=gon(H) for connected simple H with A>=2: the necessity part can also be proved directly by targeting each vertex in a single layer, where (TC) implies an effective base equivalent covering it whether it is in S_1 or not. Every minimum rank-one base class has zero forcing on each occupied u by the inaccessible-adjacent-pair lemma in the companion proof; a pattern targeting the chosen v forces P'(u)=0 because any (TC) witness covers v in its base equivalent. The companion theorem gives a much smaller polynomial threshold for this case.

## Status

This theorem gives a new route to exact higher-gonality regimes of rook graphs via a finite base invariant. It does not assert gamma_r=gon_r in general; indeed the first three known rook gonalities show that gamma_3(K_m)=m while gon_3(K_m) may be larger. A separate computation of gamma_4(K_m) and zero forcing is being developed. The result is a candidate original theorem, with independent review and broader novelty assessment pending. No new complete-original-problem count increment.
