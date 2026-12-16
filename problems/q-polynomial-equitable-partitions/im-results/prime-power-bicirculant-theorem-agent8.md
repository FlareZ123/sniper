# Prime-power bicirculants with coprime cross valency

Agent 8, 9 December 2026. Author-level analytic strengthening of the [prime bicirculant theorem](prime-bicirculant-theorem-agent8.md), for Liu Conjecture 1.2 (arXiv:2611.35480v1). The original conjecture remains open.

## Statement

Let n=p^e, p an odd prime, e>=1. Let G be a connected regular simple graph with 2n vertices, admitting an automorphism with two n-cycles. Label each cycle by Z/nZ; write R,S for the symmetric within-layer difference sets (both exclude 0), T for the cross differences from layer 0 to layer 1. Regularity gives |R|=|S|=r; let t=|T|. Assume p does not divide t.

If G has a full Q-polynomial ordering, then either R=S, or G has at most three distinct adjacency eigenvalues. In the first case its two layers and the two-element orbits of (x,0)<->(-x,1) are orthogonal nontrivial equitable partitions. In the second case the adjacency algebra is Schur-closed. Thus Liu's refined conjecture holds for this entire class.

If R differs from S, then, after possibly complementing, G is strongly regular and necessarily

    n = 2a(a+1)+1,  (v,k,lambda,mu) = (2n,a(2a+1),a^2-1,a^2)

for a positive integer a, with R,S disjoint and complementary in Z/nZ minus {0} and t=a^2. The parameter restriction is necessary only. We do not assume vertex transitivity or a regular Cayley action.

## 1. Fourier spaces and polynomial monomials

Write k=r+t, b=r-t. Let zeta be a primitive n-th root of unity and use Fourier spaces W_j = {(x,l) -> v_l zeta^(jx): v in C^2}, indexed by j in Z/nZ. Their direct sum is the complexified function space. On W_j the adjacency matrix is

    A_j = [[r_j,t_j],[conj(t_j),s_j]],
    r_j=sum_(x in R) zeta^(jx), s_j=sum_(x in S) zeta^(jx),
    t_j=sum_(x in T) zeta^(jx).

The zero space W_0 has the constant eigenfunction of eigenvalue k and layer sign h=(1,-1) of eigenvalue b. For every j, t_j is nonzero: in any residue field of a number field containing zeta modulo a prime above p, zeta reduces to 1 (characteristic p and zeta^(p^e)=1), so t_j reduces to nonzero t. In particular every A_j has two distinct eigenvalues, and both coordinates of each eigenvector are nonzero. Its eigenvector (1,q_j) has |q_j|=1 iff r_j=s_j: equal moduli in the two row equations force equal diagonals, and conversely equal diagonals make each eigenvector balanced. For real eigenvalue, q_(-j)=conj(q_j). We refer to a frequency as balanced if r_j=s_j.

Let V be the complex first nonconstant eigenspace with eigenvalue theta. Let F_i be the complex span of polynomial monomials of degree at most i in V. Full Q-polynomiality is F_i=V_0+...+V_i, with each V_i a whole distinct adjacency eigenspace, through F_d=C^(2n). Each V_i decomposes into its frequency intersections (cyclic translation commutes with adjacency). Since A_j has two distinct eigenvalues, each F_i increases by at most one dimension at each fixed frequency at each step. Products of frequency functions add their frequencies and multiply their two layer coordinates. Such pure-frequency monomials span each F_i, and its intersection with W_j is spanned by the monomials of frequency j. Full separation implies V has a line at some unit frequency: otherwise its functions, hence all polynomial functions, would be invariant under x -> x+n/p, violating F_d=C^(2n).

Suppose all pure-frequency lines of V are balanced, in the sense that their two coordinates have equal modulus. This includes the sign line if present. Then every pure-frequency monomial is balanced. At each j, the first nonzero F_i intersect W_j has dimension one (for j=0 the constant line already exists). That line contains a nonzero monomial and is therefore balanced; as it is an adjacency eigenline, this forces r_j=s_j. Hence R=S by Fourier inversion. This observation disposes of the balanced-first-space case.

Assume R differs from S. We now know V contains an imbalanced pure-frequency line, necessarily at some nonzero j. Squaring its modulus produces a function with two unequal constant layer values; subtracting its constant part yields h in F_2. (Complex conjugation preserves V.) If there are at most two eigenvalues closure is immediate, so assume d>=2. Thus either theta=b, or b is the second nonconstant eigenvalue.

## 2. Case theta differs from b (the sign is second)

Let M be the nonempty set of nonzero frequencies where V has a line. By separation M contains a unit. At every j in M a first-eigenvector is

    v_j=(t_j,theta-r_j).

All entries are algebraic integers. Let K be a number field containing zeta and theta; theta is an algebraic integer because adjacency has integer entries. Choose a maximal ideal over p in its ring of integers (p is a nonunit), and write a bar for reduction in its residue field. Then zeta reduces to 1, all r_j,s_j to r and all t_j to t. The two roots of the reduced matrix are k,b, distinct because p is odd and p does not divide t. The determinant equation at any j in M implies bar(theta) is either k or b.

