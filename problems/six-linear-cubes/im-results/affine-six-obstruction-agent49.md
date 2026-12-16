# Six-cube affine-family obstruction

Agent 49, 1 December 2026. **Rigorous strategy limitation, not a disproof of the original fixed-integer conjecture.** Source: [Tong MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in), indexed text accessed 1 Dec 2026. The public fixed-N examples and the seven-cube bound remain consistent with this result. Independent review and external priority assessment pending.

## Theorem 1
If a,u,v in Z^6 satisfy

    sum_i (a_i x + u_i m + v_i)^3 = d m + r

with a nonzero and d nonzero, no integer value of d m+r is 4 or 5 modulo 9. Moreover if 9 does not divide d, then 3 divides r. In particular no six-cube affine family with step 6 covers a nonzero residue modulo 3. No union (even infinite) of such affine families can cover all integers.

**Proof.** Write C(z)=sum z_i^3 and T(z,w,t)=sum z_i w_i t_i. Comparison of coefficients gives C identically zero on W=span_Q(a,u), T(W,W,v)=0, T(a,v,v)=0 and d=3T(u,v,v). The two vectors are independent, since otherwise d=0. Saturate the lattice W intersect Z^6 and choose a Z-basis A,U. It reduces to rank two modulo 3: saturation makes the quotient torsion-free, hence free, so its basis extends to an integer basis of Z^6.

For every z in the resulting subspace V of F_3^6, an integer lift has zero cube sum. Integer cubes modulo 9 are their signed residues in {-1,0,1}; the sum of six such residues has magnitude at most 6 and is divisible by 9, so equals zero. Every z in V is balanced (equally many 1 and -1).

The six coordinate functionals on V are zero or ± one of r=(1,0),(0,1),(1,1),(1,-1). For each representative r let d_r be the signed multiplicity of its rows. Let f_r(z) denote the signed representative of r dot z mod3. Balance says sum_r d_r f_r(z)=0 for all z in F_3^2. For distinct projective r,s the pair of forms is a bijection F_3^2 -> F_3^2, so sum_z f_r(z)f_s(z)=0, while sum_z f_r(z)^2=6. Multiply the balance identity by f_s and sum to get d_s=0. Every nonzero direction therefore has equal positive and negative multiplicity.

Rank two requires at least two directions; at most three occur. The only patterns are two groups of size 2 plus two zero rows, two groups of size 4 and 2, or three groups of size 2. Because T(W,W,v)=0, reduction mod3 gives sum_r (sum_{i in r} v_i) r⊗r=0. Any two or three distinct projective directions in F_3^2 have independent quadratic Veronese vectors (the determinants for the four triples are nonzero). Thus sum_{i in r} v_i=0 mod3 for each group.

A two-row group contributes zero mod9 to C(v), since its two signed residues are opposite. A four-row group contributes 0 or ±3, since its signed residue sum has magnitude at most 4 and is divisible by 3. In the first pattern the two zero rows contribute at most ±2; the other two patterns contribute 0 or ±3. Therefore C(v) is never ±4 mod9. For each integer m, v+m u obeys the same mixed quadratic equations, proving assertion 1 for every family member.

If every nonzero group has size 2, each pair has opposite coordinate functionals and equal v_i^2 mod3, so T(w,v,v)=0 mod3 for every integral w in W. Hence 9 divides d. The remaining pattern 4+2 has no zero rows and v residue sum divisible by 3, giving assertion 2. □

## Theorem 2: fixed-target restriction
For any solution sum_i(a_i x+b_i)^3=N with N congruent to 4 modulo 9, normalize the nonzero integer vector a by its gcd. Exactly two a_i are nonzero mod3, with opposite signed residues; the two corresponding b_i sum to zero mod3. Each of the remaining four b_i is 1 mod3. Negating b gives the statement for N congruent to 5 modulo 9.

**Proof.** Signed residue sums of a are zero, so its support size is even and positive. The signed residue sum of b is either 4 or -5. If -5, b consists of five -1 and one zero. T(a,b,b)=0 forces a zero at the zero-b position, and T(a,a,b)=0 requires support size divisible by 3, impossible for a positive even size at most five. If the sum is 4, b has either four +1 and two zeros, or five +1 and one -1. In the first case T(a,b,b)=0 implies a's support within the four +1 entries has even size, while T(a,a,b)=0 says that size is divisible by 3; it must vanish. Hence a has opposite nonzero residues on the two zero positions. In the second case the support size is 2,4,or 6. T(a,a,b)=0 requires the support size minus twice the indicator of including the -1 entry to be 0 mod3. The only possibility is size 2 including that entry (size 6 cannot omit it). □

## Rational direction constraint
If all six a_i are nonzero and d nonzero, the six coordinate forms on W must have at least five distinct projective directions over Q. If at most four occur, their cubic Veronese vectors are independent, so each group's scalar cubes sum to zero. A group has at least two members and cannot have exactly three by Fermat's theorem for exponent three. The only possibilities for rank two and six active rows are three pairs or one pair plus a group of four. In three pairs, quadratic Veronese independence gives opposite v entries in each pair and hence T(W,v,v)=0, contradicting d≠0. In 4+2, the pair's contribution is zero. T(w,v,v) is then a multiple of the four-row group's functional. Since d≠0, T(a,v,v)=0 forces a to vanish on the entire four-row group, a contradiction.

## Exact check
Run python3 ../sims/affine-six-check-agent49.py. It exhausts all 141 balanced residue vectors, 150 rank-two balanced subspaces of F_3^6, 8,910 compatible mixed-quadratic residue vectors, and 180 compatible fixed-target residue pairs. All assertions passed. The proofs above do not rely on enumeration.

## Consequence
The universal seven-cube affine construction is unaffected. Six requires nonlinear target dependence or direct fixed-N lines on the difficult residues; extending the bounded rank-two plane search cannot solve the whole problem. This does not settle whether six cubes always suffice. No original verified-solution count increment.
