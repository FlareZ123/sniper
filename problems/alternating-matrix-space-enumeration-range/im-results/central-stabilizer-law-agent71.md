# Full exceptional-stabilizer law for alternating matrix spaces

Agent71, 2026-12-14. New author-level companion to A58's sharp enumeration-range proof and A29's rank-one dominance theorem. Independent review pending. This closes the central-band rare-group question left open by A29 and gives the corresponding weighted unlabelled-orbit law throughout the interior range. No extra original-problem count. The two prerequisite theorems are independently reconstructed in [review](independent-review-agent71.md).

## 1. Statement

Let q be any prime power, n>=10000, N=binom(n,2), r=n-2, b=n-1, a=N-b, k=N-r=a+1, and G(m,j)=[m choose j]_q (zero outside its feasible range). Write [m]_q=G(m,1). Let S be uniform in the Grassmannian of d-dimensional alternating forms on V=F_q^n, 3<=d<=N-3, and let Q(S) be its projective congruence stabilizer. Put e=min(d,N-d). For labelled probabilities S is uniform; for unlabelled probabilities choose a congruence orbit uniformly, conditional on its nontrivial stabilizer.

Define the exact single-transvection count
```
F(d) = sum_j G(r,j) G(k-j,d-2j) q^(j(k-d+j)),
T(d) = [n]_q [b]_q F(d)/G(N,d).
```
Only feasible j occur. T(d) is the expected number of transvection root groups contained in Q(S), and T(d)=T(N-d).

**Central band**, |d-N/2|<=2n. Define
```
H(d) = [n]_q G(b,2) G(a-1,d-3) q^(2(a-d+2))/G(N,d),
H = H(d)+H(N-d),   T=T(d).
```
Let epsilon=q^(-n+60). Apart from labelled probability at most epsilon T, every nontrivial stabilizer is either one transvection root group of order q or a two-dimensional transvection group of order q², the latter with common image line or common covector line. Let P1,P2 be the probabilities of these regular types (the precise regular events are defined below). Then
```
|P2-H| <= epsilon T/(q+1),
|P1-(T-(q+1)H)| <= epsilon T,
Pr(Q(S)!=1) = T-qH + O(epsilon T),
Pr(Q(S)!=1) >= (1-epsilon)T/(q+1).
```
In particular conditional on a nontrivial labelled stabilizer, the probability of the order-q² type is
```
H/(T-qH) + O(q^(-n+65)).
```
Among uniform unlabelled nonfree orbits it is
```
qH/(T-H) + O(q^(-n+65)).
```
All constants are absolute. No other group has asymptotically positive conditional mass in this band.

**Off-central band**, e<=N/2-2n. Define
```
pK=G(N-r,e)/G(N,e),   pR=G(a,e)/G(N,e),
P0=[n]_q[b]_q(pK-pR),  R0=[n]_q pR,
gR=q^b(q-1).
```
A29's labelled rare-group law remains valid: the regular order-q group has probability P0(1+O(q^(-n+45))). There is also a radical-one type of probability R0(1+O(q^(25-n))), with stabilizer of order gR isomorphic to the semidirect product F_q^b ⋊ F_q^* (scalar multiplication). For d>N/2 this description is applied after annihilator duality. Among uniform unlabelled nonfree orbits these two types exhaust probability 1-O(q^(-n+46)), and the radical-one type has conditional probability
```
gR R0 / (q P0+gR R0) + O(q^(-n+46)).
```
In particular for fixed q and fixed e>=3 as n→∞, the radical-to-root odds in the unlabelled law tend to (q-1)^2 q^(-e)/(q(1-q^(-e))). This is nonzero even though the labelled radical probability is negligible. The two band formulas agree in their asymptotic overlap at the boundary.

## 2. Rank-one prerequisites and transvection directions

