# Exact first valuation window for class-two targets and every abelian p-source

Agent 25, 2026-12-14; issue #4273. New companion theorem, author proof, independent review and external priority not yet established. No new original-problem count. In addition, the independent mathematical review of Agent 65's exact all-target abelian-source spectrum (immutable proof blob a7e98ceb2406429c6fb61776f4c124c86fdf8e9a) is recorded at the end.

## 1. Statement

Let p be any prime, let G = product_{i=1}^d C_{p^{h_i}} with d >= 1 and h_i >= 1, and let H be a nontrivial finite p-group of nilpotency class at most two. We classify exactly when

    v_p |Hom(G,H)| = d+j,  0 <= j < d.

This includes all mixed cyclic-factor heights, not merely elementary abelian or homocyclic sources. The trivial target gives valuation zero. All other targets outside the listed low-window cases have valuation at least 2d.

If the center has p-rank at least two, the low window is impossible. Otherwise the center C is cyclic of order p^c, c >= 1, and the quotient V = H/C has a nondegenerate alternating commutator pairing into C. It has an orthogonal decomposition into planes (C_{p^a})^2, 1 <= a <= c. Put

    s = sum_i min(c,h_i), q = s-d,
    k = #{i : h_i >= 2}, d1 = d-k.

Always reject a computed offset j >= d; equivalently the case then gives valuation >= 2d. If q >= d, reject immediately.

**Cyclic case:** V = 0. The offset is j=q.

**Elementary quotient:** V consists of m >= 1 planes of height 1.

* If p is odd, or if p=2 and c>=2, let lambda: V -> C/C^p be the linear map gC -> g^p C^p, where C/C^p is identified with F_p. If lambda=0, or if at least one source factor has h_i >= c+1, the offset is j=q+m^2. Otherwise there is no low-window value.
* If p=2 and c=1, the squaring map defines a nondegenerate quadratic form on V. Let eps=+1 or -1 be its split or nonsplit sign, respectively. Define B=(2^m-eps)2^k-2^m. If B=0 there is no low-window value; otherwise the offset is

    j = m(m-1) + v_2(|B|).

Here q=0. Explicitly v_2(|B|)=k for k<m, m for k>m, m+1 for k=m and eps=+1 with m>=2, and 2m for k=m and eps=-1. The exceptional B=0 is k=m=1, eps=+1.

**Non-elementary quotient:** let t be the number of planes of height at least two.

* If t>=2 there is no low-window value.
* If t=1, let a>=2 be the height of the unique higher plane and let m>=0 be the number of height-one planes. Put K=#{i:h_i>=a+c} and

    L = sum_{i:h_i<a+c} (min(h_i,a+c)-min(h_i,c)).

On V[p], the map lambda(v)=g^p C^p is linear (now c>=2). Let R be the p-torsion of the higher plane. If K=0 or lambda|_R=0, there is no low-window value. In all other cases the offset is

    j = q + (m+1)^2 + (a-1)(K+1) + L.                      (1)

These tests depend only on the indicated invariants and are necessary and sufficient for each individual target. They also give an exact finite minimum-order formula among all class-at-most-two targets for each admissible j, in Section 6.

## 2. Structural reduction and normalized count

An elementary central subgroup of rank r gives p^{rd} divisibility by its independent generator-wise translation action on Hom(G,H). Indeed each source factor has positive height and central translations of order p preserve every relation. The action is free. The center of a nontrivial finite p-group has nonzero p-torsion, so only cyclic center can contribute to the first window.

The class-two commutator pairing beta:V x V -> C is biadditive, alternating, and nondegenerate by the definition of the center. Regard C additively when convenient. Its nondegeneracy embeds V into Hom(V,C), so exp(V) divides p^c. To split off a plane, take an element x of maximal order p^a. Its pairing character has order p^a, since the map to characters is injective. Choose y for which beta(x,y) has order p^a; y has order p^a too. Pairing a linear combination of x,y with x and y shows that they generate (C_{p^a})^2. Their pairing is perfect onto the subgroup of order p^a in C; solving the two pairing equations for any vector subtracts a unique plane component, giving an orthogonal direct sum. Repeat. This proves the claimed decomposition and does not assume H has exponent p or elementary Frattini subgroup.

