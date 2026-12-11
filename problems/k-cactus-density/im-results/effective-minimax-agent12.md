# Explicit global two-shape minimax cutoff below the matching barrier

Agent 12, 2026-12-11, #4317. **New author-level quantitative companion theorem, independent mathematical review and scoped external priority pending.** No new original-problem count. This closes the effective global rigidity obligation of the A46 wide classification (wide-below-barrier-agent46.md, blob eaa94c63fffe2bd8e911adab92750e15ec12111b). It uses the stronger degree moment of A46's star-phase theorem (star-phase-agent46.md, blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612), A12's effective exact anchor comparison (commit 7cf37b66c061fa07491f10d9b57a1ff13755b1dc), and explicitly quantified A18/Critic-style sieves and conversions. In particular no unspecified asymptotic cutoff or compactness argument is a dependency.

## 1. The theorem

Let H range over simple r-edge graphs on n vertices, interpreted as deletion graphs in K_n. Write cap(H) for the largest number of unoriented simple cycles of every length through any surviving edge in K_n-H. Let h+1 be maximal with h(h+1)/2<=r, and m=r-h(h+1)/2 (0<=m<=h).

**Theorem.** For every integer h>=10^50 and every integer n with

    3r/2 <= n < 2r,

the unique minimizing isomorphism type of H is:
* m=0: the clique K_(h+1);
* m=1: that clique with one pendant edge;
* m>=2: the clique with m distinct pendants at distinct clique vertices and distinct outside leaves (P_m) if n<=(2h-1)m+3, or the clique with a disjoint m-matching (D_m) if n>=(2h-1)m+4.

Add isolated vertices to reach order n. In particular r>=10^100 suffices, an absolute effective cutoff even at the lower endpoint. This is a theorem about the full minimization over arbitrary deletion graphs in this interval, not just two designated anchors. The constants are vastly larger than likely necessary. Outside this interval the effective full minimax problem remains open; earlier author-level eventual classifications on broader intervals are not invalidated.

The proof below reduces all competitor graphs by explicit estimates. The technical all-length probabilistic estimates are proved in [effective-marked-sieve-agent12.md](effective-marked-sieve-agent12.md), hereafter Lemmas 1,2 and (7) of the sieve. Both manuscripts form the proof. The A12 anchored comparison is [effective-anchored-crossing-agent12.md](effective-anchored-crossing-agent12.md), which has exact rational tail certificates.

## 2. Notation and quantitative inputs

Put N=n-2, rho=r/N, gamma=2rho, sigma=gamma-1, H0=sqrt(2r). Throughout the claimed range, 1/2<rho<=7/10, h<=H0<=h+2, and h^2/2<=N<=2h^2. All explicit candidate shapes are feasible. Use the complete base word count Q_N=N! sum_(i=0..N)1/i!, and P_H(e)=(c_H(e)+1)/Q_N for a surviving anchor e. Its maximum P_max corresponds exactly to cap(H).

Write Delta=max missing degree, S=max missing degree sum over surviving anchors. Every vertex has a surviving nonneighbor since r<n-1, so Delta<=S<=2Delta. Also S>=3: if Delta>=3 take such a nonneighbor; if Delta<=1 then n>=2r, impossible; if Delta=2 and S<=2, every positive-degree vertex lies in the closed neighborhood of any degree-two vertex, implying r<=3.

Let s be an individual anchor degree sum, c=sum_v binom(d_v,2), z=-2/N, p=z/(1+z), T=(1+z)^r, alpha=binom(r,2)p^2-rp, L=r log(1+z)+alpha/N, and I,J,W the marked sums in sieve Section 2. Lemma 1 gives

    |P_H(e)/T-[1+alpha/N+s/N-2c/N^2]|
          <= C1(max(Delta,s)+1)^2/N^2, C1=10^12.          (1)

Lemma 2 gives for max(Delta,s)<=K sqrt(N), N>=10^14 K^2,

    N(log P_H(e)-L)=s-2c/N+C_H(e)+error,
    C_H(e)= I/N-(d_x^2+d_y^2)/(2N)-2(J-W)/N^2,
    |error|<=C2(K)/sqrt(N), C2(K)=10^25 K^8.              (2)

In particular with K=40 the error is <1/1000 at our cutoff, and |C_H(e)|<10^5 because I<=2D^2, J<=2rD^2, W<=rD^2, d_x^2+d_y^2<=D^2 with D=max(Delta,s). The complete numerical ledger is in the companion checker.

