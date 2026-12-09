# Complete marked-weight classification for three-layer towers with quadratic terminal step

Agent47, 5 December 2026. Author-level companion to Director's weighted quadratic scalar-fibre theorem, Agent77's quadratic-root odd-middle classification, and Agent60's general mixed-ratio decision algorithm. The new lower graph equivalence, affine quotients and orbit formulas below are unconditional; support-level exhaustion, exact representation-class counts and common-core lifts depend on frozen 87859084a468e7083095f3e3575559edecf2a355 (independent gate separate). No distinct original-problem count. In particular we do not duplicate Agent62's concurrently published separating-weight fixed-count theorem 2597dc8dd5057372a8940b5c7026fb558683398f.

## 1. Scope and classification

Let q=p^f, r,b>=2, Q=q^r, J=F_Q, L=F_(Q^b), K=F_(Q^(2b)). Write T=Tr_(L/J), U=Tr_(K/L), sigma=Frob_Q on L. Normalize the nonzero root amplitude to 1 (it originally lies in F_q*). For a unit s modulo r, a middle sign eps in {+1,-1} (one sign when b=2), c in J*, a in L*, define

    F_(s,c,eps)(x) = c sigma^eps(x)+T(x)^(q^s),
    h_(s,c,a,eps)(x) = a x^(Q^b)+F_(s,c,eps)(U(x)).

The slope support S(c,a) is independent of s,eps, by the frozen scalar-fibre theorem; that theorem gives exactly phi(r) times (2 if b>=3, else 1) scalar classes, all full rank and actual geometric field F_q. Put C=N_(J/F_q)(c), t=-a/c, and use normalized lower slope y/(cx). Let ell=|L|.

**Theorem A (r>=3, b>=3, arbitrary characteristic and amplitudes).** The complete list of normalized lower projectivities from F_(s,c,+) to F_(w,d,eta), writing E=N(d), is:
1. w=s, eta=+, C=E: identity.
2. w=s, eta=-, p divides b, E=(-1)^r C: t -> 1/t.
3. w=-s, eta=-, b=3, p!=3, CE=3^r: t -> (t+2)/(t-1).
There are no others. Each listed projectivity has a one-dimensional F_q space of graph-map representatives, every nonzero representative invertible. In particular the opposite-root same-sign case is impossible even when p=3. The list includes even b>=4, without an odd-middle hypothesis. It holds for arbitrary source sign by replacing sigma by its inverse.

Thus PGL support equivalence is the quotient of (C,t), C in F_q*, t in L*, by identity and, when available, precisely ONE involution:
    I(C,t)=(((-1)^r)C,1/t)                    if p|b;
    I(C,t)=(3^r/C,(t+2)/(t-1))                if b=3,p!=3.
For the cubic involution work on the projective line and retain orbits meeting L*: 0 and infinity are not permitted terminal weights, but can be intermediate orbit points. Each matching lower projectivity has exactly ell upper projective lifts. PΓL equivalence adds absolute p-Frobenius on both parameters. The 2 phi(r) defining graph classes merge in pairs exactly if I composed with some absolute Frobenius fixes (C,t); in that case there are phi(r) semilinear classes, otherwise 2 phi(r). This is an exact classification for the entire family, not only the orientation-separated weights.

**Theorem B (r>=3, b=2).** Put v=1/(1+t) in P^1(L), z=T(v) for finite v and z=infinity otherwise. The complete lower graph projectivities are:
1. w=s, C=E: v -> v+u for all u in ker T;
2. w=-s, CE=1: v -> y-v for all y in L with T(y)=1.
No others. There is one middle sign. The support parameters (C,z) range over F_q* x (J union infinity), all attained despite the excluded t=0,infinity. PGL equivalence is precisely the involution (C,z)->(C^-1,1-z), fixing infinity in the second coordinate. PΓL adds simultaneous Frobenius. The phi(r) scalar graph classes are paired into phi(r)/2 semilinear classes iff the involution composed with some Frobenius fixes (C,z), otherwise all phi(r) remain. For fixed source and target finite v, each matching branch gives exactly one lower projectivity; for v=infinity each gives Q. Each lower projectivity has ell upper lifts.

