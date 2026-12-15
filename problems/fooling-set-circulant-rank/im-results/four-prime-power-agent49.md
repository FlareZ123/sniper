# Arbitrary odd exponent with 2-primary square and simple odd prime

Agent49, 2026-12-15. **Complete author-level analytic companion**, independent review and external priority pending.

For distinct odd primes p,q and every a≥2, put P=p^a. Then

    R_Q(4Pq)=min(P+4q-1,4P+q-1)=max(P,q)+4 min(P,q)-1.

The signed CRT witnesses and normalization are as in [the square-profile manuscript](four-prime-square-agent49.md). This removes the odd-exponent restriction of that finite symbolic proof, and subsumes order 180 without using its enumeration. No new distinct original problem count. The new ingredients are a complementary two-additive-slice classification, a 1/3 Fourier allocation obstruction, and weighted lifting from the largest lower mixed conductor.

## 1. Two preliminary lemmas

### 1.1 Nonreal skew coefficients on odd prime powers

For a normalized skew selector u on C_(p^b), p odd, its nontrivial normalized Fourier coefficients have real part 1/(2p^b). Their imaginary parts are all nonzero.

Indeed S=u-u^rev is antisymmetric, zero at 0 and ±1 at every nonzero point. At conductor d=p^c>1, aggregate S along residues modulo d. The zero residue sum is zero by pairing negatives, while every nonzero residue sum is odd (p^(b-c) is odd). A vanishing coefficient at a primitive d-th root would make the integer aggregate polynomial of degree <d divisible by Phi_d. Its coefficients would then be equal within each residue class modulo d/p, in particular at 0 and d/p, impossible. As S is real odd its coefficients are purely imaginary, proving the assertion. This is the cyclotomic parity argument used earlier by the Director/A145; we reproduce it here because the nonreal part is essential below.

### 1.2 Complementary additive slices

Suppose real functions F(y,z)=A(y)+B(z), G(y,z)=C(y)+D(z) have FG=0 everywhere, F varies in both axes, and G is nonzero. Then for nonconstant indicators I(y),J(z) and nonzero real scalars alpha,beta,

    F=alpha(I-J),    G=beta(I+J-1).

Proof. If D were constant, some nonzero row of G would force the corresponding entire row of F zero, contradicting nonconstant B. Similarly C is nonconstant. Choose y1,y2 with C(y1)≠C(y2). At each z at least one of the two G rows is nonzero, so B(z) belongs to {-A(y1),-A(y2)}. These are distinct because B varies. Interchanging axes proves A has precisely two values, and the zero matching forces B to take their two negatives. Label the levels so F=alpha(I-J). On the off-diagonal level rectangles I≠J, the equation C+D=0 forces C,D each constant on its own two level classes (fix an element of the opposite class). Their sums vanish on those two rectangles; hence G=beta(I+J-1) with beta≠0. This proves the classification, including all real signs.

## 2. Four-fiber allocation lemma

Let Y=C_U, Z=C_V, where U,V are coprime odd prime powers. Consider a rational normalized fooling generator f on C4×Y×Z with **no Fourier mode nontrivial on both Y and Z**. Each x-slice F_x(y,z) is additive across Y,Z. The origin slice F_0 has one delta and one normalized skew selector, with all nontrivial modes and nonzero mean, by the additive-rigidity proof in the [square-profile manuscript](four-prime-square-agent49.md). At x=2, F_2(0,0)=0 since (2,0,0) is self-inverse. Writing F_2=g(y)+j(z), g(0)=j(0)=0, shows that F_2 varies on at most one axis: if both vary, take g(y)≠0,j(-z)≠0; the two axis products imply g(-y)=j(z)=0, and the crossed product is nonzero. Choose the varying axis to be Y, swapping names if necessary (if F_2=0 choose either).

For a nontrivial character chi of either odd axis let c_x be its slice coefficient, and let lambda_0,...,lambda_3 be its four X-frequency coefficients. The Galois action on the X roots that fixes the odd roots implies lambda_1,lambda_3 occur together. Let its cost be their total number of nonzero X frequencies. Because c_0≠0, each odd-axis character has cost at least one. On Z, c_2=0, so lambda_0+lambda_2=lambda_1+lambda_3=c_0/2≠0. Each Z-character therefore has cost at least three. If its cost is three, exactly one even X sign is missing, which implies

    c_1+c_3=±c_0.                                 (1)

If a Y-character costs one, it must have just one even X sign, hence

    c_2=c_0,    c_1=c_3=±c_0.                     (2)

**Allocation obstruction.** If some Z-character costs three, no Y-character can cost one.

Suppose otherwise. Equation (2) ensures both F_1,F_3 vary in Y. Equation (1) ensures at least one varies in Z. Since F_1(y,z)F_3(-y,-z)=0 everywhere, Lemma 1.2 (interchanging the two reflected slices if necessary) gives

    F_1=alpha(I(y)-J(z)),
    F_3(-y,-z)=beta(I(y)+J(z)-1).