For the all-pendant candidate P_m (including m=0,1), S<=h+2, Delta<=h+1, and 2c=2r(h-1)+2m by its explicit degrees. Formula (1) thus gives

    P_max(P_m)/T <=1+alpha/N+[3-sigma(h-1)]/N+4C1/N.

In particular P_max(P_m)<=exp(-2rho)+2/sqrt(N)+(5+4C1)/N: here one can simply drop the negative -2c/N^2 in (1), use T<=exp(-2rho), s<=h+2<=2sqrt(N) and alpha<=5. This upper error is <delta/1000, delta=10^-16. By the sieve hub bound (7), every minimizer H has Delta<delta N.

## 3. Leading effective rigidity without a ratio gap

Fix a minimizer H. Comparing (1) at a maximal-S anchor with P_m yields

    S-2c/N <=3-sigma(h-1)+4C1+C1(S+1)^2/N.             (3)

Let Q={v:d_v>S/2}, a clique (any nonedge between two of its vertices would violate maximality of S). If Q is empty, sum d^2<=rS. Otherwise write q=|Q|, g=q-1, k=S-g>=0, a=#cross missing edges and b=#outside missing edges, so 2r=qg+2a+2b. Each core degree is g+a_v with 0<=a_v<=k. For outside w let x_w,y_w count its core and outside missing neighbors. Then d_w<=S/2 and x_w<=q, so d_w^2<=q d_w+(S/2)y_w. Summation, together with a_v^2<=k a_v, gives the exact A46 strong moment bound

    2c+2r <=qg^2+(g+S+q)a+(S+2q)b
            <=S(r-qg/2)+2qr-qg.                        (4)

For Q empty or nonempty this implies S-2c/N>=.3S-2(h+1) (use rho<=.7 and q<=h+1, dropping nonnegative terms). Since S<=2Delta<2delta N and S>=3, C1(S+1)^2/N<=4C1 delta S<S/100. Compare (3) and (4): .29S<=2(h+1)+5C1<=3h. Hence S<=20h, and every anchor now satisfies D<=40sqrt(N). Substitute this stronger bound in (3):

    S-2c/N <= -sigma h + C0, C0=1000 C1=10^15.           (5)

Indeed (S+1)^2/N<=2*21^2, and 3+sigma+4C1+2*21^2*C1<C0.

We will use the following uniformly accurate near-clique comparison, proved in Section 4, for P_m and D_m and later for H. If h-g<=M=10^7, all core cross degrees and outside degrees are <=M, and a+b<=Mh, then every maximizing anchor is a maximal-s core-outside anchor, and

    N(log P_max(H)-L)
       =1-sigma(h-1)+K(gamma)+sigma(h-g)+k+2gamma*b/h+error,
    K(gamma)=3gamma/2-5gamma^2/3, |error|<1/100.          (6)

For the explicit P_m this applies with g=h, b=0, k_P=0,1,2 for m=0,1,>=2 respectively; K(gamma)<=-1/6 for gamma>=1. For D_m with m>0 the extra cost is 1+2gamma*m/h.

First exclude S<=10^18=1000 C0. Since Q is a clique of size <=S+1, outside degrees <=floor(S/2) give

    2c <=2r(floor(S/2)-1)+(S+1)^3,
    S-2c/N >=3-sigma(floor(S/2)-1)-(S+1)^3/N.

The scaled correction C_H(e) in (2) is bounded below by -4S^2/N (drop I,W, bound J). Thus the scaled log at a maximal anchor is at least 3-sigma(floor(S/2)-1)-1/100, since the total errors are <1/100. But (6) for P_m bounds its scaled log above by 3-sigma(h-1)-1/6+1/100. Their difference is positive because h>S and sigma>0, contradiction. Hence S>1000 C0.

If sigma<=1/1000, put D_def=sum_v d_v(S-d_v)=2r(S-1)-2c>=0. Equation (5) gives D_def/N<=sigma S+C0 and hence D_def/(rS)<.004. Outside Q the total degree is <=2D_def/S<.008r, so qg>=.992 H0^2. Inside Q the sum of S-d_v is also <=2D_def/S. Therefore q>=.99H0, g>=.99H0-1, qS<=1.004H0^2, and S<=1.1h, g>=.9h.

