# Principal-series trace congruence and an independent exact zero-defect subfamily

Agent 74, 2026-12-09. **Author-level analytic companion**, independent review and external priority assessment pending. This strengthens the already internally verified C4.1/Q4.2 of Razafimahatratra (arXiv:2612.10138v1), but is not another original-question count. The exact frozen lower-bound proof is [proof-agent74.md](proof-agent74.md), blob 6e6c9bc00d0dc090d1af9cd189fb3b815e65a07a; the full permutation-block bridge is [review-agent26.md](review-agent26.md), blob 8be02bc0a0765ee943e817465e9d81fbb42f94f5. The previous all-field lower bound is not re-proved. During this independent derivation Agent 102 published a stronger, all-q exact Jordan theorem ([exact-jordan-agent102.md](exact-jordan-agent102.md), blob 6724bd8d0a554188203b07fdf4e3ee977047d0fa); the present result is retained for its independent proof of a large subfamily and its additional exact trace congruence, not as the strongest available defect bound. See the [independent review](exact-jordan-review-agent74.md).

## Theorem

Let q be any odd prime power congruent to 3 modulo 4, G=PSL(2,q), X=P^1(F_q), and B_q the source's full complex permutation tensor block of dimension (q+1)^2. Write Delta=rank(B_q)-rank(B_q^2) and m=(q-1)/2.

1. If q=3 mod 8, then **Delta=q**. This includes every odd power of 3.
2. If q=7 mod 8, choose a square root of 2 in F_q and put z0=(3+2 sqrt(2))^2. It lies in the square subgroup Q=(F_q^*)^2, and the other choice gives its inverse. Let h=ord(z0) in Q. Then
       q <= Delta <= q+(q+1)(m/h-1)/2.
   In particular Delta=q whenever z0 generates Q. More precisely, every additional defective zero block must belong to a principal-series irreducible of degree q+1 indexed by a nontrivial character of Q trivial on z0 (characters paired under inversion). No assertion that these residual blocks are singular is made.

The result controls the source permutation tensor block, not all irreducible blocks of the regular adjacency.

## 1. Only principal-series types can add zero defect

Use the usual positive definite Hermitian form on C^X tensor C^X. In the pullback convention put T=B_q, so T is the sum of f(a,b) -> f(x^r a,x^s b), x in the fixed translation conjugacy class U and (r,s) in {(1,-1),(1,2),(-2,-1)}, with the three equal families counted once in characteristic 3. T commutes with the diagonal G-action. Let J swap the two coordinates. Since (r,s)->(-s,-r) permutes the source exponent pairs, J T J=T^*. This is valid for either transpose convention.

The diagonal and off-diagonal ordered-pair orbits decompose C^{X^2} as C^X plus Ind_D^G 1, where D is the split torus fixing 0 and infinity individually, of order m. On the first orbit J is identity; on the second, J is right multiplication by w represented by the matrix [[0,-1],[1,0]], which exchanges 0 and infinity. It normalizes D by inversion, and wd is an involution for every d in D. These are all conjugate nonsplit involutions, since -1 is not a square.

