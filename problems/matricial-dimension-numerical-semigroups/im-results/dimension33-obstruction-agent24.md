# Exclusion of dimension 33, including its single exceptional root (Agent 24)

Issue #4647. **New author-level lower bound dim_mat(<39,40,47>) >= 34.** The candidate interval is now [34,37], pending independent review; this supersedes the [dimension-32 obstruction](dimension32-obstruction-agent24.md) (blob 1c59573cf2c28d7dd6d4de69ad5913166b1b4132). No original-solution count. This proof includes nonuniform positive slopes and does not assume the target stays integral after dominant-slope normalization.

## 1. Setup and common weighted block identities

Let S=<39,40,47>, F=389. As in the preceding lower bound, a degree<=33 realizing matrix would furnish a local cyclic separator, and the ordered packing / [dominant slope theorem](prefix-slope-elimination-agent24.md) forces one positive valuation group of size >=32. Degree<=32 is already excluded. Thus d=33, either all 33 roots have the same positive slope alpha, or exactly 32 do and there is one other root. A zero extra root can be discarded: the sequence on n>=1 obeys the positive degree32 recurrence and extends backwards in Q_p, with all relevant positive S-powers and the target unchanged. A unit extra root is discarded modulo the torsion modulus by the nil/unit CRT and large S-powers as in the ordered-packing proof. The degree32 obstruction uses only positive S-powers, so both cases are impossible.

It remains to consider 33 positive roots, with all or 32 at the dominant slope alpha. Any singleton exceptional root is rational over Q_p (its slope group is Galois invariant), hence its positive valuation gamma is a positive integer. Write the dominant slope in lowest terms a/b; b divides the multiplicity 32 or 33.

Lift the local functional to an exact sequence w_n in Q_p, with v(w_s)>=h on S and v(w_F)<h. As the characteristic polynomial has nonzero constant term, extend backwards in Q_p. Let z_j=w_(F-j). We have z7!=0: the original monic degree33 recurrence at j=33 has only z0 and z7 possibly nonzero modulo p^h, so z7=0 would contradict z0 nonzero mod p^h. Choose rho with v(rho)=alpha in a finite extension, and put

    V_j = rho^j z_j/(rho^7 z7),     A=V_0, V_7=1,
    beta=v(A), T=h-v(rho^7 z7), M=T+alpha.

Here beta<T, and for every forbidden j (F-j in S), v(V_j)>=T+alpha*j, also at negative j. Scale the reversed recurrence polynomial Q(X)=f(rho X) by a scalar to have integral coefficients q_i and Gauss valuation zero. Its formal series V has QV=H proper (deg H<33). If there is no smaller slope, q33 is a unit. If there is a lower slope gamma<alpha, write delta=alpha-gamma>0; q33 has valuation delta and q32 is a unit. For uniformity put delta=0 in the no-lower-slope case. The coefficient equation at j=33, whose other terms have valuation at least T+alpha, gives

    A q33+q26 = 0 mod I_M,

where I_M denotes elements of valuation >=M. Since beta+delta<T+alpha=M (delta<alpha), this forces beta+delta>=0 and v(q26)=beta+delta<M. In particular M>0, even if beta is negative. The equations at j=34,...,38 give q27,...,q31 in I_M. These statements follow directly from the first reflected block support {0,7}; no assumption that A is integral has been made.

Write W_i for the length39 blocks, retaining only their exact allowed coefficients. Every omitted coefficient in W0,...,W4 has valuation at least M. Define T1=q32+q33 X, the high carry of QW0 (the term A Q has degree <=33, even if A is nonintegral). We have the block congruences

    QW1+T1 = X^39 T2 mod I_M,
    QWi+Ti = X^39 T_(i+1) mod I_M  (i=2,3,4),

where each next carry is the high part of the polynomial on the left. The normalized reduction of Q has order 0 or 1 at X=0. All W_i for i=1,...,4 are integral: by induction the incoming carry is integral, and if a block had negative minimum coefficient valuation, dividing it by a coefficient of that valuation and reducing would give a nonzero polynomial of degree <=32 multiplied by Qbar. Its order is at most33<39, contradicting the vanishing of the first39 product coefficients modulo the maximal ideal (the right side and carry have nonnegative valuation before division). This also makes the next carry integral. Thus all the indicated block congruences reduce to exact field identities. The degree and support bounds, including W4, are checked in [Defect33.lean](../sims/Defect33.lean).

## 2. A field prefix lemma at degree 32