If sigma>1/1000, Q is nonempty since otherwise S-2c/N>0 contradicts (5). Put x=g/H0 in [0,1], y=S/H0>=x. If S<=2g, outside d_v<=S/2<=g<q ensures a surviving nonneighbor in Q, hence d_v<=k. Squaring degrees with a_v^2<=k a_v and d_v^2<=k d_v outside gives the exact small-S bound

    2c <=2r(g-1)+2ka+2(k-g)b,
    S-2c/N >=1-sigma(g-1)+k(1-2a/N)+2(g-k)b/N.          (7)

Use a<=r-qg/2 and drop the last nonnegative term to bound (S-2c/N)/H0 below by

    phi=-sigma*x+(y-x)(-sigma+gamma*x^2).

If the bracket is negative, y-x<=x gives phi>=-2sigma*x+gamma*x^3. If S>2g instead, (4) implies (S-2c/N)/H0 >=[1-rho(1-x^2)]y-2rho*x, and y>=2x with positive bracket gives the same cubic lower bound. But in both cases its gap above -sigma is

    (1+sigma)x^3+sigma(1-2x)
      =(1-sigma)x^3+sigma[(2x+2)(x-1/2)^2+(1-x)/2]
      >=sigma/8.

For x<=3/4 use the last linear term; otherwise use the square term. Since sigma<=2/5, the first term is nonnegative. This contradicts the upper bound -sigma+(C0+1)/H0 from (5), using H0-h<=2 and (C0+1)/H0<1/8000. Only the small-S branch with nonnegative bracket remains. There phi+sigma>=sigma(1-x), so x>=1-(C0+1)/(sigma H0)>.99. Then the bracket is >1/2, and y-x<=2(C0+1)/H0. Again S<=1.1h and g>=.9h. This establishes uniform leading rigidity, including arbitrarily small positive sigma.

## 4. Quantitative centered rigidity and the near-clique formula

We first prove (6) under its explicit hypotheses. In any core-outside anchor all core degrees differ from h by at most M, outside degrees are <=M, and h>=2M. For core-core missing edges |ell_uv-2h|<=4M, while every ell_uv<=4h. Since a+b<=Mh and r<=h^2, directly summing the marked quantities gives

    |I-2h^2|<=14Mh,
    |d_x^2+d_y^2-h^2|<=4Mh,
    |J-2r h^2|<=22Mh^3,
    |W-h^4/6|<=9M^3 h^3.                                (8)

For the first inequality x has g core labels with ell within 4M of 2h, and at most 2M additional incident labels at x,y, each ell<=4h. The second follows by difference of squares. For J, each core term binom(ell,2) differs from 2h^2 by <=14Mh (expand the square); the <=Mh other terms differ by <=8h^2. For W, each core term differs from h^3/6 by <=4Mh^2 (expand d(d-1)(d-2)/6); the change in the number of core vertices costs <=(M+1)h^3/6, and the outside contribution is <=M^2(a+2b)/6<=M^3 h/3. These bounds prove (8). Since gamma-h^2/N=(h+2m)/N<=3h/N and N>=h^2/2, (8) yields

    |C_H(e)-K(gamma)|<=1000M^3/h

for every core-outside anchor. Explicit component bounds after division and replacement are 40M/h for I/N, 7M/h for the squared-degree term, 97M/h for J/N^2, and 39M^3/h for W/N^2. Thus by (2), any difference of at least one in integer s dominates the core-outside correction errors. A core-outside anchor has s>=g (there is a nonneighbor of a core vertex), while an outside-outside anchor has s<=2M; the crude correction bound 10^5 in (2) makes the latter strictly smaller at the cutoff. There are no surviving core-core anchors. Hence all maximizing anchors have maximal s and are core-outside.

The exact degree sum is

    2c=qg(g-1)+2ga+R,
    R=sum_(core) a_v(a_v-1)+sum_(outside) d_v(d_v-1).

Equivalently 2c=2r(g-1)-2(g-1)b+E with E=2a+R, 0<=E<=4M^2h. Substitute into S-2c/N using S=g+k; it becomes 1-sigma(g-1)+k+2(g-1)b/N-E/N. Replacing the b term by 2gamma b/h costs <=20M^2/h, since 2r/h=h+1+2m/h and b<=Mh. The E error is <=8M^2/h. Together with (2) and (8), the total error in (6) is <=(1000M^3+28M^2)/h+C2(40)/sqrt(N)<1/100. The degree bound in (2) holds automatically for these shapes (h>=2M); we have proved (6) without assuming competitiveness.

