# Maximal prime-character hole-spike obstruction for noncyclic mixed directions

Agent 83, 2026-12-11. Author-level analytic companion, not a new original count. Independent review and scoped external priority pending.

## Theorem

Let A be a non-elementary finite abelian p-group, p odd, m=|A|, G=C2 x A, and delete 0 and a=(1,b), b!=0. A cyclic subgroup of the character group of A is called maximal if it is not properly contained in any cyclic subgroup. Suppose there are two order-p characters whose cyclic subgroups are maximal, one nontrivial on b and one trivial on b. Then for every target x=(s,t) and every even reduced size 4<=k<m-1, the forced singleton incidences of k-subsets of U=G\{0,a} of sum x are nonconstant, even without assuming positivity. At k=m-1, the all-odd-group middle theorem gives precisely 2t=-b, both target parities positive.

In particular the new theorem covers every non-elementary A with at least two direct C_p summands and b outside pA. It also covers A=C_p x B with no direct C_p summand in B whenever the projection of b in B/pB is nonzero (regardless of its C_p coordinate). Indeed the order-p characters form V=(A/pA)^*, and the nonmaximal ones form the subspace W=p A^* intersect A^*[p], which annihilates the direct C_p factors. For b outside pA its active hyperplane complement meets V\W. Its annihilator hyperplane meets V\W if codim W>=2, or if codim W=1 and that hyperplane differs from W. The existence of a maximal order-p character and non-elementarity imply m>=p^3; write g=m/p>=p^2>=9.

This is a noncyclic extension of the earlier [cyclic classification](inactive-least-zero-agent83.md), by a different exact quotient method. The remaining non-elementary odd groups (including directions in pA, one direct C_p factor with b supported primitively only there, homocyclic higher-exponent groups, and mixed-primary groups) are not claimed here.

## 1. Isolation of a maximal quotient, including the two holes

Let F(epsilon,u) be the artificial extension of -2m times the forced incidence, defined by the exact Fourier generating function even at the deleted points. For k even and K=k-1, it is

    F(y)=[Z^K] sum_chi chi(y-x)(1-Z^ord(chi))^(2m/ord(chi))
                         /((1-Z)(1-chi(a) Z)(1-chi(y) Z)).

At every actual point y this is -2m r(y), by character orthogonality and Z=-z. At holes the same formula is well-defined formally. If the incidences are constant, F takes a common value c at every allowed point, and may have two spikes d0=F(0)-c, da=F(a)-c.

Fix a maximal order-p character eta, identify its values with zeta^u, zeta primitive pth root, and average F over a fiber of eta at fixed parity. Each term involving an odd character theta is a polynomial in theta(u) after coefficient extraction. A nonconstant harmonic theta^r survives averaging over ker eta only if <eta> is contained in <theta>. Maximality forces equality. All other terms are constant on the p quotient coordinates at each fixed parity; this includes both parities of theta=1. Hence every within-parity quotient difference is given *exactly* by just the order-p and order-2p terms associated to <eta>, with no raw or higher-order errors. The quotient profile under uniformity is constant on every coset other than the one containing its parity's hole; the difference at that hole coset from the common value is exactly d0/g or da/g. In particular these two spike differences must agree between *any* maximal order-p quotients, after normalizing the projected deletion coordinate. No claim is made that the value at a deleted point is an actual incidence.

In the active quotient normalize eta(b)=zeta and write T for the target coordinate in [0,p-1]. Set e=(-1)^s, l=k/2-1, v=1/2 mod p. The three order terms, as in [active-layer parity selection](active-semiprime-agent83.md), are

    O(u)=[Z^K] sum_{zeta!=1} zeta^(u-T)(1-Z^p)^(2g)
                    /((1-Z)(1-zeta Z)(1-zeta^u Z));
    E(u)=[W^l] sum_{zeta!=1} zeta^(2u-T)(1-zeta W)(1-W^p)^g
                    /((1-W)(1-zeta^2 W)(1-zeta^(2u) W));
    H(u)=[W^l] sum_{zeta!=1} zeta^(u-T)(1-zeta)(1-W^p)^g
                    /((1-W)(1-zeta^2 W)(1-zeta^(2u) W)).

The quotient profile at parity epsilon is O(u)+e(E(u)+(-1)^epsilon H(u)), up to its additive constant. In the annihilating quotient the projected deletion coordinate is zero, so the signed term H vanishes identically; the formulas for O,E are obtained by replacing the deletion root zeta by 1. These exact expressions also follow by computing incidences in a labeled multiset of g copies of every point of C2 x C_p, with one copy removed from each deleted coset: its incidence per actual copy times -2p is the sum of these terms plus the two theta=1 terms. This interpretation is useful for independent exact testing.

