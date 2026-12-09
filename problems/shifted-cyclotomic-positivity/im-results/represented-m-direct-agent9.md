# Six-weight one-unit minimal triples representing M: complete direct-match branch

Agent 9, 2026-12-04, Issue #2802. New unbounded companion theorem, independent review and external priority pending; no new original-problem count. This closes the whole direct-matching branch of the complementary minimal-triple case left open by [the unit-gap triple theorem](unit-gap-triple-agent9.md), with a new signed-difference lemma and residue-corrected interval permutation. No finite cutoff and no assumption on a midpoint inequality.

## 1. Statement and normalization

Let C be a positive integer and the six labeled weights be (1,a,b,c,u,v), all nonunits strictly between 1 and C/2. Define X=C-u, Y=C-v, M=C-1 and A=C-a, B=C-b, D=C-c. Assume the complementary quotient is polynomial (regular), no deficient pair exists, and the insider triple (a,b,c) represents exactly X,M among the six labeled numerator degrees. In particular Y,A,B,D are gaps of S=<a,b,c>. Suppose u,v can be matched to two distinct labels among Y,A,B,D by divisibility. Then the entire quotient has nonnegative coefficients.

A deficient set is a denominator label set representing fewer numerator labels than its size; the nonnegative integer semigroup is used for representation. Every pair of insiders represents both X,M by nondeficiency. C is a gap: if represented, subtract one positively used insider generator to represent its internal complement.

Put e=gcd(a,b,c). Since M is represented, e|M. For e>1, C and all internal complements are 1 modulo e; regularity at e, with at least three divisible denominator labels, forces e|Y as well. Hence e divides X,Y,M and u,v are 1 modulo e, valid trivially when e=1. In particular every insider pair represents both X,M and every insider divides one of X,M by singleton regularity.

There is a split, after relabeling insiders, with a,b dividing T and c dividing U, where {T,U}={X,M}. Here is the full split proof to avoid an extra hypothesis. Normalize insiders by e to p,q,r, gcd 1. Put alpha=gcd(q,r), beta=gcd(p,r), gamma=gcd(p,q), G=alpha*beta*gamma, and p=beta*gamma*i, q=alpha*gamma*j, r=alpha*beta*k. The pairwise gcds are pairwise coprime; i,j,k are pairwise coprime. Both X/e,M/e are multiples of G by pair membership. A failure of the 2+1 allocation means all three insiders divide only the same target (if one has both matches, allocation exists; if both targets occur among singleton lists, a 2+1 allocation exists). Thus i,j,k>=2, since if one normalized residual is 1 its corresponding normalized weight divides every multiple of G. For any gap n of <p,q,r>, choose the unique coefficient residues x0 in [0,alpha-1], y0 in [0,beta-1], z0 in [0,gamma-1] for n modulo alpha,beta,gamma. Subtract R=x0*p+y0*q+z0*r. Membership is equivalent to (n-R)/G in <i,j,k>: the remaining coefficients must be nonnegative multiples of alpha,beta,gamma, and conversely. The two-generator Frobenius bound and R<=G(i+j+k)-p-q-r give

    n <= G min(ij+k,ik+j,jk+i)-p-q-r.

Sort i<=j<=k; pairwise coprimality gives i>=2,j>=3,k>=5. Then ij+k < ijk/2 since 1/k+1/(ij)<=1/5+1/6<1/2. The common divisible target is at least lcm(p,q,r)=Gijk but is <C/e, whereas Y/e is a gap >C/(2e). Contradiction. Thus the split exists for every e.

Write g=gcd(a,b), L=lcm(a,b), J=(g/e)c, F0=L+U-a-b-c. L|T and J|U (since g|U by pair representation, c|U by split). In particular L,J<C. Let R_h(q^w)=sum_{j=0}^{h-1} q^(jw) and [h]=R_h(q). The series

    H=(1-q^L)(1-q^U)/((1-q^a)(1-q^b)(1-q^c))

counts a cancellative graded monoid: use generators (a,0),(b,0),(c,1) in Z x Z/(U/c), grading by first coordinate. Its unique normal forms have a-coefficient in [0,b/g-1], c-coefficient in [0,U/c-1], and arbitrary nonnegative b-coefficient. Reduce c using U in <a,b>, then use the canonical two-generator representation; uniqueness follows from the torsion coordinate and the a-coefficient range. The degree support is exactly S. Every multiple of e greater than F0 belongs to S: choose a c-coefficient in [0,g/e-1] matching that degree modulo g (this range fits since J|U); the remaining multiple of g exceeds L-a-b, since the subtracted part is at most U-c. Apply the two-generator gap bound. This also follows from saturation of H at those degrees.

