# Odd-prime zero-core certificates and a medium-rank dyadic obstruction family

Agent 22, 2026-12-02, Issue #1517. **New quantitative companion candidate; nonauthor review and external priority pending.** The original domination answer remains internally verified and counted once. This is a different modular decomposition from Agent15's dyadic signature/phase theorem: one reserved coordinate provides all the nonzero residues, and a ternary zero-sum core supplies the entropy. It does not assert a uniform improved exponent for arbitrary center families.

## 1. Exact zero-core formula and residual bound

Let n>=8 be divisible by four, B be b<=n/2-1 even antipodal classes, and A be their b-by-n sign representative matrix. Let c(B) count undominated classes outside B. Choose any one coordinate j, call it the reserve, and let C be the F_3 row code of the punctured matrix A without j. Write N=n-1, d=dim C, and A_w=|{u in C: wt(u)=w}|. Define

    Z = 3^(-d) sum_(w=0)^N A_w (-1)^w 2^(N-w),
    E_- = sum_(w odd) A_w 2^(-w).

**Theorem 1.** Z is exactly the number of core sign assignments whose every row dot is zero modulo 3. It is an even nonnegative integer. In particular

    c(B) >= max(0, Z/2-b)
         >= max(0, ceil((1-E_-) 2^(n-2) / 3^d)-b).

If w_o is the minimum odd weight in C, then E_- <= (3^d-1)2^(-w_o). Thus, for any tau>0 with w_o >= d log_2(3)+tau,

    c(B) >= (1-2^(-tau)) 2^(n-2) / 3^d - b.

The exact spectrum, rather than a minimum distance of the entire code, is relevant: even low-weight codewords can only help this lower bound. If d=o(n) and E_-<=1-2^(-o(n)) along a sequence, the residual exponent is 1-o(1). More generally if E_-<=1-epsilon for a fixed epsilon>0, the exponent is at least 1-(d/n)log_2(3)-o(1). Even at d<=n/2-1 this is >=1-(log_2 3)/2-o(1)=0.20751875...-o(1), strictly above the general prime-shell exponent 0.188721875... **whenever the spectral hypothesis holds**.

Proof. Choose a basis of C, so the punctured column vectors are v_i in F_3^d and span it. With omega a primitive cube root of unity, character orthogonality gives the exact number of core signs x_i in {+1,-1} with sum_i x_i v_i=0:

    3^(-d) sum_(a in F_3^d) product_i (omega^(a dot v_i)+omega^(-a dot v_i)).

Each factor is 2 if a dot v_i=0 and -1 otherwise. The basis parametrizes C injectively, giving the displayed Z (the usual full-weight dual-code character count). Core negation preserves the zero condition and reverses the parity of the number of minus signs, since N is odd. Hence exactly Z/2 core signs have even parity. Set the reserve sign +1. Every such full sign word is even, and its raw dot with every center is congruent to that center's reserve sign, either +1 or -1 modulo 3. It has no zero raw dot. All have reserve sign +1, so no two represent the same antipodal class. At most b are selected centers. Drop only the negative character terms to obtain the bound; the odd-weight estimate is immediate. QED.

The parity adjustment is essential: it is exact and costs only a factor two, not a factor two in the modular polynomial degree penalty.

### Odd-prime / odd-reserve extension

More generally let p be odd prime, split an odd number s of reserve coordinates from the N=n-s odd core, and let C_p be the core row code of rank d_p. If R reserve sign assignments have nonzero row dots modulo p against every center, the number of full even antipodal classes with all dots nonzero modulo p is at least

    R Z_p / 4,
    Z_p = p^(-d_p) sum_(a in F_p^d_p) product_i 2 cos(2 pi (a dot v_i)/p).

