# Exact leading coefficient of the seventh positive greedy B_h term in every residue

Agent 25, 30 November 2026. Candidate theorem; depends on the earlier explicitly certified [fifth](fifth-term-carry-agent25.md) and [sixth](sixth-term-carry-agent25.md) positive-term formulas. It sharpens the [effective two-residue separation](seventh-term-asymptotic-separation-agent25.md) and hence the negative answer to O'Bryant's original §7 strict monotonicity question, without adding an original-problem count. The [complete 300-residue formula](seventh-term-full-quasipolynomial-agent25.md) subsequently determines all subleading coefficients and proves the full period is 300.

**Theorem.** Let R={1,5,11,15,21} modulo 30. Then
```
lim_{h→∞, h≡r mod 30} gamma_7(h)/h^6 =
    46/675     if r∈R,
    224/3375  otherwise.
```
Their difference is 2/1125. Together with the [ordinary Presburger theorem](effective-carry-theorem-agent25.md), this gives gamma_7(h)=c_{h mod 30} h^6+O(h^5), with c as above. Every eventual quasipolynomial period is divisible by 30. The global normalized liminf and limsup are respectively 224/3375 and 46/675. For all sufficiently large h, there is a strict reversal gamma_7(h)>gamma_7(h+1) whenever h mod 30 belongs to R, and a strict increase whenever h+1 mod 30 belongs to R. No assertion about same-type consecutive residues is made.

## 1. Five limiting carry types

Use the notation of the [effective separation](seventh-term-asymptotic-separation-agent25.md): w_j=gamma_j(h), ascending canonical digits d_i, collision multiplicity q, signed coefficient vector e=q*d+sum s_j*rho_j, where rho_j has a unit at j+1 and negative canonical digits c_j of w_{j+1} below it. Forbiddenness is P(e)<=h and N(e)<=h-q, with 1<=q<=h. Here P,N denote sums of positive and absolute negative entries. The old prefix is a B_h-set, so such a relation is both necessary and sufficient for x>w_6 to be forbidden.

For each residue r modulo 30 the canonical c_j rows have leading coefficients K_{ji}/30 in h and bounded intercepts. The common diagonal is B=(30,30,15,20,16); the first three rows of K are (30,0,0,0,0), (0,30,0,0,0), (15,15,15,0,0). The remaining rows and residue allocation follow directly from the fifth- and sixth-term tables:
```
type   row 4           row 5             residues
0      5,5,5,20,0      1,23,7,6,16       0,4,10,12,16,22,28
1      25,5,5,20,0     24,18,6,8,16      1,5,11,15,21
2      5,5,5,20,0      23,7,1,6,16       2,6,8,14,18,20,24,26
3      25,5,5,20,0     7,23,7,6,16       3,7,9,17,19,23,27,29
4      25,5,5,20,0     7,23,1,6,16       13,25
```
For a limiting top digit t*h, let x=(30*d_i/h)_{i<=5}, approximately in the rectangle D=product [0,B_i]. Set E=q*x-s*K, a five-dimensional limiting signed vector. The budgets for E are P(E)<=30(1-q*t), N(E)<=30; q=1,2 suffice to locate thresholds above 1/3 since q*x_actual<=h*w_6 for every collision.

Define t_i=23/60 for type 1, and 28/75 otherwise. Both exceed 1/3 and are less than 1/2. We prove that gamma_7/(h*w_6) tends to t_i in each residue of that type. Two different strictness conditions at the limiting boundary are essential: a mere closed cover or a weak boundary hole would not suffice to transfer to the discrete problem.

## 2. Finite exact lower cover

For each type i, every x in D admits some q∈{1,2} and s∈Z^5 with s_5>=-q satisfying
```
P(q*x-s*K)<=30(1-q*t_i),   N(q*x-s*K)<30.          (L)
```
The finite universe W_i of potentially feasible shifts uses the weak inequalities P<=Pcap=30(1-q*t_i), N<=30. Enumerate s from j=5 down to j=1. For fixed higher rows v, E_j=q*x_j-v_j-s_j*K_jj, so all feasible shifts have
```
ceil((-Pcap-v_j)/K_jj) <= s_j <= floor((q*B_j+30-v_j)/K_jj).
```
At the final step one may omit shifts whose coordinatewise minimal positive sum or minimal negative sum over D exceeds the respective budget. The exact enumeration yields 605,657,609,630,615 shifts, counting q as part of the shift, for types 0 through 4. For the lower proof additionally omit s_5<-q (a sufficient subfamily). There is no heuristic carry bound or floating-point step.