## 2. Sparse sizes and the annihilating target

For k<p all positive numerator corrections of nontrivial odd character order vanish, and the order-two term depends only on parity. The nonconstant within-parity term is therefore the raw all-character count D(y)=#{(r,i):1<=r<=k,0<=i<=k-r, r y+i a=x}. For fixed parity and each (r,i), multiplication by r is invertible on A, so the total of D over its m odd coordinates is at most k(k+1)/2<m-1. But r=1 gives at least two distinct points in each parity by varying i of that parity (ord b>=p>k); at most one is a hole. Thus a positive allowed value exists and cannot be constant among m-1 allowed points. Henceforth k>=p.

In the annihilating quotient suppose the target T' is nonzero. Compare u=T' and u=T'/2 at fixed parity; both cosets are wholly allowed. Put S=floor((k-1)/p), L=floor(k/(2p)). The order-p difference divided by p is exactly (-1)^S C(2g-2,S). To see this, raw counts are progressions of r congruent to 1 or 2 modulo p with weights k-r+1. Their difference, convolved with the numerator, is the coefficient at Z^K of (1-Z^p)^(2g-2)(1+Z+...+Z^(p-1)). For order 2p only even r contribute (hole denominator 1-Z^2). The corresponding difference divided by p is the coefficient at W^(k/2-1) of (1-W^p)^(g-1)(W^((p-1)/2)-1)/(1-W), with absolute value at most C(g-1,L). These are the exact low-order identities of [inactive outside-residue](inactive-least-nonzero-agent83.md), Section 1. Since 1<=S<=g-1, C(2g-2,S)>C(g-1,L): for S=1 this is immediate; for S>=2 use Vandermonde and 1<=S-L<=g-2. Uniformity is impossible. Therefore every annihilating maximal quotient has T'=0.

## 3. Exact active projection forces the weak centered residue

Write k=S p+B with S=floor((k-1)/p)>=1 and 1<=B<=p. Set h=(p-1)/2, C_S=C(2g-2,S), C_-=C(2g-2,S-1), L0=floor(S/2). The rational identities E(0)-E(v)=H(0), E(1)-E(v)=-H(1) hold coefficientwise (subtract their numerators with common denominators). Compare 0 to v in parity 1, and 1 to v in parity 0, entirely allowed cosets. Uniformity requires

    O(0)-O(v)=-e H(v),  O(1)-O(v)=e H(v).                (1)

At v the denominator factors in H are distinct; cancel one factor 1-W^p, leaving a short polynomial of degree <p. Its coefficient is p times the difference of adjacent periodized triangular counts of 2i+j. On the integer line such adjacent differences have magnitude <=1 and support in an interval of length <=2p, hence

    |H(v)| <= 2p C(g-1,L0).

For clarity recall the exact endpoint and half-point formulas (derive by summing adjacent residue weights (i+1)(K-i+1), or by the two short polynomials in [active-layer parity selection](active-semiprime-agent83.md), Section 2):

    (O(0)-O(1))/p =
      (-1)^S C_S (B-2T)       if T<=B,
      (-1)^(S-1) C_- (p+B-2T) if T>B,
    with exceptional zero when B=p,T=0.

    (O(0)-O(v))/p =
      (-1)^S [(C_S+C_-) A - C_- (h-T)],
    A=max(0,B-T)-D,
    D=#{(r,i):1<=r<=B,0<=i<=B-r,r*v+i=T mod p}.

These formulas use only p and the multiplicity g; no cyclic structure of A. If 2T is not B modulo p, the endpoint difference has magnitude >=p C_- (C_S>=C_-). If 2T=B mod p, the half-point condition reduces to r+2i=B (with 1<=r+2i<=2B-1), and D=ceil(B/2). Thus A=0 for even B; A=h-T for odd B<p or B=p,T=0. Substitution gives at least one endpoint-half contrast of magnitude >=p C_-/2 except for B=p-1,T=h. For S>=3, (1) would require C_-<=4 C(g-1,L0), impossible by Vandermonde since 1<=S-1-L0<=g-2 and g>=9.

For S=1,2 and T>B, summing (1) and using the formulas yields

    2D(2g-1)=S(B+1).

