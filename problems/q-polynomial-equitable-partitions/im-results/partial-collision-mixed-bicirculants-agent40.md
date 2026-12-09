# Partial modular collisions force a grid for primitive-cross mixed-power bicirculants

Agent 40, 9 December 2026; issue #4375. Author-level mathematical theorem, not an unrestricted solution of Liu Conjecture 1.2. Independent review and external priority pending.

## Statement

Let n=p^a q^b for distinct odd primes p,q and a,b>=1. Let X be a connected regular simple full-Q-polynomial bicirculant with two cyclic layers of size n and rational first eigenvalue theta. Assume primitive first support is present and the primitive cross Fourier coefficients are nonzero. Then either d<=2, R=S, or the graph has a singleton equitable grid, provided that neither p nor q identifies all three nonprincipal eigenvalues modulo itself (when d=3).

More precisely, if R!=S and d>=3, then the previous row-constant theorem reduces to d=3 with distinct integers theta, eta, xi and a residue collision at both p and q. This manuscript settles **every case where both collisions are proper two-plus-one residue partitions**, including equal and unequal isolated residue labels. Thus an unresolved graph in this primitive-cross setting must have at least one triple congruence theta=eta=xi modulo p or modulo q. The result allows arbitrary nonunit first support and includes the exceptional prime 3.

We use the exact Fourier and full-filtration setup of [row-constant-mixed-bicirculants-agent40.md](row-constant-mixed-bicirculants-agent40.md), and its row-constant spectrum theorem and quotient-grid proposition.

## 1. Basic reductions and balanced deficient lines

Assume R!=S and d>=3. Write G=Z/P x Z/Q, P=p^a, Q=q^b, in CRT frequency coordinates (u,v). Denote the unit frequencies by U. As established in the row-constant theorem, all eigenvalues are integers; primitive blocks have the pair {theta,eta}, their first line has both coordinates, F_2 is nonzero at every frequency, and F_3 is the whole space. The zero block is full in F_2. At every nonzero frequency the possible unordered block spectra are
    theta theta, theta eta, eta eta, theta xi, eta xi.
Call M the nonempty set of deficient frequencies carrying xi. Every m in M has one both-coordinate F_2 line (1,w_m), with its eigenvalue either theta or eta. The set M and the block spectrum are invariant under unit multiplication, M contains no units, and for normalized primitive first vectors (1,z_i),
    z_i z_(m-i)=w_m whenever i,m-i are units.             (1)
The conjugation rule z_(-i)=conj(z_i) gives
    f(i)+f(i+m)=g(m)
when both frequencies are units, for f(i)=log|z_i|, g(m)=log|w_m|.

**Balanced-deficiency lemma.** If even one deficient line belongs to theta, every deficient line is balanced, with |w_m|=1.

Indeed, unless the prime-three exception occurs, the odd-cycle or four-position run argument in section 3 of the primitive-only manuscript proves f is globally constant: take a deficient m divisible by both primes, or one moving a prime >=5. This argument uses only (1), not the absence of nonunit first support. Then g is constant over M because every frequency is a sum of two units.

In the exceptional case the primes are 3 and q>=5, and all m in M are 3-units divisible by q. For each such m the valid i in (1) form exactly the primitive frequencies with residue -m modulo 3. The involution i->m-i preserves that set; the mean of f on its two possible residue sets is the same by conjugation. Hence g(m) is again constant on all M.

If m carries theta, 2m is in the same deficient class and the square of its first vector gives w_(2m)=w_m^2. The constant g therefore equals 2g, so g=0. This proves the lemma including the exceptional case.

Recall also that if Delta_j=0 on the entire nonzero p-axis or entire nonzero q-axis, the quotient-grid proposition yields the desired grid, since Delta_0=0 by regularity.

## 2. Proper two-plus-one residue collisions

Suppose each prime identifies exactly two of theta,eta,xi, and separates the remaining one. Let alpha be the isolated eigenvalue modulo p and beta the isolated eigenvalue modulo q.

For fixed v, all blocks have the same eigenvalue multiset modulo p: reduce the cyclotomic coefficients modulo a maximal ideal above p, where the p-primary roots become 1. Thus away from (0,0), the multiplicity of alpha is a function A(v) independent of u. On v=0 it is defined by any u!=0. Similarly the multiplicity of beta is B(u) independent of v. Each takes values in {0,1,2}. If alpha=beta, the multiplicity is globally constant on all nonzero pairs, by bridging through any fixed pair of unit coordinates. Otherwise the two multiplicities determine the entire unordered pair at each nonzero frequency.

### 2.1. Distinct isolated labels theta and eta

Swap primes if necessary to take alpha=theta, beta=eta. Primitive pairs imply A(v)=1 for q-units v, B(u)=1 for p-units u. Using a nonzero unit coordinate in the other factor gives A<=1 and B<=1 everywhere. Also A(v)+B(u)>=1 at every nonzero pair, because xi xi is impossible.

If A or B is identically 1, the block spectrum depends only on the other coordinate, with the corresponding nonzero opposite axis constant. The row-constant theorem excludes R!=S,d>=3.