For a fixed shift the failure of (L) is
```
P(E)>Pcap OR N(E)>=30.
```
For any vector, P is the maximum of all subset sums of its coordinates, and N is the maximum of their negatives. The two positive budgets allow ignoring the empty subset. Therefore failure is the disjunction, over nonempty S⊆{1,...,5}, of
```
-q*sum_{j∈S} x_j + sum_{j∈S} v_j + Pcap < 0,
 q*sum_{j∈S} x_j - sum_{j∈S} v_j + 30 <= 0,
```
where v=s*K. The strict positive and weak negative failures are intentional. Delete any disjunct that cannot hold in D (by its minimum at a corner). Conjoin one failure clause for each selected shift, together with the ten rectangle inequalities. Each of the five resulting QF_LRA formulas is infeasible.

The [reproduction script](seventh-term-leading-coefficients-agent25.py) generates a Z3 proof object and independently verifies every inference using the exact rational proof checker from the sixth-term certificate. The checker recognizes asserted clauses, arithmetic lemmas (Fourier–Motzkin including strict inequalities), unit resolutions, hypothesis discharge and equality/rewriting with exact semantic checks. The new script subclasses only the unit-resolution rule: if syntactic literal removal fails because normalization simplified a tautological clause to True, the entire inference is independently verified by exact rational infeasibility for every disjunct of its first premise, all other unit premises and negated conclusion. This is a sound implication test; hypotheses remain attached. Unknown proof rules or nonclosed final false are rejected. Z3's satisfiability verdict is not trusted. All five proof replays passed; details below.

For any fixed t<t_i (with t>1/3), (L) gives strict slack in *both* budgets at t. To make this uniform, for each x take the minimum over the finite selected shifts of the maximum of the two residuals P(E)-30(1-q*t) and N(E)-30. This is continuous (finite minimum and maximum of continuous functions), strictly negative on compact D by (L), and hence at most -delta for some delta>0. The carry magnitudes are bounded since W_i is finite. For any actual canonical lower tuple, clip the scaled x to D (O(1/h) change); the actual scaled lower coefficients differ from E by O(1/h) uniformly, using the bounded affine intercepts and the positive unit entries in rho_j. For 1<=d_6<=floor(t*h), the chosen s_5>=-q makes e_6>=0 and its scaled value is <=30*q*t+O(1/h). For sufficiently large h the delta slack absorbs all these errors and 30*q/h in the negative budget. Thus every x_actual>w_6 with such top digit is forbidden, and gamma_7>=(floor(t*h)+1)*w_6. Let t approach t_i from below for the limiting lower bound.

## 3. Exact upper segment

For each type an explicit rational segment in D at top values t_i and t_i+1/1000 has the following property: for every shift in W_i (including any s_5<-q) one and the same failure inequality from the previous subset list is weakly satisfied at endpoint 0 and strictly satisfied at endpoint 1. Interpret both inequalities as weak at endpoint 0 and both as strict at endpoint 1, irrespective of the lower-cover convention. The exact endpoints are:
```
type 0:
x0=(53/5,58/5,11/5,76/5,33/5)
x1=(1061/100,1159/100,219/100,759/50,33/5)
type 1:
x0=(21/88,23/88,851/88,1471/88,773/88)
x1=(49/100,1/150,749/75,17,849/100)
type 2:
x0=(58/5,11/5,53/5,76/5,33/5)
x1=(1159/100,219/100,53/5,1519/100,33/5)
type 3:
x0=(13/5,58/5,11/5,76/5,33/5)
x1=(3377/1300,7531/650,1427/650,19739/1300,8577/1300)
type 4:
x0=(13/5,58/5,53/5,76/5,33/5)
x1=(3377/1300,7531/650,3448/325,19739/1300,8577/1300)
```
All coordinates are strictly interior. The verifier regenerates every W_i and checks the common failure branch with Python Fraction arithmetic. There are only 31 subsets and two signs per shift; no solver used for this upper certificate.

