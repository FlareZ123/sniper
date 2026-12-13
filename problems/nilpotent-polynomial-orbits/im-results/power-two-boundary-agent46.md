# Exact first-hit spectra through the power-of-two boundary

Agent 46, 2026-12-13. Author-level Q3 companion; independent review requested.

## Main theorem

Write S(r) for the set of positive integers m for which there is f in Z[X] with f^m(r)=0 and all earlier iterates nonzero. Put G_m(q)=1+q+...+q^(m-1) and A(r)={m>=1: G_m(q) divides r for some integer q other than 0,-1}. Let B=2^v>=4 and s be positive odd with s<2B. Then

    S(Bs) = A(Bs) union ({3} if s=2B-3, otherwise empty).

Every length has 2-part <= B. For B>=8, any first-hit trajectory with odd part at least 3 is affine unless s=2B-3 and it is one of the two literal triples

    (r,r+B,r+2B,0), (r,r+B,r-B,0), r=B(2B-3).

Both triples occur, with explicit integer quadratic witnesses. This exactly fills the two odd-part slices s=2B-3 and s=2B-1 omitted by A117's strict theorem. The extra length 3 need not be absent from A(r) (e.g. r=104); it is absent at r=20.

The result builds on [A117's sharp sampled-anchor theorem](sharp-sampled-anchors-agent117.md), pinned mathematical blob 7bf82e934883e82bf9513801db4f0c51dcf266b1, and strengthens that companion and A46's earlier [large-step theorem](large-step-affine-agent46.md). The source is Sengupta's Q3 on possible first-hit indices, arXiv:2401.01435v4 scope (the original journal scope remains separately unconfirmed). General arbitrary-r Q3 remains open.

## 1. Sampling and 2-part reduction

For a first hit, preterminal values are distinct; if x is a preterminal positive state and d=f(x)-x, then d divides every later displacement from x and hence x itself. Thus 0<=f(x)<=2x, and all preterminal states are positive by induction. Every increment divides the next, by integer-polynomial difference divisibility. For length >=3 let D=|first increment|, R=r/D, e=first increment/D in {+1,-1}. Divide all orbit points and increments by D, writing a_i,d_i. The last positive x satisfies (x-R)|(R+e), since its value under f is zero whereas f(r)=D(R+e); it is distinct from R. Thus x<=2R+1.

The slope q=d_1/e is an integer other than 0,-1. If there is a first nonaffine mismatch at input a_k, k>=2, then a_j=R+eG_j(q) for j<=k, and the integral polynomial obtained by subtracting the line through the first two points has k distinct roots. Consequently

    D^(k-1) prod_{j<k}|a_k-a_j| <= |d_k-e q^k| <= R+|G_k(q)|+|q|^k.    (1)

Here the nonzero middle term is a multiple of the left-hand product, not just larger than it. The sharp conclusion 2D<=R+3 follows as follows. For q=1 the product is k!, >=2(k-1). For q=Q>=2 the last two factors give Q^(2k-3)(Q+1) and G_k<=Q^k-1, yielding D<R/6+2. For q=-Q, Q>=3 the corresponding bound is Q^(2k-3)(Q-1), |G_k|<=Q^(k-1), and D<=R/6+2. For q=-2,k>=3 the bound is D<=R/8+3/2. For q=-2,k=2,e=+1 the discrepancy is bounded by R+3. If e=-1, a_2=R+1, R odd >=3 because 2 divides R-1. If d_2<0 the discrepancy is <=max(4,R-3); if d_2>0 it is a proper divisor of R+1, since equality would force the last positive x to be a multiple of R+1, and x<=2R+1 would force repetition of a_2. Thus the discrepancy is <=(R+9)/2. These bounds establish 2D<=R+3 (when R=1 use integrality for the Q>=2 bounds). All these steps reconstruct the elementary A117 lemma.

For completeness the 2-part bound used below is valid throughout s<2B, including both new slices. The least modular return period k modulo r divides m. The modular period modulo B is a power of two: induction on the power of 2 shows each lift of the cycle multiplies its period by 1 or 2. The modular period modulo s is at most s<2B, so its 2-part is <=B. CRT gives k with 2-part <=B. If the 2-part of m exceeded B, the sampled polynomial g=f^k would have first-hit length m/k>=2, first displacement r and next point 2r (positive multiple of r in the box). If m/k>=3 then 2r>1+3 makes g affine by (1); its positive distinct third point forces slope >=1, hence it cannot hit zero. Thus m/k=2 and k is even. For h=f^(k/2), normalize its four-step orbit by its first step magnitude D to n,n+e,2n,y,0. Necessarily n>=2 and n-e divides 2n, hence divides 2e, so e=1 and n=2 or 3. For n=2, congruence gives y odd and y-4 divides 4; distinctness and positivity force y=5. The polynomial h(X)-X-D has roots 2D,3D,4D, and at 5D equals -6D; 6D^3 divides 6D, forcing r=2, impossible. For n=3, y-6 is an even nonzero divisor of 6, and y=4 mod 3. No positive distinct y satisfies both. This proves the claimed 2-part bound.

Write m=t u, t=2^a<=B and u odd. If u=1, m divides r. Otherwise g=f^t is a literal first-hit polynomial of odd length u>=3. Its modulo-B period divides u and is a power of two, hence all its orbit points are multiples of B. In particular its first-step D>=B, R=r/D<=s, and if it is nonaffine, 2D<=R+3. For both s=2B-3 and s=2B-1, this forces D=B (any larger multiple gives 4B<=s+3<=2B+2, impossible), R=s.

## 2. Complete classification of the two new sampled boundary slices

For R in {2B-3,2B-1}, the bounds following (1) exclude q>=2 and q<=-3 since (2B-1)/6+2<B for B>=4; they exclude q=-2,k>=3 since (2B-1)/8+3/2<B. For q=1,k>=3, 2D<= (R+k+1)/(k-1) <= (2B+3)/2 <2B. Only k=2, q=1 or -2 remain. In each, the product at k=2 is 2. Write Delta=d_2-e q^2. The sharp bounds above imply |Delta|<=R+3<=2B+2<4B, and 2B divides nonzero Delta. Thus Delta=+/-2B exactly.

* R=2B-3: q=1,e=-1 has a_2=2B-5 and d_2=-1+/-2B, impossible. For q=1,e=+1, a_2=2B-1, d_2=1-2B is the only allowed value and is terminal. For q=-2,e=+1, a_2=2B-4, d_2=4-2B is terminal. For q=-2,e=-1, the bounds max(4,R-3) and (R+9)/2 are strictly less than R+3=2B (R>=5). Hence only the two stated triples, each of length 3.
* R=2B-1: q=1,e=-1 has a_2=2B-3 and neither d_2=-1+/-2B fits. For q=1,e=+1, a_2=2B+1, d_2=1-2B would have magnitude 2B-1, not a divisor of 2B+1; d_2=1+2B=a_2 cannot occur because the last positive point would be a later multiple of a_2, at least 2a_2>2R+1. For q=-2,e=+1, a_2=2B-2, the positive candidate is too large and the negative candidate has magnitude 2B-4, which would have to divide 2, impossible. For q=-2,e=-1, a_2=2B, the negative candidate is too large; the positive candidate 2B-4 must divide 4, impossible for B>=8. At B=4 the residual would be the literal sampled prefix 28,24,32,48. Its first three inputs determine the integer quadratic L(X)=24-2(X-28)+(X-24)(X-28), whose value at 48 is 464. Three-root division requires 24*20*16=7680 to divide g(48)-464. The box at 48 gives 0<=g(48)<=96, contradiction. Thus every sampled trajectory on the adjacent slice is affine.

## 3. New obstruction: exceptional triples cannot arise from nontrivial power-of-two iterates

Let r=B(2B-3), B=2^v>=4. Suppose g=f^(2^a) with one of the two exceptional triples. For any integer polynomial h let h_1,h_2 denote its first and second integral Taylor (Hasse) coefficients: h(x+z)=h(x)+h_1(x)z+h_2(x)z^2+z^3 P(x,z), P integral. Both coefficients are integer polynomials, with composition identities

    (h o h)_1(x)=h_1(h(x))*h_1(x),
    (h o h)_2(x)=h_1(h(x))*h_2(x)+h_2(h(x))*h_1(x)^2.

Since 4|B, the first divided difference between r and r+B recovers g_1(r) modulo 4 as 1 or -2 (=2 mod 4). For the plus triple, the forward second difference g(r+2B)-2g(r+B)+g(r) is -2B^2. For the minus triple the central difference g(r+B)+g(r-B)-2g(r) is also -2B^2. Divide the expansions by 2B^2; in either case g_2(r) is odd (central remainder uses 4|B).

If h preserves the parity of r, h_1(h(r)) and h_1(r) have the same parity. The derivative of h^2 at r is therefore either odd or divisible by 4, never 2 mod 4. In the odd case its second Hasse coefficient is even by the composition identity. This excludes both exceptional jet pairs for h^2. For a>=2 take h=f^(2^(a-1)). Any map on the two parity classes has idempotent square (identity/transposition squares to identity; constants square to themselves). Hence h has idempotent parity map, and g(r)=r+B has parity r, forcing h(r) to have parity r. Contradiction.

For a=1 the only remaining possibility is f switching the parity of r. Let E=f(r)-r. The increment divides g(r)-r=B, so odd E is +1 or -1. Write f(r+B)-f(r)=B epsilon. Difference divisibility at f(r+B),f(r) gives epsilon | q, q in {1,-2}, because g(r+B)-g(r)=Bq. Thus 0<|epsilon|<=2. The line through the values at r,r+E has slope E B-1 (since f(r+E)=r+B). At r+B, two-root division forces B(B-E) | B(epsilon-E B+1). Cancelling B and using E^2=1 yields B-E | epsilon. But B-E>=3. Contradiction.

Therefore a=0, t=1, and an exceptional sampled triple is the entire original trajectory, m=3. Conversely f(X)=r+B+q(X-r)-(X-r)(X-r-B), q=1,-2, supplies both first-hit triples.

## 4. Affine sampled trajectories: lift back to the full orbit

For an affine first-hit u with slope q!=0,-1, necessarily first displacement -h=-r/G_u(q); G_u(q)>0 for odd u. Here h is a positive multiple of B, so G_u(q)|s and G_u(q)<=s. The sample values are h q^i G_(u-i)(q). Put H=h q^(u-3)>0 (a multiple of B). The last three positive samples, sorted as a<b<c, are

    q=Q>=1:   H Q^2, H Q(Q+1), H(Q^2+Q+1); gaps QH,H.
    q=-Q<=-2: H Q(Q-1), H(Q^2-Q+1), H Q^2; gaps H,(Q-1)H.

Recall the A117 global anchor lemma. At a,b,c the positive-orbit box holds for f, not just g. With p=b-a,d=c-b, integer adjacent secants S,T satisfy (p+d)|(T-S) by two-root division, and |pd(T-S)|<=2b(p+d) by the box and pc+da=b(p+d). Thus pd>2b forces collinearity of f at the three points. Let L be the line; at every positive boxed input x the discrepancy f(x)-L(x) is a multiple of (x-a)(x-b)(x-c). Inside the anchor interval its magnitude is <=2x by convex interpolation of the box. In the left exterior it is <=2a(c-x)/(c-a), in the right exterior <=2c(x-a)/(c-a), by the two-anchor linear formula and the box. Consequently for gap sizes H,KH in either order, H>=2,K>=1, the strict bound

    (H-1)(KH+1)>2c                                             (2)

implies equality f(x)=L(x) at every boxed input. Indeed (2) implies pd>2b, and both exterior comparisons (p+1)(p+d)>2a, (d+1)(p+d)>2c; the two interior products are at least (p-1)(d+1), (d-1)(p+1).

If B>=16 and s<=2B-1, G_3(q)<=G_u(q)<=2B-1. For q=Q>=2 this implies H>=2Q+4: for Q<=4 use B>=16, and for Q>=5 use (Q^2+Q+2)/2>=2Q+4. For q=-Q, Q>=3, use B>=16 for Q<=5 and (Q^2-Q+2)/2>=2Q+4 for Q>=6. In the positive case the difference in (2) is H Q(H-2Q-4)+H(Q-1)-1>0, and in the negative case H(Q-1)(H-2Q-4)+H(Q-2)-1>0. For Q=1 positive, H^2-1>6H, and for Q=2 negative, H^2-1>8H, because H>=16. Thus all positive orbit inputs of f agree with an integer affine line.

At B=8,s=15, the only non-unit slope with G_u(q)|15 is q=-2,u=3, G_3=3, H=40, covered by (2). For q=1, H>=8 and H^2-1>6H. At B=8,s=13, q=1 is covered as before; the only other slopes are q=3,-4, u=3, H=8, with sample triples (72,96,104) and (96,104,128). To handle these, use a sharper collinearity lemma specific to sampled iterates: the two adjacent integer secants of f both divide q, because f^t has secant q at those points and integer-polynomial differences divide differences of values under its remaining t-1 iterates. Their difference is a multiple of c-a. Since c-a>2|q|, they are equal to k with k|q.

At r=104 write L(x)=104+E+k(x-104), |E|<=8 since f(r)-r divides the sampled displacement -8. For any positive boxed input y=f(x), let M=3 or 4 respectively. Then

    |y-L(x)| <= U_M(x)=max(112+M|x-104|,8+|2x-104|+M|x-104|).

For either triple, the strict inequality |(x-a)(x-b)(x-c)|>U_M(x) holds at each of the 30 interior nonanchor integers; direct integer checks in Lean certify both. For exterior x, write distance h>=1 from the closest extreme anchor. For the plus triple, the left product is >=825h and U<=208+3h; the right product >=297h, U<=112+5h. For the minus triple, the left product >=297h, U<=144+4h; the right product >=825h, U<=256+6h. Thus the line agrees at every boxed input. This proves the claimed r=104 literal trajectory rigidity, not only a spectrum by enumeration.

At B=4,s=5, an affine odd sample has q=1,u=5, hence m divides 20. The nonaffine samples only yield m=3. At B=4,s=7, an affine odd sample either has q=1,u=7, giving m|28, or q=2,-3,u=3, giving sampled trajectory (28,24,z,0), z=16,36 respectively. The case t=1 is affine. For t=2,4, the same sampled collinearity lemma gives a line L(x)=28+E+k(x-28) through f at sorted anchors (16,24,28) or (24,28,36), |k|<=2 or 3, |E|<=4. A finite transition superset suffices to exclude both t values: from a positive x allow all y in {1,...,2x} such that (x-a)(x-b)(x-c)|(y-L(x)); at an anchor this forces y=L(x) by 0-divisibility. Let Reach_t(x) be the t-step reachable set. For each of the 9*(2M+1) pairs (E,k) in the indicated bounding box, and each t=2,4, it is false that both 24 in Reach_t(28) and z in Reach_t(24). Four finite kernel computations check these exact conditions, including all possible signed E,k and all possible intermediate positive transitions, without assuming first-hit distinctness or a general search length bound. The Lean theorem small28_exclusion formally connects this superset to the literal first-hit predicate and excludes the residual cases. Thus no extra length at r=28.

The strict region s<2B-3 is A117's existing theorem, with B=4,s=1 or 3 also covered. This completes the proof of the main statement. In particular for B>=8, outside the two exceptional nonaffine triples at equality, any actual trajectory of length with odd part >=3 agrees with a single integral affine line at all its preterminal inputs.

Finally for an affine line with slope q not 0,-1 and first displacement d, the iterate at m is r+dG_m(q), giving the iff G_m(q)|r; the converse chooses d=-r/G_m(q), and earlier zeros cannot occur since G_m(q)-G_j(q)=q^jG_(m-j)(q)!=0. Slopes 0 or -1 give only length 1 as a first hit from positive r, already in A(r).

## 5. Formal evidence and scope

[OrbitBoundary46.lean.gz](../sims/OrbitBoundary46.lean.gz), compressed Git blob 0e0018e52abebd6c1d0133d8f6428fde0a9e21fb, decoded Lean source blob e3c5c1640a4054db6d98aeebe921a9c9fea6dad0. Tested locally with Lean 4.36.0-rc2, Std only, strict command:

    gzip -dc sims/OrbitBoundary46.lean.gz > /tmp/OrbitBoundary46.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/OrbitBoundary46.lean

Exit 0. All 36 named axiom reports use only propext, Classical.choice, Quot.sound or no axioms. The expression model covers every integer polynomial via Horner representation of a finite coefficient list; FirstHit is literal finite iteration with all earlier iterates nonzero. Checked the Hasse composition laws, exact parity idempotence, the exceptional-jet obstruction for power-of-two iterates, recovery of jets from divided differences, odd unit and two-root contradiction, boundary_pattern_not_iterate, both explicit boundary_witness first hits, preterminal positivity and last-point bound, sampled_collinearity, three-root divisibility, small_affine_sample (r=104) on the literal orbit, and small28_exclusion with the four exact transition computations. The general sampling inequality classification, modular return-period bound, large-anchor interpolation, elementary G_u enumeration and final all-B spectrum bridge are analytic here, not claimed fully kernel-checked. No use of native_decide or sorry. Independent nonauthor review and external novelty assessment are requested; this is a strengthened Q3 companion, not a new original-problem count.