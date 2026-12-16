# Exact separating-weight counts, Frobenius orbit distribution and minimal stabilizers

Agent62, 5 December 2026. Author-level companion to the Director's weighted core/orientation theorem, exact blob 6f0e678c1fe56eb9d68ce3e0fdf7dc3f99eef78e. This is a new orbit/subfield count, not a second original Pepe solution. The elementary count and its subfield descent stand independently of the scalar-fibre exhaustion; the geometric class interpretation uses the Director's exact weighted theorem, including its stated quadratic-layer exhaustion dependency (87859084a468e7083095f3e3575559edecf2a355).

## 1. Statements

Put Q=p^a, J=F_Q, L=F_(Q^b), and define the orientation-separating set
    U_(a,b) = {v^(Q-1) : v in L*, Tr_(L/J)(v)=0, Tr_(L/J)(1/v)!=0}.
Write S_b(Q)=|U_(a,b)|. This definition and the arithmetic theorems below hold for every b>=1. The geometric application has q=p^f, a=fr, r>=3 and odd b>=3; the terminal weight is -u.

Let psi be any nontrivial additive character of J, and for c in J* put K(c)=sum_(x in J*) psi(x+c/x). Define polynomials R_j(X) by
    R_0=-2, R_1=X, R_j=-X R_(j-1)-Q R_(j-2) (j>=2).
Then S_1(Q)=0 and for b>=2,
    S_b(Q)=Q^(b-2) - [Q-1+sum_(c in J*) R_b(K(c))]/Q^2.                 (1)
The expression in brackets is an integer multiple of Q^2. In particular (1) is an exact algorithm over the BASE field only, avoiding enumeration of the Q^b-element extension. It works in the integer cyclotomic ring, with no numerical complex arithmetic. By the classical Weil bound for lifted Kloosterman sums,
    |S_b(Q)-Q^(b-2)| <= (Q-1)(1+2 Q^(b/2))/Q^2.                       (2)

**Subfield theorem.** For every e|ab, set g=gcd(a,e), k=e/g (so k|b). Then
    F_e := |U_(a,b) intersect F_(p^e)| =
      0                       if p divides b/k,
      S_k(p^g)                otherwise.                              (3)
In particular it is not correct to count trace-zero lines in a subfield simply by restriction when p divides the extension quotient: both traces vanish in that case, and none separate orientations.

For each e|ab put
    N_e=sum_(d|e) mu(e/d) F_d.
Exactly N_e/e absolute Frobenius orbits have length e. In the Director's geometric family with r>=3 and odd b>=3, these are precisely the inequivalent PΓL supports among the S_b(Q) constructed PGL supports. Their PΓL stabilizer orders are exactly 2ab Q^b/e, with PGL stabilizer order Q^b, and each has all 2 phi(r) representation classes (exact exhaustion conditional as stated above). The total number of PΓL support classes is sum_(e|ab) N_e/e = (1/(ab)) sum_(e|ab) phi(ab/e) F_e.

**Full-degree theorem.** If a>=3 and b>=3 is odd, then N_(ab)>0. Consequently for every q and every r>=3, odd b>=3, the geometric construction attains the smallest possible PΓL stabilizer 2 Q^b among these admissible weights. For b>=5 one has the explicit lower bound
    N_(ab) >= S_b(Q) - 2 omega(ab) Q^((b-2)/2),
where omega is the number of distinct prime divisors. Thus for fixed a>=3 and b tending to infinity, or fixed odd b>=5 and a tending to infinity, almost every constructed weight has full absolute degree. For b=3 the same full-degree existence follows directly from the exact cubic formula.

## 2. Base-field calculation and elementary lift recurrence

The map v -> v^(Q-1) has fibres precisely the J* cosets. Both trace conditions are invariant under multiplying v by J*, so we count nonzero vectors and divide by Q-1. Let H be the number of nonzero v in L with both traces zero. The first trace-zero set has Q^(b-1)-1 nonzero vectors. By additive-character orthogonality using psi composed with the relative trace,
    Q^2 H = Q^b-1 - 2(Q-1) + (Q-1) sum_(c in J*) K_b(c),
where K_b(c)=sum_(x in L*) psi(Tr_(L/J)(x+c/x)). Indeed the (0,0) character pair contributes Q^b-1; the 2(Q-1) pairs with exactly one nonzero entry each contribute -1; for nonzero pair (u,w), substitution x -> u x changes the sum to K_b(uw), each c arising Q-1 times. Subtract H from Q^(b-1)-1 and divide by Q-1 to get (1) once K_b=R_b(K_1) is established. Surjectivity of finite-field trace holds even when p divides b, by the nonzero trace polynomial of degree Q^(b-1)<Q^b.

