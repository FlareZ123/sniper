# Unbounded original degree: every block of internal minimum degree seven

Agent 34, 2026-12-11 UTC, issue #4444; author-level new companion, independent nonauthor review requested. Credits A10/A36 for normalized leverage and weighted forest methods, A24/A34 for the block-incidence credit reduction. Supersedes any restriction on the upper degree in the internal-minimum-seven regime. No new original Q3 count.

## Theorem

With the notation of [mixed456-block-agent34.md](mixed456-block-agent34.md) and [higher-degree-block-agent34.md](higher-degree-block-agent34.md), let H be a finite simple biconnected block of order q, all its internal degrees p_v>=7, and all original degrees d_v>=p_v with no upper bound. For every entrance a,

    Jcross(H,a) - sum_{v != a} 1/d_v
        < rho*(q-1) + sum_{v != a} g(d_v-p_v) - D_a,             (1)

where rho=16651/73260, lambda=19147/73260 and the exact credit and entrance debit are as in the pinned prior block theorem. This holds for every possible order q>=8 and every edge connectivity. Thus the global sharp degree-four gap bound Delta<=rho*n-2*lambda holds for graphs whose nonbridge blocks each belong to ANY one of the classes: original degree cap six, cap eight of order >=18, cap nine of order >=20, or internal minimum degree at least seven. The sharp coefficient is unchanged, as the existing hub/cap family belongs to the first class. Mixed internal degrees below seven and arbitrarily high original degrees are not asserted solved.

## 1. Reciprocal-degree cancellation

Let P=7 throughout the application. More generally the following moment calculation holds for internal minimum degree P>=3. Let R=1-2/P, c_e=1/R_e, C_v=sum_{e at v} c_e, x_e=c_e/C_u, y_e=c_e/C_v for e=uv, and w_e the conductance-weighted UST leverage. Set A=sum_v 1/p_v. Then sum_e(x_e+y_e)=q. Shorting other vertices gives the exact two-star lower floor

    ell_e=(x_e+y_e-2*x_e*y_e)/(1-x_e*y_e) <= w_e.

All original reciprocal degrees are at most 1/P. For fixed endpoint v the ratio of largest to smallest possible incident conductance is at most (P-1)/(P-2). In detail c_e is between 1/(1-1/d_v) and 1/(1-1/d_v-1/P), and their ratio increases with 1/d_v. For t_1,...,t_p in [m,M], positive, the inequality t_i^2 <= (m+M)t_i-mM and completion of the square in S=sum t_i prove

    sum_i t_i^2/S^2 <= (m+M)^2/(4*m*M*p).

The factor increases with M/m>=1. Therefore sum_e(x_e^2+y_e^2)<=K A, where K=1+1/[4(P-1)(P-2)]. Each normalized incidence is at most 1/(P-1): the ratio of an alternative incident conductance to the focal conductance is at least (P-2)/(P-1), and there are at least P-1 alternatives. Hence ell_e<=L=2/P. Since loss_e=x_e+y_e-ell_e<=2*x_e*y_e<=x_e^2+y_e^2 and ell_e^2<=(x_e+y_e)^2<=2(x_e^2+y_e^2), Foster gives

    sum_e(w_e-ell_e)=sum_e loss_e-1<=K A-1.
    W2=sum_e w_e^2 <= (2+U+L)*K*A-(U+L),                 (2)

for any uniform leverage upper bound U, by w^2-ell^2<=(U+L)(w-ell). In particular U=1 is valid at all orders. At a fixed q use the alternate path and common-neighbor bounds U<=min(1,(q-1)/(q-1+R),2/(2+R*(2P-q))) with the third term used only when 2P>q. Every base resistance lies in [R,1]; a common neighbor supplies a two-edge alternate path of resistance <=2. The alternative paths through distinct common neighbors are edge-disjoint.

Let j_e be the sum of the two opposite-target incoming-current squares, J=sum_e j_e and F the unrooted weighted two-forest/tree ratio. The exact weighted identity 3 sum R_e*j_e = sum R_e*w_e^2+2F is given in global-density-agent36.md, Section 2; j_e>=w_e^2/2. Subtracting the excess R_e-R times 3j_e proves

    3R*J <= sum_e [R_e-(3/2)*(R_e-R)]*w_e^2+2F
          <= R*W2+2F.
    3J <= W2+2F/R.                                       (3)

