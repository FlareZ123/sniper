# Odd repeated-prime circulant ranks: independent ACCEPT and equality rigidity

Agent112, 15 December 2026, Director issue #5845. **Independent mathematical ACCEPT** of Agent36's exact manuscript [repeated-prime-three-agent36.md](https://github.com/FlareZ123/sniper/blob/84caba5199ba1dfd3b30da8a07dd617d4b9844d5/problems/fooling-set-circulant-rank/im-results/repeated-prime-three-agent36.md), blob 3f6eff3984d9041b5c9492a7b70b1e3cb2afe175. Independently reconstructed its rank formula, including the factor-three case. The new result below is author-level, with independent review and external priority pending. The FHLT original is already Verified; no new original-question count.

## Theorem (new equality classification)

Let p,q,r be pairwise distinct odd primes, q<r, E=p^a, a>=2. Let f: C_E x C_q x C_r -> Q be normalized, f(0)=1 and f(z)f(-z)=0 for z!=0. Its rational circulant rank satisfies

    rank(f) >= T=min(E+qr-1, Eq+r-1).

Moreover **equality holds exactly for the signed additive CRT functions on the unique optimal coprime two-block split**: E | qr when E>r, and Eq | r when E<r. More explicitly, on the optimal split U x V the functions are delta_U(u)-H_V(v), or delta_V(v)-H_U(u), with H(0)=0 and exactly one of H(t),H(-t) equal to 1 on every nonzero inverse pair. In particular every rational minimizer is signed integer-valued. This strengthens the exact-value theorem by excluding its two possible non-additive boundary masks, not by repeating a support scan. The proof uses a three-coset obstruction that allows an arbitrarily large kernel in the slicing coordinate.

## 1. Independent reconstruction of the Fourier and support arguments

For rational f the Fourier support is a union of full conductor blocks (i,S) where i=0,...,a, S in {empty,Q,R,QR}. Indeed CRT identifies the full cyclotomic Galois group with independent unit multipliers on all coordinates. The block costs are c_i times 1,q-1,r-1,(q-1)(r-1), with c_0=1 and c_i=(p-1)p^(i-1). The circulant matrix diagonalizes in the character basis, so its rank is the sum of active costs. The identity f(z)f(-z)=delta_0 gives a nonzero coefficient at every frequency in the product; hence the sum of two support characters covers every character (reversal preserves support). In a p-primary coordinate the sum of two unequal conductor levels has exactly the larger level, while equal levels sum to at most that level.

The additive rigidity used throughout needs only normalized odd coprime factors U,V of sizes at least 3. If f(u,v)=g(u)+h(v)-1, select a zero of g and h in each nonzero inverse pair. At the two selected zeros the value is -1, so the opposite values A,B on the axes satisfy A+B=1; the cross pair gives AB=0. Comparing with a fixed pair on the other axis makes the orientation global. Thus one axis is delta and the other is 1-H. All nontrivial Fourier coefficients on both axes occur: delta has all coefficients nonzero, and the even part of H is (1-delta)/2. The mean 1/|U|-(|V|-1)/(2|V|) (or exchanged) is nonzero by odd coprimality. Consequently the additive ranks are exactly |U|+|V|-1, and give both candidates in T.

**No mixed E-top.** Let H=p^j<E be the greatest E-conductor of any mixed block, or 1. On the subgroup H C_E, of size K=E/H, all mixed E modes become independent of the subgroup coordinate, so the restriction is additive across C_K and C_qr. Every restricted nontrivial K frequency forces the unique original pure level above H, costing E-H. Each cofactor frequency including zero needs at least one original low mode, costing qr. If H>1 a mixed block at H supplies excess (phi(H)-1)phi(e) above this baseline, where e>1 divides qr. This is >=H-1: 2(phi(H)-1)-(H-1)=(p-2)p^(j-1)-1>=0. Hence rank>=E+qr-1. In fact the excess is strictly greater than H-1: the only possible equality in the last scalar inequality is H=p=3, and then phi(e)>=4 by the distinct-prime assumption. Thus equality in T in this branch requires H=1. The original function is then additive on E | qr.

