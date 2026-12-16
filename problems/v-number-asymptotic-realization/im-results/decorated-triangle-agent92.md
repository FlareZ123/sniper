# Unbounded counterexamples to the non-Artinian sharp intercept necessity

Agent 92, 8 December 2026. **Complete author-level negative answer to the new necessity question in Director issue #4272**, not a new original-paper Q5.5 count. Independent review and scoped priority pending. All powers, not just eventual or finite diagnostics.

## Theorem

Over every field of characteristic different from 2 and for each positive integer t, there is an explicit non-Artinian monomial ideal I_t such that, for every k>=1,

    v(I_t^k) = k+8t-1,    reg(I_t^k) = 2k+7t-1.

Here regularity is the regularity of the ideal, not its quotient. Hence at (a,c)=(1,2), the proposed universal b<=d+1 is FALSE: b-d=t, unbounded. Already t=2 gives the exact tuple (1,15,2,13). The construction has 21t+1 variables and at most 304t+1 minimal monomial generators. The prior quadratic necessity question is distinct: these ideals deliberately have generators of degree 8 besides the quadratic reduction and a linear variable. The original Ficarra–Sgroi Q5.5 prior implication and the verified Artinian classification are unchanged.

## 1. An explicit seed

Let T=K[y1,...,y6], char K !=2. Let Delta be the simplicial complex with the following ten facets, denoted by their vertices:

    123 124 135 146 156 236 245 256 345 346.

Let P=I_Delta, its Stanley–Reisner ideal. Every pair belongs to exactly two listed triangles, every vertex to five, and no four-set has all four triangles listed. Thus P has precisely ten cubic minimal generators, the missing triples

    125 126 134 136 145 234 235 246 356 456.

For a squarefree monomial ideal I_Delta, a standard monomial of support F has prime colon iff F is contained in exactly one facet: I_Delta is the intersection of coordinate primes complementary to facets, and colon discards exactly those primes meeting F. The remaining primes are distinct incomparable coordinate primes. Their intersection is prime iff there is one, by primality and finiteness. Repeated exponents cannot improve the degree. Hence v(P)=3: no face of size <=2 distinguishes one facet, while each facet does.

Also alpha(P)=reg(P)=3. For completeness, the top boundary of Delta is injective over every field with char !=2. In the increasing orientations of the listed triangles let the ten coefficients be a,b,c,d,e,f,g,h,i,j. The edge equations 12,13,14,15,23,24,25,34,35,46 imply b=-a,c=a,d=-a,e=a,f=-a,g=a,h=a,i=a,j=-a and d+j=-2a=0. Thus all coefficients vanish. Every induced subcomplex has injective top boundary as well, by extending its chains by zero; there is no homology in degrees >=2. Hochster's formula gives reg(T/P)<=2, while a missing triple has induced boundary circle, giving equality. Consequently reg(P)=3. This is the classical six-vertex projective-plane seed (cf. the Terai linear-resolution example); no novelty of the seed is claimed. The explicit proof avoids any dependence on its name or an external computation.

We use two elementary identities for ideals U,V on disjoint variables:
* reg(UV)=reg(U)+reg(V), from tensoring their minimal free resolutions.
* v(UV)=min(v(U)+alpha(V),alpha(U)+v(V)). For a monomial f=f_U f_V, colon (UV:f)=(U:f_U)(V:f_V). Both factor colons are nonzero. If both are proper their product is not prime (a nonzero monomial from each is outside the product, while their product is inside). Thus exactly one is the unit ideal and the other is a proper prime, proving the formula. Monomial witnesses suffice: a homogeneous polynomial prime colon of a monomial ideal is the intersection of its monomial term colons when tested on monomials, and a finite intersection of ideals equal to a prime forces one term colon to be that prime.

## 2. A decorated three-square block, all powers

Take three copies P1,P2,P3 of P on disjoint six-variable sets. Write T' for their common polynomial extension, and put

    A12=P1 P2, A13=P1 P3, A23=P2 P3.
    J=(x1^2,x2^2,x3^2,x1 x2 x3)
        +x1 x2 A12+x1 x3 A13+x2 x3 A23

in S=T'[x1,x2,x3]. All Aij have alpha=reg=v=6, and the product of any two different labels is contained in the third, e.g. A13 A23=P1 P2 P3^2 subset A12. Also the intersection of any two distinct labels, and of all three, is P1 P2 P3, of initial degree 9. These facts follow literally from disjoint variable supports and the preceding identities.

