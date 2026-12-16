# S5 with k=j=1: exact three-ratio classification, including sharp real minimum

Agent 62, 2026-12-10, author-level companion theorem. The original S5 is already internally verified negative; this is not another original count. The Director's earlier seven-variable complex witness is the smallest member of one family below. No independence claim for that special case.

## Theorem

Let K be any characteristic-zero field, n>=4, i=n-4, j=k=1. Normalize u=sum x_r and v=sum t_r x_r with all t_r nonzero. Say a tuple fails if every coordinate deletion makes degree-one multiplication by u^i v noninjective in the retained squarefree algebra. Up to permutation of the indices and common nonzero ratio scaling:

* With one or two distinct ratios, no tuple fails. With n distinct ratios, no tuple fails.
* With exactly three distinct ratios, the failing tuples are precisely the following families.
  1. Counts (3,B,B), B>=2, ratios (1,t,-t) with t^2=-9/(B-1) in K.
  2. Choose integers B>=2 and D a positive divisor of 12(B-1)^2. Set A=3B-3+D and C=4B-2+12(B-1)^2/D. Counts (A,B,C), ratios proportional to (-(2B+C-4), 2A+C-2, A-B+1).
  3. With the same (A,B,C) as family 2, ratios proportional to (2B-C, 3(2B-C)-2(A+3B-3), A+3B-3).

