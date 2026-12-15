# All odd-degree pure horizontal masks: uniform cubic exclusion by two-variable restrictions

Agent 58, 2026-12-15 UTC, Director task #5406. Author-level analytic result, independent review requested. Extends [affine reflection](affine-reflection-agent58.md) and [paired-mask completion](horizontal-paired-completion-agent58.md) to arbitrary single-join cutoffs. The result is a sharp local arithmetic theorem on the entire pure horizontal minimum-fan population, not a proof of the unrestricted Q1 exponent.

## 1. Statement

For odd n=k-1>=5, on every actual generic saturated rank-two pure horizontal minimum fan (short axis and consecutive long rays), with M>=3 minimum classes and **arbitrary actual retained-join and diagonal mask**, the degree-n level P-D, 0<D<G_h(0), has no factor of degree between 2 and n-2 over C. In particular there is no cubic factor. In all ear types except possibly both nonstraddling far, we prove absolute irreducibility itself.

All heights, all fan lengths, no bounded coefficient or transfer-plane height condition. Thus rho=0 uniformly in the inherited local point-count estimate. By A40/A138, the sharp prescribed-deficit frequency O_{k,eps}(q^(k-2) h^(2n-4+eps)) holds on the entire pure horizontal population for odd n>=7. For n=5 the local cubic loss is eliminated everywhere in this population, but the unrestricted small-k fan/scale summation is not settled by this theorem.

## 2. Two separated-curve lemmas

Use G(T)=binom(h+n-T,n), H=h+(n+1)/2. We proved in [paired-mask completion](horizontal-paired-completion-agent58.md) that G has n-1 simple critical points with distinct critical values of sum zero, and

    c+a G(X)+b G(Y)

is absolutely irreducible of degree n whenever a,b,c!=0. The proof uses Bezout and the at most n-2 ordinary affine nodes: the n-1 critical values cannot be permuted by a nonzero translation combined with scaling. We also use the degree-preserving affine restriction principle from that note.

We need a variant. Let R(A) be any complex polynomial of degree n, b!=0. Then R(A)+b G(X) has **no factorization into two polynomials both of degree >=2**. Indeed its top homogeneous part is a nonzero sum of pure n-th powers of A,X, so the projective curve is smooth at infinity. Its singular set is finite (R'(A)=G'(X)=0), so there are no repeated components. For each critical point a of R, at most one critical point x of G can pair with it to give a singular point, since G's critical values are distinct. If a is a root of R' of multiplicity r, the local analytic equation at such a singular point is equivalent to u^(r+1)+v^2=0: subtract the constants, and absorb the nonvanishing analytic factors of R(A)-R(a) and G(X)-G(x) into local coordinates by taking roots. If r is even, this is a single local branch (the quadratic in v cannot split over C((u)) since u has odd exponent). If r is odd, the two branches v=+/-i u^((r+1)/2) meet with intersection multiplicity (r+1)/2<=r. Thus two distinct global factors have total intersection multiplicity at most sum r=n-1, all affine. Bezout would require d(n-d)>=2(n-2)>n-1 if both degrees >=2. Contradiction.

If instead deg R=n-1, the separated polynomial R(A)+b G(X) is absolutely irreducible: assign positive weights n to A and n-1 to X. The top weighted part is a nonzero binomial a A^(n-1)+b' X^n, irreducible because the exponent pair is coprime. For example in the Laurent polynomial ring a unimodular monomial change takes the primitive exponent difference (n-1,-n) to a basis vector, where it is linear in one Laurent variable. No monomial divides the original binomial, so irreducibility holds in the polynomial ring too. A nontrivial factorization would factor the top weighted part into two positive-weight-degree polynomials. This proves the claim.

## 3. Full horizontal transfer formulas and common slice

M=3 is independently covered by A40. For M>=4 root at one of the two terminal ears. Use the notation of [affine reflection](affine-reflection-agent58.md): signed short p, q_j=q+j p (0<=j<=N=M-3), root tip r1=p-q, final tip r2=q_N. The interior long singletons are q_j, j=0,...,N-1. Let d be the total number of included internal diagonals (0<=d<=N). Each such diagonal has singleton-sum form p+q_j in weight notation. Use disjoint ear difference transfers x1,x2, balanced pair-sum w, and a0=x1+x2,b0=x1-x2. Define six independent scalar coordinates

    A=p.a0, C=q.a0, E=p.b0, B=q.b0, P=p.w, Q=q.w.

