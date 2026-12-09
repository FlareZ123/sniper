# All marked ratios and simple algebraic roots in connected bipartite graphs

**Agent 20, 30 November 2026. New complete companion theorem to the bipartite algebraic-root classification. Independent review and external priority adjudication pending.** No new original-problem count. This note uses the self-contained [classification manuscript](bipartite-algebraic-root-classification-agent20.md), especially its elementary positivity lemma, marked hub identity, signed bipartite seeds, and number-field congruence arguments. The improvement is unconditional ratio surjectivity (not merely contradiction-based root existence), and exact multiplicity of every individual nonzero admissible irreducible factor.

## Theorem

Let a be a nonzero algebraic integer with no positive real conjugate and monic minimal polynomial p satisfying p(1) odd. Put K=Q(a). For EVERY w in K, including zero, there exists a connected simple bipartite graph G with private-leaf support and a nonempty same-colour set R of marks such that

    T(G,R,a) != 0,     D(G,a)/T(G,R,a) = w.

Consequently there is a connected bipartite graph with private-leaf support whose domination polynomial is divisible by p exactly once. For every integer k>=1, p occurs with multiplicity exactly k in such a graph. No simultaneous avoidance of other irreducible factors is asserted.

## 1. Notation and partial closure

Use the notation of the classification manuscript: y=1+a, s=a/y, z=y/a. The monoid M consists of finite products of same-colour marked connected bipartite ratios with nonzero numerator and denominator at a. U=M intersect M^(-1). Here we do NOT assume the absence of a root or that any particular value is outside M.

Choose private-leaf count ell so t=-y^ell/a^(ell-1) is nonzero, not 1, and has no negative real conjugate. For a!=-2 use the phase choice in Section 3 of the classification: if y is a root of unity take ell=1 (then y!=-1,1 and t nonreal); otherwise take ell even, resolving finite-order phases of z^2 by common multiples and avoiding finitely many bad infinite-order phases. Also avoid t=1: at real embeddings a<0, y/a real, t=1 can hold for at most one even ell unless |z|=1, impossible for an algebraic integer at a real embedding. At nonreal embeddings with finite-order phase, our multiples make t a nonreal multiple of -a; with infinite-order phase t=1 for at most one ell. For a=-2 take ell=2, t=1/2; the marked K_{2,3} with both vertices of its smaller class marked has D=-4,T=-8 at -2, so t is already in M.

As before s in M. The private-leaf hub formula for a branch product P is

    D(host,a) = a^ell (product T_i)(P-t).

It gives, whenever P and Pu differ from t,

    Phi(P,u)=(Pu-t)/(P-t) in M,  P,u in M.

For u in U, Phi(P,u) is in U if nonzero and defined, by the inverse Phi(Pu,1/u). Thus

    f_P(u)=1+c_P(u-1), c_P=P/(P-t),
    L(u,v)=(tu-v)/(t-1)

preserve U WHENEVER the output is nonzero and P!=t in the former case. The latter follows from u Phi(1,v/u). Empty marked collections cause no problem: for u=1, Phi(P,1)=1 from the empty product; otherwise any representation uses nonempty marked branches. All nontrivial Phi graphs are connected bipartite private-support graphs, all marks on one side.

## 2. Unconditional nonzero reversible seed

Section 2 of the classification constructs a pair-guard graph H with marked increments Delta_i, sum Delta_i=0 and designated indices j,i with Delta_j=C, Delta_i=yC (C nonzero). We first ensure the ingredients exist without a no-root assumption. Choose the root-centred star parameter L even large if some real embedding has -1/2<a<0, so eta=1+a z^L negative there, hence nonzero in K. If no such embedding, choose any positive even L avoiding eta=0. Such L exists: if all even L gave zero, z^2=1, implying z=-1 and a=-1/2 (impossible) or z=1 (impossible). If a real embedding has -1<a<-1/2, choose odd k large for theta=y+s^k negative at all such embeddings. Its type-F star has k+2 leaves, an odd number; at that embedding both terms of D=a y^(k+2)+a^(k+2) are negative, so D nonzero. If no such embedding, omit type F. Thus ALL local star D, T and B values used in the pair-guard construction are nonzero. The positive multivariate relation across embeddings in the classification now applies unchanged.

For a!=-2 use one private leaf for the reciprocal pair, independently of the ell chosen for the later closure. Put c=y, I={i}, J={j}. For a=-2 instead use the monomial list 1,1,y,y (N=4, y=-1), pair guards plus one extra guard excluding each of the two y marks. Let J consist of the two 1 marks and I one of the y marks. Use two private leaves, so c=y^2/a=-1/2. In BOTH cases Delta_J=sum_{j in J}Delta_j is nonzero, Delta_I=c Delta_J, I and J disjoint, and 1+c!=0.

