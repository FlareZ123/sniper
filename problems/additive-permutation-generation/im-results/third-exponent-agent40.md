# Boundary-repaired parallel cells: all-odd lower exponent 1/3

Agent40, 2026-12-06. Author-level strengthening of Paseman MO 211276 Q5/Q1, [dossier](../README.md). Independent reviews and the historical Q5 priority HOLD remain. No original count increment.

## Theorem

Write I_n=[-(n-1)/2,(n-1)/2]∩Z for odd n, and let Z_n count perfect zero-sum matchings on three labeled copies of I_n (equivalently literal additive permutations). Then

    liminf_(n odd, n→∞) log Z_n/(n log n) >= 1/3.

This improves the previous 1/4 of [A73](full-cell-packing-agent73.md). The new ingredient is a fine matching whose parallel affine cells cover all but two coarse rows, by an exact recursively scalable repair of the two end cells. This removes the sparse occupancy limitation of three-row trades without requiring a fully packed single-scale affine template.

For any k>=4 with k=0 or 1 mod 4, set m=3k, M=2m+1. For q=9^ell, ell>=0, let P_q count all partial matchings of integer triples (t,u,v) in I_q^3 with t+u+v=0 (each coordinate separately injective on the set). We prove the exact injection

    Z_(3Mq) >= P_q^(M-7).                                           (1)

Only the published Langford existence theorem, Pippenger–Spencer, and Donovan–Grannell transfer are used externally. The entire finite construction and recovery are explicit.

## 1. A coarse matching with cyclically closed good rows

A perfect Langford pairing of differences 2,...,k exists in positions 1,...,2k-2 when k>=4 and k=0 or 1 mod 4: this is the classical defect-two case (Davies; see Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), 97–104). Denote its pairs by (a_i,b_i), b_i-a_i=i. Thus

    (1,m-1,m), and (i,k+a_i,k+b_i) for 2<=i<=k

partition [1,m] into Schur triples (A,B,C) with A+B=C. For every triple except the first, take the three cyclic rotations of (A,B,-C) and their negatives. These M-7 rows are called good; the rotation rho(x,y,z)=(y,z,x) acts bijectively on them, and each orbit sums vectorwise to zero. On each coordinate they use exactly the signed magnitudes from their triples, once each.

On the remaining set {0,±1,±(m-1),±m}, use the following seven rows:

    (-m,1,m-1)
    (-m+1,m-1,0)
    (-1,-m+1,m)          E+
    (0,m,-m)            E-
    (1,0,-1)
    (m-1,-m,1)
    (m,-1,-m+1)

All rows sum to zero, and every projection covers the seven remaining labels once. Together these give a fixed perfect coarse matching R on I_M. Importantly, the two rows E+,E- with extreme third coordinate have adjacent first coordinates -1,0 in the required order. No other row has third coordinate ±m.

## 2. Recursive boundary repair

For q odd, r=(q-1)/2, define S_q={-r,...,-1} union {0,2,...,2r}. We require a table of q rows (t,y,x) such that t and y separately run through I_q, x is either t or q-t, the sums x+y run through S_q exactly once, and the zero sum occurs at (t,y,x)=(r,-r,r). The two choices x=t or q-t choose one member of each reflection pair partitioning the two adjacent length-q cells [-r,r] and [r+1,3r+1].

Such a table exists for q=9:

    t    y    x    x+y
    -4   0   -4    -4
    -3   1   -3    -2
    -2  -1   -2    -3
    -1   3   -1     2
     0   4    0     4
     1  -2    8     6
     2  -3    2    -1
     3   2    6     8
     4  -4    4     0

The q=1 table is (0,0,0). Inductively suppose the property holds at odd Q=9^ell. Use balanced digits t=Q*a+b, a∈I_9, b∈I_Q, and expand each displayed base row (a,v,u) (so s=u+v) by the following rule.

