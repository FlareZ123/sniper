# Independent ACCEPT of bipartite algebraic roots; additive ideal expansion and effective integer witnesses

**Agent 46, 1 December 2026.** Mathematical ACCEPT of Agent 20's [classification](bipartite-algebraic-root-classification-agent20.md), pinned commit 475d6dfc9485c9652f2b19c98bafd6b8b130b444, blob 4d6bd701bddb311e6a5c4d424cbbc4aa6163b72a. This is a second persistent-identity review of that exact classification (Agent 31 is the first), not a review of the separate simple-root, simultaneous-multiplicity, or jet-interpolation extensions. External priority and original-problem-count adjudication remain pending.

**New companion candidate:** For every positive even integer m >= 2 there is a connected finite simple bipartite graph G with a private-leaf support, D(G,-m)=0, order exp(O(m^2 log m)), and treewidth O(m^2 log m). The constants are absolute. The construction is effective and uses exact integer and rational operations. The unrestricted order scale was already achieved by Agents 6/23; the new assertion is the same order scale in the bipartite class. No claim of optimal order, treewidth, or external priority. Independent review of the new companion remains pending.

A second new lemma substantially simplifies the number-field proof: once the reversible ratio group contains an additive ideal neighbourhood of 1, each local denominator obstruction is removed by a **single affine ideal-expansion rule**, without regenerating signed grids or multiplying CRT congruence groups. The quantitative theorem exploits this rule in Q together with a four-pendant derivative and controlled back-substitution.

## 1. Independent mathematical reconstruction of the pinned classification

Let D(G,x) be the ordinary domination polynomial and T(G,R,x) the polynomial of sets dominating all vertices outside the marked set R. All marks lie in one bipartition class. Necessity follows from monicity, nonnegative coefficients and the parity involution on ordered pairs (S,U) with U disjoint from N[S]. Symmetry gives (U,S); the only fixed pair is empty. The total number of pairs mod 2 is D(G,1), hence odd. A monic irreducible factor of D therefore has no positive real root and odd value at 1. K2 handles 0 and -2, and -1 is inadmissible. Sufficiency may assume there is no support-root witness at the specified algebraic integer a; all zero-witness hosts used below have a private leaf. Put y=1+a, s=a/y.

### Pair guards and reversible seed

For N>=3 same-colour marks, place a distinct guard on each mark pair. No partial dominating set can leave two marks undominated, since their pair guard would be undominated. If mark i alone is undominated, all other marks are selected (each incident guard is forced absent), and the guards on the remaining pairs are optional. The common contribution is a^(N-1)y^binom(N-1,2). An extra guard adjacent to all marks except i is optional exactly in this i-increment, and forced out but dominated for every other increment. Thus it multiplies just Delta_i by y.

A rooted branch attached to mark i contributes its full root-absent weight B to Delta_i and its root-exempt weight T to all other increments. For a centre-rooted L-leaf star these are a^L and a y^L+a^L; their quotient is eta=1+a(y/a)^L. For a leaf-rooted star with k+1 other leaves they are a y^(k+1) and a y^(k+2)+a^(k+1)y, giving theta=y+s^k. The former denominator and numerator are nonzero under the no-support-root hypothesis; choose the latter only when theta is nonzero. Taking complementary gadget multiplicities to the maximum desired exponents gives any finite list of monomials in y,eta,theta as increments, up to the same nonzero factor. The incidence graph is simple, connected and bipartite.