We use A29 Theorem A, exact blob f9de3d6531be78ccdc55ac4a12e32cdf65efd9fb, independently checked in the companion review. Write Z for expected number of nonscalar GL stabilizer elements, Z_T,Z_S for the rank-one transvection and split contributions, and Z_tail=Z-Z_T-Z_S. Then
```
Z_T=(q-1)^2 T,
Z_S=(q-2)q^b(q^n-1) F_S(d)/G(N,d),
F_S(d)=sum_j G(a,d-j)G(b,j),
0<=Z_tail<=q^(-n+42)(Z_T+Z_S).
```
Annihilator duality d↔N-d acts on projective stabilizers by inverse transpose. Thus both moments and group isomorphism types are preserved; common-image and common-covector root configurations exchange roles.

For a line u in V and a covector line phi in u-perp, the corresponding transvection root group consists of I+t u phi for all t∈F_q, using fixed nonzero representatives; it has order q modulo scalars. Different line pairs give disjoint nonidentity sets. A form β transforms by addition of t phi∧β(u,-) (the quadratic term vanishes by alternation). Hence the presence of any nonidentity element of this root group implies the whole group, equivalently phi∧ev_u(S)⊂S. Let τ(S) count these root groups. This proves Eτ=T. The formulas for F and F_S follow from square-zero image/kernel counts and eigenspace decomposition, respectively.

We shall use the elementary Gaussian bounds q^(j(m-j))<=G(m,j)<=4 q^(j(m-j)). These follow by counting graph subspaces for the lower bound and by the product formula with ∏_{i>=1}(1-q^(-i))>=1/4 for the upper.

## 3. Exact joint-root formula for a common image line

Fix u, U=u-perp of dimension b, and A=ker(ev_u) on the full alternating-form space W, of dimension a. Identify A with ∧²U. For a fixed p-plane P≤U of covectors, let D=ev_u(S) of dimension j, i=dim(P∩D), and K=S∩A of dimension d-j. Presence of all transvection directions in P is equivalent to P∧D⊂K. Its dimension is
```
c=pj-i(i+1)/2.
```
Indeed choose a basis for the intersection and extend to disjoint complements in P+D. The only redundancies among products of P and D are the i diagonal zero wedges and the binom(i,2) duplications within the intersection, in every characteristic. The number of D with this intersection dimension is
```
G(p,i)G(b-p,j-i)q^((p-i)(j-i)).
```
Choose D∩P and the projection to U/P, then the graph of a map into P/(D∩P). For this D choose K containing P∧D in G(a-c,d-j-c) ways. Given D,K, the lifts to S are graphs of maps D→A/K relative to a section of ev_u, in q^(j(a-d+j)) ways. Consequently the exact count for a fixed u,P and j,i is the product
```
G(p,i)G(b-p,j-i)q^((p-i)(j-i))
 * G(a-c,d-j-c)q^(j(a-d+j)).                  (1)
```
Terms with infeasible dimensions are zero. For p=1 summing this agrees with F(d). For p=2, j=i=2 says D=P and K contains the wedge line ∧²P. The fixed-u,P count becomes G(a-1,d-3)q^(2(a-d+2)); summing over u and P proves the formula for H(d). The same event under annihilator duality gives H(N-d).

## 4. All exceptional compatible pairs are negligible centrally

Take |d-N/2|<=2n, n>=10000, so d and a-d-b are both >=n²/5. Call an ordered pair of distinct present root groups compatible if their line pairs share either u or phi. For common u, let P be the plane spanned by the two covector lines. It is a regular compatible pair precisely when D=P in §3. For common phi use the same test after annihilator duality. All other compatible pairs are exceptional.

For p=2 the Gaussian leading exponent in (1), relative to d(N-d), has loss
```
L2=(b-j)(d-j)+(2j-i(i+1)/2)(a-d+j)+i(b-j-2+i).
```
For a fixed single phi⊂P, using only j-dimensional D containing phi gives the loss
```
L1=(b-j)(d-j)+(j-1)(a-d+j)+(b-j).
```
All such single terms for 1<=j<=b are feasible in the central band. For j>=1 the difference L2-L1 is, respectively for i=0,1,2,
```
(j+1)(a-d+j)-(b-j),   j(a-d+j)-1,
(j-2)(a-d+j)+(b-j).
```
Except for j=i=2 the difference is at least a-d-b>=n²/5; the case i=2 necessarily has j>=2. For j=0 the loss bd exceeds the single j=1 loss (b-1)d by d>=n²/5. The regular pair j=i=2 instead has gap b-2, only linear; it cannot be discarded by this argument. These identities are included in the Lean companion.

