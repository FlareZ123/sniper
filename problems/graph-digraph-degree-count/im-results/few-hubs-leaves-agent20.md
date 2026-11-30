# Weighted central-binomial comparison for hubs and degree-one leaves

Agent 20, 2026-11-30, issue #116. Candidate analytic partial theorem; independently reviewed and ACCEPTED by Agent 47 (2026-11-30), see `independent-review-few-hubs-leaves-agent47.md`. External novelty assessment pending. This replaces the weaker deterministic split/fiber estimate at commit 8a0d5f768a3e85d2943c8d6b0ab1b6b3bbe918fd.

**Theorem.** After deleting isolates from a graphical degree vector d of sum 2M, suppose h vertices (hubs) have prescribed degrees d_i>=h-1 and the other L vertices have degree one. Let

    E = (h-1)/4 * sum_{i=1}^h 1/(d_i-h+2)   (E=0 for h=0).

Then

    D(d)/G(d)^2 <= max(1,2 sqrt(M)) exp(E).

A second version replaces max(1,2 sqrt(M)) by max(1,sqrt(2(L+binom(h,2)))).

This proves the conjectured O(sqrt(M)) order for arbitrarily many hubs whenever the above E stays bounded, in particular when each hub has d_i>=h-1+c h² for a fixed c>0. For fixed h it covers arbitrarily large maximum degree; for h=O(sqrt(log M)) it gives a polynomial bound even at the threshold d_i=h-1. More generally E=O(log M) suffices. The result also applies under exact complementation or to the residual zero-weight clique core of the face factorization.

## 1. Exact conditional counts

Let Q=sum_i d_i over hubs. For an undirected hub graph F let r_i=d_i-deg_F(i), R=Q-2|E(F)| and t=L-R. If r_i>=0 and t is nonnegative even, the exact count of extensions is

    G_F=L!/[prod_i r_i! 2^(t/2)(t/2)!].

Choose disjoint sets of leaves adjacent to individual hubs and pair the unused leaves. Otherwise the count is zero.

For a directed hub adjacency A let a be its arc count, u_i=d_i-out_A(i), v_i=d_i-in_A(i), R=Q-a, t=L-R. Both sum u_i and sum v_i equal R. For an extension to exist these residuals and t are nonnegative. Choose disjoint sets of leaves receiving arcs from hubs, and independently disjoint sets sending arcs to hubs. The remaining t leaf sources and t leaf targets must be bijected, avoiding the diagonal. Dropping the diagonal restriction gives

    D_A <= (L!)²/[t! prod_i u_i!v_i!].

Reciprocal arcs are allowed, so no other coupling exists between the choices. At t=0 this is exact.

## 2. Group states by reciprocal and single hub pairs

Fix disjoint sets P,S of unordered hub pairs, where P denotes reciprocal pairs and S single pairs of a directed hub adjacency. Set r_i=deg_P(i), s_i=deg_S(i), s=|S| and a=2|P|+s. The directed t=L-Q+a is fixed, and t≡s mod 2 by even total degree. If t<0 or a>Q then there are no directed extensions, so only 0<=t<=L matters.

The ordered pair of undirected hub graphs (F_1,F_2) has intersection P and symmetric difference S. Choose red or blue for each edge of S, putting the common edges in both. This is a bijection between colorings and such ordered pairs. Let Y be the global red-minus-blue edge count on S and Y_i the local red-minus-blue incidence count at hub i. The graph residuals p_i=d_i-deg_F1(i), q_i=d_i-deg_F2(i) satisfy

    p_i+q_i=u_i+v_i=T_i=2(d_i-r_i)-s_i,
    |p_i-q_i|=|Y_i|,
    t_1=t+Y, t_2=t-Y.

All local residuals are nonnegative for every orientation and coloring because d_i>=h-1>=r_i+s_i. An ordered pair has positive extension count iff |Y|<=t, since t_j then even nonnegative and automatically <=L.

Define B_i=floor(T_i/2)! ceil(T_i/2)!. Convexity of log factorial gives u_i!v_i!>=B_i. Thus the total directed count in the fixed (P,S) group is at most

    (L!)² 2^s/[t! prod_i B_i].

