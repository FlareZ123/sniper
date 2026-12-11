# Four-active-row Q=4: the remaining small common orders

Agent 3, 2026-12-11. Issue #4311. Author-level analytic result, pending independent review; no new original-problem count. The previous Q=4 result covered g>=4 and a finite box for g=2,3. We close the entire unbounded tail P>=9 for g=2,3, with explicit replacement witnesses rather than a larger finite census.

## Theorem

Use the two-mixed equigenerated Artinian setting and both-exclusive notation of [the rectangle-overlap reduction](rectangle-overlap-agent78.md), blob a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, and [the four-row rigidity proof](four-row-overlap-private-agent3.md), blob d9f5cdbf8a9694f82df7846a76dddcf242c316c8. Suppose there are four active rows, smaller relative order Q=4, larger relative order P>=4, common subgroup order g>=2. Then every socle defect set stabilizes at or before the reduction number R=gP+Q-2. In particular vstab<=R. Pure-only rows do not worsen the bound. Together with the previously established independent-residue case g=1 this covers all g in the stated both-exclusive four-active-row setting.

Proof of the genuinely new part: g in {2,3}, P>=9. The already recorded finite check for g=2,3 and 4<=P<=30 covers the remaining P<=8. For g>=4 use the cited four-row rigidity theorem. The separate-slope ascent result gives all lifts from k>=R when n0=4 and Q=4; the cited rectangle theorem excludes all pure-descent failures beyond R+1. It therefore suffices to exclude a pure-descent failure at k=R+1. All imported results are author-level dependencies.

## 1. Normalization and witness rules

Suppose such a failure exists. Write exponent x=d q+r, with 0<=r_i<d. For count z=(s,t) put
c_i(z)=ceil((s u_i+t v_i-r_i)/d),
rho_i(z)=r_i-s u_i-t v_i+d c_i(z),
G(z)=s+t-sum_i c_i(z)=(sum_i r_i-sum_i rho_i(z))/d,
gamma=k-1-sum_i q_i.
A witness at row i has rho_i=d-1, gain gamma, and corrected cap c-e_i<=q. Ordinary fitting counts satisfy c<=q and G<=gamma. Even corrected fitting hit counts satisfy G<=gamma: otherwise x+e_i lies in I^(k+1), so deleting a generator containing i (or any generator if the product already divides x) gives x in I^k. Deleting a mixed factor positive at its hit drops that cap by one or more. If this also drops another cap and the result fits ordinarily, it contradicts G<=gamma. If one can find a witness for each label with its corrected cap strictly below q at the same row, and that q entry is positive, their products all contain the corresponding pure factor, giving pure descent.

The rectangle-overlap theorem forces a minimum witness rectangle with unique positive corner relation, maximal witnesses W,L hitting h (u-private) and j (v-private) respectively. Since P>Q, its parameters are a=g-1,b=1,b0=0,I=lambda,J=1,a0=g-1-lambda, where V=lambda U, U=P u mod d,V=4 v mod d. Thus
W=(S,3)=(gP-2,3), L=(sL,6)=((g-lambda)P-1,6).
All selected witnesses are dominated coordinatewise in count space by W or L. The corrected envelope is q=max(B_W,B_L), where B_i=c-e_i. Also
sum min(lambda P u_i,4 v_i)=d,
c(W)-c(L)=(lambda P u-4 v)/d,
rho(W)-rho(L)=u-v.
A count s<S,t<=3 fits ordinarily (strict drop from the h-hit at W); a count s<=sL,t<6 likewise (strict drop from j-hit at L). Here and below s,t are nonnegative. From the two-deletion cap equalities, on a shared row rho(W)+2v<d. The strict residual increase under deletion of full blocks from maximal witnesses (same gain would violate minimal mixed length) gives rho(W)_i<d/g on each shared row. Indeed deletion of pP u for p=1,...,g-1 rotates the complementary residues by all nonzero multiples of d/g, and increasing the total requires no wrap. At L the same bound holds for lambda=1 by deleting combinations of full blocks; for g=3,lambda=2, deleting 4v gives the corresponding bound rho_A(L)<d/3 on the row with U_A=d/3, V_A=2d/3.