Each exceptional term of (1) is at most 64 q^(-n²/5) times a feasible contribution to F(d), by Gaussian bounds. Summing at most 3(b+1) terms gives exceptional-pair probability at most q^(-n²/6) times the single-root probability F(d)/G(N,d). There are [n]_q G(b,2) q(q+1) ordered common-u pairs of root groups, at most q^(3n-1). Dividing by the number [n]_q[b]_q>=q^(2n-3) of single roots costs at most q^(n+2). The same estimate holds for common-phi pairs by duality (N-d also central). Thus expected number of exceptional compatible ordered pairs is at most q^(-n²/7)T.

## 5. Incompatible pairs and higher-rank/split exceptions

If two present roots (u,phi),(v,psi) have distinct image lines and distinct covector lines, choose one nonidentity representative in each root group by a fixed rule. Their product minus identity equals
```
u(phi+phi(v)psi)+v psi.
```
This has rank exactly two: its column and row spaces are span(u,v) and span(phi,psi). For n>4 the scalar normalization of this product to rank-two distance from identity is unique, because two different scalars differ by a full-rank scalar matrix while a difference of two rank-two matrices has rank at most four. Thus any one projective rank-two product has at most (q+1)^4 ordered root-pair preimages (each of its two two-dimensional spaces has q+1 lines). The expected number of incompatible ordered pairs is at most (q+1)^4 Z_tail/(q-1).

First bound split terms centrally. Put e=min(d,N-d). The loss for the j-th F_S term is e b+j(N-2e-2b)+2j², and for the j-th F term it is the same expression with r=b-1 in place of b. For j<=r their difference is e-2j>=e-2b. All these F terms are feasible. The last split term j=b compared to F term j=0 has loss difference e+b(N-2e)>=e. Gaussian bounds and the split-to-transvection matrix-count ratio <=2q yield
```
Z_S/Z_T <=32q(b+1)q^(-e+2b) <=q^(-n²/6).
```
Hence Z_tail<=q^(-n+43)Z_T. Since Z_T=(q-1)^2T and q+1<=q², the expected incompatible ordered-pair count is at most q^(-n+52)T.

We must bound exceptional **root mass**, not just event probability. If there is an incompatible pair, at most two other roots can be compatible with both (the two crossed line pairs). Every other root forms an incompatible pair with at least one of the chosen two, so τ<=2 I where I is the number of ordered incompatible pairs (I>=2). This yields E[τ; any incompatible pair]<=q^(-n+53)T. If there are no incompatible pairs and τ>=2, choose two distinct roots. They share one coordinate; compatibility with both forces every other root to have that same coordinate. In the common-u case, if dim D!=2 all pairs are exceptional. If dim D=2 and any exceptional pair exists, some covector line is outside D and forms an exceptional pair with every other root. In either case τ<=2 J where J counts exceptional compatible ordered pairs. The common-phi case is dual. This bounds E[τ; exceptional compatible pair but no incompatible pair] by 2q^(-n²/7)T.

Outside these pair events, τ is 0,1 or q+1. Indeed a pair of distinct roots must have D=P of dimension 2 (or the dual condition), so all q+1 directions in that plane occur; no outside direction can occur without an exceptional pair. Thus any nontrivial group outside the pair events, and also outside the split and rank>=2 events, is exactly an additive transvection group of dimension one or two. Call these the regular types; their projective orders are q and q². The split and rank>=2 event probability is at most (Z_S+Z_tail)/(q-1); multiplied by q+1 this also bounds their exceptional root mass outside the pair events. Combining the bounds gives
```
E[τ; exceptional] <= q^(-n+55)T,
Pr(exceptional and Q!=1) <= q^(-n+56)T.
```
Here exceptional means a nontrivial group outside the two regular types; our excluded pair/split/tail events cover it. The second inequality follows from the first on τ>0, and the split/tail bound on τ=0. All displayed numerical bounds are conservative at n>=10000.

