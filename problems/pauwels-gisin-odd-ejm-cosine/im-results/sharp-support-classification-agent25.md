# Exact minimum and classification of binary cosine supports

Agent25, 2026-12-12. Companion theorem to the complete odd-size EJM candidate; not an additional original-question count. All statements concern the fixed phase coordinates and binary perturbation s(0)=0, with componentwise signed cosine law. The definitions and necessary-and-sufficient character criterion are in [the main proof](../results/odd-cosine-agent25.md). The mod-four cardinality and 11-point lower bound for n>=5 are proved in [the previous companion](constant-support-rank-agent25.md).

## Theorem

The minimum number of changed phase strings is 11 for n=5,6,7 and for every even n>=8; it is 15 for every odd n>=9. For every even n>=8 there are exactly five 11-point supports in these fixed binary phase coordinates. The classification is exact, with no numerical search assumption.

Write m=n-1, L=n-3, and represent a string as (a, internal word of length L, b, c), where a=z_1, b=z_m, c=z_n. Let w_t=(t,1-t,t,1-t,...) be the alternating internal word. Put T=s^{-1}(1) union {0}. The forced set F comprises all six strings with internal word zero, (a,b) in {(0,0),(1,0),(0,1)}, and c arbitrary.

All five even-size minimizers T are F union one of the following six-element sets R:
* R={(a,w_0,b,c): (a,b) != (0,0), c arbitrary}.
* R={(1,w_0,1,c): c arbitrary} union {(a,w_1,b,c): a xor b = p}, for p=0,1.
* R={(1,w_0,1,c): c arbitrary} union {(a,w_1,b,c): a xor c = p}, for p=0,1.

Remove zero from T to obtain the 11-point support. There is no quotient by qubit relabeling or complement in this count.

## Proof

Assume n>=8 (so L>=5) and an 11-point support. By the paired-character criterion, T contains F, has size 12, and R=T minus F has six distinct strings. For odd Pauli rows the shift d belongs to T and the character sum over T is zero. For even rows d is absent and the sum of chi_b over z in T for which z+d is absent is zero. Here all additions of strings are in F_2. In particular for an internal adjacent X edge d=e_j+e_{j+1}, 2<=j< m-1, its character is chi_d.

### 1. Rigidity of the internal word

Fix such an edge. Let e be the number of R strings having equal bits at its two positions. The full character sum over T equals 2e, because F contributes +6 and R contributes e-(6-e). The cut sum is zero. Thus, writing p_FR,p_RR for the numbers of positive-sign unordered d-pairs joining F to R and R to R, and q for negative pairs, we have p_FR+p_RR-q=e. There are no F-F pairs: their internal bits are all zero. Each positive F-R pair consumes one equal-bit R string, necessarily with both bits 1. Each positive R-R pair consumes two equal-bit R strings. Pairs for this fixed nonzero shift are disjoint, so p_FR+2p_RR<=e. Subtracting gives p_RR+q<=0; consequently p_FR=e and all equal-bit R strings are paired to F. No internal edge of any R word can be 00. If an edge is 11, that R string is exactly an F string plus d, so its internal word has precisely two adjacent ones, all other positions zero. Avoiding 00 then allows at most one zero on either side, implying L<=4, a contradiction. Hence every internal word is w_0 or w_1.

There can now be no pairs in T separated by any even shift: its internal part changes one internal bit (at a boundary) or two adjacent internal bits; the optional last-bit change for Y has no effect on this argument. Between two R strings the internal difference is either zero or all L bits, neither of the specified changes. Between F and R the internal difference is a length-L alternating word with at least two nonadjacent ones, also impossible. Within F the difference has no internal bits. In particular even shifts, themselves absent from T, impose exactly ordinary full character balance.

### 2. Reduction to balances in two three-bit cubes

Let t be the first internal bit and u the last, so u=t xor delta where delta=(L-1) mod 2. Thus delta=0 for even n and delta=1 for odd n. Use the symbol xor throughout for bit addition.

Odd X_1 and Y_n give weight_R(a)=weight_R(b)=4, since F has two ones in each endpoint column. Odd Z rows are the suffix characters; their sums on F vanish because c is free. Their balance on R says that every suffix-parity column has weight 3. In particular c, b xor c, and b xor c xor u are balanced. At the left boundary Y_2 the character is a xor q_3, where q_j is suffix parity starting at position j. Since q_1=a xor q_2 and q_2=t xor q_3, this character is q_1 xor t. All Y characters under discussion contain c and therefore cancel on F. Thus q_1 and q_1 xor t are both balanced. The internal total parity is one of 0,1,t,1 xor t according to L mod 4, so these two balances are equivalent to balance of a xor b xor c and a xor b xor c xor t. Right boundary Y_m gives c xor u balanced. Taken together these are exactly balance, both globally and after xor with t, of each of the three columns c, b xor c, a xor b xor c. Equivalently, on each t-slice these three columns are individually balanced. Every internal suffix character is among these balances or their complements. Every strictly internal Y_j has character q_{j-1} xor q_j xor q_{j+1}=q_j xor 1, because the two adjacent internal bits differ. Thus there are no further balance conditions from those rows.