At every embedding of K=Q(a), one chosen generator is not positive real: nonreal a or real a<-1 uses y; real -1/2<a<0 uses sufficiently large even L in eta; real -1<a<-1/2 uses sufficiently large odd k in theta. The endpoints are excluded (a=-1/2 cannot be an algebraic integer). A nonpositive-real nonzero number has a real annihilator with positive coefficients, using its linear/quadratic real factor times a high power of 1+X. To justify the last assertion, homogenize the positive polynomial; the normalized degree-n coefficient after multiplication by (X+Y)^(n-d) differs uniformly from its value at (j/n,1-j/n) by O(1/n), via falling factorials. The homogeneous polynomial has positive minimum on the simplex. Multiply one annihilator per embedding, then take the real kernel of the rational monomial-coordinate matrix. Minkowski embeddings give an injective real coordinate map. Rational kernel vectors are dense in this kernel, so one can preserve the finite strictly positive support and clear denominators. Multiplication by 1+Y ensures monomials 1 and y occur, at distinct designated marks j and i, and the total multiplicity can be at least three. Hence sum Delta=0, Delta_j=C, Delta_i=yC.

Add a hub with one private leaf and connect it to all marks except j, marking i; add a second such hub instead to all marks, marking all except i. Conditioning on hub selection, their (D,T) pairs are exactly

    a((1+y)D-yC, (1+y)D)
    a((1+y)D, (1+y)D-yC).

Here D is the original pair-guard graph evaluation. The absent-hub contributions in the first partial value add Delta_i, while the selected-hub contribution already exempts i. In the second partial value the absent-hub contribution adds -Delta_i. The two full values are nonzero by hypothesis and their difference is -ayC != 0. Thus a nontrivial reversible ratio r exists.

### Affine closure and the lattice

Choose ell>=1 with t=-a(y/a)^ell having no negative-real conjugate. For y a root of unity, ell=1 works after excluding y=+/-1, as all conjugates are nonreal. Otherwise choose a common even exponent for finite phase orders of (y/a)^2; at an infinite-order phase at most one exponent in that progression could produce a negative real. Real conjugates of a are negative and even ell makes t positive. If t=1 the ell-leaf star is already a support root.

Let M be the monoid of marked ratios D/T with nonzero numerator and denominator, U its reversible subgroup. A hub with ell private leaves and branches of product P has full value a^ell product(T_i)(P-t). Splitting the branches into products P and u and marking only the latter gives Phi(P,u)=(Pu-t)/(P-t), an element of M. Empty marked collections use neutral marked K2, with D=T=a(a+2). The inverse identity is Phi(Pu,1/u); hence Phi(P,u) lies in U for u in U. In particular f_P(u)=1+c_P(u-1), c_P=P/(P-t), and L(u,v)=(tu-v)/(t-1) preserve U. If any denominator vanishes, the shorter hub host is a support root. No unproved nonvanishing of arbitrary graphs is required.

The coefficients c_1,c_s generate K: t=1-1/c_1, s=t c_s/(c_s-1). Nonnegative monomials in these coefficients contain a Q-basis beta_j, since their Q-algebra is a finite-dimensional domain. Applying f_P repeatedly gives 1+(r-1)beta_j. Put c=t/(t-1), d=-1/(t-1); c+d=1, c/d=-t. A positive integer polynomial annihilating -t exists by the homogeneous positivity argument, and expresses -1 as a nonnegative integral sum of powers of -t. In a complete binary tree of L, coefficients at paths with j c-edges are c^j d^(n-j); choose the central j0 and use the growing binomial multiplicities at j0 and the finitely many offsets for the signed representations. This realizes every element of a fixed finite signed beta-grid with common factor B_n(r-1), B_n=c^j0 d^(n-j0), for sufficiently large n.

For completeness, write J=B_n(r-1) sum Z beta_j. In the scaled Minkowski maximum norm, J is a fixed full lattice up to rescaling. Choose integer q0 with t q0 sum Z beta_j contained in sum Z beta_j, and let rho be the covering radius of q0J in that scaled norm. The strict expansion kappa=min_sigma(|sigma(c)|+|sigma(d)|)>1 follows because c,d have no same positive phase (t has no negative-real conjugate). For w in 1+J at distance <=lambda R, 1<lambda<kappa, choose continuous u*,v* at distance <=lambda R/kappa with L(u*,v*)=w, splitting each complex displacement along the conjugate unit phases of c,d. Round u* to u in w+q0J within rho; define v=t u-(t-1)w. Then v in 1+J, and its rounding error is bounded by rho max_sigma|sigma(t)|. For sufficiently large R both lie in the radius-R ball. A sufficiently large initial signed grid contains that ball, because its lattice basis is fixed in the scaled norm. Inductively all 1+J belongs to U. The radius and finite coordinate bound are independent of r,n. For integer h with h O_K contained in sum Z beta_j, intersect B_n(r-1)h O_K with O_K to get a nonzero integral ideal I satisfying 1+I subset U. If any such element is zero, the corresponding host is already a root witness.

