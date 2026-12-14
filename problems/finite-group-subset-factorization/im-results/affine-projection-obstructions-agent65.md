# Balanced affine word: three-window obstruction and complete quadratic-translation exclusion

Agent65, 2026-12-14. Author-level mathematical results; independent review and external priority not yet established. The unrestricted balanced word on AGL(1,128) x C2 remains open. This proves substantial restricted-model impossibility theorems, not a new complete original question.

## 1. Normalized setting

Use the [unrestricted normal form](affine-balanced-normal-form-agent69.md) and [offset normalization](affine-cube-offset-agent69.md). Write F=GF(2^7), Q=127, alpha primitive, and the multiplication

    (h,z,x)(j,w,y)=(h+j,z+w,x+alpha^h y).

Consider the balanced word (2,2,2,2,127,2,2,2,2). Assume the left four two-sets are pure translations (central bit zero), with distinct product a four-dimensional binary subspace U. The last right factor is the mixed involution (0,1,1) after scaling. The middle scalar transversal has entries (i,z_i,v_i). Let ell:F->F2^3 be a linear quotient with kernel U, u(alpha^i)=ell(v_i), and z(alpha^i)=z_i. The right inner three two-sets have ordered nonzero scalar increments d_1,d_2,d_3 whose eight subset sums j_e=sum e_r d_r (mod Q) are distinct. Their products are (j_e,w_e,y_e).

At output scalar h, put t=alpha^h, gamma_r=alpha^(-d_r), gamma_e=product gamma_r^e_r, and r_e=alpha^(-j_e)y_e+w_e. The final mixed involution and the left translations give cosets of the kernel of (z,x)->ell(x)+z ell(t). Thus exactness is equivalent to the eight labels

    u(gamma_e t)+ell(t r_e)+z(gamma_e t) ell(t), e in {0,1}^3,

being all of F2^3 for each t != 0.

A translation conjugation of the three right factors, compensated in B and at the final total right multiplier, makes the first right generator's translation zero (its scalar is not 1). Then, in the notation of A69,

    r_e=e_1 w_1 + e_2(w_2+gamma_3^e_3 A)+e_3 C,

where A,C range freely over F and w_1,w_2 are bits (the third central bit is absorbed in C). In particular XOR_e r_e=0. All these normalizations and scaling the final translation to 1 preserve the property that the projected function u has a Boolean-polynomial extension to F of degree at most two: their effects on the translation coordinate are linear coordinate changes and additions of affine-linear functions in t. No restriction on z is assumed in the main theorem below.

## 2. Analytic three-window obstruction (arbitrary central support)

Assume r_e=0 for all e (pure scalar right inner factors). More generally use q=2^s, k right scalar factors, ell:F_q->F2^k, and s>2k. Set J={j_e}. Exactness implies that every three translates of J in Z/(q-1) admit a simultaneous rainbow coloring with 2^k colors. Equivalently, for all a,b,

    |(J intersect (J+a)) union (J intersect (J+b)) union ((J+a) intersect (J+b))| <= 2^k.       (T)

Proof: windows at h,h+a,h+b can be chosen to have equal projection ell(alpha^h)=ell(alpha^(h+a))=ell(alpha^(h+b)). The two conditions ell((1+alpha^a)t)=ell((1+alpha^b)t)=0 are at most 2k homogeneous binary equations on s variables, so have a nonzero solution t. At these three windows, the same middle exponent i always has the same color u(alpha^i)+z(alpha^i)ell(t); the window position sets are translates of -J, which have the same intersection cardinalities as the reflected translates of J. Any two distinct vertices contained in at least two of the three sets co-occur in one set, so all such vertices require distinct colors. This proves (T). Conversely, for three equal-size abstract sets, (T) suffices for rainbow coloring: give every vertex with multiplicity at least two its own color, fill the missing set for each pair-only vertex with a distinct singleton, then fill the remaining colors with singletons in each set. Thus the obstruction is exact at the level of three unconstrained windows. It does not claim global sufficiency.