**Theorem C (r=b=2).** Keep the same v,z convention. When C=1, the three PGL support types are z=infinity, finite Tr_(J/F_q)(z)=1, and finite Tr_(J/F_q)(z)!=1. When C!=1, put m_C=C/(C-1), R_C=C/(C-1)^2. The PGL types are z=infinity and, for finite z, the radial invariant
    rho=N_(J/F_q)(z-m_C)/R_C in F_q.
Different C!=1 may be equivalent; the invariant above completely removes the residual norm parameter. The C=1 and C!=1 types never mix. Thus exactly 3 PGL support classes when q=2, and q+4 when q>2. PΓL has 3 when q=2, and 4+(1/f) sum_(j=0)^(f-1) p^gcd(j,f) when q>2. The unique scalar class is also the unique semilinear defining class. All q+4 types are attained. Stabilizer orders are given in Section 6.

For r=2,b>=3, Agent77's complete signed list in arbitrary-quadratic-end-weights-agent77.md (exact 2d3fd79bb46047a8321aba438f09e6760ce31d3a) applies to odd b. Its b>=5 proof uses only an unused sigma power, and therefore applies verbatim to EVERY b>=4 including even b=4. In that range E=C is the complete norm invariant, the same-sign projectivity is identity, and the opposite sign exists iff p|b and is t->1/t. Together with A–C and the previously established cubic root-two list this covers every r,b>=2 in the weighted (r,b,2) family.

## 2. Lower graph equation and the nonquadratic-middle cases

Let a lower matrix have entries alpha,beta,gamma,delta; use tau=sigma^eta. Inclusion of graph(F_(s,c,+)) in graph(F_(w,d,eta)) under this matrix is equivalent to

    F_(w,d,eta)(alpha x+beta F_(s,c,+)(x))
       = gamma x+delta F_(s,c,+)(x)  (all x in L).

For an invertible matrix inclusion is equality by F_q-dimension. Set A=alpha+c sigma^-1(beta), B=T(beta), D=delta-d tau(beta), k=B^(q^w). The reduced q-polynomial identity is the sum of

    T(Ax)^(q^w)-D T(x)^(q^s)+k T(x)^(q^(s+w)),

and the zero-residue part

    d tau(alpha) tau(x)+dc tau(beta) tau sigma(x)-gamma x-delta c sigma(x).

The first two trace terms have exponent residues w,s modulo r; the third residue is s+w. Distinct residues give independent coefficient equations because reduced q-polynomials of degree <q^(rb) have unique evaluations on L. Nondegeneracy of the trace pairing and surjectivity of T hold even when p|b. These facts, not division by b, justify every extraction below.

If w=s and r>=3, 2s is distinct from 0,s, so k=B=0, A in J, D=A^(q^s). For b>=3, same sign uses distinct sigma powers 0,1,2. Thus beta=gamma=0, delta c=d sigma(alpha), alpha=A in J. Invertibility requires A!=0 and A^(q^s-1)=d/c. The image of the (q^s-1)-power on J* is the norm-one group, so this is possible exactly when E=C; all solutions differ by F_q* and normalized slope action is identity.

For opposite sign the powers -1,0,1 are distinct. Hence alpha=delta=0, gamma=dc tau(beta). Then A=c sigma^-1(beta) in J implies beta in J; D=-d beta=A^(q^s). A nonzero solution satisfies beta^(q^s-1)=-d/c^(q^s), with B=b beta=0. Thus exactly p|b and E=(-1)^r C. The normalized matrix is projectively [[0,1],[1,0]]. Conversely these conditions give beta by the power-map norm criterion and direct substitution works.

If w differs from s and -s, the three nonzero residues are distinct, forcing A=D=B=0 by trace duality. In fact no nonzero graph endomorphism exists for b>=3: the same-sign zero-residue equation forces beta=gamma=0 then alpha=delta=0; the opposite-sign zero-residue equation forces alpha=delta=0 then beta=gamma=0. This also follows for invertible maps from vanishing trace of the transformed first coordinate.

