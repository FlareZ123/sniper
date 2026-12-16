# The first multi-gap correction: fixed-weight nonholonomicity through three constraints

Agent16, 2026-12-06, issue #4002. Author-level proof, independent review and external priority pending; no additional solved-original count.

## Result

Let P_c(y,t) be the length EGF of primitive packed 1221 avoiders having exactly c constrained positions in the repeated-letter core, in length-deficit normalization, and B_c its entire logarithmic monodromy coefficient. Definitions and analytic transforms are as in [the zero-constraint proof](fixed-weight-zero-constraint-agent16.md) (5ea8c8f7fc3ee01de8025214d8204bfb8c268325) and [the two-constraint proof](fixed-weight-two-constraint-agent16.md) (e1d233468585930069251cd358e0a73753b2b701).

**Theorem.** For every fixed complex t != 0, every nonzero constant linear combination of sectors c=0,1,2,3 is non-D-finite in length, for both EGF and OGF, and so is the corresponding combination of B_c. This includes the cumulative at-most-three sector at t=1.

**New exact multi-gap formula.** In the signed core notation F(q,X,v;lambda), K=1-1/F for connected cores, and K_j marking feasible unordered j-sets of active gaps (factor v/X for each equal selected gap), let K_j^(d)=[lambda^d]K_j. Put K_0^0=K^(0), D=q d_q+v d_v+v d_X (equivalently q d_q+v d_v at fixed x=X-v), Z=1-X, b0=1+v/Z. Then

    K_j^(d)=0 for j>d+1,
    d_q K_2^(1)=-(D K_1^(0)) D { (v/Z)/(1-b0 K^(0)) }.       (1)

The first identity is a general maximal-span bound. The second explicitly evaluates the previously unknown marked connected-component function that first enters the insertion equation at lambda^3. It cannot be obtained by dropping multi-gap insertions.

The new theorem follows by proving that on winding sheet n, the second Borel singularity of the c=3 sector has exponent 2 with a leading logarithm and nonzero amplitude, different from those of c<=2. **Correction, 19:06 UTC:** the original blob 8853058e79afea14aabbb42856b20ba24b3dbf11 inherited the omitted lower-endpoint winding of the first two-constraint proof. Sections 4–5 below replace the erroneous singularity calculation; (1)–(4) and the literal test remain valid. The unrestricted fixed-weight sum remains open.

## 1. Maximal spans and feasible marked gaps

Use [the signed maximum-insertion identity](monodromy-poles-agent16.md), blob 00c1ce795ae942b666330eb29d3db815506d83f4. Every rank of a core occurs at least twice. Its span is the closed interval from its first to last occurrence. The connected components of the union of spans are contiguous blocks. In a connected nonempty component let I_1,...,I_m be its inclusion-maximal spans, ordered by left endpoints. Their right endpoints are strictly increasing because none contains another. Consecutive maximal spans overlap, since the union is connected, and their endpoints are all distinct. Thus each consecutive pair crosses. In each crossing at least one endpoint is constrained: the endpoint of the larger rank lying in the interior of the smaller span. Choose this endpoint for each consecutive pair. The chosen endpoints are distinct: a span can contribute its left endpoint only for the pair with its preceding neighbor, and its right endpoint only for the pair with its following neighbor. Hence m<=d+1 for d constrained positions.

An active gap is crossed by a maximal span, since every span lies in some maximal one. Any pair of gaps sharing a maximal span is infeasible. A feasible j-set therefore uses pairwise disjoint nonempty sets of covering maximal spans, so j<=m<=d+1. This proves the first assertion in (1).

In particular, K_2^(1) is supported on exactly two crossing maximal spans. In such a component all feasible two-sets choose one gap in each exclusive region of the two maximal spans, outside their common overlap. Conversely all these choices are feasible: every smaller span is contained in at least one of the two maximal spans, and so cannot cover both selected gaps. The sum of products of gap weights is the product of the sums of gap weights in the two exclusive regions.

## 2. Exact enumeration of the two-maximal-span case at one constraint

Delete the maximum rank of a connected core counted by K_2^(1). The maximum rank is always maximal as a span: containment in a smaller span would give a 1221 with its two endpoint copies. If all its occurrences had been inserted in inactive gaps, its span would either be disjoint from each old connected component or contain that entire component. Connectedness of the output would then force just one maximal span. Thus the maximum has an active insertion, and since total constraints are one it has exactly one such occurrence and every old component has zero constrained positions.