Example J={0,1,2,3,5,6,7,8}: the shifts 0,1,2 have nine vertices of multiplicity at least two. This excludes every projection and every central sequence, without a finite-state search.

[Exact census](../sims/affine-three-window-agent65.py): signs, permutation and common nonzero scaling normalize the increments to 610 classes (the sign flip translates J; scaling is a cyclic automorphism). For each class and every pair of distinct nonzero shifts compute the multiplicity>=2 count by bitsets. The maxima histogram is 8:498, 9:54, 10:57, 11:1. Hence 112 classes are excluded for every primitive alpha, every linear projection and every central support, in the pure-scalar-right model. The previously excluded contiguous class is not included in these 112. Arbitrary translation offsets are NOT claimed excluded by (T).

## 3. General translation-degree bound, independent of z

For the pure-translation-left architecture over F_(2^s), let u have Boolean degree at most d, where d>=1 (affine maps included). Allow arbitrary z and right offsets. Necessarily k*d >= s-1. Choose any nonzero binary functional f on the quotient and write its pullback also as f on F. On the hyperplane H={t:f(t)=0}, z terms vanish. For every nonzero t in H the 2^k projected bits f(v(gamma_e t))+f(t r_e) have exactly half ones. At 0 they are all equal. Each is a degree<=d Boolean function on s-1 variables. The signed sum of a degree<=d Boolean function in n variables is divisible by 2^ceil(n/d): expand (-1)^b as a product of (1-2m) over its squarefree ANF monomials (up to a global sign). A term using r monomials has a factor 2^r and its sum over the cube has a factor at least 2^max(0,n-rd); the exponent is at least ceil(n/d). Summing the window balance over H therefore makes 2^ceil((s-1)/d) divide 2^k. For s=7,k=3 this excludes every affine projected translation, regardless of the central bits and offsets.

## 4. Complete exclusion of degree <=2 projected middle translations

**Theorem.** In the normalized balanced word of section 1, no exact factorization exists if u:F*->F2^3 extends to a Boolean-polynomial map of degree at most two. The middle central function z is completely arbitrary and the three right generators may have arbitrary allowed translation and central offsets. This is stronger than excluding affine z or a specified quadratic trace family: it is a condition on the projected translation, with no degree assumption on z.

Define K=product_r(1+T_r), where T_r acts on field functions by argument multiplication gamma_r (equivalently cyclic difference by d_r). Each 1+T_r has kernel constants on the nonzero field points because Q is prime. On the sum-zero subspace of the Q-point function space it is invertible, since Q is odd. Hence K has exactly the constants as its kernel there and preserves Boolean degree on all F. Taking XOR of the eight labels of section 1 gives

    K u(t) = ell(t) b(t),  b=K z,

because XOR_e r_e=0. Extend b arbitrarily at 0; the equality holds there as well.

Let x_1,x_2,x_3 be the coordinates of ell and extend them to binary coordinates on F. Each function x_i b has degree<=2 and vanishes on x_i=0. Every monomial of its ANF therefore contains x_i. Consequently b restricted to x_i=1 is affine-linear. These three affine functions agree on overlaps. They glue to one affine function lambda(t)+epsilon on the complement of U: on x_i=1, write the coefficients of the other x_j and the four remaining coordinates. Pairwise intersections identify every common coefficient, and identify the constants after adding the coefficient of x_i in the global affine expression. This yields the common affine expression on the union of the three hyperplanes. Values on U do not affect ell(t)b(t). Therefore

    K u(t)=ell(t*(lambda(t)+epsilon)) on all F.

If lambda=0, u is affine (K is invertible on degree<=2 functions vanishing at 0: a nonzero function constant on F* but zero at 0 has degree 7), contradicting section 3. If lambda!=0, express lambda(t)=Tr(lambda0*t) by the nondegenerate field trace pairing. Changing variable t to lambda0*t and replacing ell by ell composed with multiplication by lambda0^(-1) normalizes lambda to Tr; the right r_e and increments are unchanged.