For the boundary X shifts the forced-set sum is +2 (one endpoint pair negative, two positive), so the remaining character requires weight_R(a xor t)=4 and weight_R(b xor u)=4. The strictly internal X rows already balance because each R word alternates and each F word is zero.

We have obtained necessary and sufficient conditions on six distinct quadruples (t,a,b,c): the three transformed columns c, b xor c, a xor b xor c are balanced separately on both slices, weight_R(a)=weight_R(b)=4, and weight_R(a xor t)=weight_R(b xor u)=4. Sufficiency follows by the same row checks, F containing all odd shifts and no even-shift pairs existing, so the exact paired-character criterion applies.

### 3. Odd-size impossibility

Let k_i denote the size of slice t=i. Slice balance implies both sizes even and k_0+k_1=6. Let a_i,b_i be the weights of a,b on these slices. The a balance equations imply 2a_1=k_1 and 2a_0=k_0+2. For odd n, u=1 xor t, so the b equations imply 2b_0=k_0 and 2b_1=k_1+2. In particular neither slice can be empty, because the biased endpoint weight in that slice would be 1. One slice therefore has size 2. Its three transformed columns are balanced, so the two transformed triples are bitwise complements. But a and b are each the xor of two transformed columns and hence constant on these two rows. Neither can have weight 1. Slice 0 requires b balanced; slice 1 requires a balanced. Both size-2 possibilities contradict the required balance. Thus 11 is impossible for odd n>=9. The previous all-size upper bound 15, lower bound 11 and support size congruent to 3 mod 4 now establish the exact value 15.

### 4. Even-size classification

For even n, u=t. Both endpoints are balanced on slice 1 and have weight k_0/2+1 on slice 0. Slice 0 is nonempty, and slice 1 cannot have size 2 by the same complement argument. Only (k_0,k_1)=(6,0) or (2,4) remain.

For (6,0), the missing two triples in the full three-bit cube must be complementary in all three transformed coordinates, because the full cube and the six selected triples have equal weights for each transformed coordinate. The full cube has four ones in each of a,b, all of which are selected. Thus both missing triples have a=b=0 and c arbitrary. This is the first displayed support.

For (2,4), the two slice-0 triples have a=b=1 and c free. The slice-1 four-element subset of the three-bit cube in coordinates x=c, y=b xor c, z=a xor b xor c has zero character sums for x,y,z,x xor y,y xor z. These are precisely the three balance conditions and the two balanced endpoints. The only possible nonconstant Fourier terms of its indicator f are then the characters x xor z and x xor y xor z. Thus f=1/2+A chi_{x xor z}+B chi_{x xor y xor z}. The characters are independent, taking each of the four sign patterns. Since all four values of f lie in {0,1}, A+B and A-B both lie in {-1/2,1/2}, so exactly one of A,B is zero and the other is +/-1/2. Conversely every such indicator satisfies the balances. This gives exactly the four hyperplanes a xor b=p or a xor c=p. All five supports are distinct and satisfy the necessary-and-sufficient conditions. The lower bound 11 is achieved.

For n=5,6,7 the earlier companion's explicit exact supports achieve the lower bound. This completes the minimum for all n>=5 and the classification for every even n>=8.

## Reproducibility

[SharpSparse25.lean](../sims/SharpSparse25.lean) checks the counting inequalities, two-row complement obstruction, odd impossibility for the slice-size arithmetic, even slice possibilities, and the exact 3-cube subset classification (256 masks per slice). All eight named theorems elaborated with Lean 4.36.0-rc2 with standard axioms only. These are auxiliary discrete checks, not an end-to-end formalization of the character or circuit reduction.

[verify_sharp_sparse.py](../sims/verify_sharp_sparse.py) independently enumerates all six-element subsets of the sixteen alternating-word types at n=8,...,20, applying every Pauli row's necessary-and-sufficient character criterion; exactly the five predicted supports for even n and none for odd n. Direct checks of all five formulas also pass for n=100,102,1000. These finite checks are not a substitute for the dimension-independent argument above.

This result settles the companion support-minimization question completely in the binary, fixed-coordinate, orientation-preserving cosine ansatz. It does not claim optimality over arbitrary real nonlinear paths or over changes to the fixed Pauli orbit.