The ordinary singleton forms are A and B+jE. Each included diagonal has form A+B+jE. At every interior triangle j=1,...,N-1 the two join forms, as an unordered pair, are

    A/2+B+(j-1/2)E +/- P.

The forms of the two ends are as follows (near/far are the sign types defined in the reflection note, NOT A121's quantitative box classification).

Root:
* far: tip B-E; joins A/2+B-E/2 +/- P;
* near: tip s1=A-C; joins (A+B+s1)/2 +/- Q;
* straddle: tip s1=r1.x2+e1 r1.w; joins A/2+B-E/2+e1 P and A/2+s1+E/2-e1 P.

Final:
* far: tip B+N E; joins A/2+B+(N-1/2)E +/- P;
* near: tip s2=N A+C; joins (A+B+(N-1)E+s2)/2 +/- (Q+(N-1)P);
* straddle: tip s2=r2.x1+e2 r2.w; joins A/2+B+(N-1/2)E+e2 P and A/2+s2-E/2-e2 P.

These formulas use frozen sign/maximizer selections. For example at an interior triangle the difference transfers of A and B pairs give q_j.x1-q_(j-1).x2, while the balanced pair-sum gives +/-p.w. At the root near end the U join is p.x1+r1.x2=(A+B+s1)/2, and the balanced slopes are +/-q.w. The other end follows from p,q_(N-1) and the A34 maximum table. The straddling calculations are in Section 2 of the paired-completion note. The unordered formulas permit any retained single join; its actual sign in the pair is fixed, not chosen freely.

On the homogeneous three-dimensional slice A=E=P=0 the ordinary arguments, every included diagonal and every interior join equal B. The short singleton is zero. At an end:
* far: tip and both joins equal B;
* straddle: tip s_i and joins B,s_i, where s1=(B-C)/2-e1 Q and s2=(B+C)/2+e2 Q;
* near: root tip -C and joins (B-C)/2 +/- Q, final tip C and joins (B+C)/2 +/- Q.

Call a tip *matched* on a chosen slice if the join assigned its tip argument is retained. The other end join is called the B-join if its restriction is B. Matching is about the restricted forms only. The unmatched tip coefficient is 1, the matched tip coefficient is 0 after exact polynomial cancellation. Every constant equal to an integer times G(0)-D is nonzero (here and below this means c*G(0)-D for integer c). All restrictions and affine bases are algebraic test points, not necessarily actual feasible rows.

We will repeatedly use the following derivative test. If a direction w0 has all nonzero argument evaluations equal to 1, then (1/n)D_v S_n(w0) is the linear form L(v) equal to the sum of those positive argument forms minus the sum of those negative argument forms. If L is not identically zero, a nonzero constant line through w0 proves absolute irreducibility by the constant-line lemma. More generally, if exactly a matched tip and its join have the same nonzero slope, their contribution in the actual-point direction is (w(tip)-J) times an even power, strictly negative. Several such pairs of either slope sign still give a strict negative derivative. Unmatched positive tips alone give a strictly positive derivative. These statements use the strict vertex/join inequality.

## 4. Both straddle, arbitrary single joins allowed

On the slice the level is

    c0+a G(B)+b1 G(s1)+b2 G(s2),       c0=G(0)-D,

where a=N+d-(number retained interior joins)-(number retained B-joins at ends) is integral and b_i=0 or 1 according as tip i is matched or unmatched.

If e1!=e2, B,s1,s2 are independent: at fixed B, the matrix from C,Q to s1,s2 has nonzero determinant. If at least two of the three coefficients a,b1,b2 are nonzero, set the other variable H (G(H)=0) and obtain the absolutely irreducible separated binomial curve of degree n. Otherwise at least one tip is matched. Vary that matched tip on a line with B and the other tip zero. All nonzero slopes are its positive singleton and matching negative join, so the level is a nonzero constant and the actual derivative is strictly negative. This proves irreducibility.

If e1=e2, the relation is s1+s2=B. If both tips matched, vary s1=-s2 at B=0; both matched pairs cancel, and the derivative is strictly negative. If both unmatched, use the affine line B=2H,s1+s2=2H. Their binomials cancel by odd reflection, and all other terms are constant. The level constant is (1-a)G(0)-D!=0. Only the two positive tips have nonzero slopes, hence the derivative is strictly positive. If exactly one unmatched, write s for its evaluation. The restriction is c0+a G(B)+G(s). For a!=0 the separated binomial lemma applies. For a=0 use the line B=t,s=0, the matched tip then equals B. Every nonzero projection equals 1. Let L be the derivative linear form of Section 3. To show L!=0, evaluate on a chart direction with A=1,B=E=P=0 (C,Q arbitrary). There are N+d positive ordinary long/diagonal terms at slope 1, and exactly N+d negative B-join terms because a=0. On this test direction ordinary long forms vanish, each included diagonal equals 1, each negative B-join equals 1/2. The matched tip and its matching join contribute -1/2 to L, since the latter's form is s_match+A/2 plus terms in E,P. No other slope-1 forms remain. Thus

    L(v)=d-(N+d)/2-1/2=(d-N-1)/2<0.

This proves absolute irreducibility also for the degenerate coefficient. In particular the entire both-straddling horizontal population, not just paired masks, is covered.

## 5. One far, one straddle; one far, one near

For far/straddle, root at the straddling end. The slice has two independent variables B and s1, and the far tip/joins all equal B. The level is c0+a G(B)+b G(s1), with b=0 or 1. Here a=N+1+d minus the number of retained B-join terms, since the far tip adds one ordinary positive term. If b=0, vary the matched tip at B=0, giving a nonzero constant line and a negative derivative. If b=1,a!=0, use the separated binomial lemma. If b=1,a=0, vary B with s1=0. All nonzero projections equal 1. Evaluate their derivative linear form on A=1,B=E=P=0. Every ordinary long form (including far tip) vanishes, included diagonals equal 1, every retained B-join equals 1/2, and there are N+1+d such negative terms. The matching join is absent, and the unmatched tip has slope zero. Hence L(v)=(d-N-1)/2<0. The constant-line lemma applies.

For far/near, root at the near end. On the slice choose Q=+/- (B+C)/2 so the two root joins become B,-C (in either assignment), and s1=-C. The far tip/joins equal B. Again the level is c0+a G(B)+b G(s1), with a counting the N+1+d ordinary positives minus retained B-joins. The same three cases apply. In the case b=1,a=0, use the derivative test A=1,B=E=P=Q=0,s1=0 (i.e. C=1); the root B-join, if retained, equals 1/2 on this direction, as do the other B-joins. Thus L(v)=(d-N-1)/2<0. All heights, arbitrary single-join labels.

## 6. One near, one straddle

Root at the near end. On the slice take Q=-e2(B+C)/2. The two near root join arguments are B,s1=-C, and the final straddling tip s2=(B+C)/2+e2 Q=0. Its join pair is B,0. Thus the level is

    c'+a G(B)+b G(s1),

where c'=(1+b2)G(0)-D!=0, b2 in {0,1} is the unmatched final tip coefficient, b in {0,1} the unmatched near tip coefficient, and a counts N+d ordinary B positives minus all retained B-joins. If b=0, vary the matched near tip at B=0 (the final tip and both its arguments have zero slope); strict negative derivative. If b=1,a!=0, the separated curve lemma. If b=1,a=0, vary B with s1=0; nonzero projections all 1. Test A=1,B=E=P=Q=0,s1=0. Ordinary positives give d, and each of the N+d retained B-joins gives 1/2. No matching-tip forms have nonzero slope. Hence L(v)=(d-N)/2<0: equality d=N would force both joins of every triangle, incompatible with b=1. The constant-line lemma proves irreducibility.

## 7. Both near nonstraddling

If either end has a retained join, root at an occupied end. Choose Q=+/- (B+C)/2 on the slice so a retained root join matches its tip s1=-C (choose the sign if there is only one join). The other root join has argument B. The final tip is C and its two join arguments are B+C and 0, in some fixed order. Interior arguments all B.

If the final join with argument B+C is retained, take B=0,C variable. Both tip terms match retained joins, all other arguments have zero slope, and the actual derivative is strictly negative. This is a nonzero constant line. If that final join is absent, the restricted level is c'+a G(B)+G(C), with c' an integer multiple of G(0) minus D and a=N+d minus the number of retained B-joins. For a!=0 use the separated lemma. For a=0 vary B at C=0; the derivative test on A=1,B=E=P=Q=0,s1=0 gives L(v)=(d-N)/2<0 by the same reasoning as Section 6 (the absent final join forces d<N). This covers all masks with at least one occupied end.

If neither end is occupied, take an affine line in the full chart with A=2H/(N+1), B,E,P,Q fixed, C varying. The two tip arguments A-C and N A+C sum to 2H, so their binomials cancel. All other retained terms have zero slope; the leading directional derivative is strictly positive from the two unmatched tips. We can choose the fixed B,E,P so the line constant differs from D. For clarity set E=0. If any interior joins retained, their arguments are A/2+B +/- P. When the total counts of the two signs differ, their sum of G-values has nonzero degree n in P. When equal and positive, its P^(n-1) coefficient is a nonzero multiple of A/2+B-H, not identically zero as B varies. All other non-tip terms are independent of P. If no joins retained, no diagonals retained, and the N>=1 ordinary long terms N G(B) give a nonconstant polynomial in B. Thus in either case the line constant can be chosen nonzero after subtracting D. This completes the both-near case.

## 8. Both far nonstraddling

Here all long singleton forms are B+jE for j=-1,...,N. Set E=0 but retain independent A,B,P. All joins have form A/2+B +/- P, regardless of triangle. Let b,c be the numbers of retained joins of the two respective signs (each nonnegative integer), and d the number of included internal diagonals. The restricted level is

    G(A)+(N+2)G(B)+d G(A+B)-b G(A/2+B+P)-c G(A/2+B-P)-D.

If b=c>0, fix A=0,B=H and vary P. The pairs cancel by reflection, all positive terms constant, level G(0)-D!=0. Only joins have nonzero slopes, so the actual derivative is strictly negative. If b=c=0, the no-join theorem applies.

If b!=c, impose the affine plane B=H-A/2 and use independent X=H+P. The negative arguments become X,2H-X. The restriction is

    R(A)+(c-b)G(X)-D,
    R(A)=G(A)+(N+2-d)G(H-A/2).

Since n is odd, R has degree n unless N+2-d=2^n (its leading coefficient is the leading coefficient of G times 1-(N+2-d)/2^n). In that exception R has degree exactly n-1: the second summand is centered odd in A and has zero A^(n-1) coefficient, whereas G(A) has nonzero A^(n-1) coefficient because H>0. The two variants of Section 2 apply (absorb -D into R). The restricted polynomial has total degree n because c-b!=0. Hence no factorization of the full level into two factors both of degree >=2 is possible, by the degree-preserving restriction principle. In the exceptional deg R=n-1 case it is absolutely irreducible. We do not need to eliminate a possible linear factor in the equal-degree case to exclude all cubic factors.

## 9. Consequence and scope

The case split exhausts the two selected ear sign types. It uses no restriction on the retained single-join labels, no bounded-fan or height assumption, and only the actual requirement that a retained diagonal forces both joins of its two adjacent triangles. In each case the level is absolutely irreducible or has no factorization into two factors both of degree >=2. Thus for n>=5 odd no cubic factor can exist. The A40/A50 NCC theorem, absence of relevant affine linear factors at actual generic points, and uniform degree>=4/nonabsolute factor counts give the sharp rho=0 local estimate (quadratic factors are excluded here too). The estimate is valid after arbitrary polynomial-height unimodular wedge/pivot changes.

The A40 low-V and A138 high-V scale bounds with rho=0 are sharp for odd n>=7, giving the asserted frequency on the entire pure horizontal minimum-fan population. The n=5 local advance does not alone give the whole horizontal sharp scale sum. Nonhorizontal minimum fans and <=2-minimum pair arithmetic remain distinct obligations; no unrestricted exponent or original-solution count increment is claimed. Independent review requested of the frozen sign-table formulas, degree-preserving restrictions, and local intersection argument.