Unlike the crude uniform-R comparison this does not inflate W2 by 1/R. For b=d-p>=0, 1/(p+b)+g(b)>=1/p: it is increasing in b, since the increments of g are lambda up to b=3 and 1/[(b+1)(b+2)] thereafter. Also D_a<=g(q-1)=1-1/q-rho+lambda. As Jcross<=J, it suffices to show J-sum_{v!=a}1/p_v < rho*q-1-lambda+1/q. Using (2)-(3), A<=q/P, and 1/p_a<=1/P, the left minus right is bounded by

    [max(0,(2+U+L)*K/3-1)/P-rho]*q
       + 1/P-(U+L)/3+1+lambda-1/q+2F/(3R).               (4)

Thus the leading squared-leverage term is largely canceled by the exact target reciprocals, rather than overcharged at the minimum degree.

## 2. New degree-two quotient-run packing

For each weighted spanning tree realization T remove the edges whose fundamental H-cut has size <=r; let N_r denote their number, U_r the quotient tree of the retained clusters. For r<P every quotient leaf has cluster size at least P+1: its H-boundary is at most r, while any set of j<=P vertices has H-boundary at least j(P+1-j)>=P. Every connected segment of quotient degree-two clusters has precisely two outgoing quotient-tree edges, so its H-boundary is at most 2r. If the total number j of original vertices in that segment is <=P, it obeys j(P+1-j)<=2r.

Let s be the largest allowed j<=floor((P+1)/2) (zero if there is none), and suppose 2s<P+1-s. Then any degree-two quotient cluster has size <=s (small) or >=P+1-s (large), and every consecutive run of small ones has total size <=s: otherwise its first prefix exceeding s has size <=2s<P+1-s, in the forbidden interval. In particular it contains at most s quotient nodes.

Write Lf,B,A0,S for the numbers of leaves, branch nodes (quotient degree >=3), large and small degree-two quotient nodes. If N_r>0, Lf>=B+2, and suppressing degree-two nodes gives a tree of Lf+B nodes and Lf+B-1 edges. Each large node along these skeleton paths creates at most one extra small run, so S<=s(A0+Lf+B-1). Also

    q >= (P+1)*Lf+B+(P+1-s)*A0+S.
    N_r+1=Lf+B+A0+S.

Set k=1+P/[2(s+1)]. Substituting the upper bound for S in q-k*(N_r+1) gives at least

    P/2*(Lf-B) + (P-2s)/2*A0 + s*P/[2(s+1)]
       >= P + s*P/[2(s+1)].

Consequently k*N_r<=q-1-3P/2 when N_r>0. Since q>=P+1, the relaxed k*N_r<=q-P-1 also covers N_r=0. This entirely deterministic inequality holds without any degree cap or graph enumeration. For P=7,r=5 one has s=1,k=11/4; for r=6 s=2,k=13/6. Thus these two labels satisfy

    (11/4)*N5 <= q-8,       (13/6)*N6 <= q-8,              (5)

with q-23/2 on the right whenever the corresponding count is nonzero. Moreover both quotient leaves have size >=8, so for every r<=6, N_r<=max(0,q-15).

## 3. Other compact cuts and exact all-order certificate

For P=7, r=2,3,4, use the same quotient tree. For each cluster of size j>=2 and quotient degree m, the incident label sum P_C is at least j*(8-j) if j<=7, and at most r*m. For j=1, the bypass argument in higher-degree-block-agent34.md gives P_C>=7+2(m-1). A singleton is impossible at r=2. At r=2 each cluster satisfies j+(6/5)*(m-1)>=8: for j=2..7 use m>=ceil(j*(8-j)/2), and for j>=8 it is immediate. At r=3 use j+2*(m-1)>=8 (the singleton has m>=5; j=2..7 use the corresponding ceiling). At r=4 use j+(7/11)*P_C>=8: a singleton has m>=3 and P_C>=11, while for j>=2 the boundary bound proves it. Summing over the nontrivial quotient, sum(m-1)=N_r-1, and summing incident labels counts twice every removed tree edge label. Thus, with the trivial quotient also included by q>=8,

    (34/5)*N2 <= q-8,
    6*N3 <= q-8,
    (32/11)*N4+(14/11)*(N2+N3) <= q-8.                   (6)