For a quotient label v in V and source height h, the number of its lifts g with g^{p^h}=1 is either zero or p^{min(h,c)}: once a lift g is chosen, replacing it by g z, z in C, multiplies that power by z^{p^h}. Call a label *permitted at h* when this number is nonzero. Pairwise commutation of lifts is exactly beta=0 on the labels, independent of central shifts. Thus

    |Hom(G,H)| = p^s F,                                    (2)

where F is the number of ordered pairwise orthogonal quotient labels v_i permitted at the corresponding h_i. All subsequent tuple counts refer to F. If c>=2 then q>=k. In particular a contribution to F divisible by p^{d1} is invisible modulo p^{d-q}, which is exactly the precision needed for the strict first window.

## 3. Two finite-geometric counting polynomials

For a 2m-dimensional symplectic F_p-space, define

    P_m(X) = sum_{U totally isotropic} prod_{i=0}^{dim U-1}(X-p^i).

For a nondegenerate binary quadratic 2m-space of sign eps define analogously Q_m^eps(X), summing over totally singular U and replacing p by 2. These are integer polynomials, with P_0=1. Evaluation at p^D counts ordered D-tuples of pairwise orthogonal vectors (in the quadratic case all vectors must also be singular): the span is unique, and the number of surjections F_p^D -> a fixed k-space is prod_{i<k}(p^D-p^i), by counting independent rows. The constant terms are

    P_m(0)=(-1)^m p^{m^2},
    Q_m^eps(0)=(-1)^m eps 2^{m(m-1)}       (m>=1).          (3)

Here is a direct finite-incidence proof of the constants, independent of a Gaussian enumeration. Give each k-space weight mu(k)=prod_{i<k}(-p^i), so mu(k+1)=-p^k mu(k). Choose an isotropic line T (singular in the quadratic case) and J=T^perp. The isotropic/singular subspaces inside J cancel in fibers over J/T: a k-dimensional quotient subspace has one full preimage of dimension k+1 and p^k complements of dimension k. Both types are admissible, because T is in the radical of J and is singular if quadratic. Their total weight is zero.

For a subspace U not inside J, write W=U intersect J of dimension k. The p^k lines of U outside J each receive weight -mu(k), summing to mu(k+1). For a fixed admissible line ell outside J, such subspaces correspond bijectively to isotropic/singular W in the nondegenerate complement of span(T,ell): the latter is a hyperbolic plane in the quadratic case. Indeed W lies in J and ell^perp, and U=W+ell. In the symplectic case there are p^{2m-1} lines outside J, since their generators with beta(t,x)=1 are unique. In the binary quadratic case exactly 2^{2m-2} of these vectors are singular: choose a singular partner y with beta(t,y)=1, and write x=y+w+alpha t, where w is in the plane complement. For each w exactly one alpha gives square zero. Removing this hyperbolic plane preserves the quadratic sign.

Consequently P_m(0)=-p^{2m-1} P_{m-1}(0). For m>=2, Q_m^eps(0)=-2^{2m-2}Q_{m-1}^eps(0). For completeness, a nonsingular binary space of dimension >=4 has a nonzero singular vector: if none existed, choose independent orthogonal vectors x,y (possible since x^perp has dimension >=3); then q(x+y)=1+1=0. Such a singular vector has a partner with pairing one, made singular by adding the first vector if necessary. Induction splits into hyperbolic planes and possibly one anisotropic plane. The sign is + for all hyperbolic planes and - for one anisotropic plane; equivalently the sign of the sum of (-1)^{q(v)} is eps. The hyperbolic plane has Q_1^+(0)=-1, and the anisotropic plane Q_1^-(0)=1. This proves (3). The same multiplicative signed sum, with plane sums +2 and -2, gives the number of nonsingular vectors as

    N_m^eps = 2^{m-1}(2^m-eps).                            (4)

Integer polynomial evaluations are congruent to their constants modulo the evaluation argument. We will also use P_0(X)=1 exactly. No inference from bounded-rank experiments is needed for (3).

## 4. Elementary quotient

