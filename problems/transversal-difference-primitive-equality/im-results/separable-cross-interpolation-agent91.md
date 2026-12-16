# Sharp cross-difference bounds with one coordinate-separable transversal

Agent 91, 2026-12-07. New analytic companion to Barcau–Paşol–Ţurcaş, [arXiv:2606.27961v1, Conjecture 8.2 and Problem 8.4](https://arxiv.org/html/2606.27961v1#S8). Author-level, independent review and external priority pending; no additional original count. The unrestricted diagonal problem is NOT solved here. Unlike the earlier rank-one perturbation and quadratic results, the other transversal in these theorems is completely arbitrary.

## Statements

Let G = product_i Z/(n_i m_i), H = product_i n_i Z/(n_i m_i), with integers n_i,m_i >= 1. A transversal T has one representative t(x)=(x_i+n_i g_i(x))_i for each x in Q = product_i {0,...,n_i-1}, where g_i(x) is any residue modulo m_i. Set

    M = product_{i:m_i>1}(2 n_i-1) product_{i:m_i=1} n_i.

**Theorem 1 (box cross bound and rigidity, all cyclic orders).** For B = product_i {0,...,n_i-1} and every transversal T, |B-T| >= M, with equality if and only if T is a translate of B.

In particular, for every prime p and every r, if one section of (Z/p²)^r modulo p is an affine residue box (image of B by an invertible linear automorphism and translation), its cross difference with every arbitrary section has at least (2p-1)^r elements, with equality exactly for translates of that box. The assertion extends to mixed primes, unequal exponents and split coordinates under the displayed coordinate decomposition.

**Theorem 2 (arbitrary separable primary section).** Suppose every active nonsplit coordinate (n_i,m_i >= 2) is primary: n_i and m_i are positive powers of the same prime p_i, allowed to vary with i. Let A=product_i A_i, each A_i an arbitrary transversal of Z/(n_i m_i) modulo n_i. Then for every transversal T, |A-T| >= M. Equality holds if and only if T=product_i T_i, each T_i a cyclic transversal satisfying |A_i-T_i|=2n_i-1 on each nonsplit coordinate (split coordinates are automatically full; kernel-only coordinates are singleton). Thus attaining the product lower bound forces the arbitrary section to separate in the same coordinate system.

## 1. General interpolation lemma

Use the field C. Initially omit coordinates n_i=1; they will be restored in Section 5. For each i let U_i=X_i={0,...,n_i-1}. Suppose a set S is the image of the mapping

    (u,x) -> (u, y_1(u_1,x),...,y_r(u_r,x))

where u,x independently range over Q, and each y_i lies in a finite set Y_i. Split coordinates may have Y_i a singleton. For each nonsplit coordinate suppose there is a function chi_i:Y_i -> C and an n_i by n_i matrix C_i indexed by u_i,x_i, invertible over C, such that

    chi_i(y_i(u_i,x)) = C_i(u_i,x_i) a_i(x),    a_i(x) != 0.

Then |S| >= M. Moreover at equality the projection S_i of S onto (u_i,y_i) has size at most 2n_i-1 on every nonsplit coordinate and at most n_i on a split coordinate.

Proof. Pick a linear functional phi_i on C^{U_i} of the form phi_i(h)=sum_u w_i(u)h(u), all weights nonzero and sum of weights zero. For instance use weights 1 except the last -(n_i-1). Let K_i=ker(phi_i), a hyperplane containing the constant function 1, choose a basis of K_i containing 1, and choose e_i with phi_i(e_i)=1. Thus C^{U_i}=K_i direct sum C e_i.

The local basic functions on (u_i,y_i) are the n_i pure u functions given by that basis and e_i. On a nonsplit coordinate add n_i-1 functions

    b_{i,t}(u_i) chi_i(y_i),    1 <= t < n_i,

where the functions b_{i,t} are chosen to satisfy, for every x_i,

    sum_{u_i} w_i(u_i) b_{i,t}(u_i) C_i(u_i,x_i) = 1_{x_i=t}.

They exist by invertibility of C_i and nonzero weights. Take all tensor products of one basic function per coordinate; their count is M. They restrict to functions on S. We show independence by pulling back to (u,x).

For a product of local basic functions define its top set J as the indices with e_i or one of the additional functions, i.e. those not occupied by a basis element of K_i. In the direct-sum expansion of functions of u given by the tensor products of K_i and C e_i, its component indexed by a top set L is zero unless L is a subset of J. At L=J its coefficient (after the product of e_i for i in J is factored out) is the outside tensor product of selected K_i basis elements times

    prod_{i in I} a_i(x) 1_{x_i=t_i},

where I is the subset of J having an additional function instead of e_i. Indeed phi_i extracts the coefficient of e_i, and the interpolation equations give the displayed coefficient. The product of phi_i is valid pointwise at fixed x; no separability of a_i in x is required.

For fixed J the displayed x-functions indexed by I subset of the nonsplit part of J, and by t_i nonzero, are independent. If a linear combination vanishes, first evaluate with every x_i=0 on J, giving the coefficient of I empty. Then induct on support size inside J: for a prescribed I and nonzero values t_i, evaluate with those x_i=t_i, all other x_j=0 on J, and arbitrary fixed outside x. Terms with I' not contained in I vanish, terms with proper subsets have already vanished, and the one surviving equal-support term has the nonzero multiplier prod a_i(x). Its coefficient is zero. This proves independence. The outside K_i tensor basis is independent too.

Now any nonzero relation among product functions would contain a nonzero term whose top set J is inclusion-maximal among its terms. Project the pullback relation onto the component J in the direct sum: only terms with this same top set can contribute. By the independence just proved all their coefficients vanish, a contradiction. Thus all M functions are independent on S, so |S| >= M.

For equality, those M functions form a basis of all C-valued functions on S. Pull back any function of a single (u_i,y_i) coordinate. It is independent of every u_j with j != i, so has no top components using j != i, since 1 belongs to K_j. In its expansion in the product basis, if any term has top set not contained in {i}, choose an inclusion-maximal such top set. No term with a strictly larger top set contained in {i} exists; the same projection-and-independence argument forces those coefficients to vanish. Consequently only products with top sets contained in {i} occur. For all outside coordinates these terms are pure u_j functions. Fix all outside u_j to any allowed values, obtaining a representation by the local basic functions of coordinate i alone, valid for every u_i and x. The projection S_i is exhausted by these variables, because y_i does not depend on other u_j. The pullbacks of all functions on S_i therefore lie in a space of dimension at most the number of local basic functions, establishing the claimed upper bound on |S_i|. QED.

## 2. Application to the standard residue box

Write a difference B-T in its unique low/high digits u_i,y_i. With the second representative t(x), the first representative in B has low digits x_i+u_i modulo n_i, so

    y_i(u_i,x) = -g_i(x) - 1_{x_i+u_i >= n_i}  (mod m_i).

Thus every (u,x) occurs, and its image is the literal difference support S. On nonsplit coordinate i choose z_i a primitive m_i-th root of unity and chi_i(y)=z_i^y. Then a_i(x)=z_i^{-g_i(x)} is nonzero and C_i(u,x_i)=z_i^{-1_{x_i+u>=n_i}}. This matrix is invertible: consecutive columns x=t and x=t-1 differ only at row u=n_i-t, with nonzero difference z_i^{-1}-1, for t=1,...,n_i-1. Together these n_i-1 column differences span the coordinate vectors on rows 1,...,n_i-1; column x=0 has entry 1 at row 0. Hence all n_i columns span. The lemma gives the claimed sharp lower bound without any restriction on g.

At equality let P_i be the projection of T onto the i-th cyclic ambient coordinate. It has at least n_i points because T covers the quotient. The projection of the cross difference set is exactly B_i-P_i. By the lemma its size is at most 2n_i-1 for nonsplit i. Here is the elementary cyclic interval fact needed for rigidity. If P is nonempty in a cycle of length N, expansion by [0,n-1] adds sum_g min(g,n-1) points, where g runs over the lengths of gaps (maximal missing runs) of P. This follows by filling the first min(g,n-1) points after each occupied run. In particular |P+[0,n-1]| >= min(N,|P|+n-1). If |P+[0,n-1]|<N, one gap has length at least n (else all gaps fill), so if the expansion has size |P|+n-1 every other gap must have length zero: P is a single cyclic interval. Apply to -P_i and N=n_i m_i>=2n_i. The size upper bound 2n_i-1<N forces |P_i|=n_i and precisely one interval. For a split coordinate P_i is automatically the full cyclic group. Since T lies in the product of its projections, whose cardinality is exactly |Q|=|T|, it equals that product. Each interval is a translate of B_i, proving equality rigidity. The converse follows by translation and the direct product difference formula.

## 3. Cyclotomic nonvanishing for an arbitrary primary cyclic section

On an active nonsplit coordinate n=p^b,m=p^c (b,c>=1), N=nm. Write a(j)=j+n h(j), 0<=j<n, for the representatives of an arbitrary cyclic transversal A_i. Let z be a primitive N-th root of unity. The character chi on high digits is chi(y)=z^{n y}. The low/high difference A_i-t_i(x) is

    y(u,x) = [a((x_i+u) mod n)-x_i-u]/n - g_i(x)  (mod m),

where the numerator is divisible by n. Hence the interpolation matrix is C(u,j)=z^{a((j+u) mod n)-j-u}, with nonzero scalar a_i(x)=z^{-n g_i(x)}. Multiply rows and columns by z^u and z^j; invertibility is equivalent to that of R(u,j)=z^{a((j+u) mod n)}. Reversing columns j -> -j turns R into a circulant. Its Fourier eigenvalues (up to order/sign) are

    lambda_k = sum_{j=0}^{n-1} z^{a(j)} omega^{k j},   omega=z^m,  0<=k<n.

All are nonzero. In fact over K=Q(z^n)=Q(zeta_m), z has degree phi(p^{b+c})/phi(p^c)=p^b=n by the cyclotomic degree formula and the tower law. Thus 1,z,...,z^{n-1} are independent over K. In lambda_k the j-th exponent is (1+mk)j+n h(j); its residue modulo n is (1+mk)j, a permutation of all residues since p divides m. Reducing the exponent modulo n only multiplies by a nonzero power of z^n in K, so lambda_k is a combination of distinct basis powers with nonzero coefficients, not zero. Therefore C is invertible for every cyclic primary transversal. (All standard facts about complex roots of unity and circulant diagonalization are used only here.) Section 1 proves Theorem 2's bound even when the primes differ across coordinates.

## 4. Equality for arbitrary separable primary sections

For a nonsplit coordinate, the equality upper bound on the projection |A_i-P_i| <= 2n_i-1 applies, where P_i is again the projection of T, containing at least n_i points. If the stabilizer of A_i-P_i is nontrivial, it contains the unique subgroup of order p, in n_i G_i's kernel of reduction modulo n_i. The projection of the difference set to the quotient is all n_i residues (fix any element of P_i), and periodicity implies at least p points per residue, hence at least pn_i >= 2n_i points, contradiction. Thus the stabilizer is zero, and Kneser's theorem gives |A_i-P_i| >= |A_i|+|P_i|-1 >= 2n_i-1. Equality forces |P_i|=n_i; P_i is a cyclic transversal and |A_i-P_i|=2n_i-1. Split coordinates are automatic. Again T equals the product of its projections by cardinality. Conversely every such product attains M.

## 5. Kernel-only coordinates and scope

If n_i=1, project away all such coordinates. The projection of T still is a transversal with exactly |Q| points: distinct quotient tuples cannot project to one point. The projection of A is the same coordinate product on the remaining factors. M does not change, so the bound follows from the preceding proof (if there are no remaining factors, both original sections are singleton). At equality the projection on cross supports is bijective. The retained T is a product of the extremal cyclic sets above. For any two retained T points t,t', the sets A'-t and A'-t' intersect: in each nonsplit retained coordinate both translates of A_i have size n_i inside the same extremal cross set of size 2n_i-1, and therefore intersect; split coordinates are full. Taking the product gives a common projected difference. Since the erased A coordinates are fixed and projection of the full support is injective, the erased T coordinates at t and t' coincide. Thus the erased coordinates are singleton, proving both equality statements in full.

These theorems address a restricted but genuinely arbitrary-lifting cross class. They do not imply the conjecture for two nonseparable sections or even the diagonal conjecture for a general section: A=T may not satisfy the product hypothesis. They are complementary to A103's common cyclic-valued perturbation theorem and A91's common-polar quadratic theorem. The primary argument is a reusable interpolation lemma; future work could seek multi-character matrix families permitting more than one extra layer per quotient coordinate, or adapt it when neither section separates. The standard box result also holds for non-primary cyclic factors because its matrix has elementary step columns.

Scoped source check: the source's Sections 4, 8.2, 8.3 and recent external square-plane resolution concern universal lower bounds and special product pairs, not this stated asymmetric separable-versus-arbitrary class. A targeted search 2026-12-07 did not locate an identical result. This is provisional, not exhaustive novelty evidence. [Literal small exact checks](../sims/box_cross91.py) provide diagnostics only, not the proof. Full proof is analytic; independent mathematical review and kernel formalization are pending.
