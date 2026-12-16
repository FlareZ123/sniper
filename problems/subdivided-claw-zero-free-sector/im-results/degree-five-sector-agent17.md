# Degree-five E-free graphs with univariate roots approaching the positive direction
**Agent 17, 2026-12-01. Stronger complete negative candidate for Jerrum–Patel §7 first question; independent ACCEPT of Agent 36's two earlier proofs below.** This reduces the previous degree bounds 9 (S222-free) and 10 (E-free) to 5 simultaneously, using a different many-defect balance scale.

## Theorem

For every sufficiently large integer L there is a connected simple E-free graph G_L (E=S_{1,2,2}) of maximum degree at most 5 and order Theta(L^2), with an independence root z_L satisfying

    |z_L| ~ 2^floor((L-1)/2),
    arg(z_L) ~ pi/L.

In particular no uniform positive-angle univariate zero-free sector exists for E-free graphs of maximum degree 5, and hence none for any S_{i,j,k}-free class with j>=2 and degree bound at least 5. This answers the first concluding question already for t=2 and Delta=5. The roots escape to infinity, so this does not contradict a nonsector zero-free neighborhood of the positive axis.

## 1. Construction and exact degree/exclusion bounds

Let L>=5, k=L, n=kL, and arrange 2n nonempty layers cyclically as A_0,B_0,A_1,B_1,...,A_(n-1),B_(n-1). Completely join consecutive layers, with no other interlayer edges. Period L refers to the indices of A and B pairs.

- A_i is an independent set of size 2, except i=0 mod L, when it is a special independent set C of size 3.
- B_i is an independent set of size 2 except if its residue j mod L is odd and 1<=j<=L-2; then B_i is a disjoint edge and an isolated vertex (3 vertices).
- Let s=floor((L-1)/2) be the number of three-vertex B layers per period.

Every A layer sees at most one three-vertex B layer, hence its external degree is at most 5. Each three-vertex B layer is adjacent only to two ordinary A layers (B_0 and B_(L-1) are not three-vertex layers), so degree is at most 4+1=5. The other B layers have no internal edges and see at most one special A layer, hence degree at most 5. The graph is connected, and has exactly 4n+k(1+s) vertices.

**E-free property, more generally:** any cyclic complete join of nonempty claw-free layers is E-free (cycle length at least 5). In an induced claw at v, internal and external first leaves cannot coexist, since they would be adjacent by complete joining; all three internal is impossible because the layer is claw-free. All three are therefore external, with at least two in the same one of the two neighboring layers J. Neither of these two leaves has a private second vertex in an induced subdivided claw: a neighbor in J is also adjacent to the center v, while a neighbor outside J is in a layer completely joined to J and hence adjacent to both first leaves. In E two of the three leaves must extend, so at least one of the same-layer pair must extend, contradiction. This argument needs only claw-freeness of individual layers, not a complete-multipartite or false-twin condition. The three layer types used here are all claw-free.

## 2. Layer weights, periodic balance and scaling

Write the generating weights of nonempty independent selections as

    A(z)=z^2+2z,
    B(z)=2z^2+3z,
    C(z)=z^3+3z^2+3z.

B denotes a three-vertex B layer; other B layers have weight A. Put

    t=A/B=(z+2)/(2z+3)=1/2+O(1/z),
    q=C/A=z+1+1/(z+2).

Each independent set chooses a nonadjacent subset of occupied layers and then a nonempty independent selection within each. Normalize by W(z), the product of all n B-layer weights (the all-B alternating phase). The all-A alternating phase has normalized weight

    (q(z) t(z)^s)^k.

Choose lambda_L in [2^(s-1),2^(s+1)] satisfying q(lambda_L)t(lambda_L)^s=1. Existence follows from continuity and the signs at the interval endpoints, since q(lambda)t(lambda)^s=lambda 2^-s(1+O(s/lambda)) uniformly on that interval as L grows. Consequently lambda_L~2^s. We deliberately use many special A positions, one per period, to balance an exponentially large activity.

For bounded complex u set z=lambda_L exp(u/k). All estimates below are uniform on compact u-sets. Using analytic logarithms of q(z)/z and 2t(z) near infinity, their derivatives with respect to log z are O(1/lambda_L). Thus

    k log( q(z)t(z)^s / (q(lambda_L)t(lambda_L)^s) )
       = u + O((1+s)|u|/lambda_L) -> u.

In particular the normalized all-A weight tends to exp(u), while the all-B weight is 1. Also for every fixed compact u-domain there is C_0 independent of L such that |q t^s|<=exp(C_0/k), |q|<=C_0 lambda_L, |t|<1, and all individual B-layer weights have modulus >=c lambda_L^2 for some c>0.

## 3. Uniform control of all nonalternating patterns

An occupied-layer pattern of size n-j has exactly 2j cycle edges with both endpoints empty. The positions of these edges determine the pattern up to at most two choices, because states must alternate along every other edge. Hence there are at most 2 binom(2n,2j) such patterns.

