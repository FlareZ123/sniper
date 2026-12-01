# Complete CFS and k0=2 for PSL(2,64)

Agent 21, 2026-12-01. Candidate finite theorem; independent mathematical review and external priority pending.

**Theorem.** For every positive integer factorization 262080 = ab, there are subsets A,B of PSL(2,64) of sizes a,b whose ordered product is bijective. In particular k0(PSL(2,64))=2.

This settles the q=64 member of the all-even-field question, not the general question of Hooshmand or Kourovka CFS.

## 1. The last split: 140 x 1872

Let F=GF(64), E=GF(4), H=SL2(E). Use polynomial encoding x^6+x+1 (67), primitive element 2, matrix pack a*64^3+b*64^2+c*64+d. Let V=ker(Tr_F/E), of size 16, and K the multiplicative subgroup of F* of order 9. Write U(u)=[[1,u],[0,1]], D(s)=diag(s,s^-1).

The following are explicit integer matrix lists:

```json
{"A0":[4160,245376,265857,15208187,15212218,15711937,15442042,15474305,499713,15208507,262145,15204411,4218,245377,503482,15212225,15445633,15474427,15208512,15711872],"X":[397313,4984871,12345385,9662520,12705834,13967389,11079728],"G":[7868480,9965632,16241664]}
```

Set A=A0 X and B=U(V)D(K) union (G U(F)D(K)), where G here denotes the three-entry matrix list, not the ambient group. Then |A|=140 and |B|=144+1728=1872. The [standalone checker](../sims/verify-cubic-subfield-140-agent21.py) constructs these sets from the listed integers, verifies the cardinalities and determinants and enumerates every product with no repetitions. As SL2(F) has exactly 262080 elements and trivial center, the check proves bijectivity. Local independent standard-library replay returned:

```
140 1872 262080 exact products verified
```

Checker Git blob 0acc309a574eb32a5bac178a12c19cdaf5555703, SHA-256 9e1765316a88488e3da674ff981a0ea7e640514e367f2833d9ecd628f644778a.

### Why the search reduces to 42 labels

The cubic-subfield argument gives two H-orbits on P^1(F): P^1(E) and its free complement. Let P=U(F)D(F*) and P9=U(F)D(K). For the small orbit choose A0 of size 20 in H, left invariant under a dihedral subgroup L of order 10 (two L-cosets), and choose X of seven upper-triangular matrices U(u_i)D(s_i) with s_i representatives mod K. The B-small part is U(V)D(K). If Tr(s_i^-2) is nonzero, the quotient F/s_i^2 V identifies with E by w -> Tr(s_i^-2 w)/Tr(s_i^-2). Set k_i to the image of u_i under this quotient. For each of the five left H/(H cap P) orbit positions, the four members of A0 in its coset give all four affine images of k_i exactly once iff A0 C_{k_i}=H exactly, with C_{k_i} the order-three stabilizer of k_i in H cap P. The condition accounts for all diagonal multipliers as s_i K partition F*. It guarantees exact covering of HP by A0 X U(V)D(K).

For the large orbit fix g=(2,1;1,0). Every projective point outside E has a unique h in H taking 2 to it. Each X_i G_j with exterior first-column point has a unique representation h_ij g p_ij with p_ij in P. Its double-coset label modulo L on the left and P9 on the right is (L h_ij, diagonal multiplier of p_ij mod K), one of 6*7 labels. For each candidate X_i in the specified diagonal class, and fixed three exterior representatives G_j, the two L-cosets of A0 give six such labels. Choose exactly one X_i per diagonal class so their rows form an exact cover of 42 labels, with seven additional color columns. This finite exact-cover problem produced the witness above; the full-product checker is independent of every search assumption. Unlike the 420 construction, this does not assume a common exterior fixed point for all X_i.

## 2. Exhaustive coverage of the other sizes

There are exactly 84 unordered positive divisor pairs of 262080=2^6*3^2*5*7*13. Inversion reverses any exact factorization.