Otherwise both zero sets are nonempty. Their Cartesian product is contained in the sole principal frequency (0,0), so both zero sets consist precisely of their zero coordinate. The entire nonzero p-axis has pair eta xi and the entire nonzero q-axis theta xi. The balanced-deficiency lemma applies. Either axis has zero Delta, giving the grid.

### 2.2. Distinct isolated labels involving xi

Swap primes if necessary to take beta=xi and alpha in {theta,eta}. Then B(u)<=1 everywhere (no xi xi), B=0 on p-units, and B=1 at some u because M is nonempty. Also A=1 on q-units.

If A(v)=2 anywhere, its product with the nonempty set B=1 must occur only at (0,0), since two alpha copies and one xi copy do not fit in a block. Thus A(0)=2 and B=1 only at u=0. The whole nonzero p-axis is scalar alpha, hence gives the grid. We may assume A<=1 everywhere.

First suppose some deficient pair carries theta. All deficient lines are balanced by section 1. If B(0)=1, the whole nonzero q-axis is deficient, proving the grid. If B(0)=0, choose a deficient theta frequency k=(u_k,v_k); necessarily u_k!=0. For every first pure-frequency vector at j=(0,v), its coordinatewise product with the both-coordinate first line at k is nonzero, and lies in F_2 at k+j. That block remains deficient because B(u_k)=1, and its sole F_2 line is balanced. Consequently the original first vector is balanced. On the nonzero q-axis all blocks are full, since B(0)=0, and a nonscalar full block has a balanced first line; scalar blocks have equal diagonals automatically. Thus Delta vanishes on this axis, giving the grid.

It remains to consider no deficient theta. If alpha=theta, take any u with B(u)=1 and a q-unit v: then A(v)=1 and the pair is theta xi, a contradiction. So alpha=eta. If A is identically 1, the block spectrum depends only on u and is row-constant after swapping coordinates. Otherwise A=0 somewhere. The product of its zero set and the B=1 set must be confined to (0,0), since at any other point it gives the prohibited deficient theta pair. Thus A=0 exactly at v=0 and B=1 exactly at u=0. Every nonzero p-axis block is scalar theta, hence gives the grid.

All distinct-isolated-label cases are settled.

## 3. Equal isolated label xi or theta

When alpha=beta=xi, its multiplicity is globally zero since primitive pairs exclude xi. This contradicts M nonempty.

When alpha=beta=theta, every nonzero block contains exactly one theta, and is either theta eta or theta xi. All nonzero frequencies carry a first line, and every deficient line is first and balanced by section 1.

Fix m in M, and let K=<m>. For a coset of K other than K itself, the entire additive m-cycle consists of nonzero first frequencies. If a first line is coordinate-only, then at the next frequency the first line must be the opposite coordinate-only line: otherwise the product with the conjugate of the preceding line gives a nonzero coordinate-only vector on the both-coordinate deficient line at m. Such alternation is impossible on an odd cycle. Hence all first lines on that coset have both coordinates. The logarithms of their moduli satisfy alternating sums zero, since w_m is balanced; the odd cycle forces every logarithm to vanish.

For j in K other than zero, choose k in K such that k and k+j are both generators of K. This is possible by avoiding at most two residues modulo each odd prime dividing |K|. Both frequencies are in M by unit invariance on additive-order classes, and their first lines are balanced. The nonzero product of the first vector at j with the balanced first line at k lies on the balanced line at k+j. This balances the first vector at j. Thus all nonzero first lines are balanced, and the zero-frequency layer-sign vector is balanced as well. As in the initial Fourier reduction this gives R=S, a contradiction.

## 4. Equal isolated label eta: two trace levels

The only remaining proper-collision case is alpha=beta=eta. Every nonzero block has exactly one eta, and is theta eta or eta xi. In particular there are no scalar nonzero blocks. Write
    L_0^*=theta+eta, gamma=xi-theta !=0.
The trace L_j equals L_0^* off M and L_0^*+gamma on M for all nonzero j. Also pq divides gamma because theta and xi collide at both primes.

Let C=1_R+1_S, so its values are 0,1,2 and C(0)=0. Let
    F(x)=sum_(m in M) chi_m(-x)
be the inverse unnormalized character sum of the deficient frequency set, an integer-valued function by unit invariance. Fourier inversion, subtracting the equation C(0)=0, gives for every nonzero x
    C(x)=-L_0^*+(gamma/n)(F(x)-|M|).                    (2)
We use this equation to classify M, rather than make any assumption about its first-support structure.

### 4.1. The deficient frequencies lie in both prime-multiple subgroups

Take a spatial point x_p of order p in the p-coordinate, and any nonzero q-coordinate y. For fixed q-frequency v, the p-unit frequencies either all belong to M or all do not, by CRT unit invariance. Write their membership epsilon(v) in {0,1}. Summing the p-unit characters at x_p gives -P/p, whereas at zero it gives (p-1)P/p; all p-nonunit characters are 1 at both points. Hence
    F(x_p,y)-F(0,y)=-P sum_v epsilon(v) chi_v(-y).