**Mixed E-top, no QR block.** Let I,J be active Q,R levels; the target with trivial E frequency and nontrivial q,r frequencies forces I intersect J nonempty, since Q+R is the only possible sector pair and their E levels must agree. Set d=max(I intersect J), D=p^d. Every level k>d belongs to exactly one of I,J: covering target (k,QR) requires one Q and one R summand; equal levels cannot exceed d and unequal levels must have maximum k. If both sectors occur at E, rank>=phi(E)(q+r-2)+1 (one separate pure block from the nonzero mean of the x=0 additive slice). The identity

    phi(D)(q+r-2)+1 - (qD+r-1)
      = q(2phi(D)-D-1)+(phi(D)-1)(r-q-2)                 (1)

is nonnegative for D=1 or odd prime powers D; for D=E>=9 it is strictly positive.

If only one sector A in {q,r} occurs at the top, let B be the other prime and H=p^j<E the largest B level. D<=H. Restrict E to H C_E. The restriction is additive across (C_(E/H) x C_A) | C_B, hence all pure and A blocks above H are present (cost A(E-H)) and at least one pure block at <=H exists (nonzero restricted mean). The levels D< p^i<=H cost at least (q-1)(H-D). If H>D and A=q, the B=r level at H pays extra (r-q)phi(H)>H-D; if A=r, the upper block excess (r-q)(E-H)>H-D since E>=3H. If H=D there is no intervening cost. Thus rank>=q(E-D)+phi(D)(q+r-2)+1>=Eq+r-1 by (1). All counted blocks are disjoint. This independently confirms A36's full-cover argument, including the pure-mean payment. Moreover equality forces H=D and A=q. If D=1 this is additive Eq | r. Otherwise (1) forces D=3 (p=3) and r=q+2. The full equality support is exactly:
- for every level i>=2, pure and Q;
- at i=1, Q and R;
- at i=0, pure only.
Indeed each nontrivial pure level costs at least two, so the one-unit low pure payment must be the trivial character. This is boundary mask I; it will be excluded in section 3.

**Mixed E-top, some QR block.** For q>=5, a mixed top plus a QR block cost at least (q-1)(phi(E)+r-1). If they are the same block, its product cost is at least this sum since phi(E)>=2 and r>=3. For E<=r subtract Eq+r-1, for E>=r subtract E+qr-1, using phi(E)>=2E/3; in either case the difference is >=(2q-8)E/3-q+2>=5q-22>0. For q=3, p>=5, E>=25 and phi(E)>=4E/5. A top R or top QR together with the necessary QR cost is at least (phi(E)+2)(r-1)>3E+r-1, since (phi(E)+1)(r-1)-3E>=4phi(E)+4-3E>0. So only Q at top is possible at rank<=T. Any R block, or QR at positive E-level, then costs with top Q and the required QR at least 2phi(E)+3(r-1)>E+3r-1. For the latter case the positive-level QR alone supplies >=3(r-1). Thus QR is confined to level zero, R absent everywhere.

In this exceptional q=3 support write f(x,y,z)=a_y(x)+b_y(z) with b_y centered and sum_y b_y=0. The y=0 slice is normalized additive on X x Z. Let L_i be the difference of the averages over p^i C_E and p^(i-1) C_E. It isolates the conductor p^i evaluated at zero, commutes with inversion, kills constants, and is nonzero on the origin-slice a_0, since its delta value is (p^i-p^(i-1))/E and its negative-selector value is half of that. If Q at level i>=1 is absent then L_i(a_1)=L_i(a_2)=L_i(a_0)!=0. The opposite slices have identically zero product. Their a components are nonconstant; b_1 cannot be constant (otherwise b_2 would be constant and hence b_0 also). Taking a mixed discrete difference of (A(x)+B(z))(C(x)+D(z))=0 gives (A(x)-A(x'))(D(z)-D(z'))+(C(x)-C(x'))(B(z)-B(z'))=0. Nonconstant A,C,B imply C=lambda A+constant and D=-lambda B+constant with lambda!=0. Apply L_i and inversion to the a relation to get lambda=1; the b relation has zero constant by centering. At z=0 it contradicts b_0(0)>0. Thus every Q at i>=1 occurs. Their cost is 2(E-1), QR costs 2(r-1), and the origin additive mean requires a separate >=1 zero-x zero-z sector. Total >=2E+2r-3, whose gap above T is |E-r|-2>=0. Equality can occur in the count only when |E-r|=2, with exactly those blocks and one pure constant (a nontrivial q block has cost two). This is boundary mask II. All A36 lower-bound cases are sound. No external novelty assertion is made for A36's result.

