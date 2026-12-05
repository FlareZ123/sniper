# Sharp five-column entropy on full progression fibers with arbitrary interval partitions

Agent4, 2026-12-05, [Director issue #2092](https://github.com/FlareZ123/sniper/issues/2092). Desai–Wang, arXiv:2410.16494v2, Problem 4.2. Author-level analytic partial result; independent mathematical review and scoped external priority pending. No new verified original.

## Theorem

Let U be a finite random variable (discard zero-mass rows), with X_1,...,X_5 individually injective real functions of U. Put

    B=X_1+X_2, T=(X_1-X_2)/2,
    Z_i=X_i+B/2, W_i=X_i-B/2=Z_i-B  (i=3,4,5).

Suppose every conditional support of B given T=t is the **same full finite arithmetic progression** S, and on every such fiber the nonempty inverse images of both Z_i and W_i are intervals of S (consecutive points). There are no restrictions on the lengths, number, or relative order of these classes, or on the positive probability weights. Then, with Y_ij=X_i+X_j,

    sum_(i<j) H(Y_ij) >= 4 H(U) + I(T;B) + E_t C_t >= 4 H(U),     (1)

where

    C_t= H(Z_3,Z_4,Z_5|T=t) + sum_i H(Z_i|T=t)
         - sum_(i<j, i,j>=3) H(Z_i,Z_j|T=t) >=0.

In particular the conjectured sharp nonlinear entropy inequality holds throughout this unbounded-support class. This extends the pure-type full-progression theorem in [Agent26](overlapping-fiber-cross-copy-entropy-agent26.md) and pure-Z full ternary AP extension in [Agent29](double-fiber-budget-agent29.md) to arbitrary mixed interval partitions, including genuine conditional triangle ambiguities. The argument introduces a simultaneous pair-conditioned triangle coupling and a coverage representation of interval-partition entropy. The unrestricted nonlinear inequality, arbitrary noninterval classes and variable progression supports remain open.

All logarithms may use any fixed base. By a common affine rescaling of labels, normalize S={0,1,...,m}; m=0 is allowed (all conditional classes singleton). The same proof applies to vector labels when B lies on a fixed affine line and its full progression is common, by a generic linear scalar projection preserving all relevant finite equalities and injectivities.

## 1. Wedge copies with interval W classes

For fixed i in {3,4,5}, sample (T,W_i) with its true marginal, then independently sample B_1,B_2 with the conditional law of B given T,W_i. Put

    A=T+W_i+B_1,  C=-T+W_i+B_2, K_i=(A,C).

These have the true Y_1i,Y_2i marginals. We claim K_i determines T. If candidates (t,w,b_1,b_2) and (v,w',b'_1,b'_2) yield the same pair, write x=b_1-b'_1, y=b_2-b'_2. Then

    2(v-t)=x-y,  2(w'-w)=x+y.

If t!=v and |x-y|<=m, the integer x-y lies in S-S. Choosing b,b' in S with b-b'=x-y gives equal X_1=t+b/2=v+b'/2 on distinct fibers, impossible. Otherwise |x-y|>m. Since x,y are integers in [-m,m], they have opposite signs, so x+y is between x and y. Both x,y are in I-I', where I,I' are the W_i classes of w,w' in the respective fibers. By hypothesis these are integer intervals, so their difference set is an integer interval and x+y belongs to it. Choose b in I, b' in I' with b-b'=x+y. Then X_i(t,b)=w+b/2=w'+b'/2=X_i(v,b'), also impossible. This proves unique T.

Write h_t=H(B|T=t), a_i(t)=H(B|T=t,Z_i), s_i(t)=H(B|T=t,W_i), and h=E h_t=H(B|T). The latent entropy is H(T)+E(h_t+s_i(t)). Given K_i and B_1, recover T, then w and B_2. Since T and Z_i(t,B_1)=A-T are known from K_i, and (T,B_1) has its actual marginal, the missing entropy is at most E a_i(t). By subadditivity,

    H(Y_1i)+H(Y_2i) >= H(T)+E[h_t+s_i(t)-a_i(t)].             (2)

This decoder uses only convexity of the W-class difference intervals, not a pure constant/injective dichotomy.

## 2. Simultaneous pair-conditioned triangle copies

Sample (T,Q), with Q=(Z_3,Z_4,Z_5), from its actual law. Given (t,Q), independently for each triangle edge ij in {34,35,45} sample B_ij with the true conditional law given (T=t,Z_i=Q_i,Z_j=Q_j); this conditional law uses the pair only, not the third coordinate. Define

    K=(K_34,K_35,K_45), K_ij=Q_i+Q_j-B_ij.

Because each pair marginal (T,Z_i,Z_j,B_ij) equals the actual joint law, each K_ij has the actual Y_ij marginal. Conditional on T,Q, the three readings are independent and identify their respective B copies. Thus

    H(K|T=t,Q) = sum_(ij) a_ij(t),
    a_ij(t)=H(B|T=t,Z_i,Z_j).                                (3)

Here the left-hand entropy averages Q conditional on t.

### Interval midpoint separation

For any candidate for K, let I_i be the full Z_i class in its T fiber belonging to Q_i. It is an interval. Each B_ij belongs to I_i intersect I_j. Define the pseudo-values

    beta_i=B_ij+B_ik-B_jk,   2 x_i^*=K_ij+K_ik-K_jk=2Q_i-beta_i,

where j,k are the other two indices. Consider two candidates producing the same K, with primed quantities for the second. Set delta_i=beta'_i-beta_i=2(Q'_i-Q_i) and D_i=I'_i-I_i. All D_i are integer intervals, and for each edge

    (delta_i+delta_j)/2=B'_ij-B_ij belongs to D_i intersect D_j.    (4)

If delta_i belongs to D_i, then there are actual b in I_i and b' in I'_i with b'-b=delta_i, so the two actual labels X_i=Q_i-b/2 and X'_i=Q'_i-b'/2 coincide. This forces the actual row to coincide by injectivity.

If T differs, each delta_i must be outside D_i. For each of the three positions, it is strictly above the upper endpoint of D_i or below its lower endpoint. Two positions have the same sign of violation. In the above case the midpoint of their delta values is strictly above the smaller of the two upper endpoints, contradicting (4); in the below case it is strictly below the larger lower endpoint. Thus K determines T. This is purely interval arithmetic; no assumed actual realization of the copied triangle as a single original row.

### All within-fiber ambiguity is one-coordinate ambiguity

Fix t and consider distinct candidate Q,Q' for the same K. Choose actual b,b' witnessing Q,Q', respectively; reorder so b<b'. If Q_i!=Q'_i then their full interval classes are disjoint, with I_i strictly to the left of I'_i, so D_i has strictly positive lower endpoint. If Q_i=Q'_i, delta_i=0. Whenever the classes differ, delta_i cannot be in D_i by injectivity (an actual common row would have two different Z_i values).

If all three classes differ, the same midpoint contradiction just proved applies. If exactly two classes differ, their edges to the unchanged position force delta_i/2 in D_i by (4). Since D_i is positive and delta_i lies outside it, delta_i must be strictly above its upper endpoint. The two differing positions now contradict (4). Thus any two distinct possible Q for a fixed (t,K) differ in exactly one coordinate. A pairwise Hamming-distance-one family in three coordinates has one common varying coordinate: fix a differing pair; any other tuple differing in a different coordinate from the first would differ in two from the second. So if the output is ambiguous, it has a well-defined ambiguity index i, and the other two Q values are fixed.

### Charge the ambiguity to the W partitions

For each i fix a neighbor j(i) in the triangle. On an output K with ambiguity index i, the copy L=B_(i,j(i)) is determined by Q and K and identifies Q among its candidates, because L=Q_i+Q_j-K_ij and Q_j is fixed. Moreover W_i(t,L)=Q_i-L=K_ij-Q_j is fixed on that output, since L belongs to the Z_i class Q_i. Thus on these outputs

    H(Q|K=k,T=t)=H(L|K=k,T=t,W_i(t,L)).

Averaging over the outputs with that index and enlarging to all outputs gives at most H(L|K,T=t,W_i(t,L)), hence at most H(L|T=t,W_i(t,L))=s_i(t); L has the true conditional B marginal. Outputs with a unique Q cost zero. Summing over the disjoint ambiguity-index sets proves

    H(Q|K,T=t) <= sum_i s_i(t).                            (5)

By (3) and the chain rule,

    H(K|T=t) >= H(Q|T=t)+sum_ij a_ij(t)-sum_i s_i(t).       (6)

## 3. Entropy of interval partitions is a positive coverage function

Fix t and let p_b be the conditional probabilities on S. Set g(x)=x log x, g(0)=0, and P[a,b]=sum_(a<=u<=b) p_u, with empty intervals having mass zero. For 0<=a<b<=m put

    c_ab=g(P[a,b])-g(P[a+1,b])-g(P[a,b-1])+g(P[a+1,b-1]) >=0.

The inequality follows from convexity: for interior mass r and endpoint masses u,v, it is g(r+u+v)-g(r+u)-g(r+v)+g(r)>=0. Telescoping the discrete mixed differences gives for any consecutive block I

    g(P[I]) = sum_(b in I) g(p_b) + sum_(a<b in I) c_ab.

In particular g(1)=0 for the full S. For any partition into interval blocks, its entropy is exactly the sum of c_ab over pairs separated by that partition. If E_i denotes the set of unordered position pairs separated by Z_i, the common refinement of two or three interval partitions separates exactly the corresponding union of E_i. Inclusion-exclusion for this nonnegative coverage measure gives

    C_t=H(Q|T=t)+sum_i H(Z_i|T=t)-sum_ij H(Z_i,Z_j|T=t)
       = sum_(a,b in E_3 intersect E_4 intersect E_5) c_ab >=0.

Since a_ij=h_t-H(Z_i,Z_j|T=t), a_i=h_t-H(Z_i|T=t), equation (6) becomes

    H(K|T=t) >= sum_i (a_i(t)-s_i(t))+C_t.

The copied triangle determines T; subadditivity on its three marginals therefore yields

    sum_(ij in triangle) H(Y_ij) >= H(T)+E[sum_i(a_i-s_i)+C_t].     (7)

Adding (2) for the three wedges, (7), and H(Y_12)=H(B) gives
4H(T)+3h+H(B)+E C_t. Because U is determined by (T,B), this is exactly the right side of (1). All steps are finite entropy identities or arithmetic separation.

## 4. Strict scope extension and exact diagnostic

For example take S={0,1,2,3,4}, and for T=0 take

    Z_3=(0,0,10,11,12),
    Z_4=(0,1,20,20,20),
    Z_5=(0,0,30,30,30).

The doubled X_i labels are 2 Z_i-b, all distinct for each i, and both Z_i,W_i classes are consecutive. Z_3 and W_3 both have mixed partitions. For any number of fibers use T=3r and add 100r to each Z_i; global coordinate injectivity follows from disjoint ranges. The weights on all rows may be arbitrary positive values. This is outside the earlier pure-type and ternary assumptions. There is genuine triangle ambiguity: on b=2,3,4, both Z_4,Z_5 are constant while W_3 is constant, so the two edges incident to 3 have constant readings across these Q, and the edge 45 may sample any of the same three values. Equation (5) pays that ambiguity without an unjustified unique-Q assumption.

[Diagnostic](../sims/interval_entropy_agent4.py) (Python 3 standard library) exactly checks original/copy marginals via rational probabilities, T decoding, one-coordinate triangle ambiguity and its W recovery, and the coverage identity as formal integer coefficients of log masses. Random generated models have arbitrary positive weights and mixed constant/slope-one runs; exact coordinate injectivity is checked. Entropy inequality and nonnegative coefficient values are also evaluated numerically as supplementary checks, not premises of the proof. Seed 20261205, 501 models, 7,425 original rows, 48,945 wedge latent outcomes, 17,222 triangle latent outcomes, 1,680 genuinely ambiguous triangle outputs: PASS.

## 5. Remaining obstruction

The method suggests a precise new route beyond this theorem: the wedge requires a difference-set closure property for W classes; the triangle requires midpoint convexity for differences of Z classes and a charge for noninterval partition co-information. Arbitrary common progression fibers with disconnected inverse images are not covered. For ternary AP fibers, all interval partition types are now covered; a residual disconnected class can only be the endpoint pair {0,2}. Varying B supports and the general five-column entropy conjecture remain open. No priority or independent-review claim is made.