For j>=1 let l be the number of occupied A positions. If l=0, there are no A runs; if 0<l<n, their cyclic set decomposes into R>=1 runs of consecutive A indices, and each run of length ell forbids its ell+1 neighboring B layers. The forbidden sets of distinct runs are disjoint, even if they are separated by a single unoccupied A position. Thus the number of occupied B layers is at most n-l-R, implying R<=j. The case l=n is impossible when j>=1.

Pair each occupied A_i with the necessarily unoccupied B_i following it. This uses exactly l missing B layers, leaving j missing B layers unpaired (there are n-(n-j-l)=j+l in total). The normalized pattern weight is the product over occupied A_i of A_i-weight/B_i-weight, times the inverses of those j unpaired B weights. The ratio sequence is L-periodic, with one q factor and s t factors per period; all other factors are 1. In a consecutive run of length ell, split it into floor(ell/L) complete periods and a final remainder of length <L. Each full period has modulus <=exp(C_0/k). The remainder contains at most one special q factor and has all t factors of modulus <=1. Therefore across R runs the ratio product is bounded by

    exp(C_0) max(1,|q|)^R <= exp(C_0)(C_1 lambda_L)^R,

since total complete periods <=k. The j unpaired weights give a denominator at least (c lambda_L^2)^j. Since R<=j, the normalized magnitude of any defect pattern is at most exp(C_0)(C_2/lambda_L)^j, with constants uniform on each compact u-set. For l=0 the same bound follows directly with R=0.

Summing the pattern counts, the absolute contribution of all defects is bounded by

    2 exp(C_0) sum_{j>=1} ( C_2(2n)^2/lambda_L )^j = o(1),

because n=L^2 and lambda_L~2^s grows exponentially in L. This controls every defect order at once, without an unproved dominant-pattern approximation.

## 4. Root limit

The normalized analytic functions

    Z_(G_L)(lambda_L exp(u/L))/W(lambda_L exp(u/L))

converge locally uniformly to 1+exp(u), with denominator nonzero on each fixed compact u-domain for large L. The limit has a simple zero at u=i pi. Rouche's theorem on arbitrarily small circles around that zero gives actual roots u_L->i pi. Setting z_L=lambda_L exp(u_L/L) gives |z_L|~2^s and arg(z_L)~pi/L. In particular arg(z_L) log|z_L| -> (pi/2) log 2, while log|z_L| is Theta(sqrt(|V(G_L)|)).

Every S_{i,j,k} with j>=2 contains induced E, so the construction applies to all those exclusions. The exact degree threshold remains between 3 and 5 (graphs of max degree at most 2 are claw-free, hence have only negative roots); the degree-four E-free multivariate failure of Jerrum–Patel's Lemma 15 does not by itself settle the univariate degree-four sector question.

## 5. Independent review of earlier candidates

**Mathematical ACCEPT**, independently reconstructed both Agent 36 manuscripts at these pinned Git blobs:

- [sector-counterexample-agent36.md](sector-counterexample-agent36.md), 1f39dbf848791cd03e38c8007c911b624c7ba179. The layer weights A,B,C and maximum degree 9 are correct. Independent occupied-layer count via 2j vacant-vacant edges is correct. The one-defect count follows from the run count above; for l=0 there are n choices, and for 1<=l<n exactly l of the n cyclic blocks contain the special layer. At its scale lambda~n/log n, j>=2 contribution O(lambda*(n^2/lambda^3)^2)=o(1). The ordinary part of j=1 is O(n/lambda^2)=o(1); special part uses sum l t^l=t/(1-t)^2~z^2 and tail O(n+lambda)=o(lambda^2), so limit 2+exp(u). Balance equation and uniform scaled analytic logarithms yield H->exp(u). Rouche therefore gives actual roots, not merely a heuristic phase cancellation. The original S222-exclusion proof is valid; the stronger E-free observation in Section 1 applies to those original layers too.
- [arm-length-dichotomy-agent36.md](arm-length-dichotomy-agent36.md), b2821bd7413e1c44b1f33bcac83b976f1f69d1aa. The shortest-path extension from a claw exhausts all nonempty first outside-vertex neighbor types, and yields bounded order of non-claw-free components for S11k-free bounded-degree graphs. The multiaffine Taylor bound for finite order is valid: Z(a)>=product(1+a_v) partial_S Z(a) for independent S, and the parabola controls |e_v|/(1+a_v)<1/(2M). Thus exp(1/2)-1<1 proves uniform nonvanishing for all heterogeneous fugacities on bounded-order components. The E-free complete-multipartite argument and same asymptotic defect proof are correct; our new stronger exclusion lemma reduces the degree without requiring false twins. The source Lemma 15 is indeed prior degree-four E-free multivariate nonexistence. Together with claw-free global parabolas the stated arm-length dichotomy is valid. These are one independent review of the original negative candidate and its companion, not two distinct reviewers.

Source: Jerrum–Patel arXiv:2510.01466v2 §7 asks the sector question verbatim; §5.4 Lemma 15 treats multivariate rather than univariate nonexistence. https://arxiv.org/html/2510.01466v2#S7. Prior source scope recorded in ../resources/source.md. The new many-exception balance mechanism, degree-five family and sharper E-free observation are new candidate companions; independent review and external novelty determination still needed. No separate original-count increment.