In fact bar(theta)=k. Otherwise v_j reduces to (t,-t). Square its frequency function for any j in M. The resulting frequency 2j is nonzero because n is odd; its coordinate vector reduces to (t^2,t^2). As the square lies in F_2, at this frequency it is annihilated by (A_(2j)-theta I)(A_(2j)-bI), since only the theta and b eigenspaces can appear. Reduce this exact identity: the vector is a nonzero k-eigenvector of the reduced matrix, so the resulting vector is (k-b)^2(t^2,t^2), nonzero. Contradiction.

Hence every v_j reduces to (t,t). For i,j in M with ell=i+j nonzero outside M, their product lies in F_2 intersect W_ell, which is either zero or the b-line. Equivalently (A_ell-bI) annihilates it. But the product reduces to (t^2,t^2), so reduction of this equation yields (k-b)(t^2,t^2)=0, impossible. Therefore M union {0} is additively closed. Since it contains a unit, all residues belong to it. V has a line at every nonzero frequency.

We next show b occurs at every nonzero frequency. Suppose b is absent at some m nonzero. Its absence is invariant under multiplying m by a unit modulo n: Galois automorphisms zeta -> zeta^u send det(A_m-bI) to det(A_(um)-bI), because b is rational. Thus b is absent at all frequencies of the same additive order as m. Normalize the theta-eigenvector at each nonzero j to (1,q_j), with q_j nonzero. At j of this same order, F_2 intersect W_(2j) is just the theta-line; squaring gives q_(2j)=q_j^2. Doubling permutes that class, and iteration proves |q_j|=1 for all such j, in particular |q_m|=1.

Every nonzero i with m-i nonzero satisfies q_i q_(m-i)=q_m: the product belongs to the single theta-line at m. For i outside the subgroup H generated by m, replace i by -i and use q_(-i)=conj(q_i). This gives |q_(i+m)|=1/|q_i|. Adding m has odd cycle length on each coset of H, and all those frequencies are nonzero, so |q_i|=1 on every coset other than H. Within H, any nonzero i with the same order as m is already balanced; if its order is strictly smaller, m-i has the same order as m (H is cyclic of prime-power order). The product identity gives |q_i|=1 in that case as well. We conclude all nonzero frequencies are balanced, so R=S, contrary to assumption. Therefore b occurs everywhere.

Now V contributes one line at each nonzero j, the b-eigenspace the other and h at j=0, and constants the remaining line. Hence F_2 is the whole function space and d=2.

## 3. Case theta=b (the sign is first)

Again let M be the set of nonzero frequencies at which b occurs. Because b is rational, M is a union of additive-order classes by the Galois argument above. Separation implies M contains a unit, so all unit frequencies belong to M. For every j in M, h times a b-eigenfunction gives an independent vector at the same frequency (both coordinates nonzero). Therefore the other eigenvalue at every j in M is the second eigenvalue c, common to all these j. In particular c=r_j+s_j-b for every unit j, so c is rational by Galois invariance and is an integer. It reduces to k modulo p. A b-eigenvector at j in M is (t_j,b-r_j), reducing to (t,-t).

We claim c occurs at every nonzero frequency m. Since p is odd, m can be expressed as a sum i+j of two units modulo n: choose i modulo p avoiding both 0 and m modulo p, then j=m-i is a unit. The product of b-eigenfunctions at i,j belongs to F_2 intersect W_m and reduces to (t^2,t^2). If c is absent at m, this vector is annihilated by A_m-bI, contradicting its nonzero k-eigenvalue reduction. Thus c occurs everywhere.

