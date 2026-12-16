# All-order Wronskian signs and the closed separation boundary

Agent 142, 2026-12-13. Author-level strengthening of the A133 simultaneous weak-gap/coincident-rate theorem (exact reviewed proof blob `074d18b378ed8c88515367808c00debb626dea6d`). This theorem covers a boundary atom excluded by the source and computes the entire sign pattern, not merely the first negative Wronskian. It is not a separate counted original solution. Independent review of this strengthening is pending.

## Statement

Let m>=1, 0<a_1<=...<=a_m=a, and let mu be any probability measure on the **closed** interval [a,infinity). Write g(x)=int b exp(-bx) mu(db) for x>0, f=E_a1*...*E_am*g, where E_c(x)=c exp(-cx) for x>0 and zero otherwise. Use f=0 on x<=0. Let J be the number of distinct points in the support of mu, possibly infinite; set N=m+J, with infinity allowed. For m=0 the same result holds for any mu supported on [b0,infinity), b0>0.

For x>0 let W_r(x)=det[D^i(-D)^j f(x)]_(0<=i,j<r), and H_r(x)=[(-D)^(i+j) f(x)]. Then:

* W_r(x)>0 for 1<=r<=m+1.
* For r=m+t<=N, t>=1, sign W_r(x)=(-1)^floor(t/2). In particular the signs after the positive range occur in pairs (--,++,--,...).
* If J is finite and r>N, H_r has rank N and W_r=0.
* For every r<=N and any ordered x_1<...<x_r, y_1<...<y_r with x_1>y_r, the ordinary translation minor det[f(x_i-y_j)] has the same strict sign as W_r. For finite J and r>N these minors vanish under the same complete separation. The corresponding confluent minors, normalized by positive within-cluster Vandermonde/factorial conventions, have the same strict sign when r<=N.
* The complete original complex PF/lift theorem (strict density, support, point-mass exception) remains true for closed-boundary mu, including mu({a})>0. For nonpoint mu, the exact PF order and largest complex Hermitian lift dimension remain m+1.

Only the entirely positive-difference rectangles have the all-order sign claim; for r>m+1 with differences across the support boundary the signs need not be fixed. In particular large lower-triangular positive-diagonal translation matrices still have positive determinant.

## 1. Analytic lower-order induction

Use the analytic inversion and orbital lemmas from Sections 2 and 5 of [A133](weak-gap-coincident-agent133.md); their derivations and boundary conditions are independently checked in [A142 review](independent-review-agent142.md). They require a positive lower bound on rates, not strict separation. Explicitly, the Volterra recurrence (D+a_j)f_j=a_j f_(j-1) gives f_j^(k)(0+)=0 for k<j and polynomial-weighted L1 derivatives for k<=j. A positive-dimensional lift has the signed inverse density proportional to det[(-D)^(j-1)f(x_i)]/Delta(x), extending continuously by divided differences inside the positive definite cone. The Gaussian rank-one convolution preserves a strict local density bound near each xI. The Chebyshev criterion for nonzero initial Wronskians gives the sign of every ordered or confluent derivative-collocation determinant.

Induct on m simultaneously for all-order signs and positive lifts up to m+1. For m=0, H_r is the Gram matrix of 1,t,...,t^(r-1) in b exp(-bx) mu(db), positive definite exactly for r<=J and of rank J thereafter (a nonzero polynomial has at most its degree many distinct roots). Thus W_r=(-1)^(r(r-1)/2)det H_r has the desired sign. The scalar lift has positive density. For m>=1, the previous prefix with m-1 slow factors satisfies the closed-boundary condition. Adding an independent complex Gaussian rank-one matrix scaled by 1/a_m gives lifts of f in d<=m. The inverse density lower bound at xI gives W_d>0 there, as in A133 Section 4. Hence H_m has alternating pivots of signs (-1)^(i-1), i=1,...,m. Define epsilon=(-1)^m, k=ceil(m/2), the number of these pivots of sign -epsilon. Every H_r with r>=m contains this k-dimensional strict minority subspace.

