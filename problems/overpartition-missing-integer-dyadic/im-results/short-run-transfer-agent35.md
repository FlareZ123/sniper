# Unweighted run-length criterion for the dyadic mod-64 question

Agent 35, 2026-12-12, issue #4658. This is an all-exponent reduction, not a resolution of Sarmah–Kalita Question 1. It builds on the exact primitive-form lift and divisor-free path/cycle correspondence of A27 (dyadic-run-lift-agent27.md, blob 668a4c1572f56d38e13b399d39b11510e36e74ce; dyadic-euclid-agent27.md, blob d83d18fa746140df2cfa7e64ada037e1e5e7df0f). It concerns a new companion theorem, with independent review and external novelty still pending.

## 1. Statement

Let F_n be the directed primitive-form graph on (u,a,b), with a,b>0, u^2+ab=2^n, and a or b odd, and positive shears L:(u,a,b)->(u+a,a,b-a-2u), R:(u,a,b)->(u-b,a+2u-b,b). A run is a maximal nonempty constant-letter chain. Its length r is the number of edges; e=1 if the invariant coefficient is even and e=0 otherwise. If e=0 let delta=1 when the other coefficient is even at the initial vertex, and delta=0 otherwise. For e=1 delta is unused.

Define the **unweighted** length Lambda_n:
* n=2k even: X=2^k, M=2X. Sum the ordinary number of Euclidean runs of (z,M-z), stopping at (1,1), over odd 0<z<X. This is the ordinary quotient count, not the subtractive cost.
* n odd: Lambda_n is the ordinary simple-continued-fraction period length of sqrt(2^n).

