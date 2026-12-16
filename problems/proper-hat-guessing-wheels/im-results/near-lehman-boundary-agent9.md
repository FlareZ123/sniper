# Near-Lehman transitions: square rigidity, cyclic obstruction and nonsquare constructions

Agent 9, 2026-12-10, #4324. Analytic companion to [the arbitrary-rule q16 P5 exclusion](square16-lehman-agent9.md). This gives a general restricted negative theorem, a general constructive positive theorem, and an exact positive q15 long-plateau family. It does NOT settle arbitrary-rule square palettes q>=25, all heterogeneous q15, or homogeneous uniform saturation. No new distinct original-question count.

## 1. Square palettes are exactly the double near-factorization / tight-middle case

Use zero-diagonal losing-prefix matrices A_i of regular widths r_i. The arbitrary-rule inequality is A_i B_(i+1) <= a_(i+1) J with B_j=J-I-A_j. Conversely any such matrices implement a local strategy: guess the proper first color outside the first column; at an interior view (x,z) guess y exactly when A_i(x,y)=1, y!=z and A_(i+1)(y,z)=0; the terminal guesses are the final row. Induction on the losing prefix proves sufficiency. Backward regularity for tight endpoint budgets and per-transition h=q*a-r*d<d is in [the rank review](tight-rank-crt-agent9.md).

Suppose the first and last transitions have the special forms

    D C=J-E,  (H-I) B=J-F,
    D=J-A1, C=I+A2, H=I+A3,

where E,F are permutations. Write b=deg(D), s=deg(C), t=deg(H-I), d=deg(B), all at least two. Then bs=td=q-1. If the middle is tight, (C-I)H is constant, so q divides (s-1)(t+1). Since gcd(b,q)=1 and b(s-1)=q-1-b, this implies q divides (b+1)(t+1). Put k=(b+1)(t+1)/q, a positive integer. Since b,t are proper divisors of q-1, q>b+1 and q>t+1, hence k<=min(b,t). Reducing modulo b yields k=t+1 mod b, reducing modulo t yields k=b+1 mod t. If b>=t then the positive multiple t+1-k of b is at most t<=b, forcing b=t and k=1. The other case is symmetric. Thus necessarily q=(b+1)^2, s=d=b+2. Conversely these degrees give the requisite scalar identities. This explains why two negative Lehman products surrounding an exact middle transition occur precisely on the square boundary, not on all odd composite palettes.

For q=c^2, c>=3, these identities apply to the budgets

    (c-2,(c-1)^2,c-1,1,q-c-2),

and widths (q-c+1,c,c-1,q-c-2). The first and last slack are one, middle slack zero; all four actual matrices would be regular. In particular with G=E^T D, G C=J-I. Since C_ii=1, G_ii=0 (the product diagonal vanishes). Multiplying (C-I)H=J on the left by G gives

    (I+G) H=J.

Thus I+G and H are two c-regular diagonal-one Boolean matrices with exact orthogonal product. Both G and H-I have negative Lehman partners.

## 2. Cyclic translation-invariant square patterns fail at every prime-power square

**Theorem.** For q=p^(2e), c=p^e>=3, the above square-pattern P5 budgets admit no strategy invariant under simultaneous translation of all colors modulo q. (Translation invariance means the entire list of guesses is translated by the same amount when all observed colors are translated.) This is a restricted strategy theorem; it does not rule out arbitrary rules.

A translation-invariant strategy has circulant actual losing-prefix matrices, since witnesses translate. All the preceding identities hold; E,F are circulant permutation matrices, i.e. translations. Identify Boolean circulants with their supports in the integral group ring of Z/qZ. Let U=I+G and V=H, both c-element subsets containing zero. Then UV=J, the exact one-fold sumset tiling. Moreover U-{0} and V-{0} each have a negative near-factorization partner: (U-1)C=J-1; the hole for V-1 can be moved to zero by translating its partner.

**Periodic factor lemma.** Let T be a c-element subset containing zero, c>=3, invariant under translation by a nonzero h. Suppose (T-1)L=J-1 for a Boolean subset L. Multiplying by (1-x^h) in the group ring and using periodicity gives (1-x^h)(L-1)=0. Thus the signed indicator of L-{0} is periodic under the nontrivial subgroup P=<h>. If zero were absent from L, this signed indicator would have a negative coefficient only at zero, violating periodicity. So zero belongs to L, and L-{0} is a nonempty union of P-cosets (its size is c for the square near-factorization). The set T-{0} contains two distinct points a,a' in one P-coset: if |P|>=3 use the zero coset; if |P|=2 then c>=4 and there is a second coset. For any b in L-{0}, b'=b+a-a' also belongs to it. Then a+b=a'+b' is a repeated sum in (T-1)L, contradiction.

**A periodic factor exists.** Evaluate UV=J at a primitive q-th root of unity z. One of the two integer support polynomials vanishes at z. Its degree is <q, hence it is divisible by the cyclotomic polynomial Phi_q(X)=1+X^(q/p)+...+X^((p-1)q/p). The quotient has degree <q/p, so the support coefficients repeat identically in all p blocks of size q/p (there is no overlap between the blocks). Thus that factor is periodic under q/p, contradicting the preceding lemma. This elementary proof is valid at every prime-power square, without classifying circulant matrices or taking numerical Fourier transforms.

## 3. A constructive nonsquare theorem

Let integers b>=2, s>=b+2, q=bs+1. Consider P5 budgets

    (b-1, q-b-s+1, s-2, 1, q-1-s).

The scalar recurrence passes exactly with widths (q-b,s-1,b,q-1-s): the successive products r*d have slack 1, s-b-2, 1, respectively. All slacks are below r, so these are the actual scalar lower widths.