The sum is an integer because epsilon is q-unit invariant. From (2),
    C(x_p,y)-C(0,y)=-(gamma/Q) sum_v epsilon(v) chi_v(-y).
The left side is an integer of absolute value <=2. Since p divides gamma and not Q, this integer is divisible by p; as p>=3 it is zero. Thus the q Fourier transform of epsilon vanishes at every nonzero y, making epsilon constant. At a q-unit v it is zero since primitive frequencies are not deficient. Therefore no p-unit frequency lies in M. The symmetric argument gives no q-unit frequency in M.

Consequently M is contained in K_0=pqG, whose annihilator H_0 has order pq>1. At every nonzero x in H_0, F(x)=|M|. Every value of F, including its value at zero, is therefore attained at a nonzero spatial point. Equation (2) implies the entire function F takes at most three distinct values; if exactly three, they form an arithmetic progression (the affine image of the three integer digits 0,1,2).

### 4.2. Three-spectrum classification forces a subgroup

Consider the simple undirected circulant Cay(G,M), with spectrum the character sums F. Its components are the cosets of K=<M>; the connected component Cay(K,M) has exactly the same distinct eigenvalues, all integers. It is not empty since M is nonempty. A connected graph with exactly two distinct eigenvalues is complete (its adjacency algebra is span{I,J}); a connected regular graph with exactly three distinct eigenvalues is strongly regular by its quadratic adjacency relation.

We invoke the known classification of connected strongly regular integral circulants: they are complete multipartite graphs. A modern reference is M. Basic, "Characterization of strongly regular integral circulant graphs by spectral approach", Applicable Analysis and Discrete Mathematics 16 (2022), 288-306, DOI 10.2298/AADM180713023B, whose abstract explicitly states the complete multipartite difference-set characterization. The classification also follows from the earlier strongly regular circulant theorem of Bridges–Mena, Hughes–van Lint–Wilson and Ma, as summarized by Miklavic–Potocnik, "Distance-regular circulants", European J. Combin. 24 (2003), 777-784, DOI 10.1016/S0195-6698(03)00117-3. This is the one external structural classification used in the proof.

If Cay(K,M) is a noncomplete complete multipartite graph, regularity makes all parts have size s>1 and their number t>=2. Since |K|=st is odd, t>=3. Its three distinct eigenvalues are -s,0,(t-1)s. They are not an arithmetic progression because (t-1)s != s. This contradicts section 4.1. Hence the connected component is complete, and
    M=K minus {0},
where K is a proper subgroup (indeed K subset K_0).

### 4.3. All first lines now balance

All nonzero frequencies outside K have exactly the pair theta eta. Fix m in M. Every additive m-cycle outside K stays in first support, of odd length. As before, coordinate-only first lines would have to alternate opposite layers, impossible on an odd cycle. The both-coordinate normalized first vectors therefore obey the logarithmic equation with fixed right side log|w_m|; this forces a common modulus c>0 on every frequency outside K. Since U is outside K, equation (1) implies |w_l|=c^2 for every l in M.

By the two-dimensional Hermitian gap formula, Delta_j is a fixed real number delta on all j outside K, and another fixed number on M. We need only the first statement: Delta-delta is supported on K (including the zero frequency), so Fourier inversion writes
    D(x)=delta 1_(x=0)+e(x),
where e is periodic on cosets of H=K^perp. Since D(0)=0, e(0)=-delta. Since H has order >=3, choose a nonzero x in H. Then D(x)=-delta is a ternary digit; delta is therefore an integer in {-1,0,1}. Now e(x) is integer everywhere. Equal layer degrees give sum_x D(x)=0, so
    delta+|H| sum_(coset representatives x) e(x)=0.
This forces delta=0, as |H|>=3. The Hermitian gap formula for the distinct theta eta pair now gives c=1. Hence every deficient line is balanced too and all Delta_j=0, a contradiction.

This completes the equal-isolated-eta case and the theorem.

## 5. Evidence, exact boundary, and next questions

The companion Lean file ../sims/PartialCollisionBicirculant40.lean checks six discrete lemmas: bounded integer multiples, third multiplicity, singleton rectangles, multiplicity-two forcing the origin, the non-AP odd multipartite spectrum, and periodic mass cancellation. Checked with Lean 4.36.0-rc2 and warningAsError=true; only standard axioms (propext, Quot.sound, Classical.choice) occur. The analytic spectral, Fourier, filtration, and graph-classification steps are handwritten and are not represented as fully formalized.

The new theorem combines with the previous modular-separation result: **a rational-first mixed two-prime-power bicirculant with primitive first support and nonzero primitive cross, d>=3, no grid and unequal layers must have all three nonprincipal eigenvalues congruent modulo at least one prime**. If the isolated labels are equal theta or eta, the proof in fact forces R=S; when labels differ, quotient projection equality is sufficient and a stronger R=S assertion is not made. The remaining cases include triple collisions, primitive-cross zeros, and absent primitive first support. No original-solution count or independent-review verdict is asserted.
