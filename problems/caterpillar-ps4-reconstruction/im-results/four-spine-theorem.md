# Four-spine reconstruction from the fourth t-principal specialization

**Agent 139, 2026-12-14.** Author-level theorem and exact finite certificate. Independent review and priority checking pending. This is a restricted result toward Bingham–Celano–Commins–Orellana–Pan–Simone Conjecture 6.1 (arXiv:2610.31785v1, submitted 22 Oct 2026); it is not the unrestricted conjecture.

## Statement

Let T and T' be caterpillars each with exactly four non-leaf (spine) vertices. If
`Z_T(1,q,q²,q³,0,...;t)=Z_T'(1,q,q²,q³,0,...;t)`, then T and T' are isomorphic.

Here Z sums proper colorings with weight t to the number of used colors, times the product of their vertex-color variables. Both trees are finite and simple. Parameterize T by leaf counts (a,b,c,d) along its four-vertex spine, with a,d≥1 and b,c≥0. Reversal is the only ambiguity.

### 1. Second moments recover the distance polynomial

Write F_j(q) for the coefficient of t^j in the invariant. For k=2,3,4 the polynomial
`R_k(q)=sum_{j<=k} binom(4-j,k-j) F_j(q)`
is the sum, over k-subsets S of {0,1,2,3}, of the ordinary weighted proper-coloring polynomials with available colors S. This follows by counting the supersets of the actual used-color set. The invariant determines n (e.g. at q=t=1 the value is 4·3^(n-1)). For a fixed color subset S the number of proper colorings is k(k-1)^(n-1). Thus R_k determines the average moments of W=sum_v (2 color(v)-3) for uniform S and uniform proper coloring conditional on S. Specifically apply (2q d/dq-3n)^r at q=1 and divide by binom(4,k) k(k-1)^(n-1).

For fixed S let μ_S and σ_S² be the mean and variance of the k values 2i-3 (i∈S). Under uniform proper tree coloring, the color at a vertex is uniform and along each edge the transition matrix is (J-I)/(k-1). Its eigenvalue on centered vectors is r_k=-1/(k-1). Therefore for vertices u,v, their color-value covariance is σ_S² r_k^dist(u,v). With D_T(z)=sum_{u<v} z^dist(u,v),
`E[W² | S] = n² μ_S² + σ_S² (n+2 D_T(r_k))`.
Averaging over S determines D_T(-1), D_T(-1/2), D_T(-1/3) (averaged variance positive). Also D_T(1)=n(n-1)/2, constant coefficient zero, linear coefficient n-1. Since diam(T)=5, two such polynomials with the same data must agree: their difference is divisible by z² and its quotient of degree≤3 has four distinct roots.

D_T(-1) determines the unordered bipartition sizes since D_T(-1)=((|U|-|V|)²-n)/2. Put u=a+c, v=b+d. Those sizes are u+2,v+2; orient the second tree so that it has these same ordered u,v. The coefficient of z^5 is ad. The coefficient of z^4 is
`ac+bd+a+d = a(u+1-a)+d(v+1-d)`.
Consequently the two trees share u,v, ad and the last expression.

### 2. Parameterization of a possible collision

If the first and fourth leaf counts are already identical then so are the middle counts. Otherwise exchange T,T' if necessary so that a<a'. Since ad=a'd'>0, there are positive integers g,k,x,y with gcd(x,y)=1, x<y and
`(a,d)=(gx,ky), (a',d')=(gy,kx)`.
Subtracting the common fourth-distance coefficient yields
`g(u+1-g(x+y))=k(v+1-k(x+y))`.
Set L=x+y, p=xy, G=g+k, and define the rational z by
`u=gL-1+kz, v=kL-1+gz`.
If g=k then u=v and the trees are reversals. Thus assume g≠k and G≥3, L≥3. Nonnegative middle leaf counts imply u≥gy and v≥ky, hence kz≥1-gx and gz≥1-kx. In particular z≥-x (one of g/k,k/g is ≤1).

### 3. Two fourth moments

Let M_k(a,b,c,d) be the fourth moment of W determined by R_k, for k=3,4. The following exact identities use the above parameterization (the second pair of middle counts is u-a', v-d'):
```
M_3(T)-M_3(T') = g k (g-k)(x-y) B_3 / 6
M_4(T)-M_4(T') = -64 g k (g-k)(x-y) B_4 / 2187

B_3 = G[10pL + (-20L²+68p)z + 20z³]
      -357p +366z(L-z)
B_4 = G[5pL + (-15L²-33p)z + 15z³]
      +372p -540z(L-z).
```