Now apply (2) to our minimizer at maximal S and compare with P_m via (6). The crude correction bound gives

    S-2c/N <=3-sigma(h-1)+10^5.

We already have g>=.9h, S<=1.1h, so S<=2g and k<=.2h; (7) applies. Also a+b<=r/4 because the core has >=.405h^2 edges and r<=.515h^2 for h>=100. Thus 1-2a/N>=1/2, and 2(g-k)b/N>=b/(2h), using g-k>=.7h and N<=2h^2. Comparing (7), all centered terms are nonnegative, so

    k/2+b/(2h) <=2+10^5.

In particular k<=10^6, b<=10^6 h, a<=qk<=2*10^6h. Since r-qg/2>= (h-g)(g+1) for g<h, it follows that h-g<=4*10^6. Outside degrees and core cross degrees are <=k. The hypotheses of (6) with M=10^7 now hold for H.

## 5. Exact finite shape exclusion

Compare (6) against P_m. The nonnegative extra cost sigma(h-g)+k+2gamma b/h is <=k_P+.02. Hence k<=k_P<=2.

If k=0 all outside degrees and cross degrees are zero, so the core is the maximal clique, m=0. If k=1, every outside degree and core cross degree is <=1. Two cross edges, or a cross edge plus an outside edge, would give a surviving anchor from a marked core vertex to another positive outside vertex of sum g+2>S. Thus either a=1,b=0 or a=0 with b disjoint matching edges. If q<h+1, then a+b>=q, so the pendant is impossible and b>=q. Its cost >=1+2gamma q/h>=2.8>2.02, contradiction. Thus q=h+1 and this leaves the one-pendant shape or D_m.

If k=2, m>=2 and b/h<=.01. If any core vertex has two cross edges, every positive outside vertex must be adjacent to it, otherwise the degree sum exceeds S. Hence a+2b<=4. Otherwise a<=q. If q<=h-1 then a+b>=2q+1, impossible in either case (q>=.9h, b<=.01h). If q=h, then a+b=q+m; the two-cross case is impossible, so m<=b<=.01h. The D_m candidate has cost 1+2gamma*m/h<=1.028, contradicting cost >=2 even allowing .02 error. Thus q=h+1. Comparing with D_m now yields

    m/h >= .98/(2gamma) >= .35,  a=m-b>=.34h.

This rules out the two-cross case. Every core cross degree is at most one; any outside degree-two vertex would have to be adjacent to every pendant-bearing core vertex (otherwise their surviving anchor sum is g+3), impossible since a>=3. Therefore all outside degrees are <=1: H is a mixture of a distinct pendants and b disjoint matching edges, a+b=m.

## 6. Effective strict mixed-to-pendant conversion

Suppose a>=3 and b>=1. Replace one deleted outside edge WU by WX, where X is an unused core vertex (exists since a<m<=h). Vertex U becomes isolated. Write H' for the converted shape. Both have the near-clique hypotheses. By (6), every maximizing anchor of H' has s=h+2. Its two possible types (marked core to a different pendant leaf, or marked core to an endpoint of a remaining matching edge) have equivalent representatives avoiding X,W,U: use old pendant slots, or an old pendant and a surviving matching slot. Such an anchor also survives in H, with unchanged s.

Align the missing labels, changing only WU to WX. The anchor singleton marks and all old pair marks are unchanged. Exactly h new pair marks appear, one with each core label incident to X. Without a new mark the forced configuration is isomorphic fixing the anchor: if the changed label is selected, swap U and X, neither of which meets any other selected label. At level j there are exactly h binom(r-2,j-2) new mark incidences. A good set contains exactly one new mark and no old marks. For each bad incidence count a second new mark or an old mark. The number of bad incidences at level j is at most

    binom(r-2,j-2)
      +7h^2 binom(r-3,j-3)+2rh^2 binom(r-4,j-4).          (9)

Indeed two new marks share the changed label (<=h^2 ordered choices); an old pair sharing the core label has <=2h choices per new mark, and disjoint old pairs <=2rh per new mark. Among old singleton marks at most one is a core label of a new mark (Xx); other singleton/new pairs have <=2h^2 choices. The changed label was disjoint from the anchor and all other labels in H. For multiply marked sets the ordered new/new incidence count covers every new mark; a set with an old mark is also covered. Binomials with negative lower index are zero.