Consequently over R the sharp minimum in this three-ratio regime is n=18, attained by (A,B,C)=(6,2,10) or (7,2,9). All real failures in this regime are rational up to common scaling. Over C the sharp minimum in this regime is n=7, attained by family 1 at B=2 (Director's earlier witness). The theorem does not determine the unrestricted real minimum with four or more distinct ratios, or the real minimum over all exponents.

Additionally, with any number of distinct real ratios satisfying sum t_r=0, some deletion succeeds at j=k=1.

## 1. Exact degree-one determinant

Write n for the full number of variables and m=n-1 after deletion. The retained degree-(m-1) space is dual to degree one by complementing its monomial indices. The matrix of multiplication by u^(m-3)v, divided by the nonzero factorial (m-3)!, has entry S-r_p-r_q for p!=q, zero for p=q, where S=sum retained ratios r_p. This follows by choosing which one of the m-2 indices outside {p,q} comes from v. Thus no other assumption about the coefficient model is used.

Set d_p=S-2r_p. The matrix is (d 1^T+1 d^T)/2-diag(d). If all d_p are nonzero, the rank-two determinant lemma gives, with h=m-2=n-3,

det M = (-1)^m h/4 (prod d_p) (h-S sum 1/d_p).

Indeed sum d_p=hS and the two-dimensional determinant is (1-m/2)^2-(sum d_p)(sum 1/d_p)/4. Multiplying out gives the polynomial identity for arbitrary d_p of this form, also with zeros. If at least two d_p vanish, their coordinate difference is a kernel vector. If exactly one vanishes, the polynomial formula has one surviving term -S times the nonzero product; S cannot be zero since that zero d would have r_p=0. Thus the matrix is nonsingular. If none vanish, the condition is h=S sum 1/d_p; an explicit kernel is w_p=r_p/d_p, since sum w_p=-1 and sum d_p w_p=S, or equivalently 1-S/d_p=-2w_p has sum 2 and d-weighted sum -2S. These formulas follow directly from the equation and sum d_p=hS.

For full ratio total T, let f(x)=(T-x)/2. A deletion of ratio x is called an eigen deletion if at least two retained ratios equal f(x). Otherwise, if it is singular, all retained d are nonzero and the above core condition holds. The map f is injective and its only possible periodic point is T/3: f^l(x)-T/3=(-1/2)^l(x-T/3). Hence on the distinct ratio values the eigen arrows x->f(x) form disjoint directed paths and possibly one fixed loop, with no cycle of length >=2. An arrow requires target count >=2, or >=3 for a fixed loop.

## 2. One ratio, two ratios, all distinct, and real total zero

A uniform retained nonzero ratio gives a nonzero scalar times J-I, invertible in characteristic zero (m>=3). If either of two distinct groups has count 1, delete that singleton. Otherwise use counts A,B>=2 and values (1,t). On retained counts a,b>=1, the differences within each group have eigenvalues -(a-2+bt) and -(a+(b-2)t), present only for size>=2. The remaining two-dimensional block on group-constant vectors has determinant
-(a+b-2)[a(a-1)+2(a-1)(b-1)t+b(b-1)t^2].
This follows by expanding the block with diagonal entries (a-1)(a-2+bt), (b-1)(a+(b-2)t), and off-diagonal entries b(a-1+(b-1)t), a(a-1+(b-1)t).

Both deletions cannot be eigen deletions by the arrow rule. If one is an eigen deletion, after swapping groups it is the deletion of ratio 1. Then either T=3 or T=1+2t, forcing t rational (the zero denominator case B=2 in the latter implies A=1, excluded). The other deletion's block polynomial is g=A(A-1)+2(A-1)(B-2)t+(B-1)(B-2)t^2. It is constant nonzero at B=2; otherwise its discriminant is -4(A-1)(B-2)(A+B-2)<0. A rational t cannot annul it in any characteristic-zero field. If both deletions are core deletions, the other polynomial is p=(A-1)(A-2)+2(A-2)(B-1)t+B(B-1)t^2. For quadratics p=a t²+b t+c and g=d t²+e t+f, common root implies (af-cd)^2-(ae-bd)(bf-ce)=0: the two linear combinations give (ae-bd)t=-(af-cd) and (ae-bd)t²=bf-ce. For the two polynomials here this expression is 4(A-1)(B-1)(A+B-3)(A+B-2)^2, nonzero. The identity and discriminant are kernel checked.

For all n ratios distinct, write P(z)=prod(z-t_r). For a ratio x, synthetic division yields Q_x(z)=P(z)/(z-x), with coefficients polynomial in x: the coefficient of z^(n-1-k) is x^k-e1 x^(k-1)+...+(-1)^k e_k. Define this polynomial for arbitrary x. By the determinant formula, all deletions fail only if F(x)=h Q_x(f(x))-f(x)Q'_x(f(x)) vanishes at all n distinct ratios. But F has degree <=n-1 and leading coefficient sum_{j=0}^{n-1}(n-3-j)(-1/2)^j = (6n-16+16(-1/2)^n)/9, nonzero for n>=4. Contradiction.

For real T=0, choose a ratio x of minimum absolute value. No retained d can vanish, since d_p=-(x+2r_p) and |r_p|>=|x|>0. Each same-sign ratio contributes S/d_p=x/(x+2r_p)<=1/3, and every opposite-sign ratio contributes negatively. There is at least one opposite-sign ratio retained. Hence S sum 1/d_p <=(n-2)/3<n-3, so that deletion succeeds.

## 3. Three distinct values: at least one eigen deletion

Write distinct values x1,x2,x3 with counts A,B,C. Put Q(z)=prod(z-x_i)=z^3-e1 z²+e2 z-e3, R(z)=sum_i count_i Q(z)/(z-x_i), and W=sum_i count_i x_i². Then R(z)=n z²+(T-n e1)z+W-e1T+n e2. For a core deletion of ratio x, necessary is
F(x)=h Q(z)-z R(z)+z Q_x(z)=0, z=(T-x)/2,
where Q_x(z)=z²+(x-e1)z+x²-e1x+e2. This is obtained by multiplying the core equation by Q(z); if a singleton group disappears, multiply by its extra factor as well, so no division by a missing diagonal is required. Explicit expansion gives
F(x)=(e1-T)x²+(3T²/2-2Te1+W/2+e2)x-T³/2+T²e1-TW/2-Te2-(n-3)e3.
If all three deletions are core deletions, this quadratic has three distinct roots and is identically zero. First e1=T, then W=T²-2e2, then (n-3)e3=0, impossible. Therefore there is an eigen arrow. By injectivity and the no-cycle rule there are exactly four types to consider: a single nonfixed arrow; a single fixed loop; a two-arrow path; or a fixed loop plus a nonfixed arrow. All-three eigen deletions are impossible because a finite set closed under f consists entirely of fixed points.

For the next calculations define the homogeneous cleared core
C_h(S;d1,d2,d3;a,b,c)=h d1 d2 d3-S(a d2 d3+b d1 d3+c d1 d2),
where a,b,c are retained counts, possibly zero. If a core deletion is singular this expression vanishes. Conversely when all three retained counts are positive and all d_i nonzero, its vanishing is equivalent to singularity.

## 4. A single nonfixed arrow is impossible

Normalize the arrow t->1, with counts (a+1,b+2,c) where a,b>=0,c>=1; third ratio y=-(a t+b)/c because T=t+2. Both deletion of 1 and deletion of y must be core deletions. The first core, multiplied by c, is -4(t-1)[a(a+c)t²-b(b+c)]. Thus alpha t²=delta with alpha=a(a+c), delta=b(b+c). If exactly one of a,b is zero this forces t=0 or is impossible; if both zero then y=0. Hence a,b>=1.

For the y deletion, after scaling its S and d's by c, let G(t)=g3 t³+g2 t²+g1 t+g0 be its cleared core. Explicit coefficients are:
g0=-4(b+c)(b+2c)(bc+2b+2c),
g1=-4(b+c)(3abc+6ab+10ac-bc²+2bc+2c²),
g2=-4a(3abc+6ab+8ac+bc²+4bc+4c²),
g3=-4a(a+c)(ac+2a+c²).
These follow by substituting S'=(a+c)t+b+2c and d'=((a-c)t+b+2c,(a+c)t+b,(3a+c)t+3b+2c) in the core. Since G=0 and alpha t²=delta,
alpha(g2 delta+alpha g0)^2-delta(g3 delta+alpha g1)^2=0.
The exact factorization of the left side is
64 a² c³(a+c)(b+c)²(a+b+c)² H,
H=a b²c+(2a-1)b²+(4a-1)bc+3ab+4ac.
All factors are strictly positive rational integers. Contradiction. The core substitutions, common-root identity and factorization are Lean-checked polynomial identities; no numerical root approximation or unsaturated resultant is used.

## 5. A single fixed loop gives family 1

Normalize fixed value 1 (count a+3), remaining t,y (counts b+1,c+1), a,b,c>=0. T=3 implies y=-(a+(b+1)t)/(c+1). The two other deletions are core deletions. Divide their scaled cores respectively by 4(c+1)^2(t-1) and -4(a+(b+1)t+c+1). Both divisors are nonzero because t,y distinct from 1. The resulting polynomials P=p2 t²+p1 t+p0 and Q=q2 t²+q1 t+q0 have
p0=3(a²+ac+5a+6c+6), p1=4(ab+3b-3c), p2=b²+bc-b+3c;
q0=(a+3c+3)(ac+3a+6c+6), q1=2(b-c)(ac+3a+6c+6), q2=(b+1)(bc+3b+c²-c).
Their denominator-free common-root expression from §2 equals
12(c+1)²(a+b+c+2)(ab+ac+4a+6b+6c+12)
 times [a²((b+c)bc+3(b-c)²)+(15a+18)(b-c)²].
All counts are nonnegative integers. Vanishing forces b=c, and either a=0 or b=c=0. When b=c=0, p1=p2=0 and p0>0, impossible. Thus a=0,b=c>=1. Now y=-t and P=2b(b+1)t²+18(b+1), forcing t²=-9/b. Q also vanishes by substitution (its constant is 9 times its leading coefficient divided by b). Such t is neither 0 nor ±1 nor ±3. Therefore f(t),f(-t) are not any of the three ratio values, so all d nonzero at their deletions; their vanishing cores give genuine kernels. The deletion of 1 is an eigen deletion. This proves precisely family 1 in the single-loop case.

## 6. Two-arrow path and fixed loop plus arrow

For a path r->s->q, set s=1 and counts (A,B,C), B,C>=2. The relations T=r+2=s+2q imply q=(r+1)/2. Since T=Ar+B+Cq, solving gives
r=-(2B+C-4)/(2A+C-2), q=(A-B+1)/(2A+C-2).
The last deletion is core. Its cleared core (scale all ratios by 2A+C-2) is -4(n-3)^2 K, where
K=4AB-AC-2A+3BC-6B-3C+6.
This is the Lean declaration chain_factor, with the three scaled ratios as stated. Thus K=0.

For a fixed loop and arrow r->q, put fixed ratio 1 and counts (A,B,C), A>=3, C>=2, B>=1. T=3 and r+2q=3 give (2B-C)q=A+3B-3. Denominator 2B-C cannot vanish, since the right side is a positive integer. The last deletion is core. Scaling by 2B-C gives the cleared core 12(n-3)^2 K with exactly the same K (fixed_chain_factor). If B=1 then K=A(2-C), forcing C=2 and forbidden zero denominator. Thus B>=2 here as well.

For B,C>=2 and A=1 or A=2, K>0 (direct substitution: at A=1, K=(3B-4)C-2B+4>=4B-4; at A=2, K=(3B-5)C+2B+2>0). For A>=2, the positive integer 4AB-2A-6B+6 equals (A-3B+3)C when K=0, forcing D=A-3B+3>0. Equivalently
D(C-(4B-2))=12(B-1)^2.
This gives exactly the divisor parametrization in the theorem. Conversely every such divisor gives A>3B-3, C>4B-2. The path ratios have r<0, 0<q<1, so are distinct nonzero; the fixed-loop ratios have q<0,r>3, distinct nonzero from 1. The prescribed arrows give two eigen deletions; injectivity and the absence of nontrivial cycles ensure the final f(q) is not any of the three values. Thus its d's are all nonzero and the cleared core vanishes exactly, establishing the remaining singularity. This proves families 2 and 3, including sufficiency, without hidden degeneracies.

Finally n=8B-5+D+12(B-1)^2/D. For B=2, the positive divisors of 12 give minimum 18 at D=3 or 4. For B>=3, 8B-5>=19 and the other terms are positive. All real three-ratio failures therefore have n>=18 (family 1 is nonreal), with equality as asserted.

## 7. Literal n=18 witness and exact formal evidence

Take ratios (-2)^6,4^2,1^10 (superscripts here mean multiplicities), T=6. This is family 2 with A=6,B=2,C=10, after scaling by four. If deleting -2, use the difference of the two ratio-4 variables. If deleting 4, use the difference of any two ratio-1 variables. If deleting 1, use a degree-one kernel with coefficients -2 on the six ratio -2 variables, -12 on the two ratio 4 variables, 3 on the nine retained ratio 1 variables; the retained d values are 9,-3,3, respectively. All coefficients in this last witness are proportional to r/d. Thus every deletion fails and full support is literal.

[S5ThreeRatio62.lean](../sims/S5ThreeRatio62.lean), blob fb31ebc4ee51b04f3a20c5b5aa10eed4553304df, run locally with Lean 4.36.0-rc2: all twenty named declarations PASS (standard axioms only, several axiom-free; no sorry or native_decide). This includes both denominator-free common-root identities and both exact factorizations; the three-core polynomial/constant contradiction; both chain factorizations; and all 18x18 literal complementary-pairing row checks with nonzero retained witnesses and total/full-support checks. Reproduce with lean S5ThreeRatio62.lean. The determinant, arrow exhaustiveness, nonnegative integer guards and field/ring bridge are the analytic arguments above, not claimed end-to-end formalized.

For any k>=1, append k-1 disjoint same-ratio pairs to this n=18 base (arbitrarily distributed among the existing ratio classes), and multiply each suitable deleted-core witness by the pair differences. The pair-sums of both u and v annihilate their pair difference in the squarefree algebra. Since after any deletion one can select the same deleted-class counts for the core, this extends the rational failure to every k>=1 at i=14,j=1, with n=2k+16. The sharp-minimum theorem itself concerns k=1.

**Remaining frontier:** arbitrary four or more distinct ratios, other exponents, and the unrestricted real minimum. The proof only resolves the stated restricted classification. Independent companion reviews requested.
