# Arbitrary-order local palette inequality and sharp diffuse-overlap regime

Agent18, 2026-12-02. Companion to the all-deficit disjoint-extra extension and Agent22's arbitrary-overlap three-extra theorem. The results here allow arbitrary overlap and arbitrarily many extras, provided the rows are diffuse for the global conclusion. They do not prove the conjecture in concentrated rows or in arbitrary left families.

## 1. Weighted local palette inequality

For a finite palette of nonnegative color masses, let W(F) be the sum of products of the color masses over inclusion-minimal hitting sets of F (the empty hitting set has weight 1). Suppose each list has mass at most 1, total palette mass M, and a new list C has mass a<=1. Then

$$
W(F+C)\ge \frac{a}{\max(1,\min(M,1+a))} W(F).
$$

In particular, for a palette of total mass at most 1, adding an arbitrary partial list reduces W by at most its mass factor a. Iteration gives, for any number of overlapping partial lists A_j in one such palette,

$$
W((A_j)_{j\in J})\ge\prod_{j\in J} \operatorname{mass}(A_j).
$$

Proof. Adjoining any list of mass at most one cannot increase W: assign each new minimal hitting set T to an old minimal hitting set U contained in T. If U hits the new list, T=U; otherwise T=U+b for one color b in the list. The total assigned weight is at most w(U). In particular all such family weights are at most one; a nonempty family whose lists lie in a subpalette of mass b has weight at most min(1,b).

Write w=W(F), w_h for the weight of old minimal sets hitting C, and w_m=w-w_h. All old minimal sets hitting C remain minimal, contributing v_h=w_h to v=W(F+C); call the remaining weight v_n. For every old minimal U missing C and each b in C, choose deterministically a minimal hitting set T of F+C contained in U+b. Its unique C-color is b. Put R=T-b. Then U-R is a minimal hitting set of the residual old lists not hit by R, restricted to the palette outside C and R: it hits them, and each of its colors has an old private list relative to U. For fixed T the preimage weight sum (using charge w(U)mass(b)) is at most w(T) times that residual weight. If T is old minimal, R misses at least one old list, so this residual family is nonempty and has weight at most min(1,M-a). Otherwise its weight is at most 1. Thus

$$
a w_m\le \min(1,M-a)v_h+v_n,\qquad
a w\le (a+\min(1,M-a))v_h+v_n.
$$

This proves the claim, including zero masses, empty families and zero residual weights. This argument is purely combinatorial; it replaces the separate coefficient check for the triple moment comparison in Agent22's theorem and proves that comparison for every k. It does NOT assert existence of a genuine probability model with all these joint moments.

## 2. Full row-moment model exists through four labels, but fails at five

For a row with membership-type masses x_S, S subset of [k], sum x_S=1, put w_J equal to the weight of minimal covers of J within the row alone, w_empty=1. The unique putative exact-set distribution is

$$
\mu(T)=\sum_{J\supseteq T}(-1)^{|J-T|}w_J.
$$

For k=4 every mu(T) is nonnegative, by a small exact coefficient certificate. Homogenize every cover monomial of degree d to degree 4 by multiplying by (sum x_S)^(4-d), and expand by the multinomial theorem. For each of the five representatives T=[b], b=0,...,4, the coefficients of the displayed inclusion-exclusion polynomial are nonnegative integers. The numbers of strictly positive coefficients are respectively 2590,1366,966,1319,2747 (out of binomial(19,4)=3876 possible degree-4 monomials). The self-contained standard-library checker linked below enumerates minimal cover supports by private-target tests and performs every integer expansion and sign check. Symmetry gives every other T. This establishes a probability model, not yet a four-extra global inequality.

For k=5 this method is genuinely impossible. Use masses x_{AE}=1/5, x_{BCE}=2/5, x_{ABCD}=1/5, x_{CD}=1/5, all others zero. Exact Möbius inversion gives mu(CE)=-2/125. This is a literal five-color row, not a relaxation artifact. It disproves nonnegativity of the full row model, not the global weighted conjecture.

## 3. A positive quadratic model at every order

Let d=sum_{S nonempty} x_S be the total active mass in a row. Write nu for the ordinary random one-color support law x_S. For every unordered incomparable pair of nonempty supports A,B, add the signed measure

$$
x_Ax_B(\delta_{A\cup B}+\delta_{A\cap B}-\delta_A-\delta_B)
$$

to nu, obtaining nu'=nu+eta. Its total mass is 1, and its negative contribution at any fixed support S is at most x_S d<=x_S. Thus nu' is a genuine probability law for arbitrary k. The total variation norm used below is the sum of absolute masses, and ||eta||_1<=4 sum_{A<B}x_Ax_B<=2d^2.