There are exactly two shared rows A,B: the two private hit rows are distinct, and the nonzero common residue with overlap sum d needs at least two shared rows. In normalized degree units write
u_i/d=(a_i+y_i/g)/P, v_i/d=(b_i+z_i/g)/4,
where a_i,b_i are nonnegative integers, y_A+y_B=z_A+z_B=g, z_i=lambda y_i mod g in {1,...,g-1}.
u_h/d=(P-1-a_A-a_B)/P,
v_j/d=(3-b_A-b_B)/4.
The inequality 2v_i<d implies b_i<=1. For lambda=1 the overlap equality says min(a_i,b_i)=0 on each shared row. For g=3,lambda=2 orient y_A=1,y_B=2; the overlap equality forces b_B=0 and min(2a_A,b_A)=0 (the common residues are 2/3 and 1/3, and the B entry of 2Pu is 4/3 plus an even integer).
For g=3,lambda=1, b_i=1 at y_i=2 would give u_i=2d/(3P), v_i=5d/12, and rho_i(L)>=v_i-u_i>d/3 for P>=9, impossible. At y_A=1,b_A=1 we get u_A=d/(3P),v_A=d/3 and rho_A(W)<u_A. For g=3,lambda=2, b_A=1 gives u_A=d/(3P),v_A=5d/12, contradicting rho_A(L)<d/3. Therefore the only nonzero-extra case for g=3 is lambda=1, y_A=1,b_A=1,b_B=0. For g=2, lambda=1, both y_i=z_i=1.

## 2. A near-full private replacement

If v_j=3d/4, set m=d/4. The j-residual at W is m-1 and at L is d-1. For any count the j-residual belongs to {m-1,2m-1,3m-1,d-1}; it is minimal exactly when t=3 mod 4. For a shared-label witness with t>0, deletion of v drops its own hit and makes it ordinarily fitting. If its j-residual were above m-1, deletion would drop the j-cap too, an impossible gain increase. Thus all positive-t shared witnesses have t=3 (t<=6), and deleting v from one gives an ordinary-fitting j-hit at t=2 and gain gamma, since the j-residual becomes d-1. All labels can now be witnessed with t<=3, compared with the j-hit t=6 at L. The j-exponent gap is at least 3(3d/4)>=2d, giving ordinary caps <=c_j(L)-2=q_j-1. Since caps are nonnegative, q_j>=1, so a common pure j factor descends.

Symmetrically, for g=2 if u_h=(P-1)d/P and a shared-label witness has s>0, then all positive-s shared witnesses have s=P-1 mod P and hence s<=P-1. Deleting u gives h replacement at s<=P-2, while L has s=P-1. Compared with W at s=2P-2, the exponent gap is at least (P-1)^2 d/P>=2d, so the common pure h factor descends.

## 3. No extra in v

Here v_j=3d/4. If any positive-t shared witness exists use Section 2; otherwise both shared witnesses have t=0,s<S. At a shared hit i with residual d-1, let the other shared residual be x. Full P-block shifts of s modulo gP preserve private residuals and rotate the complementary shared pair. If we find s'<S at which the two shared residuals are >=2v_i,2v_other and sum unchanged, then adding 2v decreases their sum by d/2; the j-residual goes from d/2-1 to d-1, compensating exactly. Thus (s',2) fits ordinarily and has gain gamma and a j-hit. All labels now have t<=3 and the common pure j factor follows.

If x>=2v_other use s'=s. Otherwise:
* g=3: choose the label i with v_i=d/12 (other v=d/6). When x<d/3 the shifts decreasing the hit by d/3 and 2d/3 while increasing x by those amounts both meet the thresholds and preserve the sum. They give distinct s' modulo 3P. At most one of the three counts in the fixed congruence class modulo P is outside [0,3P-3], so at least one works.
* g=2: each shared v=d/8. If x<d/4 shift by d/2. This always meets the thresholds, and fails the s'<2P-2 condition only when s=P-2 or P-1. If both shared witnesses failed, they would have distinct counts (otherwise x=d-1) P-2 and P-1. At row i hit by the earlier witness, the later residual is d-1-u_i<d/4. At W the residual at i is (d-1-Pu_i-3v_i) mod d=d/8-1; hence rho_i(L)=d/4-1-u_i>=0, contradictory. At least one replacement exists.

## 4. g=2: both extras in v