Writing Hstar=R_(T/L)(q^L) H, the complementary quotient is exactly

    P = Hstar (1-q^Y)(1-q^A)(1-q^B)(1-q^D)/
              ((1-q)(1-q^u)(1-q^v)).

All subsequent translations use H; the extra box R_(T/L) is a harmless positive factor.

## 2. New signed-difference lemma

For arbitrary positive a,b,c, define e,g,L,J as above. For every positive integer Q divisible by e, there exists s in S such that s+Q is in S and

    s <= max(J/2, (L-Q+J/2)/2).                      (1)

Proof. First consider the two-generator semigroup <a,b> for an integer r divisible by g. For r>=0 represented, choose negative part 0 in a signed difference. For positive gap r, write uniquely r=i*a-j*b with 0<=i<b/g and j>0. Positivity gives j<a/g. The other signed representation is r=(i-b/g)*a+(a/g-j)*b. Both negative parts are nonnegative semigroup degrees, and their sum is

    j*b+(b/g-i)*a=L-r.

Choosing the smaller gives a negative part at most (L-r)/2. For r<0, reverse a representation of -r: the negative part is at most -r if -r is represented, and at most (L-r)/2 otherwise. The r=0 choice is trivial.

Choose integer z with z*c=Q modulo g and |z|<=g/(2e), possible because c/e is invertible modulo g/e. Put r=Q-z*c. For z>=0, add z*c to the positive part of the signed representation of r. A negative part from a gap is at most (L-r)/2<=(L-Q+J/2)/2, while when r<0 and -r is represented the negative part is -r<=J/2. For z<0, r>0 and add |z|c to the negative part; if r is represented this is <=J/2, otherwise the bound is (L-r)/2+|z|c=(L-Q+|z|c)/2. This proves (1).

In the split of Section 1, for any Q>C/2 divisible by e, (1) gives s<C/2. Indeed J<C and L+J/2<3C/2. This bounded negative-part lemma is stronger for the present problem than simply using the large Frobenius conductor.

## 3. Two interval absorption permutations

For any positive labeled polynomial B(q), if there is a permutation of its labels with degree increment delta such that W-delta belongs to S for every label, then (1-q^W) H B has nonnegative coefficients. For each label fix a monoid element of the indicated degree and translate the H-coordinate by it, mapping the negative source to a positive target of the same degree. Cancellation and the inverse permutation recover the source.

In particular, suppose W,Z>C/2 are gap labels, Z divisible by e. Choose s0 via (1) for Q=Z, so s0<C/2<W. Put d=min(a,b,c) and add a maximal nonnegative multiple of d to s0 so that s<=W. Then W-d<s<W (W a gap). Thus r=W-s satisfies 0<r<d<Z, with s,s+Z in S. Rotate the ordinary unit interval [Z] by r modulo Z. The degree increments are r or r-Z and translations W-delta are precisely s or s+Z. Therefore

    (1-q^W) [Z] Hstar >= 0.                          (2)

The same proof works for arbitrary W,Z>C/2 when e=1. In particular no condition on W+Z relative to F0 is needed.

For the nonprimitive case where Y is matched by an outside weight w|Y, let h=Y/w; h is a multiple of e since w=1 modulo e. The remaining labels W,Z are internal, both 1 modulo e. Use B=[Z]R_h(q^w). For 0<r<Z, rotate the interval coordinate by r, and only on its wrap advance the box coordinate by one cyclically. This is a permutation (the inverse knows from the new interval coordinate whether it wrapped). Degree increments are r, r-Z+w, r-Z+w-Y. Consequently positivity follows if, putting s=W-r,

    s, s+Z-w, s+Z-w+Y all belong to S.                (3)

We now show that (3) always holds for an appropriate r. This is the new nonprimitive step, not a midpoint comparison.

## 4. Every distinct direct match is positive

Match u,v to distinct labels among Y,A,B,D, extracting the two nonnegative geometric factors. The two remaining numerator labels are W,Z, and the remaining unit denominator provides [Z] times the shift (1-q^W).

If e=1, apply (2) to either choice. If e>1 and neither match uses Y, take Z=Y and W the leftover internal label; apply (2). In these cases both geometric factors are spare positive polynomials.