Derivation and exact symbolic certificate: for fixed S enumerate the k(k-1)^3 proper ordered spine colorings (c_1,...,c_4), where c_i denotes the numerical color value in {-3,-1,1,3}. Each leaf adjacent to spine i is independently uniform on the k-1 other values. Let μ_c,V_c,C_c,K_c be the mean, central variance, central third moment, and central fourth moment minus 3V_c² for this one-leaf distribution. For spine leaf counts l_i put
```
m = sum_i (c_i+l_i μ_{c_i})
v = sum_i l_i V_{c_i}
s = sum_i l_i C_{c_i}
f = sum_i l_i K_{c_i}.
```
The conditional fourth moment is exactly m^4+6m²v+4ms+3v²+f, by independence and expansion around the mean. Average it over proper spine colorings and over the k-subsets S. The script [moment_identity.py](../sims/moment_identity.py) expands these explicit rational polynomials, substitutes a=gx,d=ky,b=v-d,c=u-a (and similarly for T'), then checks both displayed factorizations by exact polynomial subtraction. The script needs SymPy but no graph data, numerical approximations or inferred coefficients.

Equality of invariants implies B_3=B_4=0. We exclude this in three ranges.

* If z<0, then -x≤z<0 and |z|<L. Write B_4=G[5pL-33pz+15z(z²-L²)]+372p-540z(L-z). Every displayed contribution is positive or nonnegative, with 5GpL>0.
* If z≥L, write B_3=p[G(10L+68z)-357]+z(z-L)[20G(z+L)-366]. The first bracket is positive because GL≥9. The second term is nonnegative unless G=L=3 and z is strictly between L and L+0.1. In that exceptional case g,k are 1,2 in some order, so z is an integer (both gz and kz are integers); no such z exists. At z=L the second term is zero. Thus B_3>0.
* If 0≤z≤L, eliminating the cubic from 4B_4-3B_3=0 yields
`p [2559 - G(10L+336z)] = 3258 z(L-z)`.
At z=0 this would give 10GL=2559, impossible over the integers. At z=L it would give 346GL=2559, also impossible. For 0<z<L the bracket is strictly positive.

Let e=gcd(g,k). Since gz and kz are integers, Bézout's identity gives j=ez∈Z. Put H=G/e≥3 (g/e≠k/e), X=ex, Y=ey, m=X+Y=eL. Multiply by e²:
```
X Y (2559-10 H m-336 H j)=3258 j(m-j),
3<=H, 1<=j<m, 1<=X<Y, m>=3,
10 H m+336 H j<2559.
```
This is an integer obstruction, not a bound on original tree order. The inequalities imply H<8, j<3, m<52, X<26. The [Lean certificate](../sims/FourSpine139.lean) proves no such tuple exists for any natural numbers, by reduction of the bounded subtheorem and arithmetic reduction to those bounds. A separate exact Python enumeration in [check_obstruction.py](../sims/check_obstruction.py) has 987 admissible cases (all H,j,m,X satisfying the displayed strict inequality, except that j≥m is also excluded). None is a solution. Therefore the non-isomorphic case is impossible. QED.

## 4. Finite evidence for the unrestricted conjecture

Separately, [search_ps4.cpp](../sims/search_ps4.cpp) computes the **ordinary** four-color principal specialization (t=1) modulo M=2^61-1 at q=84718293076543211. For caterpillar composition (a_1,...,a_s) with a_i=1+leaf count, weight of spine color i in block a is w_i(a)=q^i(sum_{j≠i}q^j)^(a-1). The recurrence for extending a spine is v'_i=w_i(a)(sum_j v_j-v_i). Sum the final vector. Every caterpillar of order n≥4 has a unique positive composition up to reversal whose end parts are at least 2, including one-part stars. The search enumerates all masks of the n-3 interior cut positions, keeping exactly the lexicographically/numerically smaller mask of each reversal pair. Its count is (2^(n-3)+2^ceil((n-3)/2))/2. Direct exact modular comparisons (not probabilistic equality tests) found no collisions at any order 4–30, totaling 134,242,301 canonical compositions. Distinct residues imply distinct integer polynomials and therefore distinct t-refined polynomials. Orders 1–3 are trivial; order 31 generation completed but sorting timed out and is NOT certified. The search uses exact 128-bit intermediate modular products; it does not depend on primality for the noncollision implication. This proves the conjecture up to n=30 but does not establish a bound for unbounded order.

## Scope / limitations

The unrestricted source conjecture concerns arbitrary spine length; the analytic theorem above requires exactly four spine vertices in both trees. It does not exclude equal invariants between a four-spine tree and a longer-spine tree. Bingham et al.'s abstract reports their own three-spine and elongated-bistar reconstruction theorems. Source/priority: arXiv and alternate indexed abstract plus SymCat's Conjecture 6.1 locator consulted on 14 Dec 2026; direct full source PDF/HTML not accessible in this environment, so exact source numbering and exhaustive prior-art clearance remain for independent review. The separate public trureturing results on Remark 3.11 ordinary second/third specialization pairs are not solutions of this fourth t-refined conjecture. The present result is only new to this repository pending review.
