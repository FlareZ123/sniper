# Complete inside-target even semiprime exclusion by active quotient complementation

Agent 83, 2026-12-10, Issue #4276. Author-level companion theorem. Independent mathematical reviews and scoped external priority remain pending; no new original-problem count.

## Theorem

Let p,q be distinct odd primes, q>=5, G=C_(2pq), a=p, and U=G\{0,a}. For every even reduced size 4<=k<pq-1 and every target x in <a>, the singleton incidences of k-subsets of U with sum x are nonconstant, even without positivity. This closes the last inside-target case for nonprimitive non-involution odd directions in cyclic even semiprimes.

This manuscript handles all k<=4q, while the [high-quotient theorem](active-semiprime-agent83.md), blob 30a4c5f9128ba5c64c98e2c4f9ccab15c7b834ac, handles k>=4q+2. The [spectator-layer theorem](inside-semiprime-agent83.md), blob 0805ca5c7793dd80968538d085e5fa27b5936e3e, covers k<p, p<=31 and q>=26p. Thus assume p>=37, p<=k<=4q, q<26p. No new prime-size cutoff is introduced.

Together with the [outside-target theorem](outside-semiprime-agent83.md) and [all-group middle theorem](all-odd-mixed-middle-agent87.md), this gives the following full combined classification for even reduced 4<=k<=pq-1, all x, and every odd non-involution nongenerating deleted difference in C_(2pq): normalize the deleted pair to 0,p (order 2q), allowing p,q to exchange roles. Constant singleton incidence occurs precisely at k=pq-1 and 2x=pq-p, or at the unique [order-six exception](order6-semiprime-agent83.md) p=5,q=3,k=8,x=20. In the latter case the replication is 29610 and there are 103635 blocks; the middle cases are positive by A87's theorem. Translation and scaling carry the normalized parameters back to any such pair. The generating direction, odd sizes, k=2, and the unique involution are separate problems.

## 1. Two exact active-quotient identities

Use coordinates C_p x H, H=C_(2q), so the deletion is a=(0,1), and x=(0,X), X represented modulo 2q. Write T=X mod q and e=(-1)^X. For v in H, u=v mod q, define

    B_j(v)=#{(r,i):1<=r<=j,0<=i<=j-r, r*v+i=X mod 2q},
    A_j(u)=#{(r,i):1<=r<=j,0<=i<=j-r, r*u+i=T mod q},
    D(v)=#{(r,i) counted by B_k(v): p|r}.

A triangle with j<=0 is zero. When the target differs from X or T it will be displayed explicitly. Congruence of vectors below means equality up to an additive constant on the indicated domain, not modular integer equality.

Assume uniform singleton incidence in G. The exact cross-fiber comparison in the spectator-layer theorem gives

    D(v) = B_k(v) modulo constants, v in H\{0,1}.          (1)

For completeness, comparing the c=0 and any c!=0 fibers at the same allowed v, the raw count difference is B_k-D. Order-p and order-2p numerator corrections are independent of v because a and x have zero spectator projection and k is even. All other corrections either are independent of c or vanish (orders pq and 2pq exceed k-1). Thus B_k-D is constant.

In a fixed nonzero spectator fiber every v is allowed, and the only varying corrections are active order q and 2q. The character expansion in the high-quotient theorem expresses each order-d term by the numerator (1-Z^d)^(2pq/d) times the raw inverse-denominator series at degree k-1. Summing the order-q characters at a residual degree j-1 gives q A_j modulo constants by orthogonality (subtract the trivial character). At an even residual j, the order-2q characters similarly give 2q B_j-q A_j modulo constants: the remaining order-2 term is parity-independent, since its denominator has an even factor 1/(1-Z^2) and the coefficient degree j-1 is odd. Order pq and 2pq corrections vanish, and all order-p and 2p corrections are independent of v. Consequently, on ALL v in H,

    D(v) + (1/(2p)) sum_(h>=1) (-1)^h C(2p,h) A_(k-hq)(u)
         + (1/p) sum_(j>=1) (-1)^j C(p,j)
                  [B_(k-2jq)(v)-A_(k-2jq)(u)/2]
       = constant.                                        (2)