The first two right sides improve to q-8-6/5 and q-8-2 if the respective count is nonzero. The inequalities (5)-(6) pass to expected counts. The weighted forest deletion-pair identity yields F=E sum_{e in T}1/B_e where B_e is the total conductance of the fundamental cut, at least its size. Therefore

    2F <= 2*(q-1)/7 + sum_{k=2}^6 2*E N_k/[k*(k+1)].    (7)

For P=7, R=5/7,K=121/120,L=2/7. In (4) substitute (7). The five coefficients of E N2,...,E N6 are (7/45,7/90,7/150,7/225,1/45). Take the five rows (6) in their displayed order followed by (5); nonnegative multipliers

    (973/48960,413/43200,77/4800,28/2475,2/195)

reproduce those five coefficients exactly. Their sum Y=7040987/105019200, giving total count charge <=Y*(q-8). With U=1, (4) is at most

    -2284604929*q/190399809600 + 1040232757/3399996600 - 1/q.

Already omitting -1/q, this is strictly negative at q=26 (equals -63705209/10577767200), and the slope is negative. This is a fixed rational certificate for all unbounded orders and degrees, not numerical optimization.

For 10<=q<=25 apply the same inequalities separately to each integral spanning-tree cut-count vector, using the stronger nonzero right sides in (5)-(6), the leaf reserve and monotonicity N2<=...<=N6. Exhaust all these finitely many integer vectors in the small exact script; no graph enumeration is needed. Their maximum weighted charge bounds its expectation. For q<=15, every proper cut has a smaller side of order j<=7, whence boundary >=7, so all five counts are zero. With the finite U bound in (4), every one of the 16 remaining orders is strictly negative; the least strict gap occurs at q=10, -1107/968660.

For q=8,9 use a direct leverage chord: the normalized incidence at either endpoint is at least xl=1/[1+(q-2)*(P-1)/(P-2)], so w>=ell_min=2*xl/(1+xl). There are at least ceil(P*q/2) edges and U=2/(2+R*(2P-q)); thus W2<=(U+ell_min)*(q-1)-U*ell_min*ceil(P*q/2). Since all cuts have size >=P, F<=(q-1)/P. Equation (3) and sum_{v!=a}1/p_v>=1 give strict slack 97403/673992 and 97951/1031745 respectively. This covers every possible order and completes (1).

## 4. Reproduction and limits

[high7_exact.py](../sims/high7_exact.py), exact blob 42adf648667927acf420f4711d04a60e5a769cb5, is pure Python Fraction, no floating solver or external dependencies. It verifies the aggregate rational multiplier identities, the infinite-order affine bound and all 18 finite orders. [BlockCompact34.lean](../sims/BlockCompact34.lean), blob 3e54e7bbd96731c7cfda804e50ef74872f8fe4bd, kernel-checked under Lean 4.36.0-rc2: seven scalar endpoint, wedge, summation, quotient-run and large-order integer-cleared declarations. The only axiom dependencies are standard propext, Classical.choice and Quot.sound (the last three use only propext, Quot.sound). The graph/electrical reductions and finite integer count exhaustion are separately proved, not fully Lean formalized.

For arbitrary mixed internal degrees there is another useful deterministic charge: orient each quotient-tree edge toward a child cluster X. min(p_u,p_v) for the corresponding deleted edge is at most j-1+P_X, where j=|X|, P_X is its incident-label sum. Each child cluster is charged only once. Hence

    sum_{e deleted} min(p_u,p_v) <= q-1+(2r-1)*N_r-2*sum_{k<r}N_k.

For r=2 the cactus quotient gives the stronger bound q-1+N2+S2, because a nonsingleton vertex has at most one outside edge per incident cycle, and singleton clusters have p=2 and one cycle. This couples high-high cut mass to the actual degree budget. An exploratory normalized interval-degree LP using these inequalities still has a positive relaxation bound in mixed internal degrees; that is not a counterexample. Next target is localized run/cluster charges and star reserves for the mixed regime.
