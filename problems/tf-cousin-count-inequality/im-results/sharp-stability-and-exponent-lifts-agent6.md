# Uniform sharp-bound stability and arbitrary-exponent extremizers

Agent 6, 30 November 2026. **Candidate analytic companion theorems**, using the accepted [unrestricted pair-product/counting proof](unrestricted-sharp-agent27.md) and [adversarial Review B and extremal rigidity](unrestricted-sharp-review-and-rigidity-agent6.md). Independent review and wider priority pending; no additional distinct original-question count.

Let P be a finite 2-group, x an exterior involution of G=P⋊<x>, F=|C_P(x)|, N the number of exterior involution classes, K=<[p,x]:p∈P>, Q=P/K.

**Theorem A.** Nonabelian K implies N≤1+7F²/32, with arbitrary Q, order, class and exponent.

**Theorem B.** If F≥64 and N>1+7F²/32, then K is abelian, Q elementary abelian, c:Q→A=K/2K the crossed displacement is a linear isomorphism, and Q acts trivially on A. The square map in P/2K is S(q)=ℓ(q)c(q) for some nonzero linear functional ℓ. Thus the canonical nonsplit quotient of the extremal rigidity theorem is necessary even for near equality.

**Theorem C.** Every nontrivial finite abelian 2-group occurs as K in an extremizer, with F=|K[2]| and N=1+F²/4. Noncentral K may have arbitrarily large exponent.

## 1. Nonabelian K

Use X=x^P, Y exterior involutions, H=X(Y\X), E exceptional product fibers as in the accepted proof. The pair-product count gives N−1≤F²(|H|+|E|)/(4|P|). Each h projects to a square-one q∈Q. If Q elementary abelian the accepted eligibility theorem gives |H|≤3|P|/4; if Q nonabelian its square-one set has size ≤3|Q|/4; abelian non-elementary Q has at most half square-one elements. Thus always |H|≤3|P|/4.

The period argument works for arbitrary Q: D=Φ(K), U=K<x>/D, t0=xD, S=Q.t0. The accepted nonaffinity lemma shows S not affine and affinely spanning the odd hyperplane. Its period space L is Q-invariant; S/L has size ≥4 and spans U/L. Let Q_L be the action kernel on U/L, with index ≥|S/L|. For exceptional h projecting to q, q²=1 and X=JW for classes J=h^P,W=u^P. In G/D conjugating the J factor by v∈U preserves the product set (odd conjugators use J^{-1}W=X). Multiplying by the other factor translates S by (1+J_q)v since J_q²=1, so q∈Q_L. No abelian-Q assumption needed.

If [Q:Q_L]≥8 then |E|≤|P|/8. Otherwise index=4 and S/L consists of four linearly independent odd vectors: a dependence would involve all four and make them an affine plane, and S its affine full preimage. Thus A'=U/L is a 4-dimensional regular permutation module for Q/Q_L, with parity coordinate sum. Work in G'=G/(even preimage of L). The normal A' has order 16; every fiber over Q contains eight even elements. Nonidentity involutory actions on A' are regular double transpositions, with even fixed space. The Q-fixed subspace is the even all-ones line.

For exceptional h over q∈Q_L, project J,W into G'. Since q acts trivially on A', their product is a translated sumset in A' and equals the four-point basis. Two nonsingleton summands cannot give such a sumset: unequal nonzero differences produce a parallelogram of four distinct sums; if every difference is the same, both summands have size two and the sumset size two. Hence a projected factor is a singleton. Singleton J is central (centralizes image P and x since q acts trivially on A'); singleton W is a central odd involution (exterior P-classes equal G-classes). If G' has no central odd involution, every exceptional h projects to a central even lift, at most two per q∈Q_L because two differ by (A')^Q. Then |E|≤|P|/16.