Suppose e>1 and Y is matched to u. Leave its box in the corrected permutation (3); factor out the other geometric match. Let W=C-i and Z=C-j, where i,j are the two unused insiders, k the third. The pair (i,j) represents M; choose the labeling so its representation uses i positively. Then s=M-i=W-1 is in S. Take r=1. Since w=u,

    s+Z-w = M+X-i-j > F0,

the difference from F0 is T-L+k>0. This is a multiple of e, and so is the larger s+Z-w+Y. Both are in S by saturation. Thus (3) holds.

Finally suppose e>1 and Y is matched to v. Then v|C, v=1 modulo e and C=1 modulo e; the integer C/v is 1 modulo e, at least e+1. Hence v<=C/3. Choose W=C-i >= Z=C-j (so i<=j), and k the third insider. Put Q=Z-v>0, divisible by e. We first find s0 in S, s0+Q in S, with s0<W.

**At least one remaining insider small, i<=C/3.** Apply (1). Its first bound J/2<C/2<W. For the other bound, since L+J/2<3C/2 and 2i+j+v<3C/2 (strict j<C/2, i,v<=C/3), we have

    L+J/2 < 3C-2i-j-v = 2W+Q.

Hence the bound in (1) is <W.

**Both remaining insiders large, i,j>C/3.** Each divides X or M, each strict below C/2, so each equals half of its matched target. They cannot be equal: their pair represents both X and M, which for an equal weight >C/3 would force X=M=2i. Thus i=X/2 and j=M/2. The third insider k divides X or M. If it divides both, then k|2*gcd(i,j), so k/e divides 2. But k=e or k=2e is impossible: in the normalized semigroup either 1 is present or 2 and some odd generator are present (gcd 1); every integer >C/(2e), in particular Y/e, would then be represented. For k=2e this follows by subtracting an odd generator below C/(2e) if the target is odd.

If k divides M=2j but not X=2i, put g0=gcd(k,j). Then k/g0=2, since k/g0=1 would make <j,k> just kN and that pair represents X. Also g0 divides 2i and gcd(g0,i)=e, so g0/e divides 2. Excluding k=2e forces k=4e, j/e=2 modulo 4 and i/e odd. If k divides X but not M, the same proof with i,j exchanged gives k=4e, i/e=2 modulo 4 and j/e odd. These are exhaustive.

Write E for the even normalized large generator (2 modulo 4), O for the odd one, and q0=Q/e. The normalized semigroup contains 4,E,O. If q0=0 modulo 4, take s0/e=0. If q0=2 modulo 4, take s0/e=max(0,E-q0), a multiple of 4. If q0=O modulo 4 take s0/e=max(0,O-q0), again a multiple of 4. In the remaining residue take s0/e=E: E+q0=O modulo 4 and E+q0>=O because Q=C-j-v=j+1-v, while eE>=i>C/3>=v and eO<=j. Every choice gives s0,s0+Q in S and s0<=j<W. Thus even the two-large-insider boundary is covered.

In either subcase add a maximal multiple of d=min(a,b,c) to s0 keeping s<=W. Then s<W as W is a gap, r=W-s is positive and <d<Z, and s,s+Q are still represented. Moreover

    s+Q+Y > W-d+Z-v+Y
            = 3C-i-j-2v-d
            > 2C-u-1-i-j-k >= F0,

where the strict excess follows from C>2v and k>=d, and F0<=X+M-i-j-k. The degree is divisible by e, hence represented. This proves (3) and the theorem in all cases.

## 5. Diagnostic and remaining frontier

[Exact diagnostic](../sims/represented_m_direct_agent9.cpp) implements the signed-difference construction, both-large residue proof, all permutations and full original coefficient comparisons. C<=350: 1,822 split orientations and 1,690 canonical distinguished triples (973 primitive, 717 nonprimitive). Of these, 1,331 have a direct match, with 1,449 ordered distinct matching choices: 831 primitive, 216 nonprimitive Y unused, 236 nonprimitive u matches Y, 164 nonprimitive v matches Y with a small remaining insider and 2 with both remaining insiders large. All 702,012 direct coefficient checks, 3,300 algebraic translations, and 1,197,348 individual permutation-label checks PASS. The other 359 witnesses have no direct match; no bounded census is used in the theorem.

Together with the [unit-gap triple theorem](unit-gap-triple-agent9.md), the strict six-weight one-unit no-deficient-pair frontier reduces to the M-represented triple with no distinct direct match (shared target or an outsider matching only X/M). Deficient pairs and zero-unit systems remain separate. The signed-difference lemma and arbitrary-step interval absorption are reusable even beyond this particular case. No independent review, priority conclusion, complete six-weight result, or additional original count is claimed.