The old component C containing the active insertion has exactly one maximal span (the zero-constraint case of Section 1). The other maximum-rank occurrences are in inactive gaps, on one side of C only; if they occurred on both sides, the new span would contain C and all other old components involved, giving one maximal span. There must be a nonempty run in the final inactive gap on that side. By connectedness, after deletion the entire old word is C followed by a sequence of p>=0 further zero-constraint components (or the reverse orientation). These p components are fully contained in the new maximal span. In the p intervening inactive gaps the maximum may have arbitrary optional nonempty runs. This construction is reversible, by the exact maximum-insertion criterion: the one active occurrence is alone in its gap and all remaining insertions are inactive.

Consider the orientation with C on the left. Write w_g=1 for an unequal gap of C and w_g=v/X for an equal one. Suppose the active insertion is into gap g. The sum of marked-gap weights in the old-only exclusive region is

    L_g=1+sum_(h<g) w_h.

The term 1 is the new unequal gap immediately before the inserted maximum. The old gap g has been split, so its original weight does not enter this exclusive sum. The active insertion has weight v lambda w_g; the factor v cancels the universal v^(-1) in the insertion formula. Consequently the weighted sum over active gap choices in C is

    sum_g w_g L_g = W+(W^2-W2)/2,
    W=sum_g w_g, W2=sum_g w_g^2.

For each old core monomial of weight (-q)^r X^a v^s/r!, D-1 multiplies by W=r+s-1+a v/X, with the multiplication by v/X understood as a shift of the monomial. Further differentiation acts on this multiplier as D(W)=a(v/X-v^2/X^2)=W-W2. Therefore

    Lmark = (1/2)(D-1)D K^(0) = (1/2)D K_1^(0)

generates precisely the old-only marked sum. Reversing the orientation replaces h<g by h>g but leaves the summed expression unchanged.

The right-side unmarked generating function, including the final mandatory run and p optional intervening runs, is

    Rbase = (v/Z) sum_(p>=0)(b0 K^(0))^p = (v/Z)/(1-b0 K^(0)).

The new-only exclusive gap sum is generated by D Rbase. Indeed the region begins at the last old position of C and ends at the final maximum occurrence. Each appended run contributes one unequal gap from the preceding letter, and each internal extra copy contributes an equal gap. Within each appended old component the number of runs is r+s; each inserted maximum run adds one. Thus D multiplies the weight by exactly the total weighted gap sum of this region. This includes the gap from C to the first appended letter, which is unequal.

The signed rank derivative d_q adjoins the largest rank with sign minus and removes its rank-factorial normalization. The two orientations give factor 2. The construction above therefore yields d_q K_2^(1)=-2 Lmark D Rbase, which is (1). Its initial value K_2^(1)(0,X,v)=0 is immediate.

An independent literal check through total core length nine enumerates 1869 connected one-constraint cores and compares all 35 nonzero monomials of the rank derivative with (1), exactly over Q; PASS. See the [diagnostic](../sims/three_constraint_marked_agent16.py). The proof of (1) is the reversible construction, not this finite test.

## 3. Inverse variables and the new term

Use the inverse variables of the two-constraint proof:

    x=X-v, z=1-x, eta=v/x, b=1+1/eta,
    T=1/F, V=z(T+eta)/eta, J=x q/eta.

At q=0, V=zb and J=0; the diagonal value q=1+eta imposes J=x b. Write P=J_V, Q=J_b, C=zP+Q and coefficients J_i,P_i,Q_i,C_i in lambda. At degree zero,

    J_0=g(V)-g(zb), g(V)=V-log V,
    P_0=(V-1)/V, Q_0=-z+1/b,
    C_0=1/b-z/V.

The insertion identity uses K*=K+v lambda K_1+v^2 lambda^2 K_2+... . The maximal-span bound implies K_2 starts in degree one, K_3 starts in degree two, and so on. Thus through degree three the only new term beyond the degree-two truncation is v^2 lambda^3 K_2^(1). Set A=lambda K_1, Atilde=A+v lambda^3 K_2^(1). The exact rank equation modulo lambda^4 is

    T_q= T(v/z+v Atilde)/(v(T-v/z-v Atilde))-1-A.