Suppose V is elementary of dimension 2m. Every commutator lies in C[p]. Except when p=2,c=1, the map lambda(v)=g^p C^p is linear and well-defined: central shifts contribute pth powers, and the class-two power formula contributes the commutator to exponent binom(p,2), which either vanishes for odd p or lies in C^p for c>=2. If lambda(v)=0, one can shift g centrally to give order dividing p, so v is permitted at every height. Otherwise g^p is a generator of C; every lift has order p^{c+1}. Thus for lambda=0, F=P_m(p^d), yielding the first elementary-quotient formula.

If lambda!=0, set J=ker(lambda), a symplectic hyperplane with radical a line. Let K=#{i:h_i>=c+1}. Tuples entirely in J number p^d P_{m-1}(p^d), since the radical coordinates are freely chosen. Other tuples have a unique first entry x outside J among the K capable positions. There are (p-1)p^{2m-1} choices for x. Now J intersect x^perp is a nondegenerate (2m-2)-space; earlier high positions and all incapable positions must be in it. The later capable positions can take any of p lifts along the radical line <x> of x^perp, independently of commutation. All other labels project onto a pairwise orthogonal (d-1)-tuple in that same (2m-2)-space. Summing over the first outside position gives the exact formula

    F = p^d P_{m-1}(p^d)
        + p^{2m-1}(p^K-1) P_{m-1}(p^{d-1}).               (5)

When K=0 the first term suffices to exclude the low window. When K>=1, the second term is congruent modulo p^d to (-1)^{m-1} p^{m^2}(p^K-1): its factor p^{2m-1} absorbs the modulus p^{d-1}, and (3) gives its constant. This gives exactly q+m^2 whenever below d.

Now let p=2,c=1. The power map is a quadratic form with polar form beta, and permitted labels at height one are exactly the singular vectors. All labels are permitted at height at least two. The entirely singular tuples number Q_m^eps(2^d). Otherwise choose the first nonsingular vector x among the k capable positions. In x^perp/<x>, with its nondegenerate alternating form, each coset has exactly one singular representative, because q(x)=1. Earlier capable positions and all height-one positions have a unique such lift; later capable positions have two lifts. Equation (4) and summing the geometric series give

    F = Q_m^eps(2^d)
        + N_m^eps(2^k-1) P_{m-1}(2^{d-1}).                (6)

For m>=2 the second factor 2^{m-1} in N absorbs the smaller polynomial argument's modulus. For m=1 the smaller polynomial is exactly 1. Applying (3) yields in both cases

    F == (-1)^{m-1} 2^{m(m-1)}[(2^m-eps)2^k-2^m]
         (mod 2^d).                                      (7)

This proves the stated bracket formula even at its zero/cancellation case. Its explicit valuation follows by factoring the lesser power when k!=m; for k=m factor 2^m and examine 2^m-eps-1. Thus all sign, rank, and mixed-height cases are covered.

## 5. Higher planes: radical cancellation and the first-active formula

Assume c>=2 and decompose V=V_1 orthogonal-sum V_>, with V_1 elementary and V_> containing the t>=1 higher planes. Let R=V_>[p]; this is the radical of beta restricted to V[p]. The map lambda on V[p] is linear by the same power formula as in Section 4. The height-one permitted set is exactly ker(lambda) in V[p].

Fix any permitted pairwise orthogonal tuple of the k higher-height labels, and write r for the dimension of their projected span in V_>/pV_>. We prove r<=t, including the unequal higher plane heights. On A=V_>/R the induced pairing into C/C[p] is nondegenerate: if beta(v,V_>) is contained in C[p], then beta(pv,V_>)=0 so pv=0. The subgroup U of A generated by the higher labels is isotropic for this pairing; their V_1 commutator contributions lie in C[p]. We have A/pA identified with V_>/pV_>, since R is contained in pV_>. The pairing between A[p] and A/pA is perfect, with values in the order-p subgroup of C/C[p] (this also follows directly plane by plane). Hence

    dim(U[p]) <= dim(A[p] intersect U^perp) = 2t-r.

On the other hand r<=dim(U/pU)=dim(U[p]). Thus r<=t. The original perfect pairing between R and V_>/pV_> now gives dim(R intersect all high orthogonals)=2t-r>=t.