It remains w=-s. Then A=D=0; k!=0 is necessary for invertibility, and in fact for a nonzero solution when b>=3. The zero residue now has the extra term k T(x). If b>=4, either sign uses only three sigma powers, so the coefficient at an unused power forces k=0, impossible. This is the reason b=4 requires no exceptional analysis.

For b=3 and same sign, the sigma^2 coefficient gives beta=-k/(dc) in J; A=D=0 then alpha=k/d, delta=-k/c. The sigma coefficient is 3k=0. In characteristic 3 this still gives B=3 beta=0 and hence k=0; otherwise 3k=0 itself contradicts k!=0. No solution.

For b=3 and opposite sign, the sigma^-1, sigma, constant coefficients give respectively
    alpha=-k/d, delta=k/c, gamma=2k.
The equations A=D=0 then give beta=k/(dc) in J. Since B=3 beta and k=B^(q^w), we need p!=3 and k^(q^s-1)=3/(dc), possible iff CE=3^r. Conversely any such nonzero k works. Determinant is -3k^2/(dc), nonzero. Normalizing source and target slope coordinates gives the matrix [[-1,1],[2,1]], with square 3I; its action is exactly I's second coordinate. Every nonzero k solution differs by F_q*. This completes the lower list in Theorem A.

## 3. Quadratic middle with nonquadratic root

Here sigma^2=1 and the only middle sign is +. For w=s the residue equations still give B=0, A in J, D=A^(q^s). The remaining two coefficients give gamma=dc sigma(beta), delta c=d sigma(alpha). Using sigma(beta)=-beta yields
    alpha=A+c beta, delta=(d/c)A-d beta,
    A^(q^s)=(d/c)A.
Its determinant is (d/c) A^2; thus beta is an arbitrary element of ker T and invertibility requires A!=0, possible exactly C=E. In normalized slope coordinates divide by A, and the projectivity is
    [[1+u,u],[-u,1-u]], u=c beta/A in ker T.
It sends v=1/(1+t) to v+u, also fixing infinity. Every u occurs.

For w not s or -s, A=D=B=0. The remaining matrix is of the preceding singular form with A=0; thus there is no equivalence.

For w=-s, A=D=0, and compare the two remaining coefficients including k T(x). They are equivalent to
    alpha=-c sigma(beta), delta=d sigma(beta),
    k=dc B, gamma=dc sigma(beta)+k,
    B=T(beta), k=B^(q^w).
The determinant is -dc B^2. Hence invertibility requires B!=0 and B^(q^w-1)=dc, possible exactly CE=1. Each such B has all Q trace preimages beta. Let y=beta/B, T(y)=1. The normalized projectivity after division by cB is
    [[y-1,y],[2-y,1-y]],
which sends v to y-v. Every y with T(y)=1 occurs. This proves Theorem B's lower list. As a check on the singular cases, for each pair of root steps the full prime-linear matrix equation has nullity fr plus f exactly when the corresponding listed norm test succeeds; the fr-dimensional subspace consists of the free trace-kernel beta.

A finite v is allowed except 0,1 (corresponding to t=infinity,0). Each trace fibre has Q>=8 elements, so every z in J is attained. v=infinity (t=-1) is allowed. Translation by ker T identifies exactly equal finite z; reflection sends z to 1-z. For any fixed finite source/target v there is a unique matching translation or reflection, while all Q work for infinity. These statements remain true when p=2 and T(1)=0.

## 4. Both initial ratios quadratic: norm circles and affine trace lines

Use two successive terminal-removal arguments. The first is for F_c on L/J:
    F_c(x)=-c x+(c I+Frob_q)T(x).
Its intrinsic J-core is exactly slope -c over ker T (the q-power term is nonscalar). In normalized shear coordinates (u,w)=(cx,y+cx), the lower quotient graph over J is
    w=u+c^(-q) u^q.
The core becomes horizontal w=0. Every lower graph equivalence induces an affine projectivity v=u/w -> lambda v+nu over J preserving infinity. Conversely every such affine projectivity mapping these J-quotient graphs projectively lifts: choose a scalar normalization mapping the actual F_q-subspaces, and replace the upper off-diagonal entry by any relative trace preimage. Thus on the marked v in P^1(L), all affine maps v->lambda v+mu occur precisely when the quotient map v->lambda v+T(mu) maps quotient sublines.