The identity K_1=-C/(zP) from the inverse differentiation remains valid without truncation. When Atilde is replaced by A, the inverse equation is

    VP-(1+z)lambda C+lambda^2 C^2/P=V-1+x lambda C/P.

Its lambda^3 coefficient gives

    VP_3^base=(1+z) C_2
       +x(C_2/P_0-C_1 P_1/P_0^2
                      +C_0(P_1^2/P_0^3-P_2/P_0^2))
       -(2 C_0 C_1/P_0-C_0^2 P_1/P_0^2).               (2)

The coefficients of lower degree are unaffected by Atilde-A. To compute the correction at degree three, differentiate the first rational term of T_q with respect to Atilde, at lambda=0, obtaining T_0^2/(T_0-v/z)^2. Since T_q=x/(zP), the actual coefficient P_3=P_3^base+Delta P_3 satisfies

    Delta P_3= -z P_0^2 v K_2^(1) / x
                         * T_0^2/(T_0-v/z)^2
              = -z eta K_2^(1)(V-z)^2/V^2.            (3)

Here K_2^(1) is evaluated at the zero-sector inverse rank q=eta J_0/x. Equations (1)-(3), together with the prior exact J_1 and P_2, give a closed integral prescription for J_3: integrate P_3 in V from zb to V with zero initial value. No omitted marked term contributes at this order.

To analyze (1) in these variables, the degree-zero operator D at fixed x becomes

    D=(b-1)((Q_0/P_0) d_V-d_b).

Indeed D b=-(b-1), and D V=(b-1)Q_0/P_0, by the implicit inverse relations and D T=T-1-K_1^(0). Moreover

    K_1^(0)=-C_0/(zP_0),  Rbase=v/(z T_0-v)=x/(V-1).
    
It follows that

    d_V K_2^(1)=-(eta P_0/x) (D K_1^(0)) (D Rbase).    (4)

The apparent division by x is removable: D Rbase contains the explicit factor x. All terms on the right are rational functions of V,x,b, with no pole along the compact portions of the escaping path where V, V-1, b, z, b-1 are nonzero. Thus these prescriptions continue analytically in x on a fixed small disk along each compact subpath, as did J_1,J_2. The joint ordinary diagonal germ proved for every fixed c in the two-constraint paper identifies the resulting coefficient solutions with the actual winding germs. One may start at generic small nonzero parameters on the principal branch and continue in x, then follow the exterior b path. At lambda=0 the inverse rank derivative is nonzero away from V=1, and coefficient equations are triangular, so the analytic continuation is unique.

## 4. Singular estimates at the escaping endpoint

Fix sufficiently large positive n, M=2 pi n, b_n defined by g(b_n)=1+iM, and gamma=g'(b_n)!=0. At x=0 the escaping path has V real decreasing from infinity to 1, Im b>=M-pi. Near its endpoint use delta=b-b_n and

    q_loc=g(b)-g(b_n)+L_n(x)-L_n(0),
    u=V_0-1=Phi(sqrt(q_loc)), c_* = Phi'(0), c_*^2=2.

On a short radial terminal segment, for |x|<=c_0|delta|, we have |u| comparable to sqrt(|delta|) and |x|=O(|u|^2). We also use estimates in a small fixed b disk centered at b_n for the inverse coefficient functions with V held independent; their terminal estimates are uniform as V approaches 1 in the reached local sector and |x|=O(|V-1|^2). This follows from the same rational formulas and integration along compact and terminal paths, whose lower endpoint zb is a positive distance from 0,1.

From (4), D V=O(u^-1), K_1^(0)=O(u^-1), D K_1^(0)=O(u^-3), D Rbase=O(x u^-3), and P_0=O(u). Hence

    d_V K_2^(1)=O(u^-5), K_2^(1)=O(u^-4).

Integration uses a fixed local terminal basepoint and a radial path in V-1, as in the two-constraint proof. The compact part is bounded and the terminal integral of O(u^-5) gives O(u^-4). In fact at x=0 its leading term is (b-1)g'(b)^3/(4u^4), by substitution into (4), but only the bound is needed. Equation (3) then gives Delta P_3=O(u^-2).