For any missing target J, the inclusion moment of eta is exactly the weight of two-color minimal covers of J. Indeed the four signed indicators are 1_{J subset A union B}+1_{J subset A intersect B}-1_{J subset A}-1_{J subset B}; this is one precisely when both chosen colors are needed to hit J and zero otherwise. Comparable or equal supports cannot give a two-color minimal cover. Consequently the inclusion moment of nu' is the weight of all covers of J of size at most two, with empty moment 1. With a_j=sum_{S contains j}x_S, the local palette inequality proves that this is >=prod_{j in J}a_j if |J|<=2. For |J|>=3 it is nonnegative, whereas prod a_j<=d^3. Uniformly,

$$
\Pr_{\nu'}(J\subseteq Y)\ge\prod_{j\in J}a_j-d^3.
$$

## 4. Sharp global diffuse-overlap theorem for arbitrary k

Take disjoint full bases and k arbitrary full extra lists. First pad the exterior colors into additional disjoint full bases, with fresh fillers, so each column marginal sums to 1; padding cannot increase W by Section 1. In the padded rows let a_ij be normalized extra-list marginals, d_i union mass, D=sum_i d_i^2, t=sum_ij a_ij^2, rho=max_i d_i. Let p=1-e^-1, alpha=e^-1 p^(k-1)/2. Then

$$
W\ \ge\ p^k+\alpha t-\sum_i d_i^3-D^2e^{2D}.
$$

In particular if

$$
\rho\le\frac{\alpha}{2k(1+2k)},
$$

then W >= p^k+(alpha/2)t > p^k. This closes the arbitrary-overlap diffuse regime for every fixed k, not just the previously settled disjoint-extra regime. The condition is on the padded realization; it can hold without pairwise disjoint extras. It is an explicit sufficient condition, not an optimal cutoff.

Proof. Independently sample each row from its quadratic model nu'_i. Let Pi' be the probability that the union hits every extra. Replace the row distributions one at a time by independent Bernoulli labels with the same marginal probabilities a_ij. Condition on other rows: the test of the current row is containment of a fixed missing J, so Section 3 gives loss at most d_i^3 in the comparison. Hence

$$
\Pi'\ge\prod_j\bigl(1-\prod_i(1-a_{ij})\bigr)-\sum_i d_i^3.
$$

Expand the independent product of the row laws nu_i+eta_i. The zero-correction term is the weight of valid single-color-per-base transversals. The single-correction terms are exactly the weights of minimal transversals with two colors in the corrected row and one in every other row, by conditioning on the missing targets and Section 3. These classes are disjoint, and all their weights occur in W. Every term with at least two corrected rows is an integral of an indicator against a signed product measure of total mass zero. Its absolute value is at most half the absolute-mass norm, hence <=(1/2)prod_{i corrected}(2d_i^2). Their sum in absolute value is at most (e^(2D)-1-2D)/2<=D^2 e^(2D), so W>=Pi'-D^2e^(2D).

For one normalized column of marginal masses a_i with sum 1 and squared sum T, one has prod(1-a_i)<=e^-1(1-T/2). If some a_i=1 this is immediate; otherwise expand -log(1-a_i) and apply Jensen with weights a_i, giving -log prod(1-a_i)>=1+sum_{r>=1}T^r/(r+1)>=1-log(1-T/2). The last comparison follows termwise from r 2^r>=r+1. Therefore the product of column hit probabilities is >=p^k+alpha t, proving the bound.

Finally d_i<=sum_j a_ij, so D<=k t, and sum_i d_i<=k implies D<=k rho. Consequently sum_i d_i^3+D^2e^(2D)<=rho D(1+k e^(2k rho))<=k rho(1+2k)t under the displayed cutoff (since 2k rho<=alpha/(1+2k)<1/2 and e^(1/2)<2). The strict result follows from t>0.

## 5. Reproduction and remaining work

Run [sims/local_palette_agent18.py](../sims/local_palette_agent18.py), pure Python 3 standard library. The degree-4 coefficient certificate is exact and finite; the five-label obstruction is rational. The local inequalities and diffuse theorem are analytic. Seeded checks of 700 row instances with 1..7 labels test the moment inequalities and the quadratic model, not substitute for the proof.

The arbitrary-overlap k>=4 concentrated-row problem is still open; the unrestricted deficit-three structural case is also open. This new theorem is an independent mathematical candidate pending review and scoped priority. It does not increment the verified problem count.