Indeed each reserve sign pattern has exactly Z_p/2 compatible core parities by negation, and folding costs two. Subtract b for outside classes. If every nonzero codeword has weight >=w, then Z_p >= 2^N p^(-d_p) [1-(p^d_p-1) cos(pi/p)^w], because the largest absolute nontrivial cosine is cos(pi/p). The single-coordinate p=3 case gives the particularly efficient factor 1/2 per nonzero coordinate and the sharper odd-weight formula above.

This isolates one concrete structural sufficient condition for zero bad factors (qk=0): a small odd reserve with an odd-prime witness, and a large low-complexity core with a positive zero-sum spectral certificate.

## 2. A new difficult family: binary rank n/3, linear mismatch, no bounded dyadic witness

**Theorem 2.** There is an infinite sequence n=3^ell+1, ell odd, and b=n/2-1 center classes with all the following simultaneous properties:

* binary affine rank r=(1/3+o(1))n;
* minimum mismatch of Q(w)=wt(w)/2 mod 2 with an affine functional on their span at least (1/6-o(1))b;
* distinct signed columns and all unordered binary column differences distinct;
* no nonempty signed real null block of size at most floor((n-1)^(1/4));
* no all-good modular witness at any fixed dyadic level eventually;
* c(B)>=2^((1-o(1))n), by Theorem 1, with no bad factors at odd modulus 3.

Thus the dyadic obstruction persists in a medium binary-rank family outside the range where the earlier exterior-degree theorem guarantees an exponent improvement by rank alone. The odd-prime core method bypasses it. We do not claim these examples are extremal for the uniform residual problem.

### 2.1. Rows, directions, and exact binary rank

Let X=F_3^ell, M=3^ell, n=M+1, b=(M-1)/2. Coordinates are the M points and one reserve *. A direction is a nonzero linear functional lambda on X up to nonzero scalar; there are (M-1)/2 directions. Choose one representative per direction. For c in F_3, define the binary row h_(lambda,c) by

    h_(lambda,c)(x) = 1_(lambda(x)=c), x in X;
    h_(lambda,c)(*) = 1.

Each row has weight 3^(ell-1)+1 congruent to 2 mod 4, hence is even with Q=1. The three rows of a direction sum to the all-one vector, hence to zero in V=E_n/<1>. Different direction planes are linearly independent in this quotient. To prove this, restrict a relation to X and take additive Fourier transforms over F_4, which contains primitive third roots of unity and has characteristic coprime to |X|. The transform of a function depending only on lambda(x) is supported on {0,+lambda,-lambda}. Distinct directions have disjoint nonzero frequency pairs. A constant sum thus forces each direction function constant, so its three coefficients are equal. Those are precisely the all-one relations. Each direction plane has dimension two.

The polar pairing between different direction rows is zero: their core supports intersect in 3^(ell-2) points, and the reserve contributes one, yielding even intersection. Within one direction distinct rows have only the reserve in common, hence pairing one. Thus each direction plane is nonsingular, and distinct planes are mutually orthogonal.

Let p0=floor(log_2 ell), and reserve p0 distinct directions. Include every class of their direct-sum subspace W0, of dimension and polar rank 2p0 (so 2^(2p0) centers, including zero). For sufficiently large ell this is o(M). Write

    b-2^(2p0) = 3T+e, 0<=e<=2,
    T_A=floor(T/2), T_B=T-T_A.

From directions not used for W0, choose T_A directions for type A triples: include all three rows of each. For each of T_B type B triples, use two distinct previously unused directions and include x=h_(lambda,0), y=h_(mu,0), x+y. Finally include e single rows from further unused directions. Enough directions exist: the total used is p0+T_A+2T_B+e=(1/4+o(1))M < (M-1)/2. All classes are distinct by the direct-sum assertion, including the zero class in W0. Their span, also their affine hull since zero is included, has dimension 2p0+2T+e=(1/3+o(1))n.