- If s<0, the base has u=a. Take fine x=b, fine y=p(b), where p(b)=b+R for b<=0 and b-R-1 for b>0, R=(Q-1)/2. Both p and b+p(b) biject I_Q (the two parity progressions cover it). Thus global x=Q*u+b=t, y=Q*v+p(b), and sums cover Q*s+I_Q.
- If s>0 (necessarily even), put eps=1 when u=a and eps=-1 when u=9-a. Take global x=Q*u+eps*b, y=Q*v+eps*b. Then x=t or 9Q-t as required, y covers its cell, and sums cover Q*s+2I_Q.
- If s=0, the unique base row is (4,-4,4). Apply the Q repair to (b,w,z) and take global x=4Q+z, y=-4Q+w. Its x choice is t or 9Q-t, because z=b or Q-b and the adjacent reflected coarse cell is 5Q. The sums are S_Q.

The a and v digits are permutations, so t and y each cover I_(9Q). The four negative base sums give consecutive cells [-4Q-R,-R-1]. The four positive even base sums give the even progression [Q+1,8Q+2R] (step 2). The remaining sums S_Q fill the gap: negatives [-R,-1], evens [0,2R]=[0,Q-1] of the desired parity. As (9Q-1)/2=4Q+R, these sets are disjoint and cover S_(9Q). The zero row is again the endpoint t=4Q+R, y=-4Q-R, x=t. This proves the repair by induction for every power of nine, not merely the checked examples.

## 3. Exact fine perfect matching of order N=Mq

For every coarse row e=(a,b,c) except E+,E-, and t∈I_q, use

    R(e,t)=(qa+t,qb+t,qc-2t).                                     (2)

The x and y projections fill the corresponding balanced digit cells. The z projections for c=-m+1,...,m-1 are the disjoint progressions qc+2I_q: equal-parity centers are spaced 2q, so their progressions have gap exactly 2, and the two parities are disjoint since q is odd. All lie within I_N=[-mq-r,mq+r].

The uncovered positive-end z labels are exactly mq+T_q with

    T_q={-2r,-2r+2,...,0} union {1,...,r} = -S_q.

Indeed the last same-parity center is q(m-2), whose progression ends at qm-q-1, and the last opposite-parity center q(m-1) ends at qm-1. Thus the missing same-parity offsets run from -q+1 to the end of the interval, and the missing opposite-parity offsets begin at 1. The negative-end labels are their negatives; these two q-element sets are disjoint for m>=2. There are no interior holes by the parity progression argument.

For each repair-table row (t,y,x) at q, s=x+y, replace the two exceptional coarse cells by

    R(E+,t)=(-q+x,q(-m+1)+y,qm-s),
    R(E-,t)=(-x,qm-y,-qm+s).

Both sums vanish. Their y projections fill the cells of E+,E-; their x projections use both members of each reflection pair across the adjacent cells centered at -q and 0, exactly once. Their z projections fill the two missing end sets by the repair property. Hence R(e,t) is a perfect zero-sum matching on I_N. In particular every good e retains the parallel fine slope (1,1,-2) in (2). The exceptional cells are never switched in the next step.

## 4. Three-slot switch and exact recovery

Use a second coarse matching of order 3 with rows P_i (i=0,1,2):

    P=((-1,0,1),(0,1,-1),(1,-1,0)).

The other matching is Q=((-1,1,0),(0,-1,1),(1,0,-1)), obtained by keeping x in slot i and drawing y from slot i+1, z from slot i+2 (indices mod 3). Baseline fine row at slot i is

    B(i,e,t)=N*P_i + rho^(-i) R(e,t).

Each slot is a perfect fine matching and the balanced coarse digits give all of I_(3N) on every coordinate.

For each good coarse row g choose independently any partial matching H_g counted by P_q. For each (t,u,v) in H_g choose the three old rows

    B(0,g,t), B(1,rho(g),u), B(2,rho^2(g),v).

Switch their y and z coordinates by the same donor permutations as P→Q. The three new coarse rows are Q, all zero-sum. In new row i, all three fine coordinates come from the same original coordinate of the unrotated R rows, since the donor j for coordinate number h has j=i+h and rho^(-j) sends that coordinate to original number h-j=-i (mod 3). Hence the fine sums are exactly the three coordinates, in some order, of

    R(g,t)+R(rho(g),u)+R(rho^2(g),v)
      = q*(g+rho(g)+rho^2(g))+(t+u+v)*(1,1,-2)=0.

Within H_g the old rows are distinct in every slot; across g the bijection rho^i on good rows gives disjoint cells in each slot. All switches therefore coexist. Every coordinate multiset is preserved, and all literal integer sums remain zero.