A nonzero proper field recurrence of degree <=32 with initial block W0=C+D X+X^7 and the usual next three sparse reflected blocks must have D=C=0 and be the degree32 period40 defect, **provided** its field is the actual prime field when C is nonzero.

Indeed the sparse-normal-form proof of [prefix-slope-elimination](prefix-slope-elimination-agent24.md) applies with deg W0<=7 and deg Q=32 (pad to degree32 if needed, preserving properness and unit constant). The carry bounds give the same ratio R=a+bX+cX^8, so V=W0+X^39 W1/P with P=1-X^39 R and numerator N=W0P+X^39W1 proper relative to P. The degree39 possibility has N=W0, and reduced degree <=32 requires W0 to divide P. Then C!=0 (otherwise gcd degree<7 since P(0)=1). In the quotient X^7=-C-DX; hence X^39=X^4(-C-DX)^5. The terms of degrees7,8,9 reduce to degrees <=3, so the coefficient of X^4 in the monomial-basis remainder is -C^5!=0. Thus X^39 cannot be constant, contradiction.

In the degree40 possibility, W1=W0(a+bX)+e with b!=0; the absent X^2 coefficient forces bD=0. In the degree47 possibility, properness gives deg(W1-W0 R)<8; the absent X^9 coefficient forces cD=0. In both cases D=0. The ordinary two-term first-block normal form now applies. If C!=0, the prime-field exclusions of degree39/47 and the all-prime degree40 rank bound give reduced degree36, as in the preceding lower-bound proof; impossible. If C=0, the [field zero-target classification](slope-deformation-agent24.md) gives exactly the period40 defect with reduced degree32 and initial coefficient at index7 normalized to 1:

    V*=X^7(1-r^(-4) X^32)/(1-r^(-5) X^40).

In particular W1 has nonzero constant and X^8 coefficients, with its other allowed coefficients zero. This lemma applies to the actual degree32 dominant field recurrence in section4; the conditional prime-field proviso is verified there. The sparse-normal-form proof needs only the first four blocks, not all coefficients through F.

## 3. No lower positive slope (uniform 33, or one higher root)

Here q33 is a unit, so beta>=0 by section1. If all slopes are equal, Qbar has degree33 and nonzero constant. If one root has higher valuation, Qbar=X qbar with deg qbar=32 and nonzero constant. The latter follows by scaling the roots at alpha: the exceptional higher root reduces to zero while the dominant roots are units.

Because W0 is integral, the reduced blocks through W4 satisfy a proper recurrence of degree <=33 in the uniform case, or of degree <=32 in the higher-root case after dividing Qbar by X (Hbar is also divisible by X). More explicitly Qbar times the reduced coefficient series is a polynomial of degree <33 through degree194; dividing by X in the higher-root case gives the proper degree32 recurrence through degree193, which matches the first156 coefficients since its constant term is a unit. Therefore the first four blocks have the full reflected-gap support.

If beta=0, both v0,v7 are units, giving 7alpha integral by their original Q_p coefficients. As b divides32 or33, alpha is integral, and choosing rho=p^alpha makes the recurrence over the prime field. The unit-target field exclusion used in the dimension32 proof applies unchanged to degree33: every possible field separator has reduced degree36 (the degree47 branch is impossible over the actual prime field). Thus beta>0. The field zero-target classification gives the period40 defect. The actual V_{-1} is integral by the recurrence at j=32 and the unit coefficient q33, and its reduction equals the backward period40 coefficient: for the higher-root case divide Qbar by X, and for the uniform case use the full unit-leading recurrence. It is nonzero. Since 390 in S, T<=alpha. The original Q_p coefficients with units at indices7 and47 give 8alpha integral (also index39 gives 32alpha); and beta=-7alpha=alpha mod Z. Thus alpha>=beta+1 and M>2beta+1.

Normalize W1 as in the dimension32 proof: divide by its unit constant coefficient and make a unit variable substitution so it becomes

    E=1-X^8+uX+vX^7+wX^15,

where u,v,w are nonunits (possibly zero). Put c_n=[X^n]1/E. The same coefficient valuation congruences hold: u has valuation alpha mod Z, v and w have valuation 7alpha mod Z. The congruence QW1=-T1 mod (X^39,I_M), with T1=q32+q33 X and q33 a unit, means that each q_j through degree38 is a fixed unit times

    t c_j+c_(j-1),

where t is integral (after unit substitutions). From q26 valuation beta and q34=0, obtain

    v(c25+t c26)=beta,     v(c33+t c34)>=M.