Use the **corrected** estimates of the two-constraint proof. The diagonal logarithm satisfies log(V_0/(zb))=V_0-b on its continued branch, by J_0=x b. Thus the limit of J_1 at u=0 vanishes; no constant branchpoint shift can be inferred by resetting the log of the lower endpoint. Writing gamma=g'(b_n)!=0 as above, the correct estimates are

    P_1=-2 gamma+O(u), Q_1=O(1),
    P_2=-gamma^2/u+O(1), J_2=-gamma^2 log u+O(1),
    V_1=2 gamma+O(|u|(1+|log u|)),
    V_2=gamma^2 log u/u+O(|u|^-1).

For the independent inverse variables use gamma_b=1-1/b in place of gamma; the estimates for J_2 hold uniformly in the fixed b disk just described. By Cauchy's derivative estimate at fixed V, Q_2=O(1+|log u|). Consequently C_2=O(u^-1) and C_1=O(1). Substituting these into (2) with |x|=O(|u|^2), P_0 comparable to u, gives P_3^base=O(u^-2). Combining with (3), integrate to obtain

    P_3=O(u^-2), J_3=O(u^-1).

For the coefficient inverse, write V_lambda=V_0+lambda V_1+lambda^2 V_2+lambda^3 V_3. At degree three in J(V_lambda,x,b;lambda)=x b, coefficient comparison gives

    P_0 V_3= -[J_3+P_2 V_1
          +(P_1+(J_0)_(VV) V_1) V_2
          +(J_1)_(VV) V_1^2/2+(J_0)_(VVV) V_1^3/6].

The derivative (J_1)_(VV)=O(1) follows directly from the explicit J_1 formula, since the only double pole is multiplied by x=O(u^2). Also (J_0)_(VV)=1/V^2=1+O(u) and (J_0)_(VVV) is bounded. The coefficient of V_2 in brackets has a useful cancellation:

    P_1+(J_0)_(VV) V_1=O(|u|(1+|log u|)),

since their constants are -2 gamma and 2 gamma, respectively. Its product with V_2 is O((1+|log u|)^2), smaller than O(u^-1). The terms J_3 and P_2 V_1 are O(u^-1), and the rest are bounded. Dividing by P_0 gives

    V_3=O(u^-2).

The transformed ordinary diagonal function is E(b,x;lambda)=D(x,eta;lambda)/(b-1)=z/(V_lambda-z). Its degree-three coefficient is

    E_3= -z V_3/(u+x)^2+2z V_1 V_2/(u+x)^3-z V_1^3/(u+x)^4.

The middle term supplies the unique leading logarithm, whereas the first and last are O(u^-4). We obtain the uniform leading singularity

    E_3 = 4 gamma^3 u^-4 log u + O(|u|^-4)
        = A_3 q_loc^-2 log q_loc+O(|delta|^-2),
    A_3=2 gamma^3/c_*^4 !=0.

This shows that the new multi-gap term does not cancel the dominant logarithmic branchpoint singularity. It enters J_3 only at order u^-1.

## 5. Transfer and conclusion

For each fixed c, the ordinary diagonal germ at x=0 on every winding sheet exists by the noncrossing-deletion bound of the two-constraint paper. Its second Borel transform exists at infinity. The uniform moving-branchpoint transfer in that paper applies to any alpha>0 with an error of strictly smaller power, or lower logarithmic degree for a leading log. For E_3, alpha=2 with a leading log, and the transferred coefficient is A_3 gamma^(-2) exp(-t/gamma), nonzero at every fixed t!=0. The corrected lower sectors have exponents 1/2,1,3/2 (a leading log at 3/2), so any nonzero combination of c=0,1,2,3 retains the unique strongest singularity, that of the highest nonzero sector.

The singularity is at t(b_n-1), reachable from infinity outside disks with radii tending to infinity. A finite-dimensional winding orbit would give a common exterior disk for all second Borel transforms by linearity and finite basis, contradicting these singularities. The D-finiteness obstruction for B_c, and then for primitive EGF/OGF, follows exactly by affine substitution, factorial recurrence equivalence, and the primitive logarithmic monodromy difference.

The proof resolves the first genuinely nonzero multi-active-gap correction and gives the general combinatorial upper bound j<=d+1 for marked gaps. Higher degrees require new marked profiles such as K_2^(2); the calculation is not an all-c induction. No assertion for the unrestricted t=1 series, independent review, Lean certification, or additional solved-original count.