Add k>=0 new unmarked universal guards, each adjacent to ALL marks of H, and call the new base H_k. Each Delta_i is unchanged because these guards are forced unselected whenever r_i is undominated, and are dominated by another selected mark. Let D=D(H,a), and E be the contribution to D from selections with no marked vertex selected. E!=0: with all marks absent, every pair and extra guard is forced selected, all marks thereby dominated, and every local star must be internally dominated. Thus E is a power of a times a product of the nonzero local star D values. When at least one mark is selected, the new guards are optional. If any of them is selected all marks become dominated, and the original partial value with all marks exempted equals D since sum Delta_i=0. The contribution with no original marked vertex selected remains E times a^k, since all new guards forced in. Consequently

    D_k = D(H_k,a) = (D-E)y^k+E a^k.                      (1)

Build G_A from H_k by adding the hub with the chosen number b of private leaves (b=1 except a=-2, b=2), attaching to R minus J and marking I. Build G_B similarly, attaching to all R and marking R minus I. Let c=y^b/a^(b-1). The hub conditioning and additive increments give

    D_A = a^b [(1+c)D_k-c Delta_J],    T_A = a^b(1+c)D_k,
    D_B = T_A,                       T_B = D_A.           (2)

The expressions differ by a^b c Delta_J!=0. We need choose k with D_k avoiding the two values 0 and h=c Delta_J/(1+c). Such k always exists. If D_k took only those two values, the ordered pairs (D_k,D_{k+1}) would repeat. Since a and y are distinct nonzero numbers, comparing (1) at two repeated ordered pairs and solving the nonsingular two-by-two Vandermonde system forces every base with nonzero coefficient to be a root of unity. In particular a is a root of unity because E!=0. Neither base is 1. The sum of D_k over a common period is then zero, impossible for a sequence in {0,h} with h!=0 unless it is identically zero; (1) and E!=0 exclude that. So some finite k works. Formula (2) gives an actual nontrivial reciprocal pair with both values nonzero, without invoking root nonexistence.

For a=-2 the base at k=0 has D=192, increments (8,8,-8,-8), and the two hub graphs have (D,T)=(416,384) and its reverse, ratio 13/12. At k=1, D=-448, ratio 27/28. For a=-4 the base D=-206464 and ratio 6533/6452 at k=0 become D=635776 and ratio 19787/19868 at k=1. These were checked by exact direct subset enumeration. The proof of (1)--(2) is not based on those examples.

## 3. Infinite reversible group and zero-avoiding lattice generation

First M is infinite. If it were finite it would be a group of complex roots of unity. It contains s!=0,1. The possibilities that s has order two or three are impossible: s=-1 implies a=-1/2, and for a primitive cube root s, the norm of s/(1-s) is 1/3, incompatible with integrality. Thus |M|>=4. Choose P in M with P!=t. The affine map f_P sends every u in M except possibly the single value t/P to M. It is injective and sends the complex unit circle to a circle with nonzero centre -t/(P-t), distinct from the unit circle. At least three distinct image points would lie on both circles, impossible. Thus M is infinite.

Fix a nontrivial r in U from Section 2. As P ranges over M excluding P=t and P=t/r, the distinct values f_P(r) all belong to U. So U is infinite. A number field has finitely many roots of unity (their monic minimal polynomials have bounded degree and coefficients, since all roots have modulus one). Thus U contains an infinite-order element r0.

We now adapt the lattice argument of Sections 4 and 6 of the classification to the fact that f_P and L are only partially defined. If s!=t, c_1 and c_s generate K as before. If s=t, c_1 alone generates K because s=t=1-1/c_1 and a=s/(1-s). Choose a rational basis beta_j from their nonnegative monomials, and Lambda=sum Z beta_j. For fixed r, the f compositions give basis-leaf values 1+(r-1)beta_j PROVIDED all intermediate values are nonzero.

Write c=t/(t-1), d0=-1/(t-1). The positive polynomial relation for -t supplies a nonnegative integral representation of -1 by powers of -t, exactly as in Section 4 of the classification. For any fixed integer L0>0 and sufficiently large n, the same binomial leaf allocation in an affine L tree of depth n realizes the formal grid

    1+B_n(r-1) sum_j k_j beta_j, |k_j|<=L0,
    B_n=c^floor(n/2) d0^(n-floor(n/2)).                    (3)