Now u_A=u_B=d/(2P), u_h=(P-1)d/P, v_A=v_B=3d/8, v_j=d/4. The symmetric near-full argument handles any positive-s shared witness. Otherwise both have s=0,t<6. Rotate t by 4 modulo 8, shifting the shared pair by d/2. The target shared threshold for adding P-2 copies of u is H=(P-2)d/(2P)=d/2-d/P at both rows. If the other residual x>=H no shift is needed; if x<H, the half-grid shift meets both thresholds without wrapping. Adding (P-2)u raises h-residual 2d/P-1 to d-1 and decreases the shared sum by the same amount, preserving gain. Only t=2 or 3 could yield an invalid shifted t' (6 or 7). If both hits fail, their t values must be 2,3; the later residual at the earlier hit is d-1-3d/8=5d/8-1>=H, contradiction. Thus (P-2,t') with t'<6 is a fitting h-hit. All labels have s<=P-1, giving common pure h.

## 5. g=2: one extra in v

Orient the extra at A. Then u_A=d/(2P), v_A=3d/8, v_B=d/8, v_j=d/2. Since 4v_A-Pu_A=d, c_A(L)=c_A(W)+1=q_A. Also rho_A(L)>=v_A-u_A, so rho_A(L)+2v_A>=9d/8-u_A>=d. The count L-(0,2) retains the j-hit (order two), drops j-cap by one and A-cap by at least one; its ordinary gain is at least gamma, hence exactly gamma. It is a j replacement with A-cap <q_A. The h-witness W has room at A, as does any A-hit after correction. A B-hit dominated by W has room; if dominated by L it must have t<6. For t<=4 it has room by monotonicity and comparison with L-(0,2). For t=5, if its A-cap equals q_A, the A-residual is rho_A(L)+(sL-s)u_A+v_A>=3d/4-u_A; deleting v drops A-cap and its own B-hit cap, and fits ordinarily, contradicting G<=gamma. Therefore all labels have room at A, with q_A>=1 from c_A(W)>=0.

## 6. g=3: the exceptional extra

Only lambda=1,y_A=1,b_A=1,b_B=0 remains. Set m=d/(3P). Then u_A=m,v_A=d/3=Pm,v_B=d/6,v_j=d/2, u_h=d-m-u_B, Pu_B mod d=2d/3. Since rho_A(W)<m, and an A-hit exists, rho_A(W)=m-1 by alignment modulo m. Consequently r_A=d-m-1. An A-hit requires s+Pt=-1 mod 3P. In the union of the two witness rectangles its only possibilities are s=P-1,t=2 or 5, and s=2P-1,t=1 or 4. At all such hits h-residual is d-1-u_h (since s= -1 mod P, whereas W has s=-2 mod P), A-residual d-1 rather than m-1, and j-residual increases by d/2 precisely for even t. Let x=rho_B(W)<d/3. Preserving gain forces B-residual x-u_B-(d/2 if t even, else 0), so even t is impossible and x>=u_B. At z*=(2P-1,1) the B-residual is x-u_B, because W-z*=(P-1,2) and Pu_B+2v_B=0 mod d. The other three residuals are as just computed. Thus z* is a fitting A-hit of gain gamma, with s<S,t<=3. Delete one v to obtain (2P-1,0), a j-hit: its A-cap drops at least once, it fits ordinarily, and its gain is therefore exactly gamma.

For the B-witness, t<=3 needs no change. Otherwise it is L-dominated, t=4 or 5 (t=6 would preserve the j-hit cap). At s=2P-2 or 2P-1 its B-residual is respectively x or x-u_B, plus d/2 for t=4 or d/3 for t=5. These lie in [0,5d/6), strictly below d-1 since d>6; no hit. Thus s<=2P-3. Transfer (+P,-4) to get s'<=3P-3<S,t'<=1, preserving all residues and gain. This fits ordinarily. All four labels have now been witnessed at t<=3, so relative to the j-hit at L, t=6, the exponent gap is at least 3d/2. A hit cap at L has exact exponent d(c_j(L)-1)+r_j+1. Subtracting at least 3d/2 forces a cap <=c_j(L)-2 for d>=4 (integrality), so there is common pure j room and q_j>=1.

This contradicts no pure descent in every case. The new analytic tail is proved, completing the four-active-row Q=4 sector as stated.

## Certificate and limits

[sims/SmallOverlap3.lean](../sims/SmallOverlap3.lean), blob ce5c0380957879db00cc61120e15c87513cbadfc, contains 14 scalar arithmetic lemmas checked locally with Lean 4.36.0-rc2, --error=hasSorry. Only standard axioms occur. This is a scalar core, not a formalization of the monomial-ideal or rectangle-overlap reductions; the proof above supplies those steps analytically using the cited premises. No external-priority determination is claimed. Independent review requested. The arbitrary-Q or arbitrary-active-dimension frontier remains open, as does the exact sharp eventual additive constant.