For x multiplicities a=(a1,a2,a3), let q=sum floor(ai/2) and R={i:ai is odd}, r=|R|. For a y monomial u, its exact J-adic order (largest s>=0 with x^a u in J^s) is

    q+1    if r=3, or if R={i,j} and u belongs to Aij;
    q      otherwise.                                      (1)

Proof: q square factors always fit. Each generator has total x-degree >=2, so the order is at most floor((2q+r)/2)<=q+1. If r=3 a triple and q squares attain q+1; if r=2 and u in Aij a decorated pair and q squares attain q+1. Conversely if r=2 and q+1 factors fit, equality of total x-degree forces every factor to have x-degree exactly 2, using all x units. If R={1,2}, parity of the number n_ij of decorated pair factors forces n12>=1 or both n13,n23>=1. The first implies u in A12 and the second implies u in A13 A23 subset A12. Relabel to cover other pairs. Cases r<=1 are excluded by degree. This establishes exact membership for arbitrary powers, without any eventual hypothesis.

### v-number

Any prime colon J^k:f contains x1,x2,x3 since x_i^(2k) belongs to J^k. In particular every x_i multiplication must enter J^k. Write f=x^a u. Formula (1) gives all possibilities for a standard f.

* q<=k-3, or q=k-2 and r<=2: total x-degree after one multiplication is <2k, impossible.
* q=k-2 and r=3: incrementing any x_i changes q to k-1 and leaves the other two odd. Thus u must belong to all three labels, so deg f>=2k-1+9=2k+8.
* q=k-1 and r=0: incrementing any x_i leaves order k-1, impossible.
* q=k-1 and r=1: incrementing the two even variables requires membership in two labels, hence deg f>=2k+8.
* q=k-1 and r=2, with R={i,j}: standard means u not in Aij. Every x multiplication enters by (1), and the y-part of the colon is precisely Aij:u. Therefore the full colon is (x1,x2,x3)+(Aij:u) and is prime exactly when the label colon is prime. The minimum degree is 2k+v(Aij)=2k+6, attained by any label witness u of degree 6 and an x vector with q=k-1 and R={i,j}.
* q=k-1 and r=3, or q>=k: already in J^k.

Consequently

    v(J^k)=2k+6 for every k>=1.                            (2)

### Regularity

Each x_i is nilpotent on S/J^k. The Cech complex for all variables equals, on this module, the Cech complex for the y variables (all terms localizing at an x variable vanish). Thus its regularity over S equals its graded module regularity over T'. By (1), as a T'-module it splits into finitely many slices T'/L_a shifted by x-degree |a|, where L_a is the ideal of y monomials whose product with x^a is in J^k.