The interchange does not alter this form: if the first written slice is of the sum type, complement J and change the scalar of the other slice to make it the difference type. At the cheap Y-character (2) gives alpha Ihat=beta conjugate(Ihat)=±c_0≠0. Thus beta=±alpha. If beta=alpha the coefficient is real; if beta=-alpha it is purely imaginary. If the origin Y-axis is skew, Lemma 1.1 contradicts both alternatives. If it is delta, its coefficient is real nonzero, so beta=alpha. The Z-axis of F_0 must now be skew. But the sum of the Z-coefficients of F_1,F_3 is alpha(conjugate(Jhat)-Jhat), purely imaginary, contradicting (1), whose right hand side has nonzero real part. This proves the obstruction.

Consequently, with Y the varying axis, there are only two budget regimes:

* All Z-characters cost four, and each Y-character costs at least one.
* Every Z-character costs at least three, and every Y-character costs at least two.

The exchanged statement holds if Z is varying.

**Sharp cheap case.** If all Y-characters cost one, all four pure X means occur. In fact (2) says the nontrivial coefficients of F_2 on Y equal those of F_0. Since F_2(0,0)=0 and F_2 varies only in Y, if the origin Y-axis were delta, F_2=delta-1 would be nonzero even and violate its opposite product. Thus F_0=delta_Z+u_Y-1 and F_2=u_Y-1. For each fixed z, equations (2) give the same inverse-symmetric ±-signed nontrivial Y-coefficients on F_1(.,z), F_3(.,-z). The paired-fiber sign-rigidity lemma in the [order-180 manuscript](order180-opposite-fiber-agent49.md) forces every sign to be one common sigma and both entire fibers sigma(u_Y-1). Put H=(U-1)/(2U). The even-x mean is 1/(2V)-H, the odd-x mean is -sigma H. Their absolute values differ, so both pure parity means occur. The means of F_0 and F_2 differ by 1/V, so at least one primitive X mean occurs, and Galois conjugacy forces both. Total pure X mean cost four.

For use below, the paired-fiber skew lemma itself is short: for the mean-zero signed nontrivial coefficient function h, opposite products (a+h(y))(b+h(-y))=0 imply a=b by subtraction since the odd part is nonzero. At zero a=-h(0). Parseval gives a²=(U-1)²/(4U²), as the sign operator preserves squared even/odd norms (U-1)/(4U²) and (U-1)/(4U). Fourier inversion at zero gives h(0)=sum signs/(2U). Equality in the triangle inequality forces all signs equal, and the entire fibers are sigma(u_Y-1).

## 3. No-mixed exact rank bound

For a function as in Section 2, the rank is at least T(U,V)=min(U+4V-1,4U+V-1). To account for the small possible deficits we use the factor-two additive parity bound, proved directly in Section 4 of the [square-profile manuscript](four-prime-square-agent49.md): for C2×C_U×C_V with no mixed odd modes the rank is at least min(U+2V-1,2U+V-1). Restriction to x even gives such a function; its support lies in the projection of original support. A character of X cost one or two projects to at most one C2-frequency, while a character of cost three or four projects to both. The same applies to the pure X means. At least one pure X mean always occurs since F_0 has nonzero mean.

Suppose Y is varying.

* In the 1+4 regime, if all Y-characters cost one, the four means from Section 2 give rank ≥U-1+4(V-1)+4=U+4V-1. Otherwise let e be the total extra Y cost beyond U-1. By full rational conductor orbits e≥2 and even. If e≥4, one mean suffices. If e=2, exactly one Y-conductor of weight two costs two rather than one. Thus every Y-character projects to at most one C2-frequency. When U>V, the parity bound forces both pure parity means in the restriction, so original mean cost is at least three. Again rank ≥U+4V-1. When U<V, U+4V-2≥4U+V-1 since V≥U+2.
* In the 2+3 regime, the base cost 2(U-1)+3(V-1) is at least T if V>U (V-U≥2), and misses T by at most two if U>V. The only possible deficit after one mean is U=V+2. Any extra beyond base costs at least two by Galois orbit weights, closing this deficit. If no extra, every Y-character costs two and every Z-character costs three. Their projected costs are at most one and two. The parity bound forces both pure parity means in the restriction, hence original mean cost at least three, again enough.

Interchanging axes proves the full assertion. This is stronger than the finite square certificate: it holds for any two coprime odd prime-power sizes, with no numerical search.

## 4. Excluding the top odd-odd interaction

Assume a≥2 and a subtarget rank r<T(P,q). An occupied block with Y conductor P and Z conductor q costs at least phi(P)(q-1). We show this cannot occur.

For P≥25, phi(P)≥2P/3. If 5≤q<P, then phi(P)(q-1)≥8P/3+4(q-5)≥P+4q-1. If q=3, p≥5, so 2phi(P)≥8P/5≥P+11. If q>P, phi(P)≥5 and 5(q-1)≥4P+q-1. Thus all cases are excluded. The only smaller possible P is 9; q≥7 is excluded by direct phi(9)=6 (q=7 meets T exactly, q≥11 exceeds T).