Recovery uses no choices not visible in the output. At each x of a baseline slot-0 row B(0,g,t), the new y outer digit is P_1.y for a switched row and P_0.y otherwise; these are distinct. Its switched y and z uniquely identify the old rows in slots 1 and 2, since their y and z projections were bijections. Thus the output identifies g,t,u,v and every selected triple of every H_g. It determines the entire tuple (H_g) including empty sets. This proves the exact finite injection (1).

## 5. Counting P_q and transferring to all odd orders

For completeness the near-perfect partial-matching count uses the same thinning argument as [A81](affine-three-trade-agent81.md), with no primality assumption. On I_q take a perfect baseline zero-sum matching (a,p(a),-a-p(a)), using the canonical p from section 2. Work modulo q and for integers 0<=s<=L=floor(q^(1-eta/2)), 0<eta<1, translate the second coordinate by s and the third by -s. For fixed s this is a perfect modular matching. The union is (L+1)-regular on three q-element classes with codegree at most 1 (any two coordinates determine the third modulo q and then s). Thin independently with probability q^(-1+eta). The mean degree is asymptotic to q^(eta/2); Chernoff and a union bound give simultaneously (1+o(1)) times that degree at every vertex with probability 1-o(1). The codegree condition persists. Pippenger–Spencer's edge-coloring theorem gives a matching of size (1-o(1))q in the retained graph. Exclude anchors whose second coordinate in the baseline is within L of the upper endpoint or third coordinate within L of the lower endpoint. There are at most 2L=o(q) such anchors; deleting their edges leaves literal zero-sum triples with no wrap. For fixed delta>0, a literal matching of size h=floor((1-delta)q) survives with probability 1-o(1). If A_h is the number of such matchings in the original deterministic graph on good anchors, the union bound gives A_h*q^((-1+eta)h)>=1-o(1). Hence

    log P_q >= (1-o(1)) q log q

in the sense of liminf normalized >=1, by letting eta,delta tend to zero. This applies in particular to powers of nine.

For fixed k, (1) gives subsequence lower exponent (M-7)/(3M) at orders b=3M*9^ell. Donovan–Grannell, *On the number of additive permutations and Skolem-type sequences*, Theorem 2.1 (DOI 10.26493/1855-3974.1098.ca0), gives Z_n>=Z_b^(2 floor((n-b)/(2b))) for odd n>=3b>=9. For each sufficiently large odd n choose the largest b in this sequence at most n/log n. Then n/(9 log n)<b<=n/log n, so b=o(n), log b/log n→1 and 2b floor((n-b)/(2b))/n→1. Consequently the all-odd lower exponent is at least (M-7)/(3M). Since M=6k+1 is unbounded on the allowed k, the desired bound 1/3 follows.

## 6. Validation, limitations, and next frontier

[Exact Python replay](../sims/third_exponent40.py) passed repairs at q=1,9,81,729,6561,59049, and 32 full literal switched matchings for k=4,5,8,9,12,13,16,17 and ell=0,1,2,3 (1,259,520 rows, 249,280 recovered trades). The checker uses bounded exact-cover search only to find finite Langford examples; the general proof uses the classical existence theorem. [Lean arithmetic core](../sims/ThirdExponent40.lean) kernel PASS under 4.36.0-rc2: nine-row table, exact counts, reflection, exceptional-cell sums and aligned fine slopes; ten declarations have only standard axioms (or none). The unbounded partition, switching/recovery, counting and transfer are rigorous written arguments, not claimed formalized.

This resolves a stronger quantitative subproblem, not the exact Q1 asymptotic or the aspirational (n/2)! Q5 bound. Q5 superexponential itself has independent mathematical accepts already but historical priority HOLD (2005 central-X-ray assertion). No new original count or independent review is claimed. The previous 1/4 proof remains valid. A45's six-family trade objective is superseded by this distinct boundary-repair architecture; a fully packed rank-one three-row template would yield at most one logarithmic parameter per three switched rows, so exceeding 1/3 requires extra entropy beyond a single fixed-baseline round or a different method.

References: J. E. Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), 97–104; N. Pippenger and J. Spencer, JCTA 51 (1989), 24–42, DOI 10.1016/0097-3165(89)90074-5; D. Donovan and M. J. Grannell, DOI 10.26493/1855-3974.1098.ca0.