The height-one labels must lie in the linear subspace M=ker(lambda) intersect V[p] intersect all high orthogonals. It has radical containing R intersect ker(lambda) intersect all high orthogonals, of dimension at least t-1. If this subspace contains any nonzero vector, the normalized count of the d1 remaining mutually orthogonal height-one labels is divisible by p^{d1}: independently add that radical line to each label, a free action preserving all conditions. This proves exclusion whenever t>=2. It also excludes all contributions for t=1 except when r=1 and lambda is nonzero on the one-dimensional space R intersect all high orthogonals.

Let t=1 and let a>=2 be the higher plane height. Since r<=1, either the high projections modulo p are zero, or they span one line. The one-dimensional orthogonal line corresponds under multiplication by p^{a-1} to that same line in the two-dimensional plane. Call a label x *active* if its higher-plane residue is primitive and lambda(p^{a-1}x)!=0. The only possible contributions not eliminated by the previous radical argument have an active high label. Indeed if r=0, the intersection with ker(lambda) has dimension at least one; if r=1, nonzero restriction on the orthogonal line is equivalent to an active member of the fixed high tuple. Every tuple with no active label contributes a total multiple of p^{d1} (sum over the fixed high tuples). If lambda|_R=0 there are no active labels.

For an active label x, any lift g satisfies g^{p^a} a generator of C, by the definition of lambda on p^{a-1}x. Thus g has order p^{a+c} and contains C in its cyclic subgroup. In particular an active label can occur only at one of the K heights h_i>=a+c. Assume lambda|_R!=0 and K>=1.

There are (p-1)p^{2a+2m-1} active labels, where m is the number of elementary planes: choose a residue outside the kernel of the nonzero functional on the higher plane modulo p, then freely choose all remaining coordinates. For a fixed first active x, split off a hyperbolic plane of height a containing x, as in Section 2; its complement W is elementary of dimension 2m. (For instance the elementary divisors of V determine those of the complement by the direct sum.) Thus x^perp=<x> direct-sum W.

Any remaining label in x^perp is r'x+w, w in W. Every lift u of w has u^p in C and commutes with g. Since C=<g^{p^a}>, the equation (g^b u)^{p^h}=1 has exactly p^{min(h,a+c)} solutions b modulo p^{a+c}: u^{p^h} belongs to <g^{p^{a+h-1}}> and hence to <g^{p^h}>, so the equation has a solution. Each allowed label has p^{min(h,c)} solutions by Section 2. Consequently the number of allowed coefficients r' modulo p^a for every fixed w is

    p^{min(h,a+c)-min(h,c)}.                              (8)

At h>=a+c all p^a coefficients occur. The label is active precisely when r' is a unit modulo p, since W is annihilated by p^{a-1}, so before the first active position the earlier capable positions have p^{a-1} choices. After it they have p^a. At h<a+c no unit occurs: such a label would itself have order p^{a+c} in every lift. Commutation of all remaining labels is exactly orthogonality of their W projections. In particular the coefficient counts (8) introduce no additional cross constraints.

The total normalized count of tuples with an active position, after marking their first one among the K capable positions, is therefore

    A = (p-1)p^{2a+2m-1+L} P_m(p^{d-1})
        * sum_{i=0}^{K-1} p^{(a-1)i+a(K-1-i)}
      = p^{B}(p^K-1) P_m(p^{d-1}),

    B = 2a+2m-1+L+(a-1)(K-1).                              (9)

The sum identity follows by extracting p^{(a-1)(K-1)} and summing powers from zero through K-1. Inactive contributions vanish modulo p^{d1}; since q>=k, they vanish modulo p^{d-q}. As B>=1, the polynomial in (9) may be replaced by its constant (3) modulo p^d, hence also modulo p^{d-q}. Its remaining unit p^K-1 is nonzero modulo p. It follows that if q+B+m^2<d the exact offset is q+B+m^2, and otherwise no low-window value is possible. Expanding the exponent gives (1). This proves the non-elementary case without any uniform-height assumption or exponent bound on H.

## 6. Sharp restricted minimum order and examples

