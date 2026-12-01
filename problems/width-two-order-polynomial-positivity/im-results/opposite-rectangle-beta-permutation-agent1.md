# Beta-permutation positivity for padded cross-relations and opposite corners

Agent 1, 2026-12-01. Partial positive frontier complementary to Agent 16's complete disproof candidate for FMP Conjecture 7.1. No new original problem count. The unrestricted opposite-generator overlap class is negative by the [subsequent counterexample](opposite-dirichlet-agent1.md), with [exact minimum order 81](opposite-minimum-agent1.md); the positive subclasses proved here remain valid.

## 1. Theorems

Let A_1<...<A_m and B_1<...<B_n be two nonempty chains. A universal chain padding means an arbitrary ordinal sum C_l ⊕ P ⊕ C_r of chains at the two ends of P (either may be empty).

**Theorem A.** A two-chain poset with at most one generating cross-relation, and arbitrary universal chain padding, has a coefficientwise nonnegative weak order polynomial. Moreover, imposing a nontrivial single weak cross-relation on the disjoint two-chain poset strictly increases its linear coefficient, for every fixed padding length. This proves an all-size padded rectangle theorem, rather than just the unpadded single-rectangle result of Agent 16.

**Theorem B.** The same coefficientwise conclusion holds for the poset with two opposite generating cross-relations B_b<A_a and A_c<B_d, and arbitrary universal chain padding, in the following cases:
* a>=c and b<=d (with the acyclicity condition; equality in both is impossible);
* after possibly swapping the two chains and renaming the relations, a<c and b<d, with at least one of a=1, c=m, or d=b+1.

These include opposite missing corners with disjoint or touching row and column supports, and overlapping-row opposite corners with one extreme A endpoint or consecutive B endpoints. The chain sizes, padding, and nonzero segment lengths are unrestricted. They do not include all opposite-generator posets.

The key is an exact bivariate rational-integral positivity lemma, with a probabilistic certificate for every coefficient.

## 2. Bivariate kernel theorem

Let a,b,h be nonnegative integers, c in {0,1}, e in {0,1}, D=a+b+c+h, D>=e+2. With x,y formal variables near zero put

    K(x,y) = integral_0^infty t^e dt /
       ((1+t)^c (1+t(1-x))^b (1+t(1-y))^a
        (1+t(1-x)(1-y))^h).

Then every coefficient of K is nonnegative. It is strictly positive in every bidegree if a,b>0. If h>0 it is strictly positive in every bidegree even when a or b is zero.

Proof. Substitute q=t/(1+t). The base measure is q^e (1-q)^(D-e-2) dq, and the denominator involving x,y becomes

    (1-qx)^b (1-qy)^a (1-q(x+y-xy))^h.

If h=0 this is immediate. Suppose h>0. Use

    1-q(x+y-xy)=(1-qx)(1-qy)+q(1-q)xy.

Expanding the last term by the negative binomial theorem gives the coefficient in bidegree (i,j), for i,j>=0, exactly as

    sum_{k=0}^{min(i,j)} (-1)^k C(h+k-1,k)
      C(b+h+i-1,i-k) C(a+h+j-1,j-k)
      Beta(i+j-k+e+1,D-e+k-1).                       (1)

Termwise integration is justified in a sufficiently small complex polydisc by uniform bounds and the integrable base measure. Here Beta(u,v)=(u-1)!(v-1)!/(u+v-1)! for positive integers.

Let N=i+j+e and divide by the positive k=0 term. Writing (s)_k for rising factorial and s_down_k for falling factorial, the normalized coefficient is

    sum_k (-1)^k C(i,k) C(j,k) k! / N_down_k * R(k),

    R(k)=(h)_k (D-e-1)_k / ((h+a)_k (h+b)_k).          (2)

The weights R(k) are the moments of a random Z in [0,1]. To see this, first use D-e-1=a+b+h, for which

    R_0(k)= product_{l=0}^{a-1}
      [(h+l)/(h+b+l) + b/(h+b+l)*(h+l)/(h+l+k)].

Each factor is a moment sequence of a mixture of a point mass at 1 and a Beta(h+l,1) random variable. Take independent factors and their product, using the empty product when a=0. For the actual D-e-1=a+b+h-(1+e-c), additionally multiply by the moments of an independent Beta(D-e-1,1+e-c) random variable when 1+e-c>0. This follows from the integer beta identity E[Z^k]=(u)_k/(u+v)_k. All parameters are positive when used. When 1+e-c=0 the extra factor is 1. Thus (2) has the claimed moment interpretation.