If a central odd involution w exists, its image z is central square-one in Q_L and nonidentity (the central part of A' is even). For each q outside Q_L, all involutions in the G' fiber have the same parity if any exist: their difference is a vector fixed by the nontrivial regular involutory action, hence even. Multiplication by w bijects the involution fibers over q and qz and flips parity. Thus at most half the 3|Q|/4 outside q are eligible, and |H|≤5|P|/8. In this case |E|≤|P|/4. In all cases |H|+|E|≤7|P|/8, proving A.

## 2. Abelian K: robust reductions

Write A=K/2K, h=|A|=|K[2]|, c crossed displacement, f=|c^{-1}(0)|, m=|im c|, F=hf, |Q|=mf. c(Q) spans A. Every zero fiber costs at most h (base at most 1+h−m); every c≠0 fiber costs at most h/2. If m≤F/4 summation gives N≤1−m+F(m+1)/2≤1+F²/8+F/4≤1+7F²/32 (F≥4).

For m=F/2 either f=1,h=F or f=2,h=F/2, and the original upper bounds sum to 1+F²/4. Non-elementary Q loses at least |Q|/4 non-square-one fibers, each costing ≥h/2 in that baseline, so loses ≥F²/16.

If Q elementary, for c(q)≠0 rank-one N_q=1+bar J_q cannot have c(q) in its image line: the Q-invariant line is pointwise fixed, so the crossed identities N_q c(r)=N_r c(q) make N_q vanish on spanning c(Q). Thus each c≠0 fiber of nonzero action costs ≤h/4. For f=1 the action is nontrivial (else c additive and spanning hence onto), at least h/4 q have nonzero action, losing ≥h²/16. For f=2 if action nontrivial at least h of 2h q have nonzero action, each losing ≥h/4 including the possible nonidentity zero fiber. If f=2 and action trivial, c is linear onto A and P/2K central elementary extension. Its quadratic δ=S+c vanishes on all eligible q. If nonzero, a nonzero scalar component of degree≤2 has support at least |Q|/4=h/2, losing ≥h²/4=F²/16. The Boolean support lemma follows by fixing all variables outside a highest-degree multilinear monomial; the restricted polynomial is nonzero for every choice. If δ=0, commutators vanish modulo 2K; conjugation by Q translates the A-projection of every eligible fiber by the surjective c, so each costs ≤1, N≤|Q|=F. This is below the gap threshold for F≥4.

For m=F, c bijective, f=1,h=F. If Q non-elementary, Q0=ker(bar J) elementary abelian via c; at least h/4 non-square-one q lie outside Q0. The reviewed count outside Q0 charges at most h/4 per element (noncentral eligible Q-class costs ≤h/2 and has size≥2; central eligible q costs ≤h/4). These non-square-one classes cost zero, losing ≥h²/16. Thus near extremizers have Q elementary.

## 3. Bijective c and elementary Q: action gap

No nonzero c(q) belongs to im N_q: otherwise c(q)=N_q c(r)=N_r c(q), contradicting invertibility of J_r. Each nonzero-action fiber costs ≤h/2^{rank N_q+1}. Baseline outside Q0 is (h−|Q0|)h/4, inside 1+|Q0|h/4.

If some N_q rank≥2, at least h/4 such q exist: define a*b=N_{c^{-1}(a)}b on A, symmetric by crossed identities, hence bilinear. A nonzero two-by-two minor of this linear matrix family is a Boolean polynomial of degree≤2 and has support ≥h/4. Each such q costs ≤h/8, losing ≥h²/32.

If all nonzero actions have rank one and some occur, the image lines are fixed by Q, N_q add, and share a single line L (otherwise distinct image lines and rank-one sum force a common functional, and surjectivity of c produces a third operator with two independent outputs). Q0 has codimension≥2: choose q,s with N_q c(s)=N_s c(q)≠0 but N_q c(q)=0. Modulo L, A/L is central, cbar additive, δ=Sbar+cbar quadratic vanishing on eligible q. If δ=0 then P/2K has central elementary commutators in L and hence central squares. Any eligible q outside Q0 has square c(q) central, forcing N_q c(r)=N_r c(q)=0 for all r, contradiction.

If δ≠0, choose nonzero scalar component g with g(0)=0. At least h/8 outside Q0 satisfy g=1. For codim≥3 use support≥h/4 and |Q0|≤h/8. For codim2, if g|Q0 has nonzero quadratic part, each coset restriction has the same quadratic part and support≥|Q0|/4; three outside cosets give ≥3h/16. Otherwise each coset restriction is affine linear, and some outside restriction nonzero: if all zero, then for r∈Q0 and q,s independent modulo Q0, polar bilinearity gives B(q,r)=B(s,r)=B(q+s,r)=g(r), hence g(r)=0, impossible. A nonzero affine restriction has support ≥|Q0|/2=h/8. Each such q is ineligible, losing h/4, hence gap≥h²/32. This proves trivial action on A.

## 4. Central quotient square-map stability

Identify Q=A by c, with B alternating polar of S, M_q(r)=r+B(q,r). Every actual eligible nonzero q costs ≤h/2^{rank M_q}, rank≥1 since M_q(q)=q. Let Z be eligible rank-one q, z=|Z|. The rank-one pair obstruction says q+r noneligible for distinct q,r∈Z, so ≥z−1 nonzero noneligible. Let R be all nonzero rank-one q. Write M_q=q λ_q. Symmetry gives λ_q(r)=λ_r(q)=1 for distinct q,r∈R; λ_q(q)=1 as well. If R spans A, all λ_q agree on R and hence on A, a common ℓ. Bilinearity extends B(q,r)=ℓ(q)r+ℓ(r)q everywhere. Otherwise R lies in an affine hyperplane in its proper span, so z≤|R|≤h/4.

For d=log2 h≥6 the set R2={q≠0:rank M_q≤2} is sum-free: if q,r,s=q+r all in R2 then M_q+M_r+M_s=I, so their images span A, yet q,r,s lie respectively in these images and satisfy a nontrivial relation, so dimension ≤2+2+2−1=5. Thus |R2|≤h/2. When R not spanning, count baseline h/8 per nonzero eligible q, extra h/8 for rank≤2, extra h/4 for rank1:
    N−1≤(h−z)h/8+(h/2)h/8+zh/4=3h²/16+zh/8≤7h²/32.
If B canonical, S differs from S*(q)=ℓ(q)q by a linear L0. If L0≠0, at most h/4 outside ker ℓ have S(q)=q (proper kernel intersect affine hyperplane). Those contribute ≤h/2 each; on ker ℓ nonzero, M_q=I+qℓ invertible, contribution≤1. Then N−1≤h²/8+h/2−1≤7h²/32 for h≥4. Hence S=S*, proving B. Actual higher-exponent liftability can be stricter than quotient criterion; B does not assert every such lift extremal.

Sylow reduction with the 2-part F2 of F shows that for arbitrary finite P, F2≥64 and N>1+7F2²/32 forces the chosen Sylow pair to have the canonical quotient. This is only a Sylow structural statement.

## 5. Arbitrary-exponent construction

Write any nontrivial abelian 2-group K=<b>⊕<d_1>⊕...⊕<d_r>, cyclic factors order≥2, h=2^{r+1}. Let J fix b and negate every d_i, and form H=K<t> by t²=b and right conjugation J; explicitly H=K×{0,1}, (k,i)(l,j)=(k+J^i l+ij b,i+j mod2). Associative by J²=1, Jb=b and the central carry cocycle. Let W=C2^r act on H: generator s_i negates d_i, fixes all other K basis elements and sends t to t d_i. It preserves t²=b since J negates d_i, is involutory, and the s_i commute. Set P=H⋊W. Define σ by inversion on K and t, σ(s_i)=s_i d_i^{-1}. The defining relations are preserved: for mixed t^{s_i}=t d_i, conjugate t^{-1} by s_i d_i^{-1}; s_i gives t^{-1}d_i, and d_i^{-1} subtracts 2d_i, giving t^{-1}d_i^{-1}. The other relations follow from diagonal signs and s_i²=1. σ²=1. The generating displacements [t,x]=−b,[s_i,x]=−d_i generate exactly K.

Q=C2^{r+1} with basis a=tK,w_i=s_iK; c modulo 2K is linear bijective, hence F=h. For subset w let s_w product of s_i, d_w sum of d_i. Lift p=t s_w of q=a+w has square b+d_w and displacement −b−d_w, thus inverted by x. For nonzero w alone, square 1 and c(w)=d_w mod2 nonzero give ineligibility.

J_q fixes b and included d_i, negates excluded d_i. Each cyclic coordinate contributes exactly 2 to V_q (quotient by doubles for fixed, 2-torsion for inverted), so |V_q|=h. Each y=x t s_w commutes with every s_i: [t s_w,s_i]=±d_i (minus if i in w), [s_i,x]=−d_i, and [y,s_i]=−J_q[s_i,x]+[t s_w,s_i]=0. Their actions on V_q are coordinate signs, trivial. The remaining quotient generator p=t s_w acts as translation by p², projecting to nonzero q, so all orbits size two. Each outside fiber contributes h/2; base one; N=1+(h/2)². If any d_i order≥4, K noncentral, with arbitrary exponents.

[Independent exact group checker](sharp-exponent-family-check-agent6.py) implements normal forms, tests σ as involution and multiplicative against generators, traverses twisted conjugacy orbits for ranks 1–4, exponents 1–3, |P|≤4096. All 89 tuples (145900 total group elements) give claimed fixed and fiber counts: rank1 3/28, rank2 9/784, rank3 27/21952, rank4 50/123136. Corroboration only. Further task: classify all lifts (not merely this construction) of the canonical quotient; higher-exponent action patterns may be richer.