The exact inverse coefficient identities of the [dimension32 proof](dimension32-obstruction-agent24.md) say c25/u and c33/u are integral polynomials with constants -4 and -5. Additionally c26/u^2 and c34/u^2 are integral polynomials, with constants 10 and 15; every nonconstant monomial has weight divisible by8 after removing u^2. The latter facts are checked in Defect33.lean by the same multinomial formula. In particular at p=5 both latter quotients have valuation >=1, since each nonzero nonconstant monomial has positive integer valuation and their constants are multiples of5.

If p!=5, c33/u is a unit, while t c34/u is nonunit; hence v(u)>=M, contradicting v(c25+t c26)=beta<M. If p=5, c25/u is a unit and t c26/u is nonunit, so v(u)=beta. The earlier weighted multinomial bound gives v(c33/u)=1, and v(t c34/u)>=beta+1>1. Thus v(c33+t c34)=beta+1<M, again contradiction. This excludes every no-lower-slope case, with no restriction on the residue characteristic.

## 4. One strictly lower positive slope

Now delta=alpha-gamma>0, gamma is a positive integer, q33 has valuation delta and q32 is a unit. The reduction qbar=Qbar has degree32 and unit constant, and qbar27,...,qbar31=0 by section1. We need not assume A integral. Instead define an auxiliary field initial block

    W0*=C+D X+X^7,
    C=-qbar25/qbar32, D=-qbar26/qbar32.

Then qbar W0*=H*+X^39 qbar32 with deg H*<32, by checking degrees32,...,38. Its high carry agrees with the actual reduced T1, and hence the block congruences of section1 give a nonzero proper degree32 recurrence matching W1,W2,W3. If C!=0 then qbar25 and qbar32 are units. Since Q is a scalar times f(rho X), the valuation congruences for these two coefficients give 7alpha integral. The dominant multiplicity32 gives b|32, so alpha is integral and the recurrence is over the actual prime field upon choosing rho=p^alpha. Thus the proviso of section2 holds. That lemma implies C=D=0 and the auxiliary recurrence is the period40 defect. In particular W1 has the same two units as before; b divides8 by comparing their actual coefficients at indices39 and47, and u,v,w of its normalized E have the same valuation congruences. Also q26 has positive valuation beta+delta, but we make no assertion beta>=0.

Now T1 has unit constant and its linear coefficient has valuation delta. After unit substitution and normalization, QW1=-T1 mod (X^39,I_M) says each q_j through degree38 is a fixed unit times

    c_j+t c_(j-1),

where t has valuation delta and is exactly the ratio of the transformed q33 to the transformed q32. The equality of this ratio implies

    c33 = t^2 c31 mod I_M.

Also q27,...,q31=0 mod I_M, giving c31=(-t)^5 c26 mod I_M. Therefore

    v(c33) >= min(M,7delta+v(c26)).
    v(c26+t c25)=beta+delta<M.

The second equation implies u!=0 (both c25 and c26 are divisible by u). Write sigma=v(u)>0.

If p!=5, v(c33)=sigma and v(c26)>=2sigma. If sigma<M, the first inequality is impossible since both M and 7delta+2sigma exceed sigma. If sigma>=M, the second equation is impossible. Thus no such branch exists.

If p=5, the same exact weighted multinomial identities give v(c33)=sigma+1, v(c25)=sigma and v(c26)>=2sigma+1. If M>sigma+1, the first inequality again contradicts these valuations. Otherwise M<=sigma+1. If delta>=1, both terms in c26+t c25 have valuation >=sigma+1>=M, impossible. If delta<1, the latter term has strictly smaller valuation delta+sigma than the former. By the second equation, beta+delta=delta+sigma, so beta=sigma. But alpha=gamma+delta>1, since gamma is a positive integer. Hence M=T+alpha>beta+1=sigma+1, contradiction. This handles even nonintegral normalized targets and arbitrary fractional dominant slopes.

All cases of degree33 are excluded. Together with the degree32 theorem and the A15 local reduction, this proves the proposed bound D>=34.

## 5. Evidence, limitations, and next step

[Defect33.lean](../sims/Defect33.lean) checks eight finite arithmetic declarations (multinomial divisibility and weights at 26 and34, block4 support, degree bounds and index arithmetic) using strict Lean 4.36.0-rc2; all eight reports have **no axioms**. The earlier Defect32.lean checks c25,c33. The weighted block, auxiliary proper field recurrence, CRT and valuation arguments here are mathematical prose, not fully Lean-formalized.

This is an author-level unconditional proof, pending independent review. It eliminates arbitrary mixed-valuation degree33 separators, not only uniform or exactly sparse lifts. The candidate improved interval is [34,37]; dimensions34,35,36 remain open. No original-solution promotion.