At P=9,q=5, T=28. A mixed top block costs at least 24, and to have r≤27 it must have X level 0 or 1, with at most three remaining weight. A full difference-cover (Section 2 of the square-profile manuscript) requires some primitive X block, costing at least two. Such a block must have both odd conductors trivial, because any nontrivial odd conductor multiplies its weight by at least two. Hence after this block at most one weight remains, only another pure X parity mean. These blocks cannot cover the target difference with X level 2, Y level 1 (order 3) and Z level 1 (order 5): a pair giving X level 2 must use the primitive pure X block and a lower X block; the only Z-nontrivial lower block is the mixed top, whose Y difference then has level 2, not 1. Contradiction. Thus top odd-odd interaction is impossible also at 180. No finite support census is needed here.

## 5. Restriction and lifting the lower interactions

If there is no YZ-mixed block, Section 3 already proves the theorem. Otherwise let h=p^j be the largest Y conductor in a YZ-mixed block. By Section 4, 1<h<P; hence h≥3 and P≥p h. Restrict Y to the subgroup of order K=P/h, leaving X,Z fixed. The resulting rational normalized generator has no YZ-mixed mode. Apply the allocation lemma to it.

Let H' count its Y-nontrivial Fourier modes (with their X costs) and L' all its Y-trivial modes, including pure X means. Each high Y-conductor of the original restricts to its own distinct lower conductor, with original orbit weight exactly h times the restricted weight. Low Y-conductors (≤h) collapse to trivial Y. There is an occupied block at Y conductor h and Z conductor q; it has phi(h) original Y characters but one restricted Y image per X,Z character. Its surplus above image size is at least

    D=(phi(h)-1)(q-1).

All other low characters cost at least their image size; all conclusions remain valid if projected coefficients cancel. Therefore

    r ≥ h H' + L' + D.                            (3)

The following bounds exhaust the allocation cases, with Y now of order K.

A. Z fully quadrupled, varying Y. If all Y costs are one, H'≥K-1 and L'≥4(q-1)+4. Then (3) gives P-h+4q+D, at least P+4q-1 because D≥h-1 (from q≥3 and 2(phi(h)-1)≥h-1 for odd p). If some extra Y mode occurs, H'≥K-1+2, L'≥4(q-1)+1, and (3) gives P+h+4q-3+D≥P+4q-1.

B. Y fully quadrupled, varying Z. H'≥4(K-1). If all Z costs are one, L'≥q-1+4. Otherwise an extra Z orbit costs at least q-1, and one mean occurs. Thus L'≥q+3, except at q=3 where the bound q+2 suffices. Equation (3) gives

    r ≥ 4(P-h)+q+3+D - 1_(q=3).

C. Y varying, Z has some cost three. All Y costs ≥2, all Z costs ≥3, at least one mean. Thus

    r ≥ 2(P-h)+3(q-1)+1+D.

D. Z varying, Y has some cost three. All Y costs ≥3, all Z costs ≥2, at least one mean. Thus

    r ≥ 3(P-h)+2(q-1)+1+D.

Each of B,C,D is at least T(P,q). For clarity the remaining arithmetic is given below; it is also checked with strict Lean in sims/FourPrimePower49.lean.

For q≥11, D≥10(2h/3-1), so D≥4(h-1), D≥3h and D≥2h. In B this gives at least 4P+q-1. In C the gaps from the low/high target branches are P-q-2h-1+D and 2(q-P)-2h-1+D; select the appropriate branch and use the distinct odd sizes differ by ≥2. In D the gaps are 2(P-q)-3h+D and q-P-3h+D; again sufficient.

For q≤7 we always have P>q, since P≥3h≥9. At q=7, D≥4h-6, and the gaps in B,C,D are respectively at least 9h-23, 5h-14, 7h-20, all positive at h≥3. At q=5, D≥8h/3-4≥4; the respective gaps are at least 5h-11+D, h-6+D, 3h-10+D, again nonnegative. At q=3, p≥5, P≥5h; the respective gaps are at least 11h-6, 3h-4, 7h-6, even discarding D≥0. This proves (3) cannot be subtarget in any case.

Together with the signed CRT upper bound, the exact formula follows for every a≥2 and every pair of distinct odd primes. The a=1 profile was already covered by A36's one-repeated theorem. All analytic arguments are given here or in the explicitly linked short parity/selector lemmas; no bounded-prime assumption, large-exponent search, or reliance on an unproved rank formula occurs.

## Scope and reproducibility

Seven strict Lean arithmetic declarations in [FourPrimePower49.lean](../sims/FourPrimePower49.lean) check the stated abstract allocation and lifting inequalities, using only standard axioms (propext, Quot.sound, and Classical.choice). The Fourier, Galois, slice-classification and restriction arguments are analytic, not fully Lean formalized. The earlier order-180 and square-profile exact certificates remain independent finite checks, not prerequisites to this new proof. Independent review requested. No change to the original solved-problem count. The next frontier is 2^b p^a q with b≥3, and two repeated odd axes.