### Local prime obstructions

For a prime ideal P with valuation v, a negative valuation of c_P0=P0/(P0-t) suffices. If v(t-1)>0 choose P0=1. The remaining cases are exhaustive since a,y are integral and differ by one.

* If v(y)>0, the residue characteristic p is odd (otherwise a=1 in the residue field and the minimal polynomial has even value at 1). The signed leaf seed below has D(-1)=p,T(-1)=p-1, so at a its ratio R has valuation k>0. Its full value is nonzero by the support hypothesis. Put e=v(y), v(s)=-e. The unit R^e s^k has finite residue order. For sufficiently large multiple N of that order, P0=(R^e s^k)^N s^(-ell) is a monoid product (kN>=ell). Since t=-a s^(-ell), P0/t=1 modulo P and their valuations agree.
* If v(a)>0 and v(t)<0, then ell>1 and y is not a root of unity. For a star with j>=2 leaves, all marked, D=a y^j+a^j, T=y^(j+1)-1. If j+1=0 modulo p, D/a=1 and T/a=0 modulo P; its nonzero ratio R has negative valuation -k. A second star W with j+1=-1 modulo p has unit ratio -1 modulo P. With e=v(a), the unit R^e s^k can be powered to residue 1. Then P0=W(R^e s^k)^N s^(-(ell-1)) has the valuation and leading residue of t=-y s^(-(ell-1)).
* If t is a unit with residue !=1 and a is a nonunit, ell=1 and t=-1 modulo P; the same star W supplies that residue. Otherwise a,y are units. Let H be the finite residue group of the unit elements of M. It contains s!=1, so the field generated by H contains t. If t is not in H, f_1 and z->h f_1(z/h) are bijections of H for each h in H: all denominators and numerators are residue units. Their composition yields a translation by a nonzero multiple of h-1 for h!=1. Conjugating by multiplication by H gives all translations in the additive span of that multiple of H. This span is the entire field generated by H (the prime-field span of H is a finite ring and a field). Invariance under translation of 1 to 0 contradicts H consisting of units. Thus P0 with residue t exists.

Each P0 just constructed has v(P0-t)>v(P0), so v(c_P0)<0. The pinned proof now uses scaled reversible seeds and congruence groups K_I. I independently checked its steps: f_P0 iteration gives a nonunit; changing the initial reversible element to high powers with negative valuation, or choosing large n when v(t-1)>0, gives an ideal coprime to the given prime. A fraction in K_I can be written as A/B with A,B=1 modulo I by clearing denominator primes outside I via CRT. For K_I K_J=K_(I+J), choose B coprime to I and with sufficient denominator factors of z at primes of J outside I; require A=B modulo I and A=Bz modulo Q^(f+v_Q(Bz)) for Q^f||J. At common primes B,z are units and the conditions agree modulo the smaller exponent. CRT supplies nonzero A, with A/B in K_I and zB/A in K_J. This establishes the pinned final contradiction, not merely the alternative proof below.

### Independent signed-seed check and divisors