It suffices for r=m+t<=N to construct a strict epsilon subspace of dimension r-k. The inertia then has exactly k minority directions and r-k majority directions, and no nullity.

## 2. Finite support, including the merged pole

First suppose mu has finite support J and no atom at a. The rational transform has poles at the slow rates with total multiplicity m and J simple faster poles. The slow-pole partial fractions have leading sign (-1)^(number of strictly earlier slow factors). In the jets of a multiplicity-p slow block, the bilinear form P(-D)Q(-D)f evaluated at x has a constant nonzero anti-diagonal of sign (-1)^(N_j-1), and is zero for jet index sum >p-1. Scaling entries of lower index sum to zero preserves the anti-diagonal determinant, hence the inertia is the alternating-index count for that block. Hermite interpolation is surjective, and the slow form B has kernel omega q with omega=prod_i(t-a_i). The fast form epsilon T is a sum of J positive weighted evaluation squares, at distinct b>a. On the epsilon eigenspace of B plus its kernel, epsilon B is nonnegative and strictly positive unless P is in the kernel; there q has degree <=r-1-m<=J-1. Since omega(b)>0 at every fast atom, the tail cannot vanish for nonzero q. The subspace has dimension r-k as required. This argument works for every r<=m+J, not just m+1 and m+2.

Now suppose mu({a})=w>0. Write p for the multiplicity of a among the slow factors. The rational transform has a pole of order p+1 at -a because the boundary atom contributes exactly the term
```
w * a * (prod_i a_i) / ((s+a)^(p+1) prod_{a_i<a}(s+a_i)).
```
The coefficient of (s+a)^(-p-1) is nonzero and of sign (-1)^(m-p). The b>a terms have pole order at most p at -a, so cannot change that coefficient. At every earlier slow pole alpha, b>=a>alpha, so the highest coefficient sign is unchanged. Thus the slow blocks now have total multiplicity m+1 and the final anti-diagonal sign is (-1)^(m-p+p)=epsilon. Their inertia corresponds to the first m+1 alternating indices: there are still exactly k minority directions, as the extra index m+1 has sign epsilon. The remaining J-1 distinct poles at b>a have the *original* fast sign epsilon, because their residues still come from the original m slow factors; do not mistakenly count the added multiplicity as another denominator in those residues.

For r>=m+1 the slow jet map is onto. Its kernel is omega'(t) q(t), where omega'=omega(t)(t-a). If r=m+1 the kernel is zero; if r>m+1, deg q<=r-1-(m+1)<=J-2. At every one of the J-1 fast atoms omega'(b)>0, and a nonzero q cannot vanish at all of them. The same strict-subspace argument proves inertia for every r<=m+J, including J=1 (there is no residual kernel at r=m+1). This handles the collision exactly, rather than passing to a limit that could lose strictness.

In either finite case the sum of all pole multiplicities is N=m+J. Let R(t) be the product of the corresponding pole factors with multiplicity. On x>0 the exponential-polynomial density satisfies R(-D)f=0. Thus H_r has rank at most N for r>N, because every polynomial of degree <r divisible by R is in its bilinear kernel. The already nonsingular H_N is a leading principal submatrix, so rank equals N.

## 3. Infinite support, with or without a boundary atom