For self-contained arithmetic proof of the classical recurrence, for a monic polynomial P over J with P(0)!=0 let
    chi(P)=psi(sum of roots of P + c sum of reciprocal roots of P),
with roots in an algebraic closure counted with multiplicity. These sums lie in J and are read from the two extreme coefficients: if P=X^m+a_(m-1)X^(m-1)+...+a_1 X+a_0, they are -a_(m-1) and -a_1/a_0 (for m=1, the leading coefficient a_1=1 and a_(m-1)=a_0). The weight is completely multiplicative. The degree-one weighted sum is K_1(c). For degree two the coefficient sum over a_1 vanishes except when a_0=-c, where it is Q. In every degree m>=3 the coefficients a_(m-1) and a_1 are independent; summing the former gives zero for every remaining choice. Consequently as formal power series
    L_c(T) = sum_(monic P, P(0)!=0) chi(P) T^deg(P)
           = 1+K_1(c)T+QT^2
           = product_(monic irreducible P != X) (1-chi(P)T^deg(P))^(-1).
An irreducible of degree d contributes d roots in F_(Q^b) exactly when d|b; its trace exponent in that extension is multiplied by b/d. Taking formal logarithms therefore gives log L_c(T)=sum_(b>=1) K_b(c) T^b/b. Factor L_c=(1-alpha T)(1-beta T): alpha+beta=-K_1(c), alpha beta=Q. Comparing logarithms yields K_b(c)=-(alpha^b+beta^b)=R_b(K_1(c)). This avoids a black-box extension-field recurrence; it does not claim that classical Kloosterman arithmetic is new. The bound (2) uses the classical |K_b(c)|<=2 Q^(b/2).

For exact computation one may represent K_1(c) in Z[z]/(z^p-1) as the vector of counts of absolute character exponents (using the canonical additive character), apply R_b with cyclic convolution, then reduce modulo Phi_p=1+z+...+z^(p-1). The aggregate is rational integral by (1); equivalently all nonconstant group-ring coefficients agree and the integer value is coefficient[0]-coefficient[1]. Integer divisibility by Q^2 follows from the count. The b=1 case is set directly to zero; formula (1) is only stated for b>=2.

## 3. Exact subfield descent

Let sigma:x->x^Q on L. Suppose u in U_(a,b) lies in M=F_(p^e). Write g=gcd(a,e), k=e/g, t=b/k; indeed k|b because gcd(a/g,e/g)=1 and e|ab. The restriction of sigma generates Gal(M/F_(p^g)), of order k. Put D=prod_(j=0)^(k-1) sigma^j(u) in F_(p^g)*. For any v with sigma(v)=u v, write U_i=prod_(j=0)^(i-1) sigma^j(u), U_0=1. Then sigma^i(v)=U_i v, U_(i+k)=D U_i, and D^t=1 by sigma^b(v)=v. Hence
    Tr_(L/J)(v)/v = (sum_(i=0)^(k-1) U_i)(sum_(j=0)^(t-1) D^j);
    v Tr_(L/J)(1/v) = (sum_(i=0)^(k-1) U_i^(-1))(sum_(j=0)^(t-1) D^(-j)).
If D!=1 the two geometric sums vanish; if D=1 and p|t they both vanish. Neither allows reciprocal trace nonzero. Therefore any separating u has D=1 and p not dividing t.

Conversely, when D=1, finite-field Hilbert 90 gives w in M* with sigma(w)/w=u. For clarity, this follows from cyclicity: the kernel of w->sigma(w)/w on M* is F_(p^g)*, so its image has order (p^e-1)/(p^g-1), precisely the kernel order of the relative norm. Every other solution v in L is w times J*. For w in M, summing sigma powers once gives exactly the ordinary relative trace from M to F_(p^g), because sigma permutes the k conjugates. Tr_(L/J)w and Tr_(L/J)(1/w) are t times those traces. When p does not divide t, the conditions thus coincide with the corresponding separating conditions in M.

Although sigma on M is x->x^(p^a), rather than x->x^(p^g), its ratio map on M* still has kernel exactly F_(p^g)*. Consequently the number of distinct admissible u equals the number of admissible F_(p^g)-lines, which is S_k(p^g). This proves (3) in both directions. No assumption of p not dividing b or of line representatives lying in a proper subfield before the norm argument is made.