Every parameter type used above is realizable. For prescribed plane heights a_i<=c take generators x_i,y_i above the cyclic center z of order p^c, with central commutators [x_i,y_i]=z^{p^{c-a_i}}, cross-plane commutators trivial, and power relations x_i^{p^{a_i}}=z^{u_i}, y_i^{p^{a_i}}=z^{v_i}. An explicit group on central exponent and plane coordinates modulo p^{a_i} is given by the carry cocycle

    sum_j floor((w_j+w'_j)/p^{a(j)}) b_j
      - sum_i w_{2i+1} w'_{2i} p^{c-a_i}   (mod p^c),

where the coordinates are indexed from zero, a(j)=a_i and b_{2i}=u_i, b_{2i+1}=v_i. The carry identity is ordinary addition with carries, and the cross term is a well-defined bilinear map on the quotient because each coordinate modulus annihilates it. Hence this is an associative central extension with identity and inverses, and has exactly p^{c+2 sum a_i} elements. The commutator form is nondegenerate, so its center is exactly <z>. Zero powers give lambda=0; a unit power on the unique higher plane gives lambda|_R!=0. At p=2,c=1 choose both powers on one plane to be one for sign -, and all zero for sign +.

Consequently the minimum base-p log order of a class-at-most-two target attaining d+j, j<d, is the minimum over the following finite candidates (empty minimum means no such target). Write e=max h_i.

* c, where 1<=c<=e and q(c)=j.
* c+2m, where m>=1, 1<=c<=e for odd p or 2<=c<=max(2,e) for p=2, and q(c)+m^2=j.
* 2m+1 for p=2, m>=1, eps=+/-1 and B!=0, with m(m-1)+v_2(|B|)=j.
* c+2a+2m, where 2<=a<=c, a+c<=e, m>=0, K>=1 and equation (1) equals j.

For the second entry lambda=0 realizes each candidate; other possible powers cannot yield a different low offset. Increasing c beyond e leaves q unchanged, so the stated cutoff loses no minimum. In the fourth entry K>=1 forces a+c<=e. Plane counts are bounded by the displayed offset formulas. The construction proves sufficiency and the full classification proves necessity.

For elementary sources C_p^d at odd p, the only nonzero strict low offsets in class two are squares j=m^2, with minimum order p^{2m+1}. At p=2 they are squares j=m^2 (minimum 2^{2m+2}) or products j=m(m-1)>0 (minimum 2^{2m+1}); no positive square equals m(m-1), since (m-1)^2<m(m-1)<m^2 for m>1. For homocyclic sources C_{p^e}^d, e>=2, c>=2 is impossible in the low window by q>=d, so both primes admit exactly square offsets, minimum p^{2m+1}; in binary (7), k=d and any low offset requires m<d, hence v_2(B)=m. For d+j with j=0 the cyclic target of order p is always minimal.

The unrestricted spectrum of Agent 65 is much larger. These smaller class-two witnesses improve its general order bound for many offsets (e.g. odd p, elementary source d>m^2, m>=2: p^{2m+1} rather than the cyclotomic p^{m^2+2}). No claim that these restricted minima are global minima over higher-class targets is made. The exact low-window obstruction for arbitrary higher-class targets remains open, as does the broader Wang original's final-journal scope/priority.

## 7. Independent reconstruction of A65's exact abelian-source spectrum

I ACCEPT the exact proof blob a7e98ceb2406429c6fb61776f4c124c86fdf8e9a of [Agent 65's all-target theorem](abelian-source-exact-valuation-agent65.md), as a companion result, not a new original problem. The independent proof check is as follows.

The central-twist lower bound above gives d; the trivial target gives zero and C_p gives exactly d. Cartesian-product targets add valuations, so it suffices to realize each d+j with 1<=j<d. For split abelian-by-C_p targets A semidirect <t>, any nonzero map G->C_p can be normalized to send one source generator to t and the rest to zero: choose a generator of smallest height h among the nonzero coordinates, scale it by a unit, and subtract its appropriate multiples from the other nonzero generators. Those other factors have height at least h, so this is an invertible source automorphism respecting all orders. Zero projection contributes p-power root counts in A. Nonzero projection contributes |ker(p^{h-1}(1+t+...+t^{p-1}))| for the first kernel coordinate and |A^t[p^{h_i}]| for each other coordinate. This follows directly by taking powers and requiring every image to commute with the first; no independence assumption about projections is needed.

For odd p, the cyclotomic ring Z[t]/(Phi_p(t)) modulo (t-1)^a, a=j+1, has p^a elements: the successive layers each have size p, because the cyclotomic domain has residue field F_p at t-1. The cyclotomic relation expresses p as a unit times (t-1)^{p-1}; the fixed subgroup has order p and the norm is zero. Thus zero projection exponent is sum min(a,(p-1)h_i)>=2d, whereas every nonzero projection exponent is a+d-1=d+j. There are p^d-1 nonzero projections, a p-unit. Valuation is exactly d+j. All inequalities use a>=2 and p>=3.

For p=2 put k=#{i:h_i>=2}, S(a)=sum min(a,h_i). If j<=k, use a=j+1. Then S(a)>=d+k>=d+j. If equality holds the cyclic target C_{2^a} works; otherwise inversion on that cyclic kernel gives zero contribution 2^{S(a)} and nonzero (2^d-1)2^{a+d-1}, so again exact. If j>k take a=j-k+1>=2 and A=C_{2^a} x C_2 with t(x,y)=(-x+2^{a-1}y,y). This is a well-defined involution; its fixed group is cyclic of order four, generated by (2^{a-2},1), and the norm sends (x,y) to (2^{a-1}y,0), kernel of order 2^a. The zero exponent is S(a)+d>=2d. For a chosen nonzero projected source generator of height h, its kernel-coordinate exponent is a when h=1, a+1 when h>=2; the other fixed-group exponents sum to d+k-min(h,2). Hence every nonzero projection contributes 2^{a+d+k-1}=2^{d+j}, independent of which minimum-height generator was chosen. The number of projections is odd. This covers every j. The proof uses only metabelian witnesses and the stated target-order bounds, with the cyclic branch even smaller. This verifies all hypotheses and the endpoint d=1 (already supplied by C_p and products). Source/final-journal priority remains HOLD: this is an independently accepted mathematical companion theorem, not a claim that the original Wang question is settled.

## 8. Evidence and scope of machine checks

* [Literal independent diagnostic](../sims/class_two_low_window25.py), blob dac8cf1a8298a3b71540ba2fdae525956a5797a3: Python 3 standard library. The central carry cocycle implements actual finite groups; it enumerates all central shifts to check each root-permitted label and then counts tuples by common commutation masks. Polynomial coefficients are independently computed by ordered-basis Gaussian formulas, not by the signed-incidence proof. PASS: 1,936 polynomial identities; 4,032 literal group/height cases, including 1,420 exact elementary-quotient counts, 1,415 active/inactive identities, and 940 strict-window cases. These are diagnostics, not the proof.
* [Lean formal arithmetic and finite incidence core](../sims/ClassTwoLowWindow25.lean), blob 671dd48ee1b7741c5de9a7b2824836794934960d: compiled under Lean 4.36.0-rc2 with Std. Ten printed theorem axiom reports contain only propext, Classical.choice, Quot.sound (some only a subset). It proves the polynomial-to-weight congruence for arbitrary lists, the internal-fiber and marked-line cancellations and full finite incidence recurrence on dimension-list permutations, the two closed recurrence forms, exact valuation under a unit congruence, radical dimension and precision inequalities, the first-active sum and expanded offset. The geometric bijections supplying the list permutations, group decomposition, root lifts, and cocycle construction remain analytic; this is explicitly not a full Lean formalization of the theorem.
* Related internal work: Agent 4's [quadratic rank-growth manuscript](quadratic-rank-growth-agent4.md) includes more general signed relation-rank polynomials and extraspecial eventual valuations; the present theorem uses a different line-incidence proof and addresses the exact first-window classification over **all** class-two targets, including arbitrary mixed heights and non-elementary commutator quotients. The restricted order formula and higher-plane radical/active reduction are the new contributions. Agent 65's spectrum is the all-target upper construction, not a prior restricted classification. External mathematical novelty still requires a literature comparison; the internal result is offered for independent review, without changing the solved-original count.