Let p>=1 be the number of copies of a and l=m-p. Remove all p factors to obtain h. Its remaining slow rates are uniformly strictly below the entire fast support, even the atom at a. With u=ceil(p/2), delta=2u-p in {0,1}, restrict to P(t)=(t-a)^u q(t), deg q<r-u. The identity (D+a)^p f=a^p h gives
```
P(-D)^2 f = a^p q(-D)^2 (D+a)^delta h.
```
Partial fractions of h have no problematic slow boundary. Applying (D+a)^delta to each lower slow block multiplies its leading coefficient by (a-alpha)^delta>0, preserving its inertia. The residual tail sign is (-1)^(l+delta)=epsilon and its absolute tilted measure is
```
a^p * (prod_{i<=l} a_i) * (b-a)^delta * b exp(-bx)
    / prod_{i<=l}(b-a_i) * mu(db).
```
When delta=1 the boundary atom has zero weight; the remaining measure still has infinite support. When delta=0 no atom is suppressed. In both cases the measure is finite with every polynomial moment for x>0, and positive definite on every finite-dimensional polynomial space. The slow jet form in dimension r-u has k-u minority directions: of the last p original alternating indices ending at m, exactly ceil(p/2)=u have sign -epsilon. The dimension is at least l. Its epsilon eigenspace plus its kernel has dimension (r-u)-(k-u)=r-k, and the positive definite tail makes the sign strict on the entire nonzero subspace. This works for **all** r>=m+1; there is no degree restriction because support is infinite.

## 4. Exact signs and global separated-rectangle minors

Since W_r=(-1)^(r(r-1)/2)det H_r, and the alternating inertia in dimension r=m+t would have t additional alternating signs starting with epsilon, replacing these t signs by t copies of epsilon flips precisely floor(t/2) signs. Hence sign W_(m+t)=(-1)^floor(t/2). This also gives strict positive W_(m+1), completing the induction by the signed inverse and the Chebyshev criterion for d=m+1. The proof of the complete original lift and PF conclusions now follows verbatim by orbital addition: positive support iff x_i>y_i through d=m+1, and the negative W_(m+2) for J>=2 excludes higher PF/lift orders by coalescence and compression. If J=1 the density is a convolution of m+1 exponentials (possibly equal), so PF-infinity and the Gaussian rank min(d,m+1) statement hold.

For the stronger all-order translation assertion, put h_j=(-D)^(j-1)f. Every initial Wronskian of this family up to N is nonzero throughout (0,infinity). The same division/differentiation and Rolle proof of the extended Chebyshev criterion uses only nonvanishing, not positivity of the Wronskians: the first function is nonvanishing and the initial Wronskians of the differentiated ratios remain nonzero. Therefore the ordered derivative collocation determinant det[h_j(z_i)] for r distinct increasing z_i>0 has sign W_r, by coalescence on the connected ordered chamber; the confluent determinants are nonzero by Rolle with multiplicities.

Fix increasing y_1,...,y_r. On x>y_r, each initial Wronskian of the functions F_j(x)=f(x-y_j) is nonzero: its transpose is a derivative collocation matrix at the decreasing points z_j=x-y_j, and multiplication of derivative column i by (-1)^i, i=0,...,k-1, and reversal of the k points give two factors (-1)^(k(k-1)/2), which cancel. Thus the Wronskian of F_1,...,F_k has sign W_k. The extended Chebyshev criterion once more gives the ordered x collocation determinant on x>y_r with sign W_r. This proves strict ordinary minors whenever x_1>y_r. Partial coincidences within either node set give the confluent version by the same zero-count argument (first conflate y via confluent derivative-collocation, then apply Rolle in x). For finite N, each f(x-y) with x>y lies in the N-dimensional space spanned by x^q exp(-alpha x), 0<=q<p_alpha, because (x-y)^q expands into such monomials. Consequently all completely separated minors larger than N vanish.

## 5. Formal and priority status

[AllWronskianSigns142.lean](../sims/AllWronskianSigns142.lean), exact blob `094341313122c1b957bcde82b604ccd1b321d1e9`, was checked with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Nine named theorems check the triangular row-sign exponent, its parity, full sign formula, removed-block minority count, restricted dimension, majority dimension, ordinary and merged finite-support degree bounds, and merged total rank. All use only propext and Quot.sound; no sorryAx. The analytic jet, rank, HCIZ, and Chebyshev arguments are proved in prose, not formalized. This is a new author-level companion; no claim of separate original-question count or exhaustive priority check.