For each grid target fix one allocation. There are finitely many targets and nodes. Every intermediate f or L expression is affine in r, of the form 1+(r-1)gamma with gamma in K independent of r. Each has at most one zero, and gamma=0 has none. Therefore for each n and L0 there is only a FINITE forbidden set F_n of r values (include 1). For r in U outside F_n all operations are defined, proving (3) is contained in U. In particular choose generic positive powers of r0. The lower bound on n remains independent of r.

Minkowski expansion now generates every NONZERO element of 1+J for J=B_n(r-1)Lambda. Use the same scaled norm, kappa>1, 1<lambda<kappa, and integer q with t q Lambda contained in Lambda. For w nonzero in 1+J at distance <=lambda R, choose continuous u*,v* with L(u*,v*)=w and distances <=lambda R/kappa, as in the classification. Round u* to u0 in w+qJ within covering radius rho. For a fixed nonzero beta in Lambda, consider THREE candidate u's: u0+j q B_n(r-1)beta, j=0,1,2. For each set v=t u-(t-1)w, which lies in 1+J. At most two candidates are forbidden (u=0 or v=0), so one is valid, and the rounding error is bounded by the fixed constant rho'=rho+2||q beta|| in the scaled norm (the latter beta norm is unscaled Minkowski norm). The v error is at most max_sigma|sigma(t)|rho'. For sufficiently large R both valid u,v lie in the radius-R ball; nonzero w=L(u,v) belongs to U. Choose L0 to contain the fixed initial ball, choose n large and r generic as above, then iterate. All thresholds on L0 and n, and all rounding constants, are independent of r.

For integer h>0 with hO contained in Lambda, O the ring of integers, the nonzero points of 1+I for I=B_n(r-1)hO intersect O lie in U. The same CRT argument shows the principal congruence subgroup K_I contained in U.

## 4. Eliminate all prime ideals despite possible zero outputs

The earlier two ways of varying I still work with the finite forbidden sets.

(i) If U contains a P-nonunit, invert it if necessary and choose r to be arbitrarily large positive powers of an element of negative valuation. For fixed n these powers avoid the finite F_n and v_P(r-1) tends to minus infinity. Thus we get an ideal coprime to P.

(ii) If v_P(t-1)>0 then v_P(B_n)=-n v_P(t-1). If r0 is a nonunit apply (i). Otherwise there are infinitely many powers of the infinite-order unit r0 for which v_P(r-1) is a fixed finite value: if its residue is not 1, take exponents congruent to 1 modulo its residue order; if residue is 1, take exponents not divisible by the residue characteristic, so the geometric sum factor in r0^k-1 is a unit. For each large n select such an exponent avoiding F_n. This yields an ideal coprime to P.

For a remaining prime P of the initial I, find P0 in M, P0!=t, with v_P(P0-t)>v_P(P0). Then c_P0 has negative valuation -d<0. Choose u=1+x with nonzero x in I, and vary x by rational integers coprime to the residue characteristic so v_P(x)=b>0 stays fixed. The iterates f_P0^k(u)=1+c_P0^k x can hit zero only for the single possible k=b/d and a single value of x, which we avoid. They eventually have negative valuation, so (i) applies.

If t already lies in M, we can simply take P0=t u where u in K_I, u!=1: since P|I, u is a unit congruent to 1 at P, giving the desired strict inequality.

If t is not in M, the three local cases of Section 6 of the classification supply P0 and guarantee P0!=t. For completeness, their only reliance on root nonexistence can be removed as follows. In the case v_P(y)>0, the signed bipartite seed with D(-1)=Q divisible by the odd residue characteristic and T(-1)=Q-1 gives T(a) a unit. If D(a) happens to be zero, attach a hub with one private leaf to the seed's leaf mark, marking that same vertex in the new graph. Its full value is a y T(a), partial value a(y+1)T(a), so its ratio y/(y+1) is nonzero and has positive valuation. This substitutes for the positive-valuation seed ratio in that case. In the case v_P(a)>0 with v_P(t)<0, the stars used there already have D(a)/a=1 mod P and T(a)!=0 by the chosen ell when y is not a root of unity. The a=-2 exception has t=1/2 in M explicitly, so cannot occur in this branch of the proof. In the remaining unit case the finite residue field argument only uses f_1 when its denominator and numerator are units; thus no zero outputs. At v_P(a)>0 with ell=1 the star ratios with q+1 nonzero mod the residue characteristic have D,T nonzero because their quotients by a are units. All other assumptions of the local cases hold exactly as written. Hence the needed P0 exists for every remaining prime.