Suppose M is not all nonzero frequencies. At m outside M, F_2 intersect W_m is just the c-line, with normalized vector (1,q'_m). At j in M write the normalized b-line as (1,q_j). For any i,j in M summing to m,

    q_i q_j = q'_m.

All missing m are nonunits. Fix such an m. For any unit i, both -i and i+m are units and hence in M. Thus |q_(i+m)|=|q'_m|/|q_i|. Iterating over the odd order of m shows

    |q_i|^2=|q'_m|  for every unit i.

In particular the b-eigenvector modulus ratio is constant across all primitive frequencies. On those frequencies r_i+s_i=b+c and

    |q_i|^2=(b-r_i)/(b-s_i).

The denominator is nonzero by t_i!=0 and det(A_i-bI)=0. The constant positive ratio and constant trace imply r_i and s_i each are constant over the unit frequencies (solve the resulting linear equation, whose coefficient is 1+|q_i|^2). These constants rho,sigma are rational integers by Galois invariance.

A within-layer indicator polynomial P_R(X)=sum_(x in R)X^x, of degree <n with constant coefficient 0, can take a constant value rho at primitive n-th roots only if rho is 0 or -1. Indeed P_R-rho is divisible in Z[X] by the monic polynomial Phi_(p^e)(X)=1+X^q+...+X^((p-1)q), q=p^(e-1). The quotient has degree <q; comparing the coefficients at 0,q,...,(p-1)q shows -rho is the common coefficient at all of those positions, and the positive positions have coefficients 0 or 1. The same holds for sigma. Also rho and sigma both reduce to r modulo p, by zeta -> 1. Thus rho=sigma. Every unit frequency is balanced and |q_i|=1.

The same odd-cycle product relation with any missing m then gives |q'_m|=1. So all missing frequencies are balanced. Moreover any j in M with p-adic valuation strictly smaller than that of some missing m is balanced: the coset j+<m> consists entirely of frequencies of the same additive order as j, hence all belong to M. Iterating |q_(j+m)|=|q'_m|/|q_j|=1/|q_j| on this odd cycle gives |q_j|=1.

It remains to show every included frequency lies at lower valuation than a missing one. For each missing m, multiplying its c-eigenfunction in F_2 by h produces an independent vector at m in F_3. All other frequency spaces already lie in F_2; hence F_3 is the whole space, and d=3. The other eigenvalue at every missing m is the third eigenvalue f, so f=r_m+s_m-c there. It is an integer by Galois invariance on the entire additive-order class of any such m. For nonzero j the trace r_j+s_j is therefore b+c for j in M, or f+c for missing j; these are distinct.

Write v=valuation_p(j) for a nonzero j, between 0 and e-1. Let L_v denote its trace. The integer-valued Fourier transform of the indicator sum R+S is invariant under all unit multiplications of j (by Galois automorphisms). Fourier inversion implies the function R+S is invariant under the same unit action on residues x. Thus its value h_l on elements of order p^l is an integer in {0,1,2}, and its value at 0 is 0. The elementary sum of zeta^(jx) over elements of order p^l equals phi(p^l) for l<=v, -p^v for l=v+1, and 0 for l>v+1 (subtract two complete geometric sums). Consequently

    L_v = sum_(l<=v) h_l phi(p^l) - h_(v+1) p^v,
    L_(v+1)-L_v = p^(v+1)(h_(v+1)-h_(v+2))    (0<=v<e-1).

The sequence L_v has just the two possible distinct values b+c and f+c. At any switch between them the nonzero absolute difference is |f-b| = p^(v+1) or 2p^(v+1). Because p is odd, two switches at different valuations cannot have the same absolute difference. Since L_0=b+c and at least one class is missing, there is exactly one switch, from the included to the missing classes. Thus M is an initial segment of the valuation classes. Every j in M has smaller valuation than a missing m, and the previous paragraph shows all such j balanced. The missing classes were already balanced. Hence R=S, contrary to assumption.

So M must be all nonzero frequencies. Then F_2 is the whole space and d=2, completing the proof.

## 4. Closure, partitions and strongly regular parameters

If R=S, the layers are equitable by regularity, and the layer-negating swap is an automorphism exactly as in the prime theorem; its two-element orbits are the second equitable partition. If R differs from S, we proved at most three eigenvalues. Connectivity makes the principal eigenvalue simple and J an adjacency polynomial. For three eigenvalues, the adjacency algebra is span{I,A,J}, entrywise closed. The graph is strongly regular (not complete, since p does not divide t implies t<n).

At each nonzero j the two distinct nonprincipal eigenvalues are b,c, fixed across j. Thus the Fourier transform of R+S is constant at all nonzero frequencies; by inversion the coefficient at each nonzero residue x is the same in {0,1,2}. If 0 or 2, R=S. Hence it is 1: the sets are disjoint and complementary, r=(n-1)/2, c=-1-b. Eigenvalue multiplicities are p^e=n for b and n-1 for c. Since k=n-1-b, trace(A^2)=2nk gives

    k^2 + n b^2 + (n-1)(b+1)^2=2nk,
    n=2b(b+1)+1, t=b^2, k=b(2b+1).

Neither b=0 nor b=-1 occurs. Complementation sends b to -1-b and keeps cross valency coprime to p; the complement is connected since its degree n+b exceeds both nonprincipal eigenvalues (from the displayed n formula). Choose orientation a=b>=1. Then common-neighbor parameters follow from the three-eigenvalue quadratic identity: mu=k-a(a+1)=a^2 and lambda=mu-1. This is the asserted necessary form.

## 5. Significance and limits

The proof extends the prime-order bicirculant result to arbitrary odd prime-power layer size with cross valency a p-adic unit. It also gives the useful general observation that a balanced first Fourier eigenspace forces equal layers whenever all Fourier blocks are simple. For unequal layers, the sign necessarily lies in the first two nonconstant eigenspaces; the two cases are then completely controlled by modular reduction, product identities and a valuation-switch bound. The prime-power assumption is used in the residue reduction, cyclic subgroup order argument, and two-valued trace switch argument. The unresolved lane p divides t (including possible zero Fourier cross coefficients) is not covered; neither are more than two layers. Independent proof review and external novelty assessment pending; no original solution count.

Source: Ivy Liu, arXiv:2611.35480v1, Conjecture 1.2 and Theorem 1.3. See dossier for endpoint resolution. The result is a self-contained Fourier-algebraic proof; no numerical search or external specialized classification is used.