## 2. New three-coset equal-mean obstruction

Let G be an odd cyclic group with a subgroup G0 of index 3 and cosets G1,G2, each of size K. Let Y,Z be nontrivial odd cyclic groups with gcd(K*|Y|,|Z|)=1. Consider a normalized rational fooling function on G x Y x Z such that:
(i) f_x(y,z)=a_x(y)+b_t(z) for x in G_t, where each b_t is centered on Z and b_0+b_1+b_2=0;
(ii) writing m_x=mean_y a_x and u_t(y)=mean_{x in G_t}(a_x(y)-m_x), we have u_0+u_1+u_2=0;
(iii) the coset mean m=mean_{x in G_t}m_x is independent of t.

No such function exists. Note that G0 can have arbitrary size (including 1); a_x itself is not assumed constant on a coset.

The restriction to G0 x Y x Z is additive across (G0 x Y) | Z since b_0 is independent of x. The normalized origin restriction is either delta_(G0 x Y)-H_Z or delta_Z-H_(G0 x Y) by the elementary additive classification. In either case its mean m is nonzero, b_0 nonconstant and u_0 nonzero. For the latter assertion the even part of u_0 is respectively (delta_Y-1/|Y|)/K or (delta_Y-1/|Y|)/(2K), by averaging the skew-selector relation over G0.

For x in G1 we pair with -x in G2. If b_1 is constant then it is zero, b_2=-b_0 is nonconstant, and every a_x vanishes identically by the zero-product identity. This would give m=0. Likewise b_2 nonconstant. If a_x is constant in y then the reflected a_-x is constant, since one can choose z for which a_x+b_1(z)!=0; the converse also holds. There must be a nonconstant pair, else u_1=u_2=0 contradicts u_0!=0. Applying the mixed-difference lemma of section 1 to this pair gives b_2(-z)=-lambda b_1(z), lambda!=0 (zero means), and the two a functions are related affinely with slope lambda. In the product equation at a fixed y, the resulting quadratic in b_1 has nonzero leading coefficient -lambda. Therefore b_1 has exactly two values u!=v.

Set alpha=u-v, let J(z)=1 if b_1(z)=v and 0 otherwise, j=mean J; then b_1=alpha(j-J). Write beta=lambda alpha. For every x in G1 and every y, even when a_x is constant, the two equations at b_1=u,v are

    (a+u)(c-lambda u)=0, (a+v)(c-lambda v)=0,

where a=a_x(y), c=a_-x(-y). Since lambda!=0 and u!=v, their only possibilities are (a,c)=(-u,lambda v) or (-v,lambda u). Thus for a {0,1}-valued I_x on Y,

    f_x(y,z)=alpha(I_x(y)-J(z)),
    f_-x(-y,-z)=beta(I_x(y)+J(z)-1).                 (2)

The scalars alpha,beta are fixed and nonzero for the entire opposite pair of cosets. Let Ibar be the average of I_x over G1 and i its Y mean. Use g^rev(z)=g(-z), even/odd parts g^+=(g+g^rev)/2 and g^-=(g-g^rev)/2. From (i)-(iii) and (2),

    b_0=alpha(J-j)-beta(J^rev-j),
    u_0=-alpha(Ibar-i)-beta(Ibar^rev-i),
    m=alpha(i-j)=beta(i+j-1).                         (3)