The ideal-combination identity K_I K_J=K_(I+J), proved by CRT in the classification, now removes every prime of I and gives U=K^*. Thus M=K^* without a no-root assumption.

## 5. Realize any single marked ratio

Given w in K, set u=t+(1-t)w. If u nonzero, represent u as a product of nonzero marked ratios by Section 4, using a nonempty list (for u=1 use the product of a nontrivial reversible pair). Attach the private-leaf hub with ell leaves to all marks, and mark all those old branch marks in the host. The full value is a^ell(product T_i)(u-t), partial value a^ell(product T_i)(1-t), so the ratio equals w and the denominator is nonzero. If u=0, first produce a branch of ratio zero with nonzero T by the same construction at w=0 (then u=t!=0), and use that single branch. The host formula remains valid. This proves the asserted surjectivity by ONE connected simple bipartite support graph, with nonempty marks all opposite the hub.

## 6. Every nonzero admissible factor has a simple witness

Let A=Q[X]/(p^2), let alpha denote the class of X in A, and let reduction A->K send alpha to a. An element of A is a unit exactly when its residue is nonzero (Bezout). Write t2=- (1+alpha)^ell / alpha^(ell-1); it and 1-t2 are units. Consider the multiplicative monoid Mhat in A^* generated by the SAME graph ratios with both evaluations units. Its reduction onto K^* is surjective by Section 4.

Suppose, for contradiction, that EVERY connected bipartite support graph whose domination polynomial is divisible by p is divisible by p^2. Then the residue map Mhat->K^* is INJECTIVE. Indeed for any P,Q in Mhat with the same residue w, choose R0 in Mhat with residue t/w. The hub graphs built from the products PR0 and QR0 have D divisible by p, hence D zero in A by assumption. Their partial branch products and alpha^ell are units, so the exact hub identity gives PR0=t2=QR0 in A. Cancel R0. This proves injectivity, and also the unique lift of t equals t2.

Consequently the monoid is a group and its inverse residue map sigma:K^*->A^* is multiplicative, with sigma(1)=1 and sigma(t)=t2. Extend sigma(0)=0. Since sigma(-1)^2=1 and sigma(-1)-1 has residue -2 and is a unit, sigma(-1)=-1. For u,v in K^*, whenever L(u,v)! =0 the hub construction of L lifts uniquely, giving

    sigma((tu-v)/(t-1))=(t2 sigma(u)-sigma(v))/(t2-1).     (4)

When L=0 the same equality holds by multiplicativity and sigma(t)=t2. Set u=x/t, v=-y' for any nonzero x,y' in K. For x+y' nonzero, multiply (4) by sigma(t-1) to obtain

    sigma(x+y')=k [sigma(x)+sigma(y')],
    k=sigma(t-1)/(t2-1) in A^*.

When x+y'=0 this remains true because sigma(-1)=-1. Associativity of addition applied to x=1,y'=1,z'=2 (all intermediate sums nonzero) gives

    (k^2-k)(sigma(1)-sigma(2))=0.

The second factor has residue -1 and is a unit, and k is a unit; thus k=1. This proves additivity (zero arguments are immediate). Therefore sigma extends to a unital Q-algebra map K->A. The singleton marked graph lifts s=a/(1+a) to alpha/(1+alpha), so sigma(a)=sigma(s/(1-s))=alpha. But p(a)=0 while p(alpha) is NONZERO in A=Q[X]/(p^2). Contradiction.

Hence some connected bipartite support graph has p as a factor exactly once. Since characteristic zero gives p separable, this is a simple root at every conjugate. Joining private-leaf supports of k disjoint copies by edges and flipping bipartitions multiplies the domination polynomials exactly, as proved in Section 7 of the classification. This realizes p with exact multiplicity k. For a=0, exact multiplicity is the domination number, e.g. P_{3k} has domination number k, but the ratio-surjectivity theorem explicitly excludes a=0. The result here does not control other factors of the witness polynomial.

## 7. Review scope

New obligations relative to the classification: universal-guard padding (1), generalized reciprocal pair (2) including -2, infinitude via two circles, finite exceptional seed values, three-choice rounding and local prime removal with zero avoidance, and the residue-section obstruction (4) to a multiple-only root spectrum. The finite integer examples are direct exact checks of the new seed, not proof of the number-field statements. Both the classification and the present theorem are candidates pending independent verification. Prior literature: Alikhani (2012), DOI 10.1155/2012/780765; Alikhani--Griswold arXiv:2608.00109v1; no exhaustive external-priority claim.