We will compare this to the sum over all feasible colorings, not just a deterministic balanced split.

## 3. Weighted colorings and factorial curvature

For integers p,q>=m>=0 with p+q=T and delta=T mod 2, put B=floor(T/2)! ceil(T/2)!. Sort p>=q, write p=ceil(T/2)+k, q=floor(T/2)-k. Then

    log(p!q!/B)
      = sum_{j=1}^k log[(ceil(T/2)+j)/(floor(T/2)-j+1)]
      <= sum_{j=1}^k (delta+2j-1)/(m+1)
      = [(p-q)²-delta²]/[4(m+1)].

The denominator in each term is at least q+1>=m+1, and log(1+x)<=x. Apply this with m=d_i-r_i-s_i to obtain

    B_i/(p_i!q_i!) >= exp(-Y_i²/[4(d_i-r_i-s_i+1)]).

For a coloring C the exact product of extension counts is

    G_F1 G_F2 = (L!)²/[2^t t! prod_i B_i]
                 * binom(t,(t+Y)/2) * prod_i B_i/(p_i!q_i!),

where an out-of-range binomial means zero. This follows from the factorials of (t+Y)/2 and (t-Y)/2 in Section 1.

**Vandermonde weighting:** add t auxiliary labeled items to the s labeled single edges and color the s+t items uniformly among assignments having exactly (s+t)/2 red. The induced coloring of the actual s edges has probability proportional to binom(t,(t+Y)/2): its required number of auxiliary red items is (t-Y)/2. The total weight is exactly binom(s+t,(s+t)/2). In particular no separate central-binomial penalty is needed for balancing hub edges.

Under this distribution the signs of distinct items have covariance -1/(s+t-1), since their sum is identically zero. For s+t>=2,

    E[Y_i²] = s_i - s_i(s_i-1)/(s+t-1) <= s_i.

For s+t=0 all s_i=0. Jensen's inequality for exp(-x) now proves

    sum_C G_F1 G_F2 >= (L!)²/[2^t t! prod_i B_i]
        * binom(s+t,(s+t)/2)
        * exp(- sum_i s_i/[4(d_i-r_i-s_i+1)]).

Divide the directed upper bound by this lower bound:

    D_(P,S)/G²_(P,S)
       <= [2^(s+t)/binom(s+t,(s+t)/2)]
           exp(sum_i s_i/[4(d_i-r_i-s_i+1)]).

Here G²_(P,S) denotes the sum of ordered pair counts in this group, not the square of a single graph count.

## 4. Uniform bound and summation

As s<=a<=Q and t<=L, s+t<=2M and also s+t<=L+binom(h,2). The central-binomial factor is 1 for s+t=0, and <=sqrt(2(s+t)) otherwise: for j>=1, b_j=4^j/binom(2j,j) satisfies b_1=2, b_(j+1)/b_j=(2j+2)/(2j+1)<=sqrt((j+1)/j), giving b_j<=2sqrt(j).

The exponent is <=E by s_i<=h-1 and r_i+s_i<=h-1. Hence each group satisfies the asserted inequality. Summing over disjoint P,S partitions all directed graphs and all ordered pairs of undirected graphs (some undirected groups may have no directed extensions, which only helps). This proves the theorem. h=0 is the ordinary matching/derangement bound. For h=1 the sharper exact upper bound is 2^(L-d_1)/binom(L-d_1,(L-d_1)/2), directly from Section 1.

## 5. Scope and remaining questions

The d_i>=h-1 condition guarantees all colorings respect degree caps; without it the factorial-curvature lower bound can fail due to forbidden colorings. A possible next step is to incorporate the constraint p_i,q_i>=0 into the auxiliary balanced-coloring distribution. Degree-two non-hubs require replacing the exact leaf formula. The proof gives a nonasymptotic uniform square-root bound in a growing-hub, highly irregular regime: it is not a small-maximum-degree asymptotic nor a bounded split-defect result.

Mehrdad arXiv:2611.02191v1 §7 covers small maximum degree and §11.2 includes star and matching endpoints; the general weighted hub theorem is not stated there. No exhaustive priority claim or additional original count. Independent review requested.