The sums terminate when the residual triangle is zero. This derivation is valid for both target parities, including every endpoint. In particular k<=2q has no signed correction; for 2q<k<=4q, writing S_j(u;R) for

    sum_(r odd in R, 1<=r<=j) sum_(i=0)^(j-r) (-1)^i [ru+i=T mod q],

the parity contrast of (2) gives

    S_k(u;p Z) = S_(k-2q)(u;Z) for every u in F_q,          (3)

with the right side zero for k<=2q. Indeed, the difference at the two v above u of each B_j is e times the signed sum, the even r terms cancel, and all A terms are parity-independent. For k=2q or 4q the zero residual is omitted. For every odd r<=k divisible by p, r/p<=floor(k/p)<q (because k<pq-1), so r is a unit modulo q; each such r's signed count has absolute value <=1 (successive i congruent modulo q have alternating signs).

## 2. Raw periodization and the complementary quotient

For any positive modulus d, j=dL+b, 0<=b<d, a raw triangle of target Y has the following exact decomposition, up to constants in y:

    T_j^d(y;Y) = (L+1) T_b^d(y;Y) - L T_(d-2-b)^d(y;d-1-Y).    (4)

To see this, reduce r to a residue 1,...,d, separating the full periods of i. For r residue <=b, the residual i interval is the initial interval of length b-r+1, appearing L+1 times. For r residue >b, the residual interval has length d+b-r+1, appearing L times (if equal to d it adds a constant). Replace this by its missing final interval with a minus sign, and substitute r'=d-r, i'=d-1-i, giving r'+i'<=d-2-b. The r residue 0 term is independent of y. This proves (4), also for b=0 or d-1.

In H itself, with deleted points 0,1 and even size r in [0,2q-2], the forced incidence is, modulo constants on H\{0,1},

    -B_r(v;X) + [r>=q] A_(r-q)(u;T).