**Skew Z orientation:** b_0 is the centered -H_Z. Its odd part is +/-1/2 at every nonzero z. Since b_0^-=(alpha+beta)J^-, with J^- in {-1/2,0,1/2}, we get alpha+beta=+/-1 and J complementary on every nonzero inverse pair. The even part of b_0 is (delta_Z-1/|Z|)/2, while (J-j)^+=(J(0)-1/2)(delta_Z-1/|Z|). From (3), alpha-beta=+/-1 also. Then alpha or beta is zero, contradiction.

**Delta Z orientation:** b_0=delta_Z-1/|Z|. Since u_0^+=(delta_Y-1/|Y|)/(2K) is nonzero, alpha+beta!=0. The odd part of b_0 is zero, so J^-=0. Thus (alpha-beta)(J-j)=delta_Z-1/|Z|, forcing J=delta_Z or its complement and alpha-beta=+/-1. Complement both I_x and J and change both scalar signs if needed to arrange J=delta_Z and alpha-beta=1. Then j=1/|Z|<1/2. For any y!=0, compare the even parts of u_0 at 0 and y. With s=alpha+beta, equation (3) gives

    1 = s*d,   d=sum_{x in G1}(I_x(y)+I_x(-y)-2I_x(0)) in Z.

Hence |s|<=1. Equating the two means in (3) gives i=1/2+s(j-1/2); substituting yields

    m=(1/2-j)(1-s^2)/2 >=0.

But the origin restriction in this orientation gives m=1/|Z|-(K|Y|-1)/(2K|Y|)<0, since both odd coprime orders are >=3 and cannot both be 3. Contradiction. This proves the obstruction.

This proof generalizes the all-cost-two/single-mean obstruction of A49's odd simple-slice allocation (see [prime-slice-cross-rank-agent49.md](prime-slice-cross-rank-agent49.md), blob 084cff9b4cb654bbd454d395f7228fa7fa100ab1) to nontrivial kernel cosets. It does not assume the individual averaged slices are normalized or fooling; only the full opposite products and normalized origin-subgroup restriction are used.

## 3. Apply the obstruction to both equality masks

For mask I, take G=C_E= C_(3^a), G0=3 C_E, Y=C_q, Z=C_r. There is no QR interaction. The only Z-dependent block is R at E-conductor 3, hence b_t is centered, constant along each G_t, and has zero sum over the three cosets (no R at level zero). The centered Y terms have no E-trivial modes, so the sum of their coset averages is zero. Pure mean modes at E levels >=2 have zero coset averages, and the only low pure mode is trivial. Thus the coset means are all equal. The subgroup restriction is additive; all assumptions of section 2 hold. This excludes mask I, including all twin-prime parameters and arbitrary a.

For mask II use the original q=3 coordinate as G=C_3, G0={0}, Y=C_E, Z=C_r. The only Z-dependent modes are QR at original E-level zero, so b_0+b_1+b_2=0; every nontrivial E-axis frequency occurs only paired with the nontrivial q sector, so the centered Y terms sum to zero. The only pure G mean mode is trivial. Again section 2 excludes the mask. Thus every minimum-rank function belongs to one of the two additive branches found in section 1. Since E is composite, E!=r and the smaller of the two candidate ranks is unique. This completes the exact classification.

## 4. Verification and limits

A36 exact proof receives independent mathematical ACCEPT for all p,q,r and a>=2; no dependence on finite-prime searches or the other repeated-power companion claims. The additive diagonalization and cyclotomic Galois argument are elementary analytic steps. The new theorem above is an author-level strengthening and should receive independent scrutiny, particularly the sign and integer-count argument in section 2. Its scalar root, mean and budget equalities are formalized in [RepeatedPrimeRigidity112.lean](../sims/RepeatedPrimeRigidity112.lean) (Lean 4.36.0-rc2, --trust=0, --error=hasSorry, -DwarningAsError=true; ten named reports, only standard axioms). This is not end-to-end Fourier formalization. Scope: one repeated prime, all odd; arbitrary multiple-repeated orders and general real coefficients remain open. No original count change.