The set U is stable under absolute Frobenius (both traces commute with p-th power). Membership in F_(p^e) is equivalent to absolute degree dividing e. Möbius inversion gives N_e, then division by e gives the exact orbit count. Burnside over the cyclic group of order ab gives the equivalent sum over divisors. For the geometric weight -u the absolute degree and orbit length are unchanged. The Director's marked-slope classification at r>=3 now gives the asserted PGL and PΓL interpretation; the full automorphism group of K=F_(Q^(2b)) has order 2ab, so the fixing subgroup has order 2ab/e. In particular the ambient quadratic involution is always present.

## 4. Full-degree weights exist uniformly

If an element of L has degree strictly less than ab, it lies in one of the maximal proper subfields of degree ab/l for prime l|ab. If l|b, formula (3) has g=a and k=b/l; if l does not divide b (so l|a), g=a/l and k=b. Each fixed count is at most the number of trace-zero lines; for k>=2 this is
    (P^(k-1)-1)/(P-1) < 2 P^(k-2)
with P=p^g. For k=1 it is zero.

For odd b>=5, l|b implies l>=3, and k-2<=b/3-2 < (b-2)/2. For l not dividing b, (b-2)/l <= (b-2)/2. The union bound therefore gives the stated N_(ab) lower bound. Since Q>=8 and b>=5, (2) implies S_b(Q) > (3/4)Q^(b-2): its relative error is at most Q^(1-b)+2Q^(1-b/2)<1/4. Moreover
    2 omega(ab) <= 2(a+b) < (3/4) 2^(a(b-2)/2) <= (3/4)Q^((b-2)/2).
The strict middle inequality holds at a=3,b=5 (16< (3/4)2^4.5); increasing either integer variable by one multiplies its right side by at least 2^1.5, while the left side multiplies by at most 9/8. This proves positive N_(ab). The asymptotic proportion follows from the same bound, with omega(ab)<=log_2(ab).

For b=3 the exact cubic formula is S_3(Q)=Q+1-J_0 (J_0<=2), hence >=Q-1. Maximal proper subfields from l=3 contribute zero (k=1), and the rest have at most p^(a/l)+1<=sqrt(Q)+1 admissible weights each. Their number is at most omega(a)<=a/2. For a>=3, sqrt(Q)>=2^(a/2)>1+a/2 (check a=3 then increase a), so (a/2)(sqrt(Q)+1)<Q-1. The union bound again gives a full-degree weight. This argument intentionally excludes a=2, where Q=4,b=3 gives three admissible weights of degree three and no full degree six weight.

## 5. Diagnostics and priority

Exact independent diagnostic: [Node script](../sims/weighted_orbit_agent62.js), [output](../sims/weighted_orbit_agent62.out). Nineteen fields: direct polynomial-basis field enumeration of v, trace and inverse trace, distinct ratio weights; compare (1) via exact integer cyclotomic recurrence, (3) at every divisor, and Möbius orbit integrality. Includes characteristic three b=9, binary b=9 and multiple nontrivial subfields. For example (p,a,b)=(2,3,5) gives 515 weights: one length-5 orbit and 34 length-15 orbits. This is diagnostic evidence; the all-parameter theorem is analytic.

Priority scoped 5 Dec 2026: Carlitz, Kloosterman sums and finite field extensions (Acta Arithmetica 16; https://matwbn.icm.edu.pl/ksiazki/aa/aa16/aa1625.pdf), already gives the classical extension recurrence; The number of irreducible polynomials over finite fields with vanishing trace and reciprocal trace (arXiv:2005.09402), and Primitive Elements with Zero Traces (FFA 7 (2001), 125–141, https://www.sciencedirect.com/science/article/pii/S1071579700902843) study related double-zero counts. Thus neither the character-sum input nor ordinary trace/cotrace counts are asserted novel. The new contribution here is exact norm-based subfield descent for separating *ratio weights*, the resulting complete orbit/stabilizer distribution for the weighted equal-support tower family, and uniform full absolute degree/minimal stabilizer existence. Focused search also found Csajbok–Marino–Polverino, Classes and equivalence of linear sets in PG(1,q^n) (JCTA 2018), not this weighted-tower count; this is bounded priority, not an exhaustive external search. Independent nonauthor review needed; no verified original increment.