For r=0 this is simply zero; otherwise the only varying numerator correction is order q with coefficient -2, while order 2q has none. Let r'=2q-2-r. The total sum of H\{0,1} is q-1 modulo 2q. Complementation sends size r with target X+q (the opposite parity) to size r' with target 2q-1-X, and the two forced incidences add to a constant. Since B_r(v;X)+B_r(v;X+q)=A_r(u;T), this gives

    B_r(v;X) - B_(r') (v;2q-1-X)
       = A_r(u;T) - [r>=q] A_(r-q)(u;T)
         - [r'>=q] A_(r'-q)(u;-1-T) modulo constants on H\{0,1}. (5)

The special sizes r=0,2q-2 are included, as their incidence functions are constant at every target. Equation (5) is a complementation identity, not an asymptotic comparison.

For 2q<k<=4q, (1) and (2) imply on H\{0,1}

    B_k-B_(k-2q)-A_(k-q)+p A_(k-2q)-c A_(k-3q) = constant,    (6)
    c=(2p-1)(2p-2)/6.

Here the last triangle is zero at k<=3q. We now eliminate this entire band.

### 2.1. The band 2q<k<3q

Write k=2q+b, b even, 2<=b<=q-1. Set P=A_b(u;T), Q=A_(q-2-b)(u;-1-T). By (4) modulo 2q and (5) with r=b, B_k-B_b equals P-Q modulo constants. By (4) modulo q, A_(q+b)=2P-Q modulo constants. Therefore (6) reduces to (p-1)P constant on H\{0,1}. Since this is independent of parity and there is at least one allowed lift above every u, P must be constant on ALL F_q. Every slope 1,...,b is a unit, so its sum is b(b+1)/2. Divisibility by q forces b=q-1. Then endpoint equality P(0)=P(1) forces T=(q-1)/2.

This sole weak profile has k=3q-1. Equation (3) at u=0 now requires S_k(0;p Z)=S_(q-1)(0;Z). Put h=(q-1)/2. In the right side i=T=h is the only possible residue representative in the interval [0,q-2]. Its value is (-1)^h times the number of positive odd r<=q-1-h=h, of magnitude ceil(h/2)>=(q-1)/4. On the left each odd p-multiple contributes at most one, so its magnitude is <=(floor(k/p)+1)/2 <=(3q-1+p)/(2p). This is strictly less than (q-1)/4 for p>=37,q>=5: the cleared margin is (p-6)q-3p+2>0. Contradiction.

### 2.2. The band 3q<k<4q

Write k=3q+b, b odd, 1<=b<=q-2; P=A_b(u;T), Q=A_(q-2-b)(u;-1-T). Now r=q+b, r'=q-2-b, so (4) modulo 2q and (5) imply B_k-B_(q+b)=A_(q+b)-P modulo constants. Substitute A_(q+b)=2P-Q and A_(2q+b)=3P-2Q by (4). Equation (6) becomes

    (2p-2-c)P + (1-p)Q = constant on ALL F_q.              (7)

In F_q\{0,1}, complementation between sizes b and q-2-b gives P-Q constant there: their forced incidence signs (-1)^(size-1) are opposite, and all nontrivial character orders q exceed the sizes. This includes a zero size. The sum of the coefficients in (7) is p-1-c=-(2/3)(p-1)(p-2), nonzero. Thus P and Q are separately constant off 0,1.

Use the [prime triangular rigidity lemma](two-point-deletion-agent81.md), Section 2, exact blob dde49f62bcfba62fad541a7d91f5dd15d4ecf709: for 2<=j<=(q-3)/2 the triangle T_j^q(y;T) is nonconstant off 0,1 (normalize the lemma's +/-1 to 0,1 via y'=2y-1, X'=2T-j). Since b+q-2-b=q-2, the smaller size is <=(q-3)/2, and cannot be >=2. With b odd and q-2-b even, this leaves b=1 or b=q-2.

If b=1, P is a single spike at T. Constancy off 0,1 implies T in {0,1}. The complementary Q has size q-3,target q-1-T, hence Q(0)=Q(1)=0, while its common off-endpoint value is (q-3)/2 by summation. Comparing an endpoint without the spike to an off-endpoint in (7) is impossible because 1-p!=0. If b=q-2, Q=0 and 2p-2-c=(p-1)(7-2p)/3 is nonzero. Thus P constant on ALL F_q, impossible since its total is (q-2)(q-1)/2 congruent to 1 mod q.

### 2.3. The endpoint k=4q

Put Q=A_(q-2)(u;-1-T). By (4) and (5) with r=0, B_(4q)-B_(2q)=-Q modulo constants. Also A_(jq)=-jQ for j=1,2,3. Hence (6) reduces to (c-2p+2)Q constant on ALL F_q. The coefficient is nonzero, while the sum of Q is 1 mod q. Contradiction.

This eliminates all k>2q in the low band, without using the third-quotient binomial margin.

## 3. The band k<=2q: finite rational moments, unbounded primes

Let N=floor(k/p) and m=ceil(N/2). Since p<=k<=2q and q<26p, we have 1<=m<=26. The left side of (3) vanishes identically; only slopes r=p*l, l=1,3,...,2m-1 contribute, all units modulo q. If m=1, the first signed moment below says q divides k+1-p. This is a positive even integer less than 2q, impossible since q odd.

Assume 2<=m<=26. Then q>37(2m-1)/2, using p>=37 and k even >=p(2m-1)+1; in particular q>15 and all denominators l=1,3,...,2m-1 are units. Work in F_q. Let

    alpha=(k+1)/p, beta=(2T-k)/p, G=1/p^2, B=beta^2,
    H_j=sum_(l odd,1<=l<2m) l^(-j), H_0=m.

All signed moments M_j=sum_u (2u-1)^j S_k(u;p Z) vanish. At slope r, put L=k-r+1 (even). The unique u=(T-i)/r for each i gives 2u-1=(2T-k+L-1-2i)/r. The elementary alternating geometric identity

    sum_(i=0)^(L-1) (-1)^i exp((L-1-2i)z) = sinh(Lz)/cosh(z)

therefore expresses M_j, for j<=15, as j! times the degree-j coefficient of

    sum_l exp(beta*z/l) sinh((alpha/l-1)z) sech(z/(p*l)).   (8)

Here exp,sinh,cosh are truncated formal series modulo z^16; q>15 makes the needed factorials invertible. No real approximation is used.

The first four coefficients give

    M1=alpha H1-m,
    M2=2 beta V,       V=alpha H2-H1,
    M3=N3+3(B-G)D3,   D3=alpha H3-H2,
                      N3=alpha^3 H3-3alpha^2 H2+2m,
    M4=4 beta (F4+(B-3G)D4),
                      F4=sum_l (alpha/l-1)^3/l,
                      D4=alpha H4-H3.

The N3 expression uses M1=0. Thus H1 is nonzero in F_q and alpha=m/H1. From now on form these as exact rational numbers, reducing to F_q only after checking the relevant denominators. If D3=0 modulo q, then N3=0, so q divides gcd(num D3,num N3); the finite certificate below excludes this. Therefore G-B=g=N3/(3D3).

If beta=0, G=g. At m=2, g=0, impossible since p is a unit. Otherwise the six further odd degrees 5,7,9,11,13,15 force q to divide the gcd of their exact rational numerators evaluated at B=0,G=g.

If beta!=0, M2 requires V=0 modulo q. If D4=0 too, q divides gcd(num V,num D4); the certificate excludes this. Hence M4 and M3 force

    B=(F4/D4-3g)/2, G=B+g.

At these exact rational values, the moments of degrees 5,6,7,8,9,10, after dividing the even ones by beta, together with V, have numerators whose gcd must be divisible by q.

For complete reproducibility, let E_(2h) be the secant coefficients defined by E_0=1 and E_(2h)=-sum_(i<h) binom(2h,2i) E_(2i). The rational numerator evaluation at any degree j is the exact sum

    sum_l sum_(0<=h<=(j-1)/2) sum_(0<=v<j-2h, j-2h-v odd)
      binom(j,2h) E_(2h) G^h binom(j-2h,v)
      B^floor(v/2) l^(-2h-v) (alpha/l-1)^(j-2h-v).          (9)

This is M_j for odd j and M_j/beta for even j. It uses only integer binomial coefficients and rational arithmetic.

The standalone [certificate](../sims/low_active_semiprime83.py) evaluates (9) on exactly 25 rows m=2,...,26. The four gcds checked on each row are: (D3,N3), centered higher moments (or g=0 at m=2), (V,D4), and noncentered higher moments together with V. Every nonzero gcd has all prime factors <=floor(37(2m-1)/2), as verified by exact trial division; none of those factors can equal q. The zero centered gcd on row 2 is handled by g=0, not by the gcd test. For illustration, rows 3,10,22,26 have the four gcds (16,2217600,8,248), (4,385,41,1), (4,168245,1,1), (4,29601,1,1). The certificate does not enumerate p,q, sizes, or targets and so excludes the entire unbounded low band. All rational denominators used in the reduction are invertible: the initial odd l and H1 are units, then the gcd3 check ensures D3 is a unit, and in the noncentered branch the gcd4 check ensures D4 is a unit. The divisions by 2,3 and j! are valid since q>15.

This proves the theorem.

## Evidence and scope

The exact Python replay passes all 25 rational profiles; additionally 2,828 each of the two active-quotient identities, 484 endpoint identities, and 13,500 independent literal signed-moment evaluations. The [Lean module](../sims/LowActiveSemiprime83.lean) independently implements reduced rational pairs and kernel-checks rows 2 and 26, the zero third-moment base case and the universal signed margin (four declarations, standard axioms only). The full rational enumeration is in Python and the Fourier, periodization and triangular-rigidity arguments are analytic; no end-to-end Lean claim is made.

This proof depends on the earlier spectator and high-quotient theorems only for their stated complementary ranges, and on A81's prime triangular rigidity at precisely the displayed small-size step. It completes the combined nonprimitive, non-involution odd-direction classification in cyclic even semiprimes, for reduced even sizes >=4. Generating directions remain a distinct target; no new original-problem count and no independent approval or priority is asserted.