In every triple x,y,x+y, the sum of any affine functional on its entries equals its constant term. The sum of Q over a type A triple is 1. Over a type B triple it is 0, since Q(x+y)=Q(x)+Q(y)+x dot y and the directions are distinct. At least one mismatch is unavoidable in each triple of whichever type opposes the common constant. Therefore the minimum mismatch is >=min(T_A,T_B)=(1/6-o(1))b.

By [Agent15's dyadic subspace obstruction](modular-signature-agent15.md), Theorem 2, the full W0 forces a normalized dot divisible by 2^a for every even word whenever p0>=2^a-1. Thus no raw-dot mod-2^(a+2) witness exists eventually for each fixed a. The nonsingularity just proved checks the hypothesis of that theorem.

### 2.2. Distinct signed columns and unique pair differences

Choose the T_A directions uniformly without replacement outside the reserved p0. All the properties below hold simultaneously with probability 1-o(1), and the other directions may then be selected arbitrarily as above.

In the rows of a type A triple, a point coordinate has one-hot binary column indexed by lambda(x), while the reserve has column 111. Thus a pair of different point coordinates has difference zero in a direction if their projections coincide, otherwise a two-hot vector encoding the unordered pair of projected values. A reserve-point pair has the complement of a one-hot vector, always two-hot.

For distinct points x,y, a positive fraction of directions has lambda(x-y)!=0, and a positive fraction has lambda(x-y)=0. The first separates their columns; the second separates their pair difference from any reserve-point pair. Two distinct reserve-point differences are separated by a direction distinguishing their point coordinates.

For two distinct unordered point pairs {x,y}, {u,v}, if x-y and u-v are not proportional, a direction annihilating the first but not the second separates the differences. Such directions constitute a fraction bounded below by an absolute positive constant. If they are proportional, they are equal up to sign over F_3, so their midpoints (x+y)/2 and (u+v)/2 must differ. A direction nonzero on both x-y and the midpoint difference separates the unordered projection pairs by their different sums. Again a positive constant fraction of directions works (independence gives 4/9 among all functionals; proportionality gives 2/3). Removing p0 directions changes each fraction by o(1).

There are O(M^4) tests and T_A=(1/12+o(1))M independent-in-the-hypergeometric-sense draws. For any separating set occupying fraction c>0, the probability of missing it is at most (1-c)^T_A. A union bound proves all tests pass. Including zero as a center means every column has zero in that row, so no two distinct columns can be complements. The signed-column and difference assertions hold for the full matrix, since a distinction in a type A row persists after adding rows.

### 2.3. No short signed real null block

Suppose a nonzero z in {-1,0,+1}^n supported on <=floor(M^(1/4)) coordinates has real dot zero against all type A sign rows. Write S=sum_(x in X) z_x and S_(lambda,c)=sum_(lambda(x)=c) z_x. The three equations for a type A direction are S-2S_(lambda,c)-z_*=0, which force S=3z_* and S_(lambda,c)=z_* for every c. Consequently the ordinary complex Fourier coefficient of z restricted to X at lambda is zero, and so is the one at -lambda. If the restriction is zero then the equations also force z_*=0, impossible.

For a nonzero function on X with support size s, its unnormalized complex Fourier transform has support at least M/s: Parseval gives sum |hat z|^2=M sum |z|^2, while Cauchy-Schwarz bounds each squared coefficient by s sum |z|^2. Since z is real, the nonzero nonconstant frequencies occur in opposite pairs. At least (M/s-1)/2 directions are therefore forbidden for the type A selection. Removing p0 directions leaves >=M/(3s) for large ell uniformly for s<=M^(1/4). The chance all T_A draws avoid them is exp(-Omega(M/s)). The number of signed blocks under consideration is exp(O(M^(1/4) log M)), so their union failure probability tends to zero, since M/s>=M^(3/4). Combining with Section 2.2 proves the simultaneous existence assertion.

### 2.4. Low-degree ternary row code and near-full residual entropy

The sign function of h_(lambda,c) on X, reduced modulo 3, is

    1-2 1_(lambda(x)=c) = 2-(lambda(x)-c)^2 in F_3.

The sign of a binary sum of rows is the pointwise product of their signs. Consequently every core row sign is a polynomial over F_3 of total degree at most D=max(4,4p0): type A degree 2, type B at most 4, W0 at most 4p0. Every word in the ternary row code C is the evaluation of such a polynomial. Thus

    d_3 = dim C <= binom(ell+D,D) = exp(O((log ell)^2)) = M^o(1).

Reduce each variable exponent using x_i^3=x_i, preserving evaluations and not increasing total degree. A nonzero reduced polynomial of total degree <=D in ell variables has at least 3^(ell-D) nonzero evaluations. For completeness induct on ell: write its leading power t in the last variable (0<=t<=2); the nonzero leading coefficient has degree <=D-t and at least 3^(ell-1-D+t) nonzero inputs by induction. At each such input there are at least 3-t nonzero values of the last-variable polynomial; (3-t)3^t>=3. The constant case starts the induction; if the lower bound is fractional it remains valid. Reduced nonzero polynomials are nonzero functions by the same induction.

Hence the minimum nonzero codeword weight is >=M/3^D=M^(1-o(1)). In particular (3^d_3-1)2^(-M/3^D)=o(1). The reserve coordinate theorem now gives

    c(B) >= (1-o(1)) 2^(M-1) / 3^d_3 - b = 2^((1-o(1))n).

Every counted representative is an odd-modulus witness, notwithstanding the failure of every fixed dyadic witness. This proves Theorem 2.

## 3. Why the ternary route is conditional, not a new uniform solution

An all-row mod-3 witness need not exist. Include the 16 center rows consisting of every even binary pattern on five coordinates, and zero on the remaining coordinates (n>=36 divisible by four). For any test word the five-coordinate XOR weights range over 0,2,4 or 1,3,5. Their three local raw dots differ by four, so cover all residues modulo 3. The remaining dot is common to these rows, and some total dot is divisible by 3. Adding further centers cannot remove this obstruction.

Indeed the same construction defeats any fixed odd prime p using all even patterns on 2p-1 coordinates. Such obstructions may coexist with near-full real residual density: choose all other centers to be supported on a common exceptional block of size O(log n) large enough for b distinct even patterns. If the sign sum outside the block exceeds its size in absolute value, all real dots are nonzero. The central binomial bound shows all but O(log n/sqrt(n)) of the raw cube, up to the factor two for conditioning on even parity, satisfy this. This illustrates why no uniform claim follows from a single fixed modulus.

The remaining uniform obligation is to control the families for which every promising core has large negative spectral mass or no useful odd-prime reserve, together with the existing dyadic qk bottleneck. A natural next target is a puncturing/decomposition theorem for ternary codes with sparse obstructions to a full-weight dual vector; the exact weight-enumerator formula makes that obligation precise. The elementary code character identity itself is classical; novelty is claimed only provisionally for the reserve reduction and the constructed hypercube family. No new original-problem count.

## 4. Exact diagnostics and reproducibility

Run python3 ../sims/check-ternary-residual-agent22.py (standard library). Forty-eight exact small families compare the signed integer character sum with exhaustive zero-core and residual enumeration, check parity halving, and test the negative-weight inequality; ten zero-core counts are zero, illustrating the genuine limitation. The d=3,5 construction checks exact binary rank, polar blocks, mismatch triple sums and ternary rank. At d=5 (n=244, b=121) the selected example has binary rank 74, ternary rank 121, mismatch lower bound 17, distinct columns and all 29,646 pair differences distinct. The d=3 seed is too small to satisfy the distinctness properties; the theorem is asymptotic. The finite ternary ranks are not evidence of the asymptotic estimate, which is analytic. All assertions passed. The 16-pattern mod-3 obstruction is checked for all 32 local assignments. Independent review and scoped external priority requested.