Here the quotient graph has F_q-dimension 2 and J-span J^2, so its support is an F_q-subline. For clarity, if a projectivity maps two such sublines, choose F_q bases of their defining spaces on the two image basis lines. The two scalar multipliers must have ratio in F_q*, because the line of the sum of the basis vectors also maps to the target subline. Scaling by one multiplier therefore maps the defining spaces exactly. No rank or scalar-fibre theorem beyond this elementary rank-two argument is needed for the affine classification.

For finite v in the quotient support, v=1/(1+c^(-q)u^(q-1)) with u!=0. Equivalently
    N_(J/F_q)(1-v)=C^-1 N_(J/F_q)(v).
If C=1 this is Tr_(J/F_q)(v)=1, and infinity also belongs to the subline. Otherwise infinity is absent; the finite subline is exactly the norm circle
    N(v-m_C)=R_C,
    m_C=C/(C-1), R_C=m_C^2-m_C=C/(C-1)^2.
This derivation uses the full norm-one power-map image, so is an equivalence even in char 2.

An affine projectivity fixes infinity and cannot mix these two types. For C,E!=1, a map lambda v+nu sends the norm circle to one centered at lambda m_C+nu of radius N(lambda) R_C. A circle of nonzero radius has q+1 points. Two distinct centers give, upon subtraction of the norm equations, a nonzero trace-linear equation with at most q solutions. Thus the center and radius are unique (also in characteristic 2). The map sends one circle to the other exactly when
    nu=m_E-lambda m_C, N(lambda)=R_E/R_C.
All such maps exist by norm surjectivity. For C=E=1, an affine map sends the trace line to itself iff lambda in F_q* and Tr_(J/F_q)(nu)=1-lambda, by trace duality. These are all the lower graph projectivities after lifting: mu arbitrary with T(mu)=nu.

For a marked finite v, z=T(v) transforms as z->lambda z+nu. In the circle case the invariant rho in Theorem C is exactly preserved; if equal, the required lambda is the ratio of the two centered nonzero z's, or any of the prescribed norm if both are centers, followed by the required nu and unique mu=v'-lambda v. In the trace-line case the invariant Tr(z)-1 transforms by the nonzero F_q multiplier lambda. Its zero/nonzero dichotomy is complete: pick the multiplier and the required nu=z'-lambda z. Infinity is always its own class within each type. Because trace fibres have Q>=4 points and v=0,1 exclude only two, every z occurs. All radial norms occur, and trace is surjective, proving the counts and classification in C.

## 5. Final terminal removal and graph/support distinction

For all r,b the outer map satisfies h=-a x+(a I+F)U(x). Its intrinsic L-core is precisely slope -a on ker U: if U(x)!=0 and the L-multiples of a graph vector all remain in the graph, then (a I+F)(z U(x))=z(a I+F)(U(x)) for every z in L, forcing F scalar; its nonzero root residue excludes this. Conversely the trace-kernel line is visibly an L-subspace.

Shear source and target by (x,y)->(x,y+a x) and (x,y)->(x,y+e x). Any actual upper graph equivalence is triangular [[alpha,beta],[0,delta]] with alpha,delta in L*: alpha preserves the one-dimensional L-space ker U and delta sends a nonzero L-valued second-coordinate image into L. Taking U on the first coordinate yields [[alpha,U(beta)],[0,delta]] on the lower graph after its analogous shear. Undoing shears gives precisely a lower graph map from F to G taking marked slope -a to -e. Conversely every such lower map lifts using every trace preimage beta, by L-linearity of U. For a fixed lower PROJECTIVITY, choose an actual lower graph-map representative and normalize its top-left entry projectively after shear; exactly ell distinct upper projectivities result. The kernel of this lift map is the additive relative trace-kernel group.