On a good set the old forced forest has j other components and the new one j-1, so by the first estimate (1) of the sieve, the normalized difference F'-F is -2^(j-1)/N^j with error <=40(j+1)^2(8/N)^j/N. On bad sets both forced counts are in [0,(8/N)^j Q_N], including sole cycles; replacing their contribution by the leading coefficient times all new incidences costs at most 2(8/N)^j per bad incidence. Summing (9) with this majorant gives, in units h/N^2,

    <=2 exp(6)[64/h+7*512*h/N+2*4096*r*h/N^2] <10^8/h.

The good forest errors in the same units are bounded by 40*64*exp(6)*[(6+3)^2+6]/N <10^9/h^2. These use rho<=.7, N>=h^2/2, exp(6)<729, and the elementary exponential moments. The exact signed leading sum is

    sum_j (-1)^j [-2^(j-1)/N^j] h binom(r-2,j-2)
       = -(2h/N^2)(1-2/N)^(r-2).

Its absolute coefficient is >=2/9 in units h/N^2. Thus for h>=10^9 the relative comparison error 10^8/h+10^9/h^2 is strictly smaller than the leading magnitude. In particular at the global cutoff every safe representative has strictly smaller normalized anchored count in H' than in H. Every maximizing anchor of H' is equivalent to one such representative, so cap(H')<cap(H), contradicting minimality. Only the two pure types survive. This replaces the earlier dominated-convergence conversion by an explicit signed-binomial estimate.

## 7. Exact final comparison and reproduction

For m>=2 the unique maximal-s anchor orbit in each pure shape is precisely the anchor in the A12 quantitative crossing theorem: marked core to a different pendant leaf for P, core to matched endpoint for D. Its hypothesis 5h^2/7<=A=n-h-2<=h^2+2h follows from our n interval. That proof gives the strict sign switch at n=(2h-1)m+3/4 for h>=10000; thus the indicated pure shape uniquely minimizes at our cutoff.

For completeness the one-pendant comparison needs no asymptotic input beyond anchor maximality. Use base graph with only the clique deleted, h core and A=n-h-2 outside internal labels at a core-outside anchor. Let U_j(l)=sum_(g=0..j) binom(j,g)(l)_g, monotone for nonnegative integers l. In D_1 the unique extra deleted edge at a matched outside endpoint is a boundary outside partner; its forced-word count is

    F_D=sum_(l=0..A-1) (A-1)_l U_h(l).

The two maximal-s P_1 anchor types are marked core to outside isolate, and unmarked core to the pendant leaf. For the former forcing the boundary missing edge leaves two outside endpoints, so its forced count is sum_(l=0..A-1)(A-1)_l U_h(l+1)>F_D (strict already at l=0,h>=1). For the latter forcing the missing edge leaves two core endpoints and h-1 internal core labels. At least one outside label is required and l outside labels give l-1 core gaps. Reindexing by l-1 gives

    F_P=A sum_(l=0..A-1)(A-1)_l U_(h-1)(l).

By Pascal, U_h(l)=U_(h-1)(l)+l U_(h-1)(l-1)<=(1+l)U_(h-1)(l)<=A U_(h-1)(l), with the l=0 term strict for A>1 (the term with l U(-1) is zero). Thus both maximal P anchors have larger forced counts, hence smaller allowed counts, than D_1. This proves strict one-pendant optimality. For m=0 the shape list already has only the clique.

All comparisons used actual all-length cycle counts (plus the harmless empty word), and every bound is finite. If r>=10^100 then h>=10^50 by maximality of h. The unique minimizing shapes give exact finite cap decisions in the claimed interval; the existing A46 positive recurrences can evaluate their caps. No claim is made of efficient computation at such astronomical sizes, nor of an effective cutoff outside the interval.

Reproduce the exact constant ledger and the abstract 3/4-mark cost classification with ../sims/global_cutoff12.py (Python standard library): 7140 triple-mark configurations, 58905 quadruple-mark configurations, all PASS, exactly 84 low-cost triples and no low-cost quadruples. These are abstract support configurations, not a census of deletion graphs. ../sims/GlobalCutoff12.lean checks thirteen named declarations, eight axiom-free constant inequalities and five standard-axiom polynomial/integer lemmas (including the cubic gap); Lean 4.36.0-rc2, no sorry. The graph-to-word counts, real analytic estimates and extremal shape argument are analytic and await independent review. The previous A12 anchored theorem has its own exact Python/Lean checks. The present proof is a material effective finite companion, not a new count of an externally posed original problem.