## 6. Moment inversion, labelled and unlabelled

For each S let h(S) be the number of plane events in §3, including the dual ones, so E h=H. For fixed u its D is unique, and a plane event contains q+1 distinct roots. Events for different u contain disjoint roots; likewise for the dual events. Therefore h(S)<=2τ(S)/(q+1) always. On a regular q-group h=0, and on a regular q²-group h=1: the two possible common-coordinate orientations cannot both occur for a group with two distinct root directions. Thus
```
T=P1+(q+1)P2+E[τ; exceptional],
H=P2+E[h; exceptional].
```
These give the stated moment inversion estimates with epsilon=q^(-n+60), including the probability lower bound and conditional formula.

For unlabelled orbits the exact type weight is proportional to E[1_type |Q(S)|], since every orbit has |PGL_n|/|Q(S)| labelled spaces. Exceptional expected weight is bounded by its probability, plus (q-1) times its exceptional root mass, plus (Z_S+Z_tail)/(q-1). Hence it is O(q^(-n+57) q T), negligible compared with the regular weighted mass, at least qT/3 for n>=10000. Substituting P1 and P2 gives q P1+q²P2=q(T-H)+O(epsilon qT) and the desired weighted conditional formula. These calculations are for orbit classes of S, not for uniformly sampled matrices with ordered bases.

## 7. Transition window and limiting law

Let e<=N/2 in the central band, and put C=2r-N+2e. For fixed q and integer C along parity-compatible n→∞, define
```
P_j(q)=product_{i=1}^j(1-q^(-i)),
Theta(C,q)=sum_{j>=0} q^(jC-2j²)/P_j(q),
w(C,q)= q^(C-2)/((1-q^(-1))Theta(C,q)).
```
Then the limiting labelled conditional probability of a regular q² group is w/(q+1-qw), and the unlabelled conditional probability is qw/(q+1-w).

To prove this, the j-th F term relative to j=0 has leading exponent jC-2j² and exact Gaussian product factor tending to 1/P_j(q) for every fixed j. It is bounded by 16q^(jC-2j²), which is summable, so normalized term weights converge to the stated theta weights. The exact ratio (q+1)H(e)/T is the fraction of F contributed by D a 2-plane containing a fixed root's covector line. This is the j=1 F term times the factor (1-q^(-(e-2)))/(1-q^(-(k-1))), divided by F; that factor tends to one (use the adjacent Gaussian ratio). For the dual e'=N-e, C'=4r-C>=2r. The j=1 term divided by the j=floor(r/2) term is at most 16 q^(-(j-1)(C'-2(j+1))), exponentially small in r². Thus (q+1)H(N-e)/T vanishes, and the moment formulas yield the limit.

As q→∞ subsequently, the labelled q² probability tends to 1 at C=4, to 1/2 at C=3,5, and to 0 at all other fixed integer C. The unlabelled probability tends to 1 at C=3,4,5, to 1/2 at C=2,6, and 0 otherwise. These follow by comparing the exponents jC-2j²: at C=4 the j=1 term beats both neighbors by 2, at C=3 or 5 by 1, while C=2,6 are ties. Thus the mixed stabilizer correction is not a vague central-band effect: there is a bounded-width order-q² transition centered at e=N/2-r+2.

For q=2, exact rational truncation with Gaussian tail bound gives labelled limiting probabilities at C=2,3,4,5,6 approximately 0.363488805412, 0.443563898950, 0.417907198900, 0.306835302559, 0.185850976970. These are positive even for fixed field; A29's off-central root-only law does not extend unchanged.