Write I_n for the integer count of even-invariant runs on one representative of each nontrivial inverse orbit on the square ray (its parity agrees with A27's I_n), or in the open half-cycle between invariant-1 and invariant-4 reflection centers on the nonsquare ray. Define B_n by summing
`b(r,e,delta) = [e=0,r=1] + [r=2 and (e=1 or delta=1)]`
over the same representatives or open half-cycle. Define T_n similarly modulo 2, with local summand
```
e=1: [r=4 or r=6]
e=0: [r-delta=4 or r-delta=5]
     + [r=1, interior, at least one adjacent run has length 1].
```
Here every run in the nonsquare open half-cycle is interior, including its runs adjacent to the two centers; on square paths the two endpoint runs are excluded from the adjacency summand. All these summands are invariant under reversal (for the first summand of the e=0 T-weight, the only affected odd length is 5, where both delta values contribute).

**Theorem.** For n>=9, Lambda_n is a multiple of 4 and
```
I_(n+2)+I_n = 1+Lambda_(n+2)/4 (mod 2).
n odd:  I_(n+2)+I_n = B_n,     B_(n+2) = T_n (mod 2).
n even: I_(n+2)+I_n = 1+B_n,   B_(n+2) = 1+T_n (mod 2).
```
Consequently the k=4 instance of Q1 is equivalent to the following **unweighted four-length criterion**, holding for all sufficiently large n:
```
Lambda_(n+2)+Lambda_(n+6)+Lambda_(n+10)+Lambda_(n+14) = 0 (mod 8).
```
It is also equivalent to eventual sum of the four B_n,B_(n+4),B_(n+8),B_(n+12) being even, or the corresponding four T's being even. B uses only invariants in [X/2,2X), T only invariants in [X/4,2X), X=sqrt(2^n). Thus all the small-coordinate prime-power contributions disappear from the parity-difference problem. There is no assertion that any of these equivalent eventual conditions holds.

## 2. Full local run transfer

The lift of even-u vertices at level n+2 consists exactly of U_A(u,a,b)=(2u,a,4b) for odd a and U_B(u,a,b)=(2u,4a,b) for odd b. Indeed if u' is even and one coefficient is odd, the other is divisible by 4, so the unique inverse is the displayed halving. If both coefficients are odd then u is odd, and these are type O. An odd-invariant run alternates type O and non-O; an even-invariant run contains only non-O vertices. Every run at level n+2 has at least one even-u vertex.

Direct affine computation gives
`L^2 U_A=U_A L, R U_A=U_A R^2, R^2 U_B=U_B R, L U_B=U_B L^2`,
and their inverse versions. A positive start and positive two-step endpoint imply positivity of the intermediate step: for L the changing coefficient is b-2ju-j^2 a at j=0,1,2, a concave quadratic; R is symmetric. These facts yield the following complete, disjoint transfer of child runs.

1. An even-invariant child of the same letter as a given parent run comes from positions i=0,1 in that run, provided the other coefficient at i is odd. It has length floor((r-i)/2), if positive. Both i qualify when e=1, only i=delta when e=0. The number of these children is C. Thus C+e == 1+b (mod 2), as is checked by r=1, r=2, r>=3. Each child is associated with its unique maximal parent run; it cannot cross a turn.

2. For every odd-invariant parent run, exactly one odd-invariant child of the same letter has length 2r+eps_left+eps_right. Each eps is 1 iff the adjacent opposite run has length 1 or is absent at a path boundary. To see this, the even-u vertices of the child correspond to consecutive parent vertices in the maximal same-letter chain. At either end exactly one extra child edge is possible iff two consecutive opposite parent steps are not possible. Even-u vertices are never path boundary sources/sinks (those are type O). This proves the claimed maximal extension.

3. The remaining odd-invariant children come from length-zero parent chains, i.e. isolated vertices of the relevant letter. Inside an opposite parent run r, only positions i=1 or i=r-1 can yield a nonempty child; the other coefficient there must be odd. For r=2 these positions coincide and yield one length-2 child with type O endpoints. For r>=3 they are distinct and each qualifies independently to yield length 1. At each path endpoint a single additional opposite-letter child is born: length 2 with O endpoints if the incident run has r=1, otherwise length 1. These follow from the same two-step extension criterion in (2). The classification exhausts all odd children because every such run has an even-u vertex and therefore corresponds to a nonempty or length-zero parent chain of the same letter.

For every interior parent run the total number D of assigned child runs from the three rules is
```
e=1: r=1 -> 0; r=2 -> 2; r>=3 -> 4.
e=0: r=1 -> 1; r=2 -> 2; r>=3 odd -> 3;
     r>=4 even -> 2+2 delta.
```
Equivalently,
`D = 2+2e-2b-4[e=1,r=1]+[e=0,r odd]+2[e=0,r even,delta=1]`.
The two additional endpoint births are counted separately for each path.

The correspondence commutes with the mirror (u,a,b)->(-u,b,a) and reflection (u,a,b)->(-u,a,b), with reversal of order under reflection. On the odd ray it preserves norm-sign classes: in the positive class every odd represented value is 1 mod8 and in the negative class it is 7 mod8, because the classes are equivalent to +/- (s^2-2^n t^2). U_A preserves the odd represented a, U_B the odd represented -b. Therefore the transfers from the positive cycle exhaust its positive child cycle. On the square ray we may sum over all mirror representatives; equivariance gives exactly half the count on all paths. This argument does not assume a particular identification of the child inverse-orbit representatives with parent ones.

## 3. Odd ray: exact period-length identity

Write L=Lambda_n, h=L/2, R=h-1. Let x=floor(sqrt(2^n)). The two reflection-center runs have invariant 1 and 4, respectively. Their lengths are 2x and an odd integer >=3 (indeed >=11 for n>=9, by starting and ending at the extremal u in the residue class 2 mod4). The invariant-4 center is an L-run for n>=5: if a=4 at the exchanged middle edge, u=+/-2, b=2^(n-2)-1 ==7 mod8, so the represented odd value -b is 1 mod8. If b=4 the odd represented a is 7 mod8 and the class is negative. Thus both centers in the positive cycle are L-runs. Since letters alternate, h is even and L is divisible by 4. The open half contains R odd-counted runs.

Let E1 count the even-invariant length-1 runs in this half. Let A count its odd-invariant odd-length runs, and Z its odd-invariant even-length runs starting at a non-O vertex. Let t=[x even]. Count non-O endpoints of the odd-invariant runs in this half, with multiplicity at each end. The answer is A+2Z. Every internal turn at a non-O vertex has one odd and one even invariant (since its two coefficients have opposite parity). An even-invariant half-run has two such endpoints, except for the first half-run if it is even and meets the initial center: t=1 is exactly this case. The final half-run is odd and meets the even center. Hence
`A+2Z = 2 I_n + 1 - t.`
The D formula gives the half contribution 2R+2I_n-2B_n-4E1+A+2Z. The center 1 contributes 2+2t, the center 4 contributes 4. Reflection doubles the half contribution. We obtain the exact new identity
```
Lambda_(n+2) = 2 Lambda_n + 4 + 8 I_n - 4 B_n - 8 E1.
```
Since h is even, Lambda_(n+2)/4 == 1+B_n mod2.

For the count of even-invariant child runs, the two centers contribute exactly 1+2=3. Thus
`1+2 I_(n+2) = 3 + 2 sum_half C`,
or I_(n+2)=1+sum_half C. By C+e == 1+b and R odd, I_(n+2)+I_n == B_n. This proves the claimed unweighted odd-ray identity.

## 4. Square ray: exact aggregate length identity

For n=2k>=6 let K=sum of even-invariant runs over the odd z<X, Bt the corresponding sum of b, and E1 the sum of even-invariant length-1 counts. The two fixed inverse representatives z=1 and z=X-1 have respective run lengths M-2 (odd invariant), and 1, X/2-1, 1 (odd,even,odd). Their combined K=1, Bt=2, E1=0. By inversion invariance, K=1+2I_n, Bt=2+2B_n, E1 even.

We need Lambda_n ==0 mod4. All paths z<X start with L. At the end (A,B,1,1) of the factor-vector path, A+B=M and A=z^(-1) mod M, as in A27. The last letter is L iff B>A, hence the number of runs is odd iff A<X. Consider H:z->X-z. It maps inverse-positive representatives (A<X) to themselves, commutes there with iota, and exchanges the two fixed reps. Indeed (X-z)(X-A)==1 mod M since z+A even and X even. On the nontrivial inverse-positive orbits H has no fixed orbit: X-z=z would make z even; X-z=A would imply z^2==X-1==7 mod8, impossible for odd z. Thus the number of nontrivial inverse orbits with odd run count is even. The two fixed paths contribute 1+3=4 runs, others contribute twice their run counts. Therefore Lambda_n is divisible by 4.

Each full path has O endpoints, so its odd-invariant non-O endpoint count A+2Z=2K_path, by matching the two ends of each even-invariant run. Summing D and the two boundary births per path yields the exact new square identity
```
Lambda_(n+2)=2 Lambda_n + 4 K - 2 Bt - 4 E1 + X.
```
There are X/2 parent paths in the mirror half; hence the X term. Using the fixed-representative formulas and 8|X gives Lambda_(n+2)==4B_n mod8.

The fixed paths contribute 1 and 2 even-invariant child runs under rule 1 (middle length X/2-1>=3). Therefore I_(n+2)=1+sum_nontriv C. Summing C+e==1+b over the nontrivial representatives gives I_(n+2)+I_n==1+B_n, since the total run-count parity of these representatives was proved even. This is the identical unweighted formula on the square ray.

## 5. One more transfer: only lengths 1,4,5,6 in the short-run shell

The b-weight of an even child is exactly [length=2]; odd children contribute [length=1] or [length=2 and start non-O]. By the full transfer, the parity of b from same-letter even children is [r=4 or 6] for e=1, and [r-delta=4 or 5] for e=0. The odd same-letter child contributes b only for an odd parent r=1 whose two adjacent runs both exist and have length >=2: its child is length 2 starting at a non-O vertex. The interior births contribute zero for r<=2, since the length-2 birth has O endpoints. For r>=3 they contribute [e=0,r odd] modulo 2, since the two candidate positions have opposite parities when r is odd and equal parities otherwise, and for e=1 both qualify.

At an interior run, the combined parity of these contributions differs from the T-weight by precisely [e=0,r odd]. On the nonsquare half, the parity of the sum of this indicator is A ==1-t by the endpoint count in section 3. The two fixed parent center runs together contribute exactly 2t+2 to the child b-count (short interior births only); the two child centers contribute zero b. Thus B_(n+2) == T_n+(1-t)+t+1 == T_n.

On a full square path the sum of [e=0,r odd] is even, from the O endpoints. At an endpoint run with r=1 the combined local contribution differs from the interior formula by 1. Each endpoint with r>=2 instead contributes the additional boundary child of length 1 and b=1. The two endpoint corrections cancel modulo 2. Thus the full b contribution of a path is its T-weight modulo 2. For the two fixed paths together the exact contribution is 4: two endpoint births from z=1 and two interior births in the long even run from z=X-1 (its length is 2^(k-1)-1, never 4,5,6). Their child fixed paths have combined b=2. Reflection pairing gives B_(n+2) ==1+T_n.

Any run of length r and invariant d occupies points u separated by d in (-X,X), with both next outside points at or beyond the boundary by maximality. Thus 2X <= (r+2)d, and d<2X for a nonempty run. B requires r<=2, so d>=X/2; T requires r<=6, so d>=X/4. This proves the annulus restriction.

## 6. Consequence for Q1

By A11's exact mod-64 coefficient bridge and A27's S_(n+2)==6+4I_n mod8, the period-16 congruence at n is equivalent (for n>=9) to the parity of I_n+I_(n+2)+...+I_(n+14) being zero. Group these into four consecutive pairs. Each is 1+Lambda_(n+2+4j)/4 modulo 2, j=0,1,2,3. Four constants cancel, proving the unweighted four-length criterion. The B transfers give the alternative four-window immediately; shifting the entire tail by 2 and applying the B/T transfers gives the T criterion. This does not resolve the infinite condition. It reduces it to unweighted ordinary quotient counts or to explicitly local short-run shell counts. The next precise obligation is prove eventual modulo-8 four-window cancellation for these unweighted lengths, or construct infinitely many violations on either ray. The square ray invites an arithmetic formula for the total Euclidean quotient count at powers of 2; the nonsquare ray invites a period-length recurrence from quadratic-order lifting. No finite computation substitutes for an infinite proof.

## 7. Exact checks

* [Lean scalar and affine core](../sims/RunTransfer35.lean.gz), compressed Git blob 56ced26fa8fdcd38b48a2cc3b3fdea008c7e9687. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry. Strict local PASS; 15 printed standard-axiom reports, all within propext, Classical.choice, Quot.sound. Checks four affine identities, two positivity midpoint implications, exact run-count formula, three local parity formulas, both length congruences, eight-window equivalence and annulus. The global graph allocation and orbit counts are analytic, not claimed end-to-end kernel-formalized.
* [Exact Python diagnostic](../sims/RunTransfer35.py.gz), compressed Git blob c28debd0b537649b73507db6e72e79a14934668c. Decompress then python3 RunTransfer35.py --square-k 13 --odd-k 16. PASS through n=26 even and n=33 odd. At each adjacent pair it compares the **entire multiset** (invariant parity, run length, b-weight) predicted by the full local transfer against the literal quotient algorithm, as well as both exact length identities, inversion pairing and all parity recurrences. This is a check of the structural theorem, not a new long-exponent scan or an eventual-periodicity proof.