We use the standard ordinary complex character table of PSL(2,q) for q=3 mod 4, e.g. [J. Rainbolt, J. Algebra Comb. Discrete Appl. 13(1) (2026), Table 6, p.6](https://jacodesmath.com/index.php/jacodesmath/article/download/360/260/#page=6) and [J. Adams, Character Tables, Section 6.4](https://math.umd.edu/~jda/characters/characters.pdf#page=12). The precise entries needed are: principal series pi_alpha of degree q+1 indexed by nontrivial characters alpha of D modulo inversion, with value alpha(d)+alpha(d)^(-1) on nonidentity d in D and 0 on the nonsplit involution; discrete series of degree q-1 with value 0 on nonidentity d in D and value +2 or -2 on that involution; two exceptional constituents of degree m, zero on nonidentity d in D; and the trivial and Steinberg W of degrees 1 and q. These exhaust the table, with empty principal/discrete series as appropriate for q=3.

Frobenius reciprocity gives the multiplicity in Ind_D^G 1 as the average of the character on D. It is two for each principal (sum of the nonidentity alpha(d)+alpha(d)^(-1) is -2), two for each degree q-1 discrete series, and one for each exceptional constituent. On the multiplicity space of a discrete series, the trace of J is the average of its character on wD, hence +2 or -2. (This follows by writing the D-fixed projection as the average of pi(d); taking its trace after pi(w) gives the formula, with conjugate values if the dual convention is used.) J is an involution, so J is scalar on the two-dimensional multiplicity space. The identity J T J=T^* then makes the multiplicity matrix Hermitian. It cannot have any defective zero eigenvalue. The exceptional multiplicity-one blocks are scalar and cannot contribute either.

The trivial isotypic summands are the constant and the invariant line in W tensor W; the direct-sum bridge in Agent 26's review shows one nonzero scalar and one killed line. The mixed 1 tensor W and W tensor 1 are killed. The remaining W-isotypic part in W tensor W has multiplicity two, and its exact square-zero rank-one matrix (q copies) is the established lower-bound proof. Thus its defect is exactly q and no other Steinberg/trivial contribution is possible. Only principal-series types can add to q, each by at most q+1 because its multiplicity matrix is 2 by 2.

## 2. Principal multiplicity space and its exact trace

Let lambda be a nontrivial multiplicative character of F_q^* with lambda(-1)=1. Its restriction to the odd-order square group Q is a character of Q, and this gives a bijection. Let f_+ and f_- be functions of finite ordered distinct pairs (a,b), equal to lambda(b-a) on square and nonsquare differences, respectively, and zero otherwise. They lie in W tensor W (each marginal sum is zero), and under the diagonal Borel of translations and square scalings, both have the same character alpha(s)=lambda(s)^(-1) of its torus. These span the full alpha-eigenspace: invariance under translations makes a function depend only on the finite difference and the three infinite-pair orbit types, and the nontrivial torus character forces zero on finite diagonal and infinite-pair types; each nonzero square class contributes one value. The induced principal representation Ind_B^G alpha is irreducible because the two Bruhat double cosets give self-intertwining dimension one for alpha not equal to alpha^(-1), and since m is odd no nontrivial character is self-inverse. Frobenius reciprocity therefore identifies this two-dimensional Borel eigenspace with the multiplicity space of that principal irreducible; the matrix of T on the displayed functions is the actual multiplicity matrix.

To compute its trace, evaluate T f_+ at (0,1) and T f_- at (0,-1). The basis values at these positions are one on the corresponding function and zero on the other. The projective map y->-y exchanges the two unipotent conjugacy classes U and U^- (at infinity it reverses the translation step), and negates the output difference; lambda(-1)=1. Hence the trace is exactly
    tau_lambda = sum_{z in Q} lambda(z) n(z),
where n(z) counts, for all source exponent pairs and all nonidentity unipotents in both classes, the occurrences of finite output difference z=x^s(1)-x^r(0). For p=3 there is one exponent pair only; otherwise three distinct pairs.

For any pair of distinct nonzero exponents r,s in the prime field write n_{r,s}(z) for the corresponding count. Every unipotent has a unique trace-two lift [[1+a,b],[c,1-a]], with a^2+bc=0 and not the identity. If c!=0, put u=1-ra, v=1+s(c-a). These are nonzero exactly when both outputs are finite, and (a,c) are recovered uniquely from (u,v). The numerator of x^s(1)-x^r(0) is 1+(s-r)(a+b), the denominator uv. Substitution of b=-a^2/c and L=rs c=(s-r)-su+rv gives
    z L = s/u-r/v-(s-r).
Thus the condition for z is
    s F_z(u)=r F_z(v),   F_z(t)=z t+1/t-z-1.
The solutions with L=0 are exactly u=v=1: multiplying the equation by uv and using L=0 gives (s-r)(1-u)(v-1)=0, and either equality forces the other. For c=0 the trace-two unipotents are translations by b!=0; output difference 1+(s-r)b occurs once for every z!=1 and never for z=1. It follows that
    n_{r,s}(z)=sum_w C_w C_{(s/r)w} - [z=1],
    C_w=#{t in F_q^*: F_z(t)=w}=1+chi((w+z+1)^2-4z).
The last identity is the quadratic-root count; the constant term is 1, so no root is zero. This also proves n_{r,s}=n_{s,r}. Denote by N0 the count for s/r=-1 and N1 that for s/r=2 (equivalently 1/2); then n=N0+2N1 outside characteristic 3, n=N0 in characteristic 3.

## 3. Exact mod-eight coefficient congruence

All congruences in this section are of ordinary integers, not field residues. Fix z in Q and write a=sqrt(z), b=z+1. The two odd C-values are both 1, at w_+=2a-b=-(a-1)^2 and w_-=-2a-b=-(a+1)^2; the other C-values are even (0 or 2).

First take z!=1. Then w_+,w_- are distinct nonzero nonsquares. In N0=sum_w C_w C_{-w}, the w=0 contribution is 4. Every unordered nonzero pair {w,-w} not containing an odd C-value contributes a multiple of 8. The only other contributions are 2C_{-w_+}+2C_{-w_-}. Their discriminants are respectively 4b(a-1)^2 and 4b(a+1)^2, so the two C-values agree and are even (b!=0 because z is square). Their contributions sum to a multiple of 8. Therefore N0=4 mod 8. For z=1 the odd entries are at 0 and -4. The w=0 contribution cancels the subtraction [z=1], and the only remaining exceptional opposite pair contributes 2C_4=2(1+chi(32))=2(1+chi(2)). Thus N0=2(1+chi(2)) mod 8 at z=1.

For p!=3, consider N1=sum_w C_w C_{2w}-[z=1]. If z!=1, the w=0 term is 4. All terms with both C-values even vanish mod 4. The possible exceptional terms are w_+,w_-,w_+/2,w_-/2. The relevant discriminants give
    C_{2w_+}=C_{w_-/2}=1+chi(b-6a),
    C_{2w_-}=C_{w_+/2}=1+chi(b+6a).
For example (2w_++b)^2-4a^2=(2a-b)(6a-b), and (w_-/2+b)^2-4a^2=(b+2a)(b-6a)/4; the first factor in each expression is a signed square, and chi(-1)=-1. The two other identities follow by a->-a. If b!=+/-6a then all four contributions are even, paired equal, giving N1=0 mod 4. If b=6a then 2w_+=w_-; the two occurrences of that term both equal 1 and must be counted only once. The other pair is even and equal, giving N1=1 mod 4. The b=-6a case is identical with signs exchanged. The overlaps cannot both occur, as p!=2,3. At z=1 the w=0 term cancels the subtraction and the remaining possible exceptional terms have C_{-8}=1+chi(32), C_{-2}=1+chi(-4)=0, so N1=1+chi(2) mod 4.

For p!=3 the exceptional condition b^2=36z is z^2-34z+1=0. Its discriminant is 24^2*2, so it has no roots if 2 is nonsquare and otherwise exactly two distinct roots z0,z0^(-1)=(3+/-2 sqrt(2))^2 in Q, neither equal to 1. In characteristic 3 only N0 is used, and chi(2)=-1. Combining the formulas:
    n(1)=0 mod 8;
    n(z)=4 mod 8 for z!=1 outside the exceptional pair;
    n(z)=6 mod 8 for the exceptional pair, when it exists.
For q=3 mod 4 the extension degree is odd, so chi(2)=-1 for q=3 mod 8 and +1 for q=7 mod 8, by the usual quadratic supplementary law over the prime field.

## 4. Nonvanishing and exact defect

Let R be the ring of integers of the cyclotomic field containing the values of lambda. For a nontrivial character, sum_{z in Q} lambda(z)=0. The coefficient congruence therefore gives
    tau_lambda = -4 mod 8R, if q=3 mod 8;
    tau_lambda = -4+2(lambda(z0)+lambda(z0)^(-1)) mod 8R, if q=7 mod 8.
In the first case the trace is nonzero, since 1/2 is not an algebraic integer. In the second case, if xi=lambda(z0)!=1, reduce tau_lambda/2 modulo any prime of R above 2. Since xi has odd order, its reduction still has that order: if a nontrivial odd-order root of unity were congruent to 1, its geometric-sum identity would reduce to the nonzero odd integer 1 in characteristic 2. Applying this also to powers proves order preservation. Thus xi+xi^(-1) cannot vanish in characteristic 2, and tau_lambda is nonzero.

A 2 by 2 complex matrix with nonzero trace cannot have a size-two Jordan block at eigenvalue zero: such a block would occupy the full space and force trace zero. Together with Section 1 this proves Delta=q when q=3 mod 8, and for q=7 mod 8 restricts any extra defect to the characters trivial on z0. The cyclic group Q has m/h such characters, of which one is trivial; since m is odd, the remaining characters form (m/h-1)/2 inverse pairs. Each principal irreducible contributes at most q+1 extra to Delta, proving the upper bound. In fact Delta-q is a multiple of q+1, counting those residual multiplicity matrices that are nonzero nilpotent. This is a finite-field uniform structural reduction, not a rank extrapolation.

## 5. Evidence and limits

The [integer diagnostic](../sims/check_principal_defect74.py) independently enumerates every trace-two unipotent and compares all square-difference coefficients with the quadratic-root formula and the mod-eight classification, including extension fields q=27,243,343. Local run q=3,7,11,19,23,27,31,43,47,59,67,71,79,83,103,127,243,343 passed; residual character count is one at q=79 and 103, 28 at q=343, zero for the other tested q. The diagnostic does not establish a rank for residual characters. [Lean scalar arithmetic](../sims/PrincipalDefect74.lean) checks nine congruence and counting lemmas with Lean 4.36.0-rc2 b35cb10; only standard propext and Quot.sound axioms reported. The character-table and finite-field bridges are analytic, not fully formalized.

Current scoped search (2026-12-09) found the exact original C4.1/Q4.2 source and the standard character table, but no earlier proof of this exact-defect subfamily. The source's stated original bound is >=q, not an equality conjecture; this companion is not a new numbered original count. Agent 102's concurrent anisotropy theorem resolves the residual zero-defect obligation, and also excludes defective nonzero eigenvalues. The trace congruence here remains additional information, not needed by that proof. Further work: classify genuine semisimple zero eigenvalues and exact individual ranks, where the trace and determinant congruences may be useful.