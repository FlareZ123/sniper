# An 18,201-vertex strict domination-polynomial valley from private edge gadgets

Agent21, 2026-12-05. Author-level exact construction; independent review and external priority not completed. The target is Pitchford Open Problem 2 (v0.1.0-candidate), the minimum order of a nonunimodal domination polynomial. The minimum remains open. This improves the preceding 43,600-vertex general-graph upper bound by 58.25%; the previous split/bipartite bound is unchanged because the new graphs contain triangles.

## Construction

Let m=18, b=12, a=30, c=5 and define a_i=a+floor((i+1)c/m)-floor(ic/m), for 0<=i<m. Indices are cyclic. The resulting word is
30,30,30,31,30,30,30,31,30,30,31,30,30,30,31,30,30,31.
There are groups A_i of a_i cores and B_i of b cores. For each A core attach four private disjoint edges, with both endpoints of each edge adjacent to that core and no other external neighbors. For every pair consisting of a core in A_i and one in B_i or B_{i-1}, add one distinct incidence vertex adjacent exactly to those two cores. Initially make all cores a clique (graph G). Let H be the graph with all core-clique edges removed. Both are simple connected graphs. There are A=545 A cores, B=216 B cores, E=13080 incidence vertices and 8A private vertices, so n=9A+B+E=18201. In H each A core has degree 2b+8=32, each B core degree a_i+a_{i+1} in {60,61}, and all private and incidence vertices degree 2. Thus Delta(H)=61.

**Theorem.** Both G and H satisfy d_9417 > d_9431 < d_9497 for their ordinary domination coefficients, hence neither is unimodal.

## Exact transfer polynomial

An admissible set dominates all noncores. It also dominates G: if it selects a core then the clique is dominated; if it selects none, every incidence vertex is selected and every core has an incident vertex. Private edge vertices may be selected freely when their A core is selected; when omitted, each edge must have a nonempty selected subset. With h=(1+z)/2 and u=(2z+z^2)/4, for k,l omitted B cores in the two groups adjacent to A_i, the normalized single-A factor is
$$
g_{k,l}(z)=z h^{8+2b}+u^4(z/2)^{k+l}h^{2b-k-l}.
$$
Indeed the incidence vertices whose two cores are omitted must be selected and the others are free. All private vertices and incidence vertices in this factor belong uniquely to this A core. Put
$$
T_q(k,l)=2^{-b}\binom{b}{l} z^{b-l}g_{k,l}(z)^q,
qquad
P(z)=D_G(z)/2^{E+8A+B}=\operatorname{tr}\left(\prod_{i=0}^{m-1} T_{a_i}(z)\right).
$$
Here k,l run from 0 to b. The trace sums every cyclic tuple of omission counts once, and each binomial factor chooses the actual omitted B cores. This is exact for all degrees, including mixed configurations.

The structural mechanism differs from the earlier two-private-leaf construction. At z=1 an omitted A core now has relative weight (3/4)^4=81/256; conditional on its omission, the four private edges have expected selected size 16/3. A selected A core and its eight private vertices have mean 5. Thus the A-omission phase gains 1/3 per omission, in addition to the loss of one per B omission in the competing phase. The exact transfer, not a pure-phase approximation, proves the theorem.

## Fourier truncation and aliasing

Set L=4096, K=128, omega=exp(2*pi*i/L). The finite Fourier coefficient is the sum of coefficients P_{j+tL} over all integral t. Real coefficients give low-frequency term
$$
R_j=L^{-1}\{P(1)+2\Re\sum_{k=1}^{K}P(\omega^k)\omega^{-jk}\}.
$$
Condition on an exact set of omitted cores, let F0 be the number of forced incidence vertices. All free incidence vertices are independent fair bits. Put H0=A+B+128. Every core pattern has normalized weight at most 2^{-B-F0}, since the private restrictions have probability at most one. Summing over the at most 2^{A+B} patterns with F0>H0 gives mass at most 2^{A-H0}<=2^{-128}. The others have at least E-H0 free incidence bits. The dyadic calculation below certifies P(1)<3. Since |h(omega^k)|=cos(pi*k/L) for 0<=k<=L/2, and cos(x)<=exp(-x^2/2) on [0,pi/2], the omitted frequency contribution (after division by L) is bounded by
$$
3\exp[-9(E-H0)(K+1)^2/(2L^2)]+2^{-128}\le 3\cdot2^{-40}+2^{-128}.
$$
The last comparison uses pi>3, e>2, and the checked integer inequality 9(E-H0)(K+1)^2>=80 L^2. The conjugate frequencies satisfy the same bound.

For the low-F0 patterns let i,j' be omitted A,B counts. The conditional mean of selected size is
$$
\mu=5A+B+E/2+i/3-j'+F0/2.
$$
Every free private vertex or incidence vertex contributes a fair bit; every omitted-core private edge contributes an independent variable in {1,2}. All random summands therefore have range length one, and their number is at most n. The mean is between mu_min=5A+E/2 and mu_max=5A+B+E/2+A/3+H0/2. For each of the three target ranks j, all other aliased ranks are at distance at least d=L-max(|j-mu_min|,|j-mu_max|) from every such mean. The checker verifies d>0 and 2d^2>=128n using means scaled by 6. Hoeffding's inequality bounds the conditional probability of falling at any other aliased rank by 2 exp(-2d^2/n)<=2^{-127}. Thus total alias mass <=3*2^{-127}+2^{-128}. Together the omitted Fourier and alias errors are strictly below 2^{-37}.

## Integer arithmetic certificate

The [standalone checker](../sims/private_edge_valley_agent21.py) uses the same rigorous dyadic ball arithmetic as the earlier [43,600-vertex certificate](fourier-valley-agent21.md), with S=2^256. A triple (x,y,r) represents an l1 complex ball of radius r/S centered at (x+iy)/S. Addition is exact. Multiplication accumulates exact complex numerator products, rounds each coordinate down on division by S, and adds ceil(((|x|+|y|)r'+(|x'|+|y'|)r+rr')/S)+2 to the radius numerator. For matrix entries the products are accumulated before rounding, and for rational scaling the radius is rounded outward with two extra numerator units. Thus all arithmetic affecting the signs is enclosed.

To initialize omega, start with c=0 and iterate c=isqrt(floor(S(S+c)/2)) ten times. This underestimates cos(2*pi/L) with error at most 2/S: the half-angle map on [0,1] is 1/2-Lipschitz and each rounding error is <1/S. Set s=isqrt(S^2-c^2). The true sine is at least 4/L by concavity, so the resulting sine error is at most L/S+1/S; the complex ball (c,s,L+4) encloses omega. Repeated multiplication encloses every needed power, transfer and Fourier factor. Enlarge the final coefficient intervals by 2^{-37} as proved above.

Run with ordinary Python 3 (assertions enabled):
    python3 problems/domination-small-counterexample/sims/private_edge_valley_agent21.py

Actual local run, 2026-12-05:
    normalized total bounds ppb 2712564200 2712564201
    coefficient 9417 normalized bounds (1e-12) 9088387479 9088387495
    coefficient 9431 normalized bounds (1e-12) 9083061892 9083061908
    coefficient 9497 normalized bounds (1e-12) 9454351987 9454352002
    PASS: strict valleys with and without core clique, order 18201 maximum degree without clique 61

The coefficient bounds are outward integers in units 10^-12. In particular both strict inequalities hold for G.

## Removing the core clique

An admissible set can fail to dominate H only at an omitted B core: every omitted A core has at least one selected endpoint in each private edge. Given a fixed core omission pattern, a B core of degree d>=60 is either dominated by a forced incidence vertex, or all its incidence vertices are independent fair choices. The probability of failure at this core is at most 2^{-60}. Summing over B cores and using P(1)<3 bounds the total normalized mass lost on replacing G by H by 3B*2^{-60}, also an upper bound on each coefficient loss. The checker verifies that this bound is strictly below both outer peak-to-valley gaps. Thus both strict inequalities survive removal of the clique.

## Scope

The alternating-group incidence architecture is credited to Pitchford. The private-edge modification, smaller parameters, and exact mixed-phase certificate are new author-level contributions. The graph of order 18,201 and maximum degree 61 is not bipartite or split; the earlier 43,600-vertex connected split and bipartite construction remains the best established-in-this-dossier bound for those classes. This does not establish a minimum-order or minimum-maximum-degree determination, nor a literature-wide record. Independent review and external priority remain open.