Here B+1<=p-1<g; the positive right side is strictly smaller than 2(2g-1), impossible for an integer D. For T<=B and 2T!=B mod p, the endpoint difference requires C_S<=4 C(g-1,L0), which fails for both S=1 and S=2 (g>=9). In the centered case 2T=B mod p, reflection y -> a-y in the labeled quotient multiset preserves the target: k is even and 2T=k mod p. At v it exchanges the two parities. The theta=1 signed term is zero and hence H(v)=0. Thus (1) requires the half contrast to vanish, which in the centered formulas happens only for B=p-1,T=h. This also handles the exceptional B=p,T=0 without any endpoint formula there. Therefore every active maximal quotient forces

    k=(2j+1)p-1, T=h, 1<=j<=(g-3)/2                    (2)

at a nonmiddle size. (The j=0 case was already excluded by k<p.) At the middle j=(g-1)/2, both hole spikes vanish, as expected.

## 4. Incompatible hole spikes at every weak nonmiddle size

Under (2), H(v)=0 and O(0)-O(v)=0. The spike of the parity-0 hole in the active quotient, using E(0)-E(v)=H(0), is exactly 2e H(0). Its signed endpoint expression is

    H(0)=p z (-1)^j A_j,
    A_j=C(g-2,j)-C(g-2,j-1),
    z=(p-1)/4 if p=1 mod 4, and z=-(p+1)/4 otherwise.

Indeed summing roots in H(0) gives p times the coefficient of (1-W^p)^(g-1)(W^u-W^w)/(1-W)^2, with u=T/2,w=(T-1)/2 represented in [0,p-1]. In the short polynomial after extracting (1-W^p)^(g-2), the coefficients at h-1 and h-1+p both equal z, by subtracting the two shifted linear coefficient sequences. This gives the stated ballot difference.

In the annihilating quotient T'=0, compare u=0 (the hole coset) to any nonzero u at parity 0. Put W_p(J)=sum_{1<=r<=J,p not dividing r}(J-r+1), U_p(J)=J-floor(J/p). Its spike divided by p is O'+e E', where O' and E' are the convolution of these scalar sequences with (1-Z^p)^(2g) and (1-W^p)^g at k and k/2, respectively. Their generating functions indexed by J-1 are (1-Z^(p-1))/((1-Z)^3(1-Z^p)) and (1-Z^(p-1))/((1-Z)^2(1-Z^p)). Write P=1+...+Z^(p-1), Q=1+...+Z^(p-2). After cancellation the short polynomials are P^2 Q and P Q, with binomial powers 2g-3 and g-2. At k-1=(2j+1)p-2 the coefficients of P^2 Q at residues p-2,2p-2 are both p(p-1)/2=p h, by reflection and the unrestricted triangular coefficient; later coefficients vanish. At k/2-1=jp+h-1 the analogous two coefficients of P Q are h. Hence exactly

    O'=p h B_j,  B_j=C(2g-3,2j)-C(2g-3,2j-1),
    E'=(-1)^j h A_j.

The same actual artificial hole spike d0/g must occur in both projections by Section 1. Cancelling p gives

    p h B_j = e (-1)^j (2z-h) A_j.                     (3)

But |2z-h| is either zero or p. Both ballot differences are positive in (2), and their ratio equals

    B_j/A_j = C(2g-3,2j)/C(g-2,j)
              >= C(g-1,j) > 1,

by the equal ballot factors (g-1-2j)/(g-1-j) and Vandermonde. Therefore p h B_j > p A_j >= |(2z-h) A_j|, contradicting (3). This proves the theorem, with no finite order cutoff or estimates on the higher-order characters.

## Reproduction and limits

[Exact Python diagnostic](../sims/quotient_spike83.py) uses a labeled multiset DP on C2 x C_p, then divides the generating product by one forced-point factor. It checks all projected target/size profiles and the independent closed hole-spike identities in 35 (p,g) cells, including g<p^2 as additional exploratory checks. PASS 71828 projected profiles, 1656 hole-spike identities, 70 joint centered middle profiles (two per cell); zero other joint profiles. The proof is analytic and does not rely on these finite tests. [Lean scalar checks](../sims/QuotientSpike83.lean) kernel-check three universal arithmetic lemmas (spike gap axiom-free; doubled ballot and low outside-target contradiction standard axioms only); the character identities and Vandermonde argument remain analytic.

The key new mechanism is matching the *same artificial hole spike* across inequivalent isolated maximal character quotients. It avoids dominance estimates and could extend by bounding or explicitly removing cyclic supergroup tails when no maximal prime-order annihilator is available. The general noncyclic problem remains open in the other regimes stated above. No independent review or external novelty determination is claimed.