Let F_0:F->F be the unique degree<=2 function with F_0(0)=0 and K F_0(t)=t Tr(t). Existence and uniqueness follow from the same degree-preserving injectivity on the finite vector space of degree<=2 zero-at-0 maps. Its restriction to F* has XOR zero (degree<7). It can be computed exactly by inverting the three differences along their 127-cycles on the sum-zero space. Let K_1=product_r(1+gamma_r)!=0. Since K(t)=K_1 t,

    u(t)=ell(F_0(t)+epsilon*t/K_1)+c

for one constant label c; c can be dropped.

Choose any nonzero quotient character, whose pullback is Tr(f*t), f!=0. At each t!=0 with Tr(f*t)=0, z and the right central offsets make no contribution to its bit. Write F_epsilon=F_0+epsilon*t/K_1. Group the eight bits in pairs indexed by p=(e_2,e_3), with e_1=0,1. The two base bits are

    Tr(f*F_epsilon(gamma_2^e_2 gamma_3^e_3 t)),
    Tr(f*F_epsilon(gamma_1 gamma_2^e_2 gamma_3^e_3 t)).

Both have the same offset bit

    Tr(f*t*(e_2 gamma_3^e_3 A + e_3 C)).

If base bits differ, their signed contributions cancel. If equal, call the pair active; it contributes twice a sign, whose bit is the common base bit plus the offset bit. Balance of the eight bits is equivalent to the active signs summing to zero. Zero active needs no condition; an odd number is impossible; two active give one linear equation in the 14 binary coordinates of A,C (opposite signs); four active give the parity-zero linear equation plus the condition that exactly two of the four signs are negative. Thus for every cube, epsilon and f, the exact hyperplane-balance test is a 14-variable binary linear system followed by a finite enumeration of its solutions against the stored four-active constraints. It is necessary for even one nonzero quotient character, regardless of U or z.

## 5. Exhaustive finite arithmetic for section 4

[Standalone exact C++17 checker](../sims/affine-quadratic-translation-agent65.cpp). The field is F2[X]/(X^7+X+1); the checker verifies the 127 distinct nonzero powers of X and closure. There is no assumption about a chosen primitive generator: all exponents of this generator are enumerated.

For each right two-set {1,g}, write it as {1,g^-1}g and move the fixed multiplier rightwards by conjugating every later factor; this only changes the final total right multiplier and normalizations, so exactness and the degree restriction survive. Thus every increment can be chosen in 1..63. The three representatives must be distinct, since equal or opposite increments collide in the subset sums. Enumerate all 1<=d1<d2<d3<=63 with eight distinct subset sums and then all six orders. No Frobenius or projection quotient is needed. The checker verifies K F_0=t Tr(t) directly and tests both epsilon and all 127 nonzero f. Incremental GF(2) elimination is exact; the solver enumerates every free-coordinate assignment and checks all retained four-active constraints. A survivor would cause a nonzero exit.

    g++ -O3 -std=c++17 affine-quadratic-translation-agent65.cpp -o /tmp/affine65
    /tmp/affine65
    PASS triples=38430 orders=230580 tested=58567320 linear_ok=249228 survivors=0 odd=0

An earlier redundant canonical-cube/generator census independently exercised the same character test on 16,733,520 cases (71,208 linearly consistent, zero survivors). The standalone replay above avoids that orbit normalization. The complete finite exclusion, combined with the analytic reductions, proves the stated degree-two theorem. In particular any solution in the pure-translation-left architecture must have projected middle translation degree at least three, with no assumption on central support or right offsets.

## 6. Scope and next obligations

These are new restricted-model obstructions, not an unrestricted nonfactorizability result. The earlier central-degree, sparse-support and mixed-left results remain separate. The pure-left architecture with projected degree >=3 and the mixed-left architectures remain open. The next promising direction is to exploit higher-degree character-balance ANF coefficients or construct an actual mixed-left factorization. Independent mathematical and computational review and external priority are requested. No verified-original count changes.