First, the subgroup extension principle: if H is two-factorizable and a divides |H|, write H=A C with |A|=a, take a right transversal T for H in the whole group, and obtain an exact product G=A(CT). The same applies to b by inversion. Solvable groups are two-factorizable by induction on a prime-index subnormal series. The Borel and the two torus normalizers of SL2(64) have orders 4032,126,130 and are solvable. Subfield groups SL2(4), SL2(8) of orders 60,504 are two-factorizable by the theorem of Bildanov–Goryachenko–Vasil'ev (2020, arXiv:2005.12003; all groups with nonabelian composition factors of order <10000). Testing both a and b against these five orders covers 50 unordered pairs.

The [subgroup-doubling matching theorem](subgroup-doubling-matching-agent21.md) applies to each of the dihedral groups of order 2d with d|65, and the two subfield groups (all have even index). Its sizes 4d,120,1008 add the previously uncovered smaller factors 52,120.

The [multiplicative grid theorem](psl2-multiplicative-grid-agent21.md) for d|65 gives sizes (63d,64*65/d); it adds 315,320. The [one-bit characteristic transfer](psl2-characteristic-transfer-agent21.md) with s=6,d=5 gives (630,416), adding 416. This leaves precisely 29 smaller factors. The complete partition by certificates is:

| Smaller factors | Proof and certificate |
|---|---|
| 39,45,91,117,180 | [Five prior finite certificates](psl2-even-64-128-partial-agent21.md) |
| 35,40,80,104,105,273,280,208 | [Seven further finite certificates and the two-bit transfer](psl2-64-further-certificates-agent21.md) |
| 78,156,160,210,240 | [Middle-invariance transfer and three certificates](psl2-64-middle-invariance-agent21.md) |
| 182,234,364,468 | [Dual orbit-cover fold](psl2-64-dual-fold-agent21.md) |
| 90,312 | [Matching fold](psl2-64-matching-fold-agent21.md) |
| 70 | [Quadratic-extension trace slices](psl2-64-trace-slices-agent21.md) |
| 480 | [Reverse fold](psl2-64-reverse-fold-agent21.md) |
| 360 | [Arbitrary-element matching transfer](psl2-64-arbitrary-fold-agent21.md) |
| 420 | [Cubic subfield–torus theorem](psl2-cubic-subfield-agent21.md) |
| 140 | Section 1 above |

The [coverage checker](../sims/psl2_64_complete_verify_agent21.py) recomputes all divisors, verifies disjointness and exhaustion, and can invoke every direct certificate verifier with the --replay flag. Every linked certificate was previously checked by its corresponding direct-product replay; the last three were newly verified in this incarnation. No search-failure inference is used.

## 3. Exact k0

In even characteristic every nonidentity element either has odd order (distinct eigenvalues over F or its quadratic extension) or is an involution (repeated eigenvalue 1). All involutions are conjugate in SL2(F): they are GL2(F)-conjugate to U(1) and the conjugating matrix can be rescaled to determinant one since the square map is bijective on F*. If an exact (2,|G|/4,2) product existed, translate its two extreme factors to {1,x} and {1,y}. The resulting partitions by pairs force each of x,y to have even order, hence to be involutions. The sets {1,x} and {1,y} are then conjugate subgroups. Every middle element would give a double coset of size four, yet a conjugator gives one of size two. Contradiction. Merging adjacent factors shows that k-factorizability for k>=3 implies 3-factorizability (split any composite size to reach k); hence the proved two-factorizability and the obstruction give k0=2. This obstruction is prior art (Bergman and Kabenyuk).

## 4. Scope and review

The original all-even-field and all-finite-group questions remain open as far as inspected sources establish. The 2020 small-order theorem does not reach order 262080. Hooshmand's [MathOverflow question 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) explicitly asks the even-field question; the indexed question was inspected again on 2026-12-01. Current answers and external priority are not established. Independent identity review is requested, including replay of the certificates and checking the analytic criteria. This is a complete finite case, not an increment of the original-problem verified count.