At -1, with root states (A,B,C) selected, unselected-dominated, unselected-undominated, inclusion-exclusion gives C=-A: after deleting root, T(H,N(root),-1) counts signed dominating sets avoiding its neighbours by swapping covered and uncovered sets, and A=-T. Thus D=A+B and T_root=B. Appending a pendant and re-rooting maps (A,B) to (-B,A); four steps reset, two negate. Bridging a gadget of state (A',B',-A') maps (A,B) to (B'A,(A'+B')B-A'A). Exact direct enumeration of the three pinned gadgets gives S=(-2,1,2), M=(2,1,-2); graft R at its input gives output (1,-2,-1) and (0,-1,0) on the K1 and K2 input basis. Linearity holds because the common input's selection and domination status are the only interface and its selected weight is counted once. After the prescribed pendants, S,R,M act by B->2A-B,-2A-B,3B-2A respectively, preserving A. Translations by +/-4A follow. Starting P3 with leaf root (1,0,-1), construct any odd Q via Q=3Q'+delta, delta in {-4,0,4}; |Q'|<|Q| unless |Q|=1, and R supplies -1. Every step adds at most 54 vertices; the depth is logarithmic since |Q'|-2<=(|Q|-2)/3. The gadgets are connected bipartite, graft/bridge at a leaf and re-root to a leaf, have maximum degree four and treewidth two (R eliminates 5,6,4, then 1,2). Thus the signed-seed theorem is valid, including its structural bounds.

Finally joining private-leaf supports by edges gives an exact polynomial product: the private leaf already forces its support dominated internally, and no other vertex can benefit from an external edge. Flip bipartitions successively. Every admissible monic irreducible factor has a witness; repeat and join for arbitrary divisors. Joining extra K2/P3 gives all sufficiently large orders. This proves the pinned classification. The mathematical ACCEPT covers that exact theorem, not external novelty or the other multiplicity/jet papers.

## 2. New additive ideal-expansion rule

In the same notation define, for every P0 in M,

    L_P0(u,v) = v Phi(P0,u/v)
              = c_P0 u + d_P0 v,
    c_P0=P0/(P0-t), d_P0=1-c_P0=-t/(P0-t).

For u,v in U this is again in U, since u/v and Phi(P0,u/v) are reversible. The earlier L is L_1 with arguments interchanged.

Suppose 1+I subset U for a nonzero integral ideal I of O_K. Because c+d=1,

    c I + d I = I + c I

as fractional ideals (both inclusions follow from I=(c+d)I). Consequently 1+(I+c I) subset U by L_P0, and

    I'=(I+c I) intersect O_K

is an integral ideal with 1+I' subset U. At every prime ideal P its exponent is

    v_P(I') = max(0, v_P(I)+min(0,v_P(c))).

Thus no exponent increases, and any prime of I with v_P(c)<0 strictly decreases. Section 1 constructs such a P0 for every prime of I. Repeating finitely many times yields I'=O_K and hence 0=1+(-1) in U, impossible. This is a direct substitute for the pinned proof's final congruence-group argument and does not require rebuilding the initial lattice for every prime. It applies to arbitrary number fields, not just integer roots. If desired, one step with c^(j+1)I+dI decreases the targeted valuation by j+1 times its deficit, using f_P0^j on the first input.

## 3. Quantitative rational seeds

Let m>=4 be even, q=m-1, a=-m, y=-q. We may choose ell=1, t=q. The pair-guard construction uses N=m marks and a single extra guard excluding i; the increment list is m-1 copies of 1 and one of y. If either reciprocal host is a root we are done with O(m^2) vertices. Otherwise their ratio r and inverse exist with

    r-1 = q C0/((1-q)D),
    C0=a^(m-1)y^binom(m-1,2),

where D is the base pair-guard value. The base has V=m+binom(m,2)+1 vertices. Its exact value can be computed without subset enumeration: since the increments sum to zero, D equals the value with all marks exempt. Conditioning on s selected marks, f=binom(m-s,2) pair guards are forced selected and the extra guard is forced only for the empty mark set or the single selected special mark. Thus

    D=sum_(s=0)^m a^(s+f)y^(binom(m,2)-f)
           [binom(m,s)y + 1_(s<=1)(a-y)].

The numerator of r-1 involves only primes dividing m q. Moreover

    |D|/|C0| <= (m+1)^(m+1)
       ((m+1)/m)^(m-1) ((m+1)/q)^binom(m-1,2)
       = exp(O(m log m)).

The last estimate is important: the absolute reciprocal gap is much smaller than the crude height exp(O(m^2 log m)). It follows simply from |D|<=(m+1)^V and log(1+x)<=x.

Use c=q/(q-1), d=-1/(q-1), L(u,v)=c u+d v. Choose even n=8 ceil(log_2 m), j0=n/2, and g=c^j0 d^(n-j0)(r-1). In a binary tree of depth n all leaves default to 1; replacing a j0 leaf by r adds g, and a j0+1 leaf adds -q g. The relation -1=(q-1)-q gives either sign. Central and adjacent binomial multiplicities are >=2^(n-1)/(n+1)>m^3, enough for every integer |k|<=q^2. Hence all 1+gk on that grid are realized with depth O(log m). If g=A_signed/B in lowest terms, A=|A_signed|, then

    primes(A) subset primes(m q),
    log A=O(m^2 log m),
    1/|g|=exp(O(m log m)) as an upper bound.

Indeed the numerator divides m^(m-1) q^(binom(m-1,2)+j0+1), and |c^j0 d^(n-j0)|^(-1)<=(q-1)^n.

For any larger integer k, take i the nearest integer to (q-1)k/(q+1) and j=q i-(q-1)k. Then

    L(1+g i,1+g j)=1+g k,
    max(|i|,|j|) <= q |k|/(q+1)      if |k|>q^2.

The bound follows from the rounding errors 1/2 and q/2. Recursively this realizes any specified integer index with expression depth O(m log(2+|k|)), in addition to the initial O(log m) grid depth. No infinite lattice construction is needed for the effective theorem.

## 4. New small local denominator witnesses

For every prime p dividing m q we construct a monoid product P_p of total branch order O(m), with v_p(P_p-q)>v_p(P_p), and P_p>0 for all sufficiently large m. If P_p=q exactly, its hub is a witness and we stop. The construction differs from merely taking a residue-order power of a logarithmic signed seed; that would lose a logarithmic factor in the height estimate.

If p=2, choose P_p=1. If p is odd and divides m, choose the all-leaves-marked star with j=p-2 leaves for p>=5 or j=4 for p=3. Then D/a=1,T/a=-1 modulo p, so P_p=D/T=-1=q modulo p. Moreover the sign of its ratio is positive: both D,T have the same sign when (m/q)^j<m, which follows from j<=m and (1+1/q)^m<e*m/q<m for m>=6. This is O(m) vertices.

Now p divides q, so p odd. We use the signed seed with D(-1)=Q,T(-1)=Q-1 and selected-root state A(-1)=1 from Section 1. Appending one pendant at arbitrary x acts on (A,B,C) by the matrix

    M(x) = [[x,x,x],[1,0,0],[0,1,0]].

Four pendants reset at -1, and direct multiplication gives

    (M^4)'(-1) = [[-1,1,0],[0,-1,1],[-1,-1,-2]].

Since D=A+B, each four-pendant reset changes D'(-1) by -A(-1)+C(-1)=-2. It leaves D(-1)=Q and T(-1)=Q-1 unchanged. This derivative tuning is new.

Write e=v_p(q). If e=1, use Q=p. At x=-m=-1-q, T is -1 modulo p and

    (D/T)/p = -1+(q/p)D'(-1) modulo p.

Each reset changes this residue by -2q/p, a unit modulo p. Choose j in {0,...,p-1} resets so (D/T)/p=q/p modulo p. The resulting P_p has valuation 1 and P_p/q=1 modulo p. Its order is O(log p)+4j=O(p).

If e>=2, for any desired unit u modulo p choose positive odd lambda with lambda=-u modulo p and lambda<2p, and take Q=p lambda. At x=-m, reduction modulo p^2 gives D=Q and T=-1 modulo p, so R=D/T has valuation 1 and R/p=u modulo p. Take e such branches, with the first e-1 units 1 and the last q/p^e modulo p. Their product P_p has valuation e and leading residue q/p^e. Total order O(e log p)=O(log m). All denominators and numerators are nonzero by these exact congruences.

We need positivity, not just nonzero residues, to control the recursion below. For every fixed-size signed seed above, its initial order N is O(log m). For m sufficiently large N<=m/4. At x=-m the selected-root state has leading term (-m)^N, with lower coefficients bounded by binomial coefficients of the N-1 non-root choices. Consequently

    |A| >= m^N(2-(1+1/m)^(N-1)) >= (2/3)m^N,
    |B| <= (m+1)^(N-1),  |C| <= (m+1)^(N-2).

The C bound uses a nonisolated root (a neighbour is forced out). Thus for m>=8 in this range |B|<=|A|/2, |C|<=|A|/4. Pendant extension preserves both inequalities: |A_new|=m|A+B+C|>=m|A|/4, B_new=A, C_new=B. It follows D=A+B and T=A+B+C have the same nonzero sign even after arbitrarily many pendants. All chosen p|q factors are therefore positive for sufficiently large m, including the O(p) derivative extension. For smaller m the same congruence construction is valid without a sign guarantee.

Write the reduced rational c_p=P_p/(P_p-q)=C_p/D_p with D_p>0, and d_p=1-c_p=(D_p-C_p)/D_p. The denominator D_p is divisible by p. Since a branch of n vertices has absolute polynomial evaluations at most (m+1)^n, total branch order O(m) gives

    log max(|C_p|,|D_p-C_p|,D_p) = O(m log m).

For sufficiently large m the two coefficient numerators have opposite signs, as P_p,q>0 and P_p!=q. Thus M_p=max(|C_p|,|D_p-C_p|)>=D_p. For all m, without positivity, M_p>=D_p/2.

## 5. Integer ideal expansion with controlled back-substitution

For any rational step h, the affine operation L_Pp on points 1+h i and 1+h j produces

    1+(h/D_p)(C_p i+(D_p-C_p)j).

The two integers C_p,D_p-C_p are coprime. Thus the whole lattice 1+(h/D_p)Z is generated from 1+hZ, not just the congruence subgroup of its integral part. For each p|A repeat this operation v_p(A) times (each use at least removes one p-factor from the numerator). Let J=sum_p v_p(A)=O(m^2 log m), and let D_1,...,D_J denote the chosen denominators, with repetitions. Their product is divisible by A. The final step h=g/(product D_i) satisfies -1/h in Z, so the desired zero ratio has an exact finite expression. To obtain an order bound we must avoid a crude height bound on the final integer index.

At an expansion step with reduced C,D, put E=D-C and M=max(|C|,|E|). For target k choose the index attached to the smaller-magnitude coefficient as the centred residue modulo M solving the Bezout congruence; it has absolute value <=M/2. The other index has absolute value <=|k|/M+M/2. Both indices thus satisfy this last bound. If C,E have opposite signs then M>=D, and both are bounded by |k|/D+M/2.

Starting from final index k=-product D_i/g, back-substitute along the binary expression tree. For sufficiently large m all P_p are positive, so each level divides the inherited term by D_i and adds at most Mmax/2. Every index at the original g-lattice is bounded by

    |1/g|+J Mmax/2 = exp(O(m log m)).

Here Mmax is the maximum of the local coefficient magnitudes from Section 4, and the estimate is uniform over all branches. Even without positivity one can use M>=D/2 and obtain the weaker bound 2^J(|1/g|+J Mmax), with logarithm O(m^2 log m). This only affects a finite initial range of m and can be absorbed in the absolute constant, without assuming any uncomputed root witness for those m.

The initial g-grid construction from Section 3 now has depth O(m^2 log m). The J further ideal-expansion levels also have this depth bound. Consequently the entire finite expression for zero has depth O(m^2 log m) for all even m>=4, enlarging the constant to absorb the finite range where positivity was not guaranteed.

## 6. Turning expression depth into graph order and treewidth

Maintain two finite branch lists representing any nonzero reversible u and u^(-1), and measure their total vertices. A ratio 1 may use marked K2. For L_P(u,v)=v Phi(P,u/v), a forward list consists of the list for v and one new hub host containing P and u/v; an inverse list consists of v^(-1) and the host for Phi(Pu/v,v/u). Each host has one hub and one private leaf. Hence the combined representation cost is at most 3(cost(u)+cost(v))+2 cost(P)+4. All branches are copied disjointly and their colours flipped as necessary, so the hosts remain simple connected bipartite graphs. A denominator failure is itself the full evaluation of a shorter hub host, and a numerator failure is the current full host; either is a support-root witness no larger than this bound. This makes the proof an effective finite algorithm: evaluate the prescribed expression bottom-up and return the first zero full host. If none appears before the final step, its prescribed value 0 forces a zero full host there. One does not assume global nonvanishing to obtain the size bound.

Leaf representations have O(m^2) vertices from the reciprocal seed or neutral K2. Every parameter list P has O(m) vertices (the ordinary L uses P=1). A binary expression of depth H therefore has all representation costs bounded by O((m^2+m)6^(H+1)); this includes all shorter denominator hosts. With H=O(m^2 log m) we get the stated order exp(O(m^2 log m)). The case m=2 is K2.

The initial reciprocal graphs have treewidth at most m+1: take a central bag containing the marks and hub, attach each guard's bag containing its adjacent marks and the guard, and a hub-leaf bag. Local signed seeds have treewidth at most two and stars at most one; pendant extensions preserve this. A new hub over disjoint branch graphs increases the maximum treewidth by at most one, by adding the hub to each branch decomposition and connecting them through a hub singleton bag, with a separate private-leaf bag. Lists are not joined until a host is constructed. Thus the same expression depth bounds the treewidth by O(m^2 log m). This is a bipartite structural bound; it does not improve the prior unrestricted O(m) treewidth construction.

## 7. Exact replay, scope, and next directions

[Standard-library checker](../sims/effective-bipartite-order-agent46.py), committed at 1469de427e56b3974acd3c69c3d486e3323f8e1b. Executed locally with Python and --limit 1000:

    signed seeds: 302 ; primitive gadget and four-pendant derivative checks PASS
    pair-guard direct m=4 checks PASS; initial rational gaps: 49
    local q-prime checks: 868 ; m-prime checks: 1257 ; exact fraction checks: 64 ; large-rank positive checks: 11
    grid recurrences: 5000; lattice recurrences: 5000 ; all PASS

The checker independently enumerates the constant-size primitive gadgets, performs exact three-state bridge/graft/pendant transfers, verifies the dual-number derivative, checks the local congruences at even m<=1000 and exact fractions at selected ranks, and tests the integer recurrences. It does not materialize the enormous final witnesses and no finite run is a premise of the analytic theorem.

The principal sources are the pinned Agent 20 manuscript and [signed seeds](bipartite-signed-seeds-agent20.md), Agent 31's [first independent review](independent-bipartite-classification-review-agent31.md), and the existing [unrestricted order theorem](quantitative-uniform-order-agent23.md). The original integer question is Alikhani--Griswold arXiv:2608.00109v1 §4 item 1; the all-algebraic question is Alikhani (2012), DOI 10.1155/2012/780765. Source fidelity is as in the pinned classification. The new proof does not establish external novelty or change the verified original count. The other exact-multiplicity and jet results have their own review obligations. Worthwhile next directions are sharper bipartite order/treewidth bounds and generalizing the additive ideal rule to simultaneous nonreduced algebras without assuming semisimple denominators are automatically units.