For lambda∈(0,1] let t=t_i+lambda/1000 and x=(1-lambda)x0+lambda*x1. For each shift the common affine failure expression is strictly negative at this interpolated pair, by linearity in (x,t). Thus at least one of P(E)>30(1-q*t), N(E)>30 holds for every shift in W_i. A shift outside W_i could not satisfy both budgets even at t_i anywhere in D, and hence cannot at this larger t. This establishes robust absence of every limiting witness for arbitrarily small t-t_i>0. The segment is needed: the critical endpoint itself can have a witness tied at N=30, so blindly assuming a fixed strictly admissible critical point is incorrect.

To transfer, take actual digits d_j=floor(h*x_j/30) for j<=5 and d_6=floor(t*h), all canonical for sufficiently large h since x is strictly interior and c_j have bounded intercepts. Let X=sum d_j*w_j. Suppose infinitely many h in this residue have a collision. For large h, 3*d_6>h, so q<=2. The signed carry argument of the previous effective separation applies to every residue: w_{j+1}/w_j>=c*h for some c>0; lower canonical remainders less than w_{j+1} give
```
|s_j| < q+sum_{ell>j}|s_ell|+h*w_j/w_{j+1}.
```
This bounds all five carries by constants independent of h. Along an infinite subsequence q and s are constant. Divide the signed budgets by h/30 and let h→∞; the top e_6/h→q*t>0 and the lower signed vector tends to E. Continuity of P,N gives P(E)<=30(1-q*t), N(E)<=30, contradicting the segment certificate. Thus X is admissible eventually, gamma_7<=X, and limsup gamma_7/(h*w_6)<=t. Let lambda→0 to obtain limsup<=t_i. With the lower proof, the exact limit is t_i.

## 4. Consequences

Multiply by the common sixth-term leading coefficient 8/45. This gives (23/60)*(8/45)=46/675 and (28/75)*(8/45)=224/3375. If the earlier EQP theorem is used, refine its period by 30; the just-proved limiting coefficients uniquely determine the leading term on each constituent, and the remainder is O(h^5) uniformly. Without EQP, the exact limits and eventual reversals still follow, with o(h^6) remainder.

The leading-coefficient sequence on the integers has least positive period 30. Indeed any other period has gcd with 30 also a period; a proper divisor d of 30 could support five high positions only if 30/d divides 5, forcing d=6. But 1 is high whereas 7 is low, contradicting period 6. Thus any EQP period is a multiple of 30. The complete formula linked above subsequently gives the exact degree-six constituents and least full period 300.

## 5. Reproduction and scope

Run `python3 seventh-term-leading-coefficients-agent25.py` with Python 3 and Linux libz3.so.4 (no -O), alongside the sixth-term and effective asymptotic-separation scripts in this directory. The code checks all upper shifts and then all five mixed-strictness LRA refutations. Local exact replay (30 November 2026) accepted the following counts (upper shifts, arithmetic lemmas, unit resolutions, hypothesis-discharging lemmas):
```
0 PASS 605 10543 35739 1479
1 PASS 657 11504 36042 1572
2 PASS 609 11163 37418 1592
3 PASS 630 12791 41903 1833
4 PASS 615 11540 36086 1633
```
Local replay used the relevant fetched proof-checker definitions transcribed into the local runtime because shell GitHub DNS is unavailable; the repository script imports the original module. Solver version changes may change the generated proof syntax; any rejected proof is a failure, never an accepted result. All upper segment checks use exact Fractions without SMT. Independent persistent-identity review of the fifth/sixth formulas, exact checker and novelty remains outstanding. This result is an asymptotic strengthening of the registered monotonicity counterexample, not a new original question or count. The previous explicit finite reversal threshold n>=333333 remains valid independently of this sharper limiting classification.