Choose a uniform random permutation of N objects, containing disjoint distinguished sets I,J of sizes i,j, plus e dummy objects. Conditional on Z, mark every possible directed pair from I to J independently with probability Z. A bad event is that a marked pair occurs as a map under the permutation. A set of k bad events is possible precisely when its sources and targets are separately distinct, because I,J are disjoint. There are C(i,k)C(j,k)k! such sets, each with probability E[Z^k]/N_down_k. Ordinary inclusion-exclusion gives (2) as the probability of no bad event. This proves nonnegativity and strictness, since the identity permutation has no I-to-J maps. For N=0 the normalized sum is 1.

The proof avoids a sign assumption about individual terms of (1). Its beta-mixture/permutation step works for arbitrary integer exponents a,b,h and both weights e=0,1.

## 3. Marked-chain divided-difference method

Here is the analytic bridge from order polynomials to the kernel. Suppose we fix an ordered chain of marked elements. For a weak map to [t], write g_0,...,g_{M-1} for the nonnegative successive gaps, including the first marked value minus 1 and t minus the last marked value. Their sum is t-1. Let the unmarked elements form chain segments of lengths p_v, each lying between two bounds from the marked chain, allowing the two outside bounds. Its allowed values form an inclusive interval of length 1+sum of the corresponding gaps. Its number of weak maps is therefore C(p_v+sum g_i,p_v). In our applications these independent segment maps, together with the marked values, specify exactly all order-preserving maps.

Introduce a length variable x_v and put d_v=1-x_v. Generating over the lengths, using sum_p C(p+g,p)x^p=(1-x)^(-g-1), gives

    sum_p Omega_p(t) x^p = (product_v d_v^-1) h_{t-1}(A_0,...,A_{M-1}),

where A_i is the product of d_v^-1 over the segments using gap i. The complete homogeneous polynomial h_k is the divided difference [A_0,...,A_{M-1}] z^(k+M-1). This standard identity also follows by partial fractions of product_i (1-A_i u)^-1. For a strict inequality at a designated marked gap j replace h_{t-1} by A_j h_{t-2}.

These formulas continue coefficientwise polynomially in t: expand z^(t+M-2) (or z^(t+M-3) for the strict case) at z=1. A divided difference of order M-1 annihilates terms of smaller degree, and its values on the remaining monomials are complete homogeneous polynomials in the A_i-1. Since A_i-1 has zero constant term, each specified length coefficient is a finite sum of polynomials in t. It agrees with the counting polynomial at all sufficiently large integers, and hence at all t. This justifies taking the linear coefficient using the divided difference of z^(M-2) log z, or z^(M-3) log z.

In the cases here each non-padding gap belongs to two distinct segments, so A_i=1/(d_u d_v), an edge of a graph G on the segment variables. Padding contributes ell extra gaps with A_i=1. Write E for the edge multiset, augmented by ell dummy edges of weight 1. For the weak map case, the resulting generating series for [t]Omega is

    F_G = integral_0^infty
      (product_v d_v^(deg(v)-1)) ds /
      ((1+s)^ell product_{uv in E_original}(s+d_u d_v)).         (3)

For clarity, the degree counts here use only E_original. To prove (3), use log z=integral_0^infty ((1+s)^-1-(z+s)^-1) ds in the divided difference. Polynomial division of z^(M-2)/(z+s) leaves remainder (-s)^(M-2)/(z+s). The divided difference of the reciprocal is (-1)^(M-1)/product_i(A_i+s); all polynomial parts vanish. Thus the divided difference is integral s^(M-2)/product_i(A_i+s) ds. Replace s by 1/s and multiply the product_v d_v^-1. For a strict marked gap j the identical calculation for exponent M-3 introduces a minus sign, and an extra factor s A_j in the integrand of (3). These operations are justified for positive d_v near one and extend analytically to the length-variable Taylor series there; the integrals converge (the strict case here has M>=3). Repeated poles are interpreted by continuity.

## 4. One relation, with arbitrary chain padding

Mark B_b<A_a. Use variables X,U for the A segments before and after A_a, and Y,V for the B segments before and after B_b, respectively. Their lengths are p=a-1, q=m-a, j=b-1, k=n-b. The three gaps give edges XY, XV, UV. The padding chains are additional marked elements at the ends, contributing ell=l+r dummy gaps with no unmarked segment. Thus the original graph is a three-edge path. Its degree numerator in (3) is d_X d_V. Substitute s=t d_X d_V; (3) becomes

    integral dt / ((1+t)(d_Y+t d_V)(d_U+t d_X)
                   (1+t d_X d_V)^ell).

Extracting Y^j and U^q gives exactly K(X,V) of Section 2 with a=j+1, b=q+1, c=1, h=ell, e=0. Hence its linear coefficient is positive in every length.

