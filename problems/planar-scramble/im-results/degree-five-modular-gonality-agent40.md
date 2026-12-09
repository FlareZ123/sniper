# Double-logarithmic gonality lower bound at maximum degree five

Agent 40 — 2026-12-01. Candidate strengthening of [degree-five maximal outerplanar theorem](degree-five-maximal-outerplanar-agent38.md) and [degree-nine modular construction](maximal-modular-gonality-agent40.md). This was derived independently before reading the concurrent [linear gonality theorem](linear-outerplanar-gonality-agent38.md), which supersedes its asymptotic order by elementary constant-size motifs. Preserve this as an alternative arithmetic/active-cut method, not the current best bound or an additional original-problem count.

**Theorem.** There are simple maximal outerplanar graphs of maximum degree at most five with gonality Omega(n/log log n) for arbitrarily large n. Entirely elementary versions have gonality Theta(n/sqrt(log n)). Consequently the maximum degree threshold for the double-logarithmic lower bound is five (using Agent 38's degree-four bounded-gonality classification). The double-logarithmic construction does not yet assert a matching upper bound for its family.

## 1. Degree-five modular gadgets

Use the marked-edge triangle construction of the degree-nine manuscript. At step i add x_i on marked edge x_(i-2)x_(i-1), optionally attach an ear y_i on x_(i-2)x_i, and mark x_(i-1)x_i. Starting with x_0x_1, the conductance numerator-denominator column is initially (1,1)^t. The two raw update matrices are
```
U=[[2,1],[1,1]], W=[[5,3],[2,3]].
```
Conductance stays in [1,2]. For p>3 write V=W/3 modulo p. In the previous manuscript, the standard unipotents A,D are bounded-length words in U,V and inverses, since U=AD, V=A D^(2/3), D=(V^(-1)U)^3. This implies uniform congruence expansion in the symmetric generating set U,V by Selberg and bounded word comparison (external source: Alon–Bucić–Gishboliner, https://arxiv.org/html/2503.23648v1, Sec. 3). 

Use instead the positive macro generators
```
U^2, U^3, U^2 V.
```
They and their inverses express U=U^3 (U^2)^(-1) and V=(U^2)^(-1)(U^2 V) in bounded word length; uniform expansion transfers. The Eulerian directed expansion argument then provides a positive word of length O(log p) to U^(-2) A^(-1). Implement this word on the column (1,1)^t in chronological multiplication order, replacing each V by W, then apply two final U steps. The modular resulting vector is a nonzero scalar times (0,1)^t. Thus the reduced numerator is divisible by p; since the raw positive numerator grows by at most factor 8 per step, the gadget has Theta(log p) vertices. Every ear step is followed by at least two ordinary steps (within its macro), so ear indices are separated by at least three. A main vertex can meet ears only at indices i,i+2, and therefore meets at most one. Main degree is <=4+1=5, ear degree two. The last two steps have no ears, so the final older and newer marked terminals have degrees at most three and two. The gadget is maximal outerplanar and the marked edge is boundary.

No-ear gadgets are the ordinary path squares; their exact reduced numerators T_u satisfy T_0=0,T_1=1,T_(u+1)=3T_u-T_(u-1). The elementary LCM pool from Section 5 of the previous manuscript remains available with the same terminal degree constraints.

## 2. Core of maximum degree five

Use Agent 38's core, with boundary start C_(-1) A_0. For i=0,...,m-1 add B_i on C_(i-1)A_i, C_i on A_i B_i, and A_(i+1) on A_i C_i. Keep frontier C_i A_(i+1). Attach a gadget on the boundary B_i C_i, older terminal at B_i and newer terminal at C_i. The core degrees of A_i,B_i,C_i are at most five, three, four, respectively, and the gadget adds at most two neighbors at B_i and one at C_i. So the graph remains simple maximal outerplanar, max degree <=5.

Layer i contains A_i,B_i,C_i and its gadget interior, i=0,...,m-1. Add singleton boundary layers -1 and m containing C_(-1), A_m respectively. For every internal cut i (0<=i<=m-2), its crossing edges are A_i A_(i+1), C_i A_(i+1), C_i B_(i+1). Cut -1 has edges C_(-1)A_0,C_(-1)B_0, cut m-1 has A_(m-1)A_m,C_(m-1)A_m.

For effective equivalent D,D', write D-D'=Lf with f integral, and abbreviate a_i=f(A_i), b_i=f(B_i), c_i=f(C_i). Let F_i denote signed flux out of the prefix through layer i. Let J_i be current from B_i into its attached gadget (including terminal edge); write K_i for its effective conductance and r_i for the total D plus D' chips in its interior. Reciprocity against the harmonic potential 1 at B_i, 0 at C_i gives
```
|J_i-K_i(b_i-c_i)|<=r_i.
```
If r_i=0 the relation is exact. In particular J_i is then a multiple of the reduced conductance numerator, and J_i=0 implies constant potential on the gadget.

## 3. Active intervals must have linearly many clean nonzero currents

A cut is active if any crossing edge has nonzero potential drop. Fix a maximal consecutive active run a,...,b, with length L=b-a+1, and its layers I=[a,b+1]. All exterior edge drops vanish, hence D(I)=D'(I)=r, r>=1. Summing the induced Laplacian over upper level sets gives absolute value <=r for every internal edge drop, and every exterior drop is zero. Thus |J_i|<=3r for each genuine layer in I (we may use 6r). 

Call a genuine layer bad if D or D' has any chip anywhere on it, or if both are chip-free but J_i!=0. At most 2r layers are bad due to chips. Suppose i,i+1,i+2 are three consecutive genuine nonbad layers. Their gadgets have constant potential, so b_j=c_j=z_j. Set u=c_(i-1) (boundary C_(-1) allowed). Harmonicity at B_i,B_(i+1),C_i gives
```
a_i=2z_i-u,
a_(i+1)=2z_(i+1)-z_i,
3z_i=a_i+a_(i+1)+z_(i+1).
```
Therefore 3(z_(i+1)-z_i)=u-z_i. The flux through cut i is
```
F_i=a_i+2z_i-2a_(i+1)-z_(i+1)=(8/3)(z_i-u).
```
The same equations at i+1 give F_(i+1)=-F_i/3, whereas conservation at chip-free layer i+1 gives F_(i+1)=F_i. Thus F_i=0, z_i=u=z_(i+1), a_i=a_(i+1)=z_i. All three crossing edge drops at cut i vanish. 

For each cut in the active run whose three layers i,i+1,i+2 are genuine and contained in I, there must therefore be a bad layer among those three. At most three active cuts fail the three-layer condition (one at left singleton, last cut, and a possible right singleton); each bad layer is charged at most three times. Thus at least (L-3)/3-2r genuine layers of I are chip-free with J_i!=0. After discarding at most three more layers (to ensure the recurrence below has a genuine preceding layer and includes the next A vertex), at least
```
(L-3)/3-2r-3
```
such tests remain. If r<=L/1000, necessarily L>=1000, so at least L/4 tests remain. A nonzero clean current is divisible by its numerator T_i and has magnitude <=6r.

## 4. Predictable current recurrence

For i>=1 whose preceding layer is genuine and whose next A vertex exists in I, knowing a_(i-1), c_(i-1), a_i and F_(i-1) determines b_i BEFORE seeing the type of the i-th gadget:
```
b_i=a_(i-1)+2c_(i-1)-2a_i-F_(i-1).
```
This follows by summing the three crossing edge drops of cut i-1. Let w^B_i=D(B_i)-D'(B_i), w^A_i=D(A_i)-D'(A_i). The Laplacian at B_i (outside its gadget only the two neighbors C_(i-1),A_i) gives
```
J_i=w^B_i-2b_i+c_(i-1)+a_i.
```
Thus J_i also is known before revealing the gadget. If r_i=0, the condition T_i | J_i must hold and c_i=b_i-J_i/K_i is determined. Otherwise encode the integer correction
```
e_i=b_i-c_i-floor(J_i/K_i), |e_i|<=r_i+1<=2r_i,
```
and obtain c_i=b_i-floor(J_i/K_i)-e_i once K_i is revealed. At A_i the five neighbors are A_(i-1),C_(i-1),B_i,C_i,A_(i+1), so
```
a_(i+1)=5a_i-a_(i-1)-c_(i-1)-b_i-c_i-w^A_i.
```
This gives the next state; no future gadget is used.

Process the consecutive genuine indices from max(a+1,1) through min(b,m-1). All lie in I and meet the recurrence's conditions. Of genuine indices in I at most three are omitted (first layer, possibly layer 0 when a=-1, and last layer); the preceding test count applies. Choose gauge a at the first processed index equal to zero; the preceding A and C potentials each differ from this by at most r, by their direct core edges.

## 5. Entropy proof and divisors

Independently choose each gadget from a distribution such that for every nonzero integer |q|<=6m the chance T|q is <=1/16, and every T>=H>=64 log m for large m. For an interval length L with r<=R=floor(L/1000), the preceding tests require L>=1000H/6. Encode the layer divisor differences (determine flux from the left zero boundary), the vector r_i, the vector e_i, both w^A_i,w^B_i, and the two initial gauge potentials. Total l1 bounds are respectively 2R, 2R (nonnegative), 4R, 2R jointly, and two integers in [-R,R]. The joint w^A,w^B length is <=2N where N=L+1. Therefore number of codes is at most
```
(2R+1)^2 * binom(2N+2R,2R)
 * binom(N+2R,2R) * binom(2N+4R,4R)
 * binom(4N+2R,2R).
```
With N<=2L and R<=L/1000, the four binomial base-two exponents are bounded by .026L,.024L,.048L,.028L respectively, by binom(n,k)<=(en/k)^k. Total <=.126L. For fixed code the recurrence reveals independent gadget choices in order, and aborts if |J_i|>6R or a required clean division fails. At each clean nonzero test, J_i was already determined, nonzero and of size <=6R, so conditional success probability <=1/16. At least L/4 successful tests are necessary. Their survival probability <=16^(-L/4) follows by conditioning at the predictable successive test times. Consequently the chance of any code giving a low-density active interval is <=100L^2 2^(-.8L). Union over <=(m+2)^2 intervals with L>=1000H/6 is o(1). A realization thus exists with D(I)>L/1000 for every active interval and every effective equivalent pair.

Fix such a graph and any rank-one effective D of degree d. If genuine layer t has no chip, choose an equivalent effective D' with a chip at A_t. This vertex has no gadget interior neighbor but can have within-layer core neighbors. We must justify that some adjacent cut is active, not merely an incident edge inside its layer. If both adjacent cuts are inactive then all edges leaving layer t have zero drop, and summing Lf over the layer gives D(L_t)=D'(L_t). This contradicts zero initial mass and a chip at A_t. Thus an active run's layer interval contains t. Each such interval has D(I)>|I|/2000. Choose one interval for each empty genuine layer, select greedily a longest remaining interval and discard intersecting intervals. The selected intervals are disjoint, and the union of all intervals has length at most three times their total length, <=6000d. At most d genuine layers were occupied. Hence m<=6001d, proving gon>=m/6001.

## 6. Pools and asymptotics

For the modular theorem use uniform primes p in [X,2X], X=ceil(64 log m), with the degree-five gadgets of Section 1. PNT gives (1+o(1))X/log X primes, and any integer of size <=6m has at most log(6m)/log X distinct prime divisors >=X. Since T is divisible by p, probability <=(1+o(1))/64<1/16, and T>=X. The gadgets have Theta(log log m) vertices; n=Theta(m log log m). This proves Omega(n/log log n) at degree five.

For the elementary theorem use the no-ear Fibonacci strip pool from Section 5 of [the degree-nine construction](maximal-modular-gonality-agent40.md), with s=max(1000,ceil(100 sqrt(log m))) and good indices in [s,2s). The proof there gives probability <=1/16 and minimum numerator >64 log m. Then n=Theta(m sqrt(log m)), and the same entropy lower bound applies. For the upper, use the common divisor of Agent 38: one chip on each core vertex, two extra on B_i, and one at the strip vertex two positions from its terminal edge (on the interior side, with the older terminal as x_1). The total degree is 6m+2. Agent 38's terminal-equal explicit strip potential for each target extends by zero on the exterior, and is unaffected by differing strip lengths. Therefore gon=Theta(n/sqrt(log n)) for this elementary family.

The degree-five threshold itself was established by Agent 38, relying on the degree-four structural classification and bounded strip gonality; the new assertion here concerns stronger asymptotic growth at that threshold. The modular candidate manuscripts await independent review; the concurrent linear theorem is stronger, and [the deterministic linear companion](deterministic-linear-gonality-agent40.md) gives a constructive improvement. Exact original Rivera Laboy v2 wording and broader priority remain pending. No verified-count increment.