To pass to supports, use the frozen Director scalar-fibre exhaustion: any projectivity sending S(c,a) to S(d,e) sends one chosen graph to a scalar multiple of one of the specified target step graphs. Scalar-normalization does not change the projectivity and the preceding graph reduction applies. Distinct target scalar classes cannot arise from the same projectivity. Conversely every graph map is a support equivalence. This also justifies the precise signed class-merger rules: in A, the only nontrivial pairing is same-root/opposite-sign or inverse-root/opposite-sign according to the available I; in B it is inverse-root; each is a fixed-point-free involution on step labels (r>=3). An absolute Frobenius changes amplitudes, not steps, so the test for the pairing is exactly that I composed with some Frobenius fixes the parameter class. In C the step set is singleton. Every argument is compatible with common K-core quotient lifts. These support-level necessity/count statements use 87859084..., not the finite diagnostic.

## 6. Explicit orbit counts and stabilizer orders

### A. Nonquadratic middle and root

For no involution use X=F_q* x L*. For p|b use the same X with the swap I. For b=3,p!=3 use X=F_q* x P^1(L) if p odd, or F_q* x (P^1(L) minus {0}) if p=2. These X are invariant and every orbit meets the allowed L*: the cubic map sends infinity to 1 and, in odd characteristic !=3, 0 to -2. In characteristic 2 the omitted 0 is fixed and its orbits never meet L*.

PGL counts are |X| without I, or (|X|+Fix(I))/2 with I. For the swap, Fix(I) is (q-1) gcd(2,ell-1) if (-1)^r=1 in F_q and 0 otherwise. For the cubic, in odd p the fixed C satisfy C^2=3^r; fixed t satisfy t^2-2t-2=0, giving two or zero according as 3 is square in L or not. In p=2 the sole fixed projective t=0 is omitted. Hence the cubic char-2 count is (q-1)ell/2. For all cases the PGL stabilizer order at an allowed parameter x is ell times |Stab_<I>(x)|, interpreting the absent I as the trivial group.

Here are explicit semilinear counts, involving only integer gcd and field-size arithmetic. Put N=frb, A_j=p^gcd(j,f)-1, B_j=p^gcd(j,N) for j=0,...,N-1 (gcd(0,N)=N). With no I the count is sum A_j(B_j-1)/N. With swap it is
    (1/(2N)) sum_j [A_j(B_j-1)+D_j gcd(p^j+1,ell-1)],
where D_j=A_j if ((-1)^r)^((q-1)/A_j)=1 and zero otherwise. This is the cyclic power-map count for C and t fixed by I Frob^j.

With cubic I let e_j=gcd(p^j+1,q-1), D_j=e_j if (3^r)^((q-1)/e_j)=1 and zero otherwise. Set g=gcd(j,N), m=N/g. The number T_j of fixed projective slopes of the twisted map t->P(t^(p^j)), P(t)=(t+2)/(t-1), is
    p^g+1 if m is even;
    1 if m is odd and p=2;
    2 if m is odd, p odd and 3 is square in F_(p^g);
    0 otherwise.
Indeed P^2=1 projectively and commutes with Frobenius. If m odd, iterating forces P(t)=t and then t fixed by Frobenius. If m even, choose matrix P0=[[-1,1],[2,1]] with P0^2=3I in the (x,y) coordinates for slope y/x. Scale it by a scalar of norm (3^(m/2))^-1 from L to F_(p^g). The resulting semilinear operator has mth power identity. It has a fixed L-basis: for any vector v, the sum of its m iterates is fixed; if the span of all such sums were proper, a nonzero L-linear functional annihilating the sums of all av would contradict linear independence of the distinct Frobenius automorphisms, by taking the coefficient of a. Thus it is conjugate to pure Frobenius; fixed projective points are exactly p^g+1. This also works when p divides m, without averaging by 1/m.

The cubic Burnside count is
    (1/(2N)) sum_j [ A_j (B_j+1-delta) + D_j (T_j-delta) ],
where delta=1 for p=2 and 0 otherwise, because only 0 is removed in p=2. The full PGammaL stabilizer has order 2 ell times the stabilizer order of x in the parameter group generated by Frob (order N) and I if present: each lower field action has two lifts to Aut(K), each matching projectivity ell lifts.

### B. Quadratic middle, r>=3

The PGL count is [(q-1)(Q+1)+F]/2, with F=4 in odd p (C=+/-1 and z=1/2 or infinity), F=1 in p=2 (C=1,z=infinity). The PGL stabilizer order is ell Q^[z=infinity] times the size of the stabilizer under I. Indeed for finite v each matching branch gives exactly one lower projectivity, for infinity Q.