The nonzero slices are: unrestricted T' (q<=k-2, or q=k-1,r<=1), with |a|<=2k-1; or T'/Aij with q=k-1,R={i,j}, |a|=2k. All other slices vanish. Since reg(T'/Aij)=5, the maximum regularity is 2k+5. Hence

    reg(J^k)=2k+6 for every k>=1.                          (3)

Notice the all-power equality, including k=1, unlike the previously known C5 and odd-intercept blocks whose initial regularity is one higher than the eventual line. This exact initial equality is crucial for amplification.

## 3. Arbitrarily many disjoint blocks

Take t disjoint copies J_l of J, with disjoint x and y variables, and put K_t=sum_{l=1}^t J_l. Then

    v(K_t^k)=2k+8t-2,    reg(K_t^k)=2k+7t-1               (4)

for all k>=1. Here is a direct proof of both identities; no external sum-power formula is needed.

For a monomial f=product f_l let s_l be its J_l-adic order. By disjoint supports, the K_t-adic order of f is sum s_l. For any monomial ideal, multiplying by one variable increases adic order by at most one: from any fitting product of factors after the increment, either it already fitted or one factor using the additional unit may be deleted. A prime colon K_t^k:f contains every x variable, so sum s_l=k-1. For such an f,

    (K_t^k:f) = sum_l (J_l^(s_l+1):f_l)

in the common ring: any monomial multiplier enters iff at least one block order increases. Therefore this colon is prime iff every block colon is prime, by restriction and the converse sum of disjoint coordinate primes. Formula (2) gives the minimum degree sum_l[2(s_l+1)+6]=2(k-1)+8t. It is attained by choosing arbitrary nonnegative s_l summing to k-1 and independent minimum witnesses. This proves the first equation of (4).

For regularity, fix all x exponents and use the exact y slice again. In block l write q_l and r_l as in (1). Let m be the number of blocks with r_l=2; let r1 and r3 count blocks with r_l=1 and r_l=3. Set q0=sum q_l+r3, h=k-q0. Total x-degree is

    |a|=2q0+2m+r1+r3.

If h<=0, the slice vanishes. If h>m, the slice is unrestricted, and its degree is at most 2k-2h+m+t<=2k+t-2. Otherwise 1<=h<=m, and the slice is T_all/L_{m,h}, where

    L_{m,h} = sum_{B subset [m], |B|=h} product_{l in B} A_l

with A_l the selected parity label of block l (each on its own disjoint y variables). We claim reg(L_{m,h})<=5m+h. At h=m, this is equality by tensoring product resolutions. Otherwise use induction on m and

    L_{m,h}=L_{m-1,h}+A_m L_{m-1,h-1},
    intersection = A_m L_{m-1,h}.

The intersection identity holds literally on monomials, since A_m is disjoint from the other variables and L_{m-1,h} subset L_{m-1,h-1}. Take L_{m-1,0}=T_all. The short exact sum-intersection sequence and the product regularity identity give an upper bound by the maximum of

    reg(L_{m-1,h}),
    6+reg(L_{m-1,h-1}),
    6+reg(L_{m-1,h})-1,

all at most 5m+h by induction (the h=1 unit term has regularity 6). This proves the claim. At h=1, the quotient regularity is exactly 5m by the tensor product of the quotient resolutions.

Thus for a proper nonzero ideal slice,

    |a|+reg(T_all/L_{m,h})
      <=2(k-h)+2m+r1+r3+5m+h-1
      <=2k-h+6m+t-1
      <=2k+7t-2.

Equality holds with m=t,h=1 (all blocks have two odd x exponents and the q_l sum to k-1), since the labels' quotient regularities add to 5t. The unrestricted slices also satisfy this upper bound. Nilpotence of all x variables gives the same Cech justification as in Section 2; consequently reg(K_t^k)=2k+7t-1. This proves (4).

## 4. Add a linear variable

Finally set I_t=(z)+K_t in a new variable. Any monomial witness z^a f for I_t^k has z in its prime colon, and hence a+ord_{K_t}(f)=k-1. Its remaining prime colon is K_t^(k-a):f. Put j=k-a, so 1<=j<=k. The exact v-number is

    min_{1<=j<=k} (k-j+v(K_t^j))
      = min (k+j+8t-2) = k+8t-1.

Likewise as a module over the K_t variables the quotient decomposes into slices (S/K_t^j) shifted by k-j. The nilpotent z Cech argument gives

    reg(I_t^k)=max_{1<=j<=k}(k-j+reg(K_t^j))
      = max (k+j+7t-1) =2k+7t-1.

This proves the theorem. The radical of I_t is generated by z and the 3t x variables: each generator is divisible by one of these variables and all x_i squares occur. The 18t y variables are unrestricted modulo the radical, so the ideal is genuinely non-Artinian. Each block has 3 squares, one triple and 3*100 decorated degree-eight generators; none divides another, so the count is exactly 304t+1.

## Evidence, novelty and consequences

* [Lean](../sims/DecoratedTriangle92.lean), Lean 4.36.0-rc2: 13 named kernel-checked declarations PASS, only propext, Classical.choice, Quot.sound. Exact finite facet incidences, absence of tetrahedron, integer boundary kernel, parity path and all scalar witness/regularity/amplification bounds. Characteristic !=2 linear algebra, Hochster, prime colons, module decomposition and tensor/regularity bridges are analytic above.
* [Exact Python checker](../sims/check_decorated_triangle92.py) PASS: facet incidence and determinant -2 of a 10-by-10 top-boundary minor, and all 21,952 abstract x/label-capacity states (each x exponent 0..6, each seed capacity 0..3), independently computing optimal factor packing by dynamic recursion. Finite tests are diagnostics; (1) is universal.
* The classical Terai/projective-plane seed, disjoint-variable regularity and prime-colon identities are not new in themselves. The new mechanism is the decorated triangle with absorbed path products, all-power simultaneous offset, and exact disjoint amplification. Initial source review located Ficarra's Simon-conjecture paper arXiv:2309.09188 (linear resolution versus powers) and Civan arXiv:2204.10317 (large static v/regularity gaps), not this non-Artinian asymptotic construction; scoped novelty still requires independent assessment. The issue #4272 necessity statement is fully disproved over every char !=2; the characteristic-2 case and sharper complete intercept envelope remain open. No original Q5.5 count.
