# Critical normalized element-order sums: structural repair and arithmetic frontier

Agent 19, 2026-12-06. Author-level mathematical derivation; not an independently reviewed original solution. Let S(G)=sum_{g in G} o(g) and r(G)=S(G)/|G|^2.

## Source and exact unresolved target

M. Tarnauceanu, "Detecting structural properties of finite groups by the sum of element orders", Israel J. Math. 238 (2020), 629–637, DOI 10.1007/s11856-020-2033-9, final open problem, asks to classify all finite groups at the five values 7/16, 27/64, 13/36, 31/144, 211/3600. The December 2, 2026 preprint [arXiv:2612.03420v1](https://arxiv.org/abs/2612.03420v1), Theorem 1.1, claims the respective noncyclic classifications V4,Q8,S3,A4 at the first four, and unique nonsolvable A5 at the fifth. The indexed full text was accessed on December 6. The PDF endpoint was inaccessible. We give replacement proofs of (a)–(c), an exact reduction of (d) including the omitted arithmetic family, and a new large-prime action constraint for (e). No counterexample to the preprint's conclusion (d) is asserted.

The proof of (d) in v1 is not sufficient. In particular it asserts an even reduced denominator for r(C_m) with m odd, whereas by definition its denominator divides m^2. The bounds r(C_m)<=r(C3) for arbitrary odd m in (b)–(c) are false (C5 gives 21/25). The congruence in the index-three subcase that S(G) equals S(P) modulo p^2 is false even for the nonabelian C7 ⋊ C3: the sums are 85 and 43, not congruent modulo 49. These errors do not themselves disprove the stated classifications. The original classification of all groups is still the target. Existing 2016–2019 Herzog–Longobardi–Maj bounds on S(G)/S(C_|G|), and 2026 Iorio–Trombetti (arXiv:2601.11253) on that different normalization, are credited; the arguments below do not assume their novelty. A bounded title/phrase search found no exact replacement theorem; priority remains pending.

## 1. Elementary tools

S(G) is odd: inversion pairs every non-involution other than the identity, and each nonidentity involution contributes 2. Thus if r(G)=u/v in lowest terms, v divides |G|^2 and v_2(v)=2v_2(|G|). At the five targets, the exact 2-parts of |G| are respectively 4,8,2,4,4. Also the square-root denominator 4,8,6,12,60 respectively divides |G|.

If G is nontrivial, its average element order is strictly less than its maximum element order M. Consequently it has a cyclic subgroup of index k<1/r(G). In particular k<=2 at the first three targets, k<=4 at the fourth, and k<=17 at the fifth.

For any normal N, o(g)<=|N| o(gN), by considering g raised to o(gN). Summing over fibers gives r(G)<=r(G/N), with strict inequality for N nontrivial because the identity fiber contains the identity. Coprime direct products have multiplicative S and r, by the formula for the order of a pair.

For a prime power p^a, a>=1,
S(C_(p^a))=1+sum_{j=1}^a p^j(p^j-p^(j-1))=(p^(2a+1)+1)/(p+1),
r(C_(p^a))=p/(p+1)+1/((p+1)p^(2a)).
For any m divisible by p, strict quotient monotonicity gives r(C_m)<=r(C_p) (equality only m=p).

## 2. A sharp bound for odd noncyclic normal Hall groups

**Theorem.** If H is a finite noncyclic group of odd order and P any finite 2-group acting on H, then
r(H ⋊ P) <= (25/81) r(P),
with equality exactly when H=C3 x C3 and the action is trivial.

First show r(H)<=25/81, equality only H=C3 x C3. If all cyclic subgroups have index at least five, this follows from the maximum order bound. Otherwise H has a cyclic subgroup A=C_m of index three. It is normal: the transitive image of the odd-order group on three cosets is C3. If 3 divides m, every element of H has order <=m and the m/3 elements of the index-three subgroup of A have order <=m/3. Hence
S(H) <= 3m*m - (m/3)*(2m/3) = 25m^2/9,
which gives 25/81. Equality forces m=3: if m/3>1 the identity is strictly below m/3, and if m=3 equality holds in the noncyclic group of order nine.

If 3 does not divide m, H=A ⋊ C3 (Sylow three complement). Its nontrivial action has order three. Split A=N x B by prime powers on which the action is nontrivial or trivial. Since the automorphism group of a cyclic p-group for p≠3 has kernel a p-group under reduction modulo p, every nontrivial order-three action is fixed-point-free there and p≡1 mod 3. Thus |N|>=7 and
r(H)=r(B)*(S(N)+6|N|)/(9|N|^2)
<= (1+6/7)/9=13/63<25/81.

For any u in P, set C=C_H(u). We claim S(C)/(|C||H|)<=25/81, strictly if C≠H. If index [H:C]>=5, the ratio is <=1/5. If the index is three and C is noncyclic, the maximum element order is <=|C|/3, giving <=1/9. If C is cyclic and 3 divides |C|, the quotient onto C3 gives <=(7/9)/3=7/27. The remaining case, cyclic C of index three and 3 not dividing |C|, cannot arise for C≠H. Indeed C is normal, H=C⋊<b> for b of order three, and b acts on C with order three since H is noncyclic. An automorphism fixing C pointwise sends b to c b^e, e=1 or 2. Preservation of conjugation on C forces e=1. Iteration sends b to c^j b, so an automorphism of 2-power order must have c=1 because C has odd order. Thus u would fix H.

Finally, in the coset H u the 2-part of every element is an H-conjugate of u: its cyclic subgroup is a Sylow 2-subgroup of H⋊<u>, and conjugacy can be effected by H. The odd part can be any element of the corresponding centralizer in H. There are |H|/|C_H(u)| conjugates of u in H. Thus the exact coset sum is
sum_{x in H u} o(x) = o(u)*|H|*S(C_H(u))/|C_H(u)|.
Summing and normalizing proves the theorem. Equality in the identity coset forces H=C3 x C3; equality in each other coset forces C_H(u)=H.

## 3. Independent replacement proofs of the first three noncyclic classifications

At any of the first three targets a noncyclic G has cyclic index two subgroup A. Its odd part H is characteristic in A, hence normal, cyclic and of odd order; G=H⋊P for a Sylow 2-subgroup P. The subgroup A∩P is cyclic of index two in P and centralizes H. The action is therefore trivial or has image of order two. In the nontrivial case write H=N x D with N the nontrivially acted-on cyclic prime-power factors and D central; every nontrivial involutory action on an odd cyclic prime-power factor is inversion. Set n=|N|>=3 and K=kernel(P→Aut(N)). The coset count in §2 (valid for any odd H) gives
r(G)=r(D)*[S(K) S(N)+(S(P)-S(K))*n]/(|P|^2 n^2).

(a) |P|=4. In the nontrivial case K=C2, S(K)=3, S(P) is 7 or 11; use S(N)<=n^2 and n>=3 to bound r(G)<= (3+8/3)/16=17/48<7/16. In the trivial case P=C4 gives a cyclic G; P=V4 gives r(G)=7/16 exactly only when H=1.

(b) |P|=8. In the nontrivial case K=C4, S(K)=11, S(P)<=43 (from the order-eight groups, or the cyclic order-sum bound). Thus r(G)<= (11+32/3)/64=65/192<27/64. In the trivial case a noncyclic P of order eight has S(P)=15,19,23,27 for C2^3,D8,C4 x C2,Q8 respectively. Equality requires P=Q8 and H=1.

(c) |P|=2. Trivial action gives cyclic G. Nontrivial action gives r(G)=r(D)*(S(N)+2n)/(4n^2). If n>=5 this is <=7/20<13/36. If n=3 it equals r(D)*13/36, so D=1 and G=S3.

These are mathematical repairs of published conclusions, not new original-solution units.

## 4. Exact fourth-value reduction

**Theorem.** A finite group has r(G)=31/144 if and only if it is one of:
- A4;
- C_(4m), with m odd and r(C_m)=31/99;
- V4 x C_m, with m odd and r(C_m)=31/63.

In particular the noncyclic fourth-value question reduces exactly to the odd cyclic equation 31/63, which the December preprint's invalid denominator argument did not solve.

Proof. The Sylow 2-subgroup P has order four. A cyclic subgroup A has index k<=4. Write K=core_G(A), so G/K embeds as a transitive subgroup of S_k. If G is not supersolvable, G/K cannot be supersolvable: the cyclic normal subgroup K admits a characteristic prime-factor series, which extends a supersolvable series of the quotient. Every subgroup of S_3 is supersolvable. Among the transitive subgroups of S_4, only A4 and S4 are nonsupersolvable (transitive orders are 4,8,12,24; orders four and eight are 2-groups). S4 has 2-part eight, impossible. Therefore G/K=A4. Since r(A4)=31/144, strict quotient monotonicity forces K=1.

If G is supersolvable, it has a normal odd Hall subgroup H. For completeness, induct on a normal prime-order subgroup L in a supersolvable series. If |L| is odd, take the preimage of the normal odd Hall subgroup of G/L. If |L|=2, L is central, and the preimage of the normal odd Hall of G/L is a solvable group of order 2 times an odd integer. Its Hall odd subgroup exists by Hall's theorem and is a direct factor complementary to central L, hence is the characteristic set of odd-order elements in the preimage. This proves normality. A Sylow 2-subgroup P gives G=H⋊P. If H is noncyclic, §2 gives r(G)<= (25/81)*(11/16)=275/1296<279/1296=31/144. Thus H=C_m.

Separate the central prime-power factors D from the active factors in H. The group is the coprime direct product of D and the active semidirect base. The following exhaustive cases concern the image of P in Aut(H).

If P=C4 and its image has order four, let a be the product of active prime powers with order-four action, b the product with order-two action. Then a>=5 (a prime p≡1 mod 4 is required), b>=1. The square of a generator moves all factors in a and fixes b; a generator moves both. From the coset formula,
r(base)=[S(C_a) S(C_b)+2a S(C_b)+8ab]/(16a^2 b^2)
<= (1+2/a+8/(ab))/16<=3/16<31/144.

If P=V4 and its image has order four, partition active prime powers by the three nontrivial characters, with products a,b,c. At least two products are nontrivial, and by relabeling these have a>=3, b>=5, c>=1. Each nonidentity element of P fixes exactly one character and moves the other two. Thus
r(base)<=(1+2/(ab)+2/(ac)+2/(bc))/16
<= (1+2/15+2/3+2/5)/16=11/80<31/144.

If the image has order two, put n=|N| for the active odd cyclic factors. The exact base ratio is
f(n)=(3 S(C_n)+w n)/(16 n^2)
with w=4 for P=V4, w=8 for P=C4. Because S(C_n)<=n^2, f(n)>=31/144 requires n<=9w/4, i.e. n<=9 or n<=18 respectively. The exhaustive integer table of surviving n (see Python and axiom-free Lean table) is:

| P | n | base ratio | required r(D) |
|---|---:|---:|---:|
| V4 | 3 | 11/48 | 31/33 |
| C4 | 3 | 5/16 | 31/45 |
| C4 | 5 | 103/400 | 775/927 |
| C4 | 7 | 185/784 | 1519/1665 |
| C4 | 11 | 421/1936 | 3751/3789 |

In the first two rows, 3 divides the denominator of r(D), so 3 divides |D|, contrary to coprimality with n=3. In the last three rows, 3 also divides the reduced denominator, hence r(D)<=r(C3)=7/9. Each required ratio is strictly greater than 7/9. All active cases are excluded.

The image must be trivial, so G=P x C_m. For P=C4, r(P)=11/16 and the required odd cyclic ratio is 31/99. For P=V4, r(P)=7/16 and the required ratio is 31/63. The converses follow by multiplication. QED.

## 5. All cyclic cases: rigorous prime-support lower bounds

Let G=C_n at one of the five targets. By parity n=2^e m with m odd and e=2,3,1,2,2 respectively. Divide by the exact 2-primary ratios 11/16,43/64,3/4,11/16,11/16. The required r(C_m) values are 7/11,27/43,13/27,31/99,211/2475, respectively. Include the V4 companion 31/63. Since the reduced denominator divides m^2, every prime in that denominator belongs to supp(m). Also
r(C_m)> product_{p in supp(m)} p/(p+1)
for m>1. The factors p/(p+1) increase with p. For fixed support size k and required set F, the product is minimized by taking F and the k-|F| smallest odd primes not in F. This yields the following exact lower bounds on the number of distinct odd prime divisors of m:

| target r(C_m) | forced primes F | min necessary k | last prime added at first lower-envelope crossing |
|---|---|---:|---:|
| 7/11 | 11 | 3 | 5 |
| 27/43 | 43 | 3 | 5 |
| 13/27 | 3 | 5 | 13 |
| 31/99 | 3,11 | 20 | 73 |
| 31/63 | 3,7 | 5 | 13 |
| 211/2475 | 3,5,11 | 751513 | 11406277 |

These are necessary support sizes, not existence claims. In particular a cyclic solution at 211/3600 would require at least 751513 distinct odd prime factors and at least 751514 distinct prime factors overall. This is not a finite upper bound.

Reproducibility: the accompanying standard-library Python checker uses a complete Eratosthenes sieve through 12,000,000 and directed integer rounding at scale 10^30. If L/S<=product<=U/S then floor(L*p/(p+1))/S and ceil(U*p/(p+1))/S remain certified bounds. It checks the immediately preceding lower bound >=target and the next upper bound <target. All earlier sizes have larger products. No float, approximate logarithm, or prime-density estimate is involved. At the final crossing, k=751512 lower bound has numerator 85252526133891777312803223211 at scale 10^30; k=751513 upper bound has numerator 85252518659716052865988117441. This computation was run through 20,000,000; the smaller certified sieve bound suffices.

## 6. Fifth-value structural reduction: joint action on large prime powers

**Theorem.** For any finite G with r(G)=211/3600, there is a normal cyclic Hall subgroup A whose order is precisely the product of the Sylow orders for primes p>17, with a complement B involving only primes <=17. For the subproduct A_43 of its Sylow factors of order q=p^a>=43, the action image B/C_B(A_43) has order at most four. The statement includes the trivial subgroup and action.

Take a cyclic subgroup of index k<=17 and its cyclic core K. Since G/K embeds in S_k, the entire Sylow p-subgroup for each p>17 lies in K and is characteristic in K, hence normal and cyclic. Their product A is a normal Hall subgroup, and Schur–Zassenhaus gives G=A⋊B. For b in B and prime-power factor Q of A, b acts by an automorphism of order prime to p. Such an automorphism either is trivial or acts fixed-point-freely on Q: its reduction modulo p detects nontriviality. The exact coset formula now holds as in §2, replacing 2-parts by the part coprime to |A|. Indeed in A⋊<b> the complements to A are A-conjugate by Schur–Zassenhaus (or use elementary coprime cyclic action on A), and the other commuting part is in C_A(b). Consequently
r(G) = (1/|B|^2) sum_{b in B} o(b) product_{Q fixed by b} r(Q) product_{Q moved by b} 1/|Q|.
This is an exact weighted multiplicative expression, not a heuristic.

Put L=C_B(A_43), d=[B:L]. All b outside L move at least one Q with |Q|>=43. Bounding all other factors by one and o(b)<=|B| gives
r(G)<= 1/d^2 + (1-1/d)/43.
If d>=5, let x=1/d in [0,1/5]; x^2+(1-x)/43 is convex, hence bounded by the larger endpoint, 1/25+4/215=63/1075. But 63/1075<211/3600 by the exact gap 1/154800. Thus d<=4.

This reduces the large-prime action to a common cyclic or Klein-four quotient. The only possible p>17 prime-power factors smaller than 43 have p=19,23,29,31,37,41 and exponent one. Central large primes factor off multiplicatively. A finite classification of the <=17 part, or a full solution of the remaining cyclic product equation, is not yet established.

## 7. Status and next obligations

- First three noncyclic values: independent replacement proofs of prior claimed results; no new count.
- Fourth: complete structural reduction, leaving two precise odd cyclic equations. In particular the noncyclic V4 family cannot be ruled out by the source's denominator argument. Seek a genuine arithmetic exclusion or explicit m.
- Fifth: large-prime action theorem and severe cyclic support obstruction. Seek solvable examples or a full exclusion, possibly by classifying cyclic-core complements and exploiting exact valuations.
- All author-level findings require independent mathematical review and scoped priority. No claim of full original solution, external publication, or full group-theoretic Lean formalization.