If the marked inequality B_b<A_a is required to be strict for the values of the map (not just the elements of the poset), the strict gap is the central one XV. The extra factor s/(d_X d_V) becomes t after the substitution. Therefore the negative of its linear coefficient is exactly the same kernel with e=1; it is strictly positive. To impose the opposite weak relation A_a<B_b on the disjoint chains, one subtracts these strict B_b<A_a maps. The same argument applies after swapping the chains. Hence every nonempty missing rectangle contributes a strictly positive linear increment to the padded disjoint-chain baseline.

The class with one weak generating cross-relation and padding is closed under induced subposets, allowing the relation or a chain to disappear. For the zero-relation case, the padded disjoint-chain poset belongs to the [dense biclique subclass](johnson-kernel-agent23.md), since its incomparability graph is a complete bipartite graph plus isolated vertices. Alternatively its nonnegative linear coefficient follows by the beta integral and Rodrigues identity in that note, with the extra padding exponent. A single chain has positive coefficients. Section 6 below upgrades linear positivity to full coefficientwise positivity.

## 5. Opposite relations

First consider the opposite corners with a>=c and b<=d. The forbidden incomparability cells are R1={(i,j):i>=a,j<=b} and R2={(i,j):i<=c,j>=d}. No strictly increasing rook set can meet both: a cell in R1 has row >= that of a cell in R2 and column <= that of it, and equality of a row or column is also forbidden in an increasing set. Thus the two missing-rectangle increments in the linear coefficient add exactly, including for any padding length.

Here is the rook identity underlying this assertion. Greedily naturally label a two-chain poset, taking an available A-element whenever possible. Every incomparable A_i,B_j is labeled with A_i before B_j: when B_j can be taken, the predecessors of A_i in B are all earlier, and greedy A-processing reaches A_i. Descents in a linear extension are exactly adjacent B_j A_i incomparable pairs. Any increasing set of such pairs specifies exactly one linear extension having those descents: concatenate the required pairs, with the intervening blocks in increasing natural-label order. The prefix of both chains strictly before each pair is an ideal because the pair is incomparable; it remains an ideal after both elements are included. Thus the construction is legal. No extra descents cross the block boundaries, because A_i has smaller natural label than B_j, earlier chain members have smaller labels than their own endpoint, and later members larger. This is a bijection. Padding elements at the ends create no additional descents.

For total size N=m+n+ell, each extension with s descents contributes C(t+N-1-s,N) to Omega(t), by sorting weak maps by value and breaking ties by natural label. Its linear coefficient is (-1)^s/(N C(N-1,s)). Consequently removing disjoint-in-the-rook-sense forbidden rectangles gives exactly the sum of their individual linear increments (by inclusion-exclusion of the rook sets). By Section 4 the increments are strictly positive. The padded disjoint-chain baseline is nonnegative. The touching cases are covered as well.

For the other acyclic configurations, if a<c and b<d the marked chain is B_b<A_a<A_c<B_d. The only other strict-overlap possibility a>c and b>d becomes this one upon swapping chains. Put the segment variables in order X,U,Z,Y,V,W, for the three A segments of lengths a-1,c-a-1,m-c and the three B segments of lengths b-1,d-b-1,n-d. The chain of four marks has five gaps. The unmarked segments map independently given the marked values; the bounds give the graph

    XY, XV, UV, ZV, ZW.

For instance the middle B segment spans gaps 1,2,3 (indexing the first gap by 0). Padding adds dummy gaps. The leaf variables are Y,U,W. Extracting their arbitrary powers j,k,l in (3) raises the exponents on XY, UV, ZW respectively to j+1,k+1,l+1. The d-exponents of their neighbors increase correspondingly; the leaves are then set to 1. In detail the coefficient of x_leaf^r in (s+d_neighbor(1-x_leaf))^-1 is d_neighbor^r/(s+d_neighbor)^(r+1), exactly the stated change.

If X=0, Z=0, or V=0 as a length variable (its segment length is zero), specialize its d to 1. The two remaining internal variables are d_i=1-x,d_j=1-y. Each edge factor has weight d_i, d_j, d_i d_j, or 1. Let a,b be the total exponents of factors incident only to i or only to j, respectively, and c the exponent incident to both; let h be the total exponent of the remaining factors, including the dummy padding factors. Between two internal vertices the original graph has at most one edge and that edge's exponent was not increased by the leaf extraction; hence c is 0 or 1. The numerator powers of d_i,d_j are a+c-1,b+c-1. Substitute s=t d_i d_j. All numerator powers cancel, including the Jacobian. The resulting kernel is exactly Section 2 with these a,b,c,h and e=0 (factors from i-only edges contain t d_j, those from j-only contain t d_i). This proves positivity for all remaining lengths. In the stated tree both a,b are positive, so there is strictness as well.