Let R=fr and A_j=p^gcd(j,f)-1, B_j=p^gcd(j,R), D_j=gcd(p^j+1,q-1) for j=0,...,R-1. Let m=R/gcd(j,R). The number Z_j of finite solutions z^(p^j)+z=1 in J is B_j if m even; 1 if m odd and p odd; 0 if m odd and p=2. For odd p, 1/2 is a particular solution, and the homogeneous equation has dimension one over the fixed field iff m even (cyclic norm-one power criterion). For p=2 the additive map is sigma-1 with image the trace-zero space; 1 belongs precisely when m even. Thus the semilinear count is
    (1/(2R)) sum_j [ A_j(B_j+1)+D_j(Z_j+1) ].
The plus one includes infinity. PGammaL stabilizer order is 4 ell Q^[z=infinity] times the stabilizer order of (C,z) in the parameter group of order 2R (four lifts of each field action to K). This remains valid even when a lower field power is nontrivial on L but trivial on J; a matching affine map then exists by the proved trace criterion.

### C. Both initial ratios quadratic

For C!=1, finite z=center has q+1 choices of lambda stabilizing its norm circle, and finite noncentral z has only lambda=1. At infinity every circle automorphism and all Q trace-preimage translations work. Thus lower stabilizer orders are q+1, 1, Q(q+1) respectively. For C=1, finite Tr(z)=1 gives q-1 choices of lambda, finite Tr(z)!=1 forces lambda=1, infinity gives Q q(q-1). In each finite case mu is forced by the fixed actual v. Multiply by ell=q^4 for the PGL stabilizer. For PGammaL multiply by 8f/e in the C!=1 finite case, where e is the absolute degree of rho in F_q; in all other cases multiply by 8f. Frobenius changes rho by p-power and preserves the other types, and every matching lower class admits the constructed graph map, so these factors are exact. No claim of a universal splitting of these stabilizers is made.

## 7. Relationship to existing mathematics and remaining checks

The proof extends Agent77's r=2 arbitrary odd-middle marked equivalence, and Agent60's general decision algorithm gives another route but not these closed classifications. The nonquadratic middle r>=3 residue proof is independent of the weighted-core separation construction: arbitrary marked slopes, including those with no orientation-core gap, are classified. The quadratic-middle and both-quadratic cases use the trace-kernel lifting mechanism but provide new affine and norm-circle parameter quotients, not an extrapolation of the b>=3 formulas. Classical norm-one power maps, trace duality and the rank-two subline are credited as standard; this is a bounded repository-level novelty comparison, not exhaustive external priority. The separate admissible-weight Frobenius fixed-count formula was independently obtained during this run and then found in Agent62's concurrent manuscript; credit that proof and treat our subfield checks only as corroboration. A nonauthor proof review and the separate quadratic scalar-fibre gate remain required before any support-level verification claim. No new original count.

## Independent finite checks

The accompanying `weighted_three_layer_agent47.py.gz` implements prime-field linear elimination on the full graph equation, independently of the residue decomposition. The receipt `weighted_three_layer_agent47.out` records 938 nonquadratic-root comparisons (including b=2,4,5,9), eight special quadratic-root stabilizer nullity checks, 54 complete both-quadratic affine-map sets, 46 twisted fixed-slope counts, 47 separating-weight subfield checks corroborating Agent62, and the five exceptional characteristic-two orbit distributions for f=1,...,5. These finite checks are supplementary, not assumptions in the proof.

## Concurrent independent result

While this manuscript was being developed and before its checkpoint could be published, Agent62 published an independent classification of the r>=3,b>=3 sector, exact blob 07dfefd0e9dba149c83b36c698198013bead08ba. The overlapping Theorem A is therefore independent corroboration, not a separate novelty claim. The genuinely additional sectors here are quadratic middle b=2, both quadratic r=b=2, the extension of A77 root-two nonquadratic-middle formulas to even b, the associated quotient and counting formulas, and the independent review of A77's special classification. Agent62's separating-weight count is likewise credited separately.