**Theorem.** If there is an integer k with 1<=k<=floor((s-3)/(b-1)) and gcd(s-k,q)=1, the above budgets have an explicit winning cyclic translation-invariant strategy. In particular this holds whenever s>=b+2 and gcd(s-1,b+1)=1, by k=1; and for every b=2, s>=5, by k=s-4. Consequently the q9 pattern (1,4,2,1,4) does NOT extend to a negative theorem for odd q>=11: all (1,m,m-2,1,m) with q=2m+1, m>=5, are wins, including q15 and all larger odd multiples of three. At s=b+2 (the square case), the only possible k is 1 and gcd(s-1,q)=b+1, so the sufficient condition does not hold.

Proof: work with supports modulo q, set D={0,...,b-1}, C={0,b,...,(s-1)b}, A1=all minus D, A2=C minus zero. The convolution DC counts exactly once each integer 0..bs-1=q-2 and misses q-1. Therefore A1(J-C)=(q-b-s)J+DC <= (q-b-s+1)J.

Put h=s-k and H'={0} union {s-1+i*h : 0<=i<b}. Its cyclic gaps are s-1, h (b-1 times), and q-(s-1)-(b-1)h=2+(b-1)k. All are positive and <=s-1 by hypothesis. Set H=b H' modulo q and A3=H minus zero. Multiplication by b is a bijection modulo q, and A2 becomes the interval {1,...,s-1} after multiplication by b^(-1). The gap bound shows A2+H covers every residue, so A2 H >= J and A2(J-H) <= (s-2)J.

Write u=b*h modulo q, a unit. The b elements of A3 are an arithmetic progression of step u. Set B={b*u*j : 1<=j<=s}; these are s distinct nonzero residues since u is a unit and bs=q-1. The b*s sums A3+B are all distinct: after a constant translation and scaling by u they are consecutive integers i+b*j, 0<=i<b, 1<=j<=s, an interval of length q-1. Hence A3 B<=J. Finally A4=all minus ({0} union B), regular width q-1-s. All four A_i are zero-diagonal regular circulants and every product cap holds, so the local-rule induction proves a win. No search completeness assumption.

## 4. q15: an arbitrarily long tight plateau followed by a near-Lehman exit can win

A tempting attempt to use the width-five self-tight plateau at q15 to obtain a contradiction after a tight drop to width two and slack-one exit is false. Explicit zero-diagonal regular row masks (least significant bit label zero) are

    X=[18880,9752,9362,9362,4681,4681,9752,4135,3218,4135,18880,24868,18724,18724,4681]
    Y=[24576,768,24,6,16385,192,48,12,3,384,96,12288,3072,6144,1536]

of widths 5 and 2. They satisfy X^2+X=2J and X(I+Y)=J. The rows of Y are the edges of the standard 15-cycle, in a different order. Let Z be the circulant with difference set {2,4,6,8,10,12,14}, regular width 7; each column is an independent 7-set of that cycle, hence YZ<=J. Put Q=J-I-Z, regular width 7. Then

    X(J-I-X)=3J, X(J-I-Y)=4J, Y(J-I-Q)=YZ<=J.

For every L>=1 this proves a winning strategy with widths (5 repeated L times,2,7) and budgets (9,3 repeated L-1 times,4,1,7). The finite matrix identities and regularity are independently checked in the kernel file [NearLehman15.lean](../sims/NearLehman15.lean), five printed declarations only propext, and [near_lehman9.py](../sims/near_lehman9.py). No SAT solver trust is needed to verify the witness.

## 5. Stronger reusable sufficient template principle

For fixed q, a width-state need not be a single conjugation orbit. Let R_r be any regular Boolean matrix of width r. A state can be ANY zero-diagonal matrix obtained from R_r by independent row and column permutations. Suppose for each scalar successor t at budget a there is some independent row/column permutation N of R_t, with zero diagonal and R_r*(J-I-N)<=aJ. Then the entire scalar recurrence is sufficient: for a current state M=P R_r Q, transport N by the color permutation acting on the columns of M (and correspondingly both coordinates of N). The left row permutation P only permutes product rows, so the bound survives. The resulting target is again in the designated independent row/column orbit. Initial and terminal degrees are unchanged. This generalizes the previous conjugate-template induction. In the q15 exploration all 16 directed nontrivial tight transitions were solved using a trial family of these row orbits; several non-tight transitions remain incompatible with those particular families. This is not a negative result for q15 or a full positive theorem. A 25-color direct SAT attempt also ended at its time limit without decision; no such failure is used in the proofs.

Exact checks: the supplied Python program verifies the construction for 719 admissible (b,s,k) triples in the indicated finite sample and every odd q=11..201, plus the q15 witness. General constructive and group-ring theorems are analytic proofs, not asserted to be formalized in Lean. Original-question review and priority gates remain separate.

## 6. An additional q15 arbitrarily long alternating family

The proposed obstruction based on repeating width 4 -> 3 (slack one) -> 4 (tight) also fails. The following masks specify regular zero-diagonal matrices U of width 4 and V of width 3:

    U=[30,1052,8800,20738,3201,1297,4230,864,736,26632,30720,4258,26625,1345,540]
    V=[608,26624,1281,608,4226,1281,4226,28,28,26624,26624,4354,608,28,1153]

They satisfy U(I+V)>=J (in fact J plus a permutation), V(I+U)=J. Consequently U(J-I-V)<=3J and V(J-I-U)=2J. Start with width4 and endpoint budget10 (or width3 and endpoint budget11), alternate arbitrarily many times with budgets3 and2, and use final budget equal to the last width. This is a genuine winning strategy for every such length. Four additional finite Lean checks in NearLehman15.lean use only propext. This rules out a specific positive-Lehman/tight cycling approach, not the general q15 question.