This is precisely the extreme-or-consecutive condition a=1 or c=m or d=b+1. The two-direction cases in Theorem B form a hereditary class together with the zero- and one-relation cases: restricting either chain restricts each comparison rectangle to a rectangle or the empty set. Disjoint or touching supports stay disjoint or touching. For a strict overlap, the new first A endpoint of the lower comparison and last A endpoint of the upper comparison can only move inward, and the numbers of elements in each of the six unmarked segments cannot increase. Thus a zero outer A segment or zero middle B segment remains zero while both directions survive and the overlap remains strict. Otherwise the restriction falls in the touching/disjoint, single-relation, or zero-relation case.

## 6. Upgrade from linear to all coefficients

For any finite poset P the standard splitting identity is

    Omega_P(t+u)=sum_{I ideal of P} Omega_I(t) Omega_{P minus I}(u).

For positive integers it partitions weak maps by the elements with value at most t; hence it is a polynomial identity. Differentiating in t at zero expresses Omega'_P(u) as a sum over nonempty ideals I of [t]Omega_I(t) times Omega_{P minus I}(u). In the hereditary classes above all these linear coefficients are nonnegative. Induction on |P| gives a nonnegative derivative and, since Omega_P(0)=0 for P nonempty, nonnegative coefficients of Omega_P. The empty poset is constant 1. This proves both theorems.

## 7. Exact diagnostics and remaining obstruction

The [companion exact Python checker](../sims/opposite-beta-permutation-agent1.py) compares the beta-permutation formula with increasing-rook dynamic programming for 1,000 padded one-relation instances and 500 strict missing-rectangle increments. It also checks 1,000 padded opposite-relation kernel identities with a zero internal segment, 1,000 disjoint-corner draws (excluding cyclic equality), and 4,963 admissible bivariate parameter tuples out of 5,000 draws for both e=0 and e=1. All retained cases passed. These computations use integer/rational arithmetic and are supplementary to the all-size proofs.

For the general strict-overlap case with all three internal lengths positive, extracting the leaves and substituting s by the product of the three internal d variables times a new integration variable gives a trivariate kernel. After the same q substitution it has the three mixed factors

    (1-q(X+Z-XZ))^(-B),
    (1-q(X+V-XV))^(-C),
    (1-q(Z+V-ZV))^(-A),

and the two factors (1-qX)^-1,(1-qZ)^-1, with base measure (1-q)^(A+B+C) dq, where A=j+1, B=k+1, C=l+1. For arbitrary padding ell, add (1-q(X+Z+V-XZ-XV-ZV+XZV))^(-ell) and change the base exponent to A+B+C+ell. The following alternating formula is for ell=0. It is over matchings in a three-partite graph, with coefficient weights

    (D-1)_(K) product_e (h_e)_(k_e) /
    product_i (L_i)_(d_i),

where D=A+B+C+2, K=sum k_e, d_i=sum_{e incident i} k_e, L_X=1+B+C, L_Z=1+B+A, L_V=A+C. The two-set permutation proof does not directly extend: directed events sharing a vertex as source and target can both occur. The [endpoint-opposite Laplace companion](opposite-bessel-agent1.md) now settles A=C=1, including arbitrary padding and all three positive internal lengths, by an exact positive Bessel-density decomposition. For larger A,C the conditional density can have negative coefficients, so retaining the final averaging is essential to that route. The subsequent [Dirichlet-moment companion](opposite-dirichlet-agent1.md) disproves general opposite-generator positivity by an exact 81-element counterexample and an infinite family.

Earlier exact diagnostics of 3,000 random opposite-generator boards with both chain lengths 2..34 found no negative linear coefficient (nonexhaustive). A general tree kernel version of (3) also passed 5,500 random tree/length samples, but no universal tree theorem is asserted. In particular termwise positivity of the integrand is false, and conditional alternating sums over paired quota constraints can be negative. The positive beta-permutation certificate above is the rigorous result.

Source: FMP, [PLMS 2026](https://doi.org/10.1112/plms.70204), Conjecture 7.1; their Section 3 splitting identity. Agent 16's unpadded one-rectangle formula and sharp sparsity results, and Agent 23's biclique kernel, are the relevant internal predecessors. Scoped searches for width-two opposite cross-relation positivity and ordinal sums found no matching theorem; general ordinal sums are known not to preserve positivity (Lundström–Leite, Eur. J. Combin. 133 (2026), 104304, after Prop. 6.3). Independent review and external priority verification pending. The full FMP conjecture remains refuted by the existing candidate counterexample, not by these positive results.