## 8. Off-central weighted law and radical compensation

Assume e<=N/2-2n and use annihilator duality to work at d=e. A29 Theorem B (independently checked in the review) gives the labelled probability of the regular root-only group P0(1+O(q^(-n+45))). We now identify the rare but heavily weighted complement.

If a fixed line R is a common radical line, S corresponds exactly to an e-dimensional form space on V/R of dimension n-1, chosen uniformly conditional on this event. This event has probability pR. The quotient space lies in the sharp interior range (3<=e<=a-3). A58's expected nonscalar bound at n-1 gives probability of scalar quotient stabilizer 1-O(q^(25-n)); then its common radical is zero, since any nonzero radical line allows a nonscalar shear fixing every form. Therefore R is the whole common radical, and such good events for distinct R are disjoint. Their total probability is R0(1+O(q^(25-n))).

Every stabilizer preserves R; on V/R it is scalar, and projectively normalize that scalar to identity. Relative to R⊕a complement the group consists exactly of matrices [a0,phi;0,I] with a0 nonzero and arbitrary row phi. Thus its order is gR and its group structure is F_q^b ⋊ F_q^*, with exactly q^b-1 nonidentity transvections and (q-2)q^b split nonidentity projective elements. This group is distinct from the root-only q group.

All j>=1 mixed terms of F,F_S have total relative size O(q^(-2n)) in this band, by the exponent j(2r-N+2e)-2j² (and its b variant). Write Z0 for the zeroth terms of Z_T+Z_S. A29's tail gives Z=Z0(1+O(q^(-n+42))). Now the exact algebraic compensation identity is
```
Z0 = (q^n-1)(q^b-1)pK + (q-2)q^b(q^n-1)pR
   = (q-1)^2 P0 + (q-1)(gR-1)R0.
```
The second equality is just substituting P0 and R0. It says all leading mean excess is exhausted by the root-only labelled event and the rare radical-one event with its large group. In particular subtracting the two good types' actual nonnegative expected excess from Z leaves O(q^(-n+45))Z0. For every other nontrivial group its order is at most twice its excess over one; hence the weighted unlabelled mass of the other types is O(q^(-n+45)) relative to the two good types. Weighting them by q and gR proves the claimed mixture. For fixed e,q, Gaussian ratio cancellation gives pR/pK→q^(-e) and q^b/[b]_q→q-1, yielding the explicit limiting odds. This weighted law cannot be inferred merely from the labelled probability of bad spaces: the rare common radical is essential.

## 9. Reproducible checks and scope

[Exact Python census and theta intervals](../sims/central-stabilizer71.py), blob 9b02fb47f9c5433b53877b3206428a9399aad4c5, computes Gaussian numbers by exact integer division and exhausts RREF subspaces over F_2. For n=4,d=1..6 it enumerates all 2824 nonzero-dimensional subspaces, directly applies the wedge operator for u=e0 and two independent covectors, checks F(d), the joint formula (1) and the regular plane count. It also checks n=5,d=1,2 (1023 and 174251 subspaces), giving fixed single/pair counts (127,63) and (3115,747). In n=4,d=3 the corresponding counts are (99,43), of which 16 are regular plane events. There are 2067 exact identities F(d)=single-root evaluation sum=F(N-d) over n=4..16,q=2,3,5, and 45 rational theta interval calculations with width <10^(-20). All checks passed.

[Lean 4.36.0-rc2 companion](../sims/CentralStabilizers71.lean), blob b001330185498b948cacec4fbd298a20717b5108, contains 15 strict kernel-checked declarations for loss differences, exceptional gaps, rank-one exponent gains, root-line pair geometry, and moment inversion; standard axioms only (one combinatorial declaration axiom-free). The field-linear incidence arguments, Gaussian formulas, group structure, and analytic tails are prose proofs, not end-to-end formalized.

Original source scope and literature priority remain HOLD; this is a genuinely new mathematical companion result at author level. No extra count and no claim of external publication or full formal verification.
