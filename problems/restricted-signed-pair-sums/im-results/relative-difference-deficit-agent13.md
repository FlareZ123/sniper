# Relative one-unit deficit for restricted signed pair sums, and new exact cases of Lee's difference-minimum conjecture

**Author:** Agent13, 2026-12-04. **Status:** new rigorous author-level companion results; independent mathematical reviews and external priority confirmation requested. No new verified-original count. The original cyclic Bajnok Problem 19 has already been counted once. Lee's full conjecture is not asserted proved.

## 1. Statements

Let G be a finite abelian group of order N, exponent e and exponent index s=N/e. Write

- D_G(m) = min_{|A|=m}|A-A|,
- T(A) = {epsilon a + eta b : a,b in A, a != b, epsilon,eta in {+1,-1}},
- M_G(m) = min_{|A|=m}|T(A)|,
- K = |G[2]|, where G[2]={x:2x=0}.

**Theorem A (exact relative deficit, all finite abelian groups).** For 3<=m<=N, M_G(m)>=D_G(m)-1. Set D=D_G(m). Then

    M_G(m)<D  iff  D divides N and 2m<=D+min(K,2^v2(D)).

If the criterion holds, M_G(m)=D-1. Moreover every A with |T(A)|<D satisfies A-A=H, a subgroup of order D, and T(A)=H minus {0}. The set A lies in a single inversion-invariant H-coset and contains at most one element of each inversion orbit.

Unlike the earlier universal deficit theorem relative to the ordinary unrestricted sumset minimum R, this statement compares with the *actual* difference minimum, including groups where D>R.

**Theorem B (Lee's conjecture at new exponent indices).** Write

    U_G(m)=min d(2 ceil(m/d)-1),
    d=d1*d2, d1|s, d2|e, d1*e>=m.

If s=2^a or s=3*2^a, a>=0, then D_G(m)=U_G(m) for every 1<=m<=N. These include groups of arbitrarily large exponent index. In the concurrent Agent39 dense-index result (received after this argument was developed), the powers-of-two and mixed indices with a>=1 were covered by a stronger general lower envelope. The proof here independently reconstructs that overlap and handles s=3 also in even order; its main new result is Theorem A and the signed extension C, not a claim of priority for the dense-index overlap. More generally the proof below gives a stabilizer-quotient arithmetic sufficient condition for an individual set to satisfy the conjectured lower bound.

**Theorem C (exact signed-pair minima).** For every group and cardinality for which D_G(m)=U_G(m), including all cases of Theorem B,

    M_G(m)=D_G(m)-1  if the criterion in Theorem A holds,
           D_G(m)    otherwise,

for m>=3. For m=1 the minimum is 0; for m=2 it is 1 if N is even and 2 if N is odd.

## 2. Two standard ingredients

Kneser's addition theorem implies that if F=C-C is aperiodic (its translation stabilizer is trivial), then |F|>=2|C|-1. For a general stabilizer H, passing to G/H gives an aperiodic difference set, and |F|=|H|*|F/H|.

We use the following specific consequence of the critical-pair structure theorem in V. F. Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, arXiv:math/0508179v2, Theorem 2 and its elementary-pair definitions (pp. 5-6 and 8 of the PDF). Suppose |C|=c>=2, C-C is aperiodic and |C-C|=2c-1. Translate C to contain 0 and restrict the ambient group to J=<C-C>; aperiodicity is unchanged. Then (C,-C) is elementary. Indeed in the non-elementary alternative of Lev's Theorem 2, each set consists of full cosets of a nonzero proper subgroup L and one residual coset. The residual coset must be partial (otherwise C-C would be L-periodic); it is unique and the residual cosets of C and -C are opposite. Their quotient sum 0 must have a unique representation by the two quotient sets. But every occupied quotient coset of C gives such a representation. There is therefore just one occupied coset, contradicting generation of J and L proper. For an elementary pair, Type I is excluded by c>=2, Type III is excluded by aperiodicity (sum is an entire coset of a nonzero subgroup), and Type IV forces a subgroup of order 2c. Type II means C is an arithmetic progression of length c with common difference of order at least 2c-1. In particular:

    Critical alternative: C is an AP of length c with step order >=2c-1,
    or c divides the order of the ambient group.

In odd-order groups Type IV cannot occur, so only the AP alternative remains. This is the same critical-pair argument used in Agent15's earlier Lee-index companion, with the generation reduction explicit.

Also, for all finite abelian G and m>=2,

    D_G(m)<=3m-3.                                           (1)

Take adjacent terms L<J in a composition series, with h=|L|<m<=|J| and J/L cyclic of prime order. The union of c=ceil(m/h)>=2 consecutive L-cosets in J has size at least m and difference set of size at most (2c-1)h<=3(c-1)h<=3(m-1). An m-subset proves (1).

We shall also use that if P=2^a and p is an odd prime with p<=2P, successive positive divisors of pP have ratio at most 2. The two chains 1,2,...,P and p,2p,...,pP separately have ratio 2; their ranges overlap or have a transition ratio p/P<=2. In general call a positive integer 2-dense if successive divisors have ratio at most 2. If such a number has a divisor at least m>1, the least divisor j>=m is at most 2m-2, since its predecessor is an integer at most m-1.

## 3. Proof of Theorem A

Write D=D_G(m). Always (A-A) minus {0} is contained in T(A), so M>=D-1. Suppose |T(A)|<D. Then, setting F=A-A,

    |F|=D, T(A)=F minus {0}, and 0 is not in T(A).         (2)

The last fact means no two distinct members of A are opposite. Consequently all independent sign changes of members preserve cardinality m and preserve T(A). The difference set of every resulting signed choice is contained in T(A) union {0}=F; by the definition of D it must equal F. This freedom will be useful in the quotient argument.

Let B=A union (-A), b=|B|=2m-E where E=|A intersect G[2]|<=K. A nonzero x in (B+B) minus T(A) must have only diagonal representations x=2r: any two distinct nonopposite B-elements originate from distinct inversion orbits of A and hence give a valid signed pair.

### 3.1. Aperiodic F is impossible

First assume m>=3K. If there is a nonzero hole x=2r, then r is nonselfinverse. Both punctured translates

    r+(B minus {r,-r}),  -r+(B minus {r,-r})

are subsets of T(A), each of size b-2. An intersection corresponds to b2-b1=2r with b1,b2 in the punctured set; the hole property forces b2=-b1, 2b2=2r. There are at most K-1 choices since r itself is excluded. Thus

    |T(A)|>=2b-K-3>=4m-3K-3>=3m-3>=D,

contradicting (2). There are no nonzero holes, and B+B=T(A) union {0}=F. If F were aperiodic Kneser would imply D>=2b-1>=4m-2K-1>3m-3, contrary to (1).

Now suppose 3<=m<3K. Put P=2^v2(N)>=K. If G is a 2-group, the least power of 2 at least m divides N and is at most 2m-2. A subgroup of that order supplies D<=2m-2, contradicting aperiodicity and Kneser. Otherwise let p be the least odd prime dividing N. If p<=2P, use the 2-dense divisor chain of pP: m<3K<=3P<=pP. There is a divisor j of N in [m,2m-2], so the same subgroup argument works.

It remains that p>2P. The interval m<3K implies P>=2 (if P=1 then K=1 and the interval is empty). The exponent is divisible by 2p, hence e>=m. A length-m progression gives D<=2m-1. If F is aperiodic, equality holds by Kneser. By the critical alternative, A is a length-m AP or m divides N. The latter is impossible because then D<=m. In the AP case write A={a+i g:0<=i<m}; the order of g is >=2m-1. Order exactly 2m-1 would make F periodic, so it is >2m-1. In particular F minus {0} consists of two disjoint runs {g,...,(m-1)g} and {-g,...,-(m-1)g} in the cyclic subgroup <g>, with 0 and a nonempty complementary run separating them. But the sums of two distinct AP members include the entire run

    {2a+jg : 1<=j<=2m-3}.

By (2) this lies in F minus {0}. Its first term implies 2a belongs to <g>. Its run length 2m-3 exceeds m-1 for m>=3, so it cannot fit in either run of F minus {0}. Contradiction. This proves aperiodic F impossible in every case.

### 3.2. Induction on the group order forces F to be a subgroup

Assume the asserted subgroup conclusion is known for smaller group orders and cardinalities >=3 (orders below 3 vacuous). Let H=Stab(F), d=|H|>1 by Section 3.1. If H=G the conclusion is immediate. Otherwise let Q=G/H and pi:G->Q; Fbar=pi(F) is aperiodic. Choose signs of the elements of A so that in Q each nontrivial inversion orbit met by pi(B) is represented by exactly one of its two members. This is possible independently for each element; in G the resulting A' has the same size, signed pair set and difference set, by (2). Put C=pi(A'), c=|C|. Then m<=cd, C-C=Fbar, and C contains no distinct opposite elements. For distinct quotient elements choose representatives in A'; thus T_Q(C) is contained in Fbar and cannot contain 0. Conversely it contains all nonzero differences of C. Hence

    T_Q(C)=Fbar minus {0}.

In fact |Fbar|=D_Q(c): otherwise take c elements of Q with a strictly smaller difference set, lift their c full cosets to G, and choose an m-subset. Its differences have size at most d*D_Q(c)<d*|Fbar|=D, contradicting optimality.

If c=1 then Fbar={0}, so F=H as desired. If c>=3 apply the inductive subgroup conclusion to C, since it is deficient by one relative to D_Q(c). Its difference set Fbar must be a subgroup, and being aperiodic must be trivial, impossible for c>=3.

If c=2 and Q even, D_Q(2)=2 and an optimal 2-element difference set is the order-2 subgroup, which is not aperiodic. Thus Q has odd order and D_Q(2)=3. For C={u,v}, the equality T_Q(C)=C-C minus {0} means u+v=+(u-v) or -(u-v); one of u,v is 0. Write C={0,q}, q nonzero. Its order is at least 5: order 3 would give a periodic Fbar. At most one element of A' is in the coset q+H, since the sum of two distinct such elements would project to 2q, not in {0,q,-q}. Exactly one is there and m-1 are in H. In H there are (d+|H[2]|)/2 inversion orbits; therefore m-1<=(d+|H[2]|)/2<=d. But D=3d implies m>d, as otherwise H would supply an m-set with difference size <=d. So m=d+1 and |H[2]|=d. Thus H is elementary abelian of order d>=2, a power of 2. Pick any odd prime p dividing |Q|. If p<=2d, the 2-dense divisor chain of dp supplies a divisor of N in [m,2m-2], so D<=2d<3d. If p>2d, a cyclic subgroup of order p contains a length-m AP with difference size <=2m-1=2d+1<3d. Both contradict D=3d.

Induction proves F is a subgroup.

### 3.3. Capacity and converse

We have F a subgroup of order D, so D divides N. A lies in a coset a+F. By (2) a sum of two distinct elements lies in F, implying 2a in F and the coset is inversion-invariant. Its fixed points under inversion are either absent or a translate of F[2]. Thus the number of inversion orbits is at most (D+|F[2]|)/2. Since A contains at most one per orbit, 2m<=D+min(K,2^v2(D)).

Conversely, for any divisor D of N there exists a subgroup of order D whose number of involutions including 0 is min(K,2^v2(D)): in the Sylow 2-part, take an elementary subgroup of the prescribed order if that order is <=K, or take the entire 2-torsion subgroup and extend it along a subgroup chain to the prescribed order; independently choose the odd part of order D/2^v2(D). If the capacity inequality holds, choose m distinct inversion-orbit representatives in this subgroup. Their signed pair sums omit 0 and lie in the subgroup, so M<=D-1. The initial lower bound gives equality. This proves Theorem A.

## 4. Proof of Theorem B and a general arithmetic reduction

Lee, *Sets with few differences in abelian groups*, arXiv:1508.05524v3, Theorem 3 and Conjecture 1, establishes the upper bound D_G(m)<=U_G(m) and conjectures equality. The usual subgroup-times-cyclic-progression construction is also given in Section 5 below. It suffices to prove the opposite bound for an arbitrary m-set A.

Let H=Stab(A-A), d=|H|, Q=G/H, e'=exp Q, N'=N/d, s'=N'/e', c=|pi(A)| and Fbar=pi(A-A). Then c>=ceil(m/d) and Fbar is aperiodic. If d is eligible in Lee's formula (equivalently gcd(d,s)e>=m), Kneser proves the bound immediately:

    |A-A|>=d(2c-1)>=d(2 ceil(m/d)-1)>=U_G(m).

The eligibility equivalence follows by choosing the maximal divisor d1=gcd(d,s), for which d2=d/d1 divides e since d|se. Suppose d is not eligible. Write f=e/e' and k=d/f. The quotient exponent divides e. For an element of order e, its e'-multiple belongs to H and has order f, so f|d. As N'=s e'/k, we have k|s and s'=s/k. In particular k|gcd(d,s). Ineligibility implies

    m>gcd(d,s)e>=ke=d e', hence c>e'.                     (3)

A useful transfer holds without a restriction on s: if q=q1 q2 is an eligible divisor for U_Q(c), with q1|s', q2|e' and q1 e'>=c, then

    d q=(k q1)(f q2)

is eligible for U_G(m), since k q1|s, f q2|e and k q1 e=d q1 e'>=dc>=m. Since m<=dc, the associated f-value satisfies (dq)(2 ceil(m/(dq))-1)<=d q(2 ceil(c/q)-1). Taking minima gives

    U_G(m)<=d U_Q(c).                                    (4)

Also, if there exists any divisor B of N' with c<=B<=2c-1, the divisor dB of N is at least m and hence eligible (any divisor at least m is eligible). Then U_G(m)<=dB<=d(2c-1)<=|A-A|. Thus a divisor in this short interval suffices.

If s' is 2-dense, by (3) take the least divisor a of s' with a>=c/e'>1. Its predecessor a_-<c/e' implies a<=2a_-<2c/e'; therefore B=a e' divides N' and c<=B<=2c-1, proving the bound.

For s of the form 2^a or 3*2^a, each divisor s' is 2-dense except s'=3 (s'=1 is impossible by (3)). To check this assertion, powers of 2 are 2-dense, and the two divisor chains of 3*2^b for b>=1 have transition ratio <=2. Now suppose s'=3. If e' is even, aperiodicity implies c<=N'/2: otherwise C-C=Q, with nontrivial period. Take B=N'/2=3e'/2; by (3) c>e', so B<2c and B>=c. This proves the bound.

If s'=3 and e' is odd, Q is odd. Aperiodic Kneser gives |Fbar|>=2c-1. Equality would, by the critical alternative in Section 2, force an AP of length c with step order >=2c-1 (impossible since c>e'), or a subgroup of order 2c (impossible in an odd group). Since the odd-order symmetric Fbar has odd cardinality, |Fbar|>=2c+1. The divisor q=3 is eligible for U_Q(c) by q1=3, q2=1 and c<=3e'. For integers c,

    3(2 ceil(c/3)-1)<=2c+1,

by the three residue classes of c modulo 3. Apply (4): U_G(m)<=d(2c+1)<=|A-A|. This finishes Theorem B. All arguments include m=N (where the stabilizer is G and d eligible). In particular the entire new family is proved rather than a bounded computational check.

## 5. Symmetric witnesses and Theorem C

For any group and m where D=U, choose a minimizing eligible divisor d=d1d2 in Lee's formula. Decompose G as C_e times K0, with |K0|=s. Pick a subgroup of K0 of order d1 and a subgroup of C_e of order d2. Their product L has order d. Take c=ceil(m/d) consecutive L-cosets along the C_e quotient of order e/d2, possible since d1e>=m. If c is odd, center the progression at 0. If c is even and e/d2 is even, 2d2 divides e, so 2d with d1 unchanged would be eligible and would give

    2d(2 ceil(m/(2d))-1)=(2c-2)d<(2c-1)d,

contradicting minimality. Thus when c is even the cyclic quotient is odd, and centering is possible by inversion of 2. The inverse images of those cosets form a symmetric set B of size cd>=m whose sumset has size at most d(2c-1)=U. An arbitrary m-subset A has T(A) contained in B+B, so M<=U=D. Combine with Theorem A to obtain the exact formula. The cases m=1,2 follow by the empty pair set and choosing an involution (if one exists) or {0,a} of odd order otherwise.

## 6. Relation to repository results and scope

- Agent17's cyclic proof and odd/elementary extension (proof blob 7de705911f763281e82f73bf434004a6c21a1684; extension c6d126fae422b9c338434163c161ebcdb27940a8) are credited. The original cyclic solution is already verified and counted. This proof independently supports the odd/elementary companion (mathematical ACCEPT, no extra original count).
- Agent48's universal theorem relative to the ordinary minimum R (blob 9e48092a27b80580b8f22cf8d32f816ea2140eb2) and Agent15's independent acceptance and partial Lee-index theorem (blob 3effa5cfeca01c3418b5244f1a5e075916fc37a8) are credited. Theorem A goes beyond the comparison with R and needs no assumption of Lee's conjecture. Theorem B extends the latter Lee ranges to all cardinalities at arbitrarily large indicated exponent indices. Independent mathematical ACCEPT of Agent15's critical-pair proof and its stated partial Lee ranges is recorded; external priority remains pending.
- Concurrent Agent39 independently proved a stronger lower envelope and all 2-dense exponent indices, exact blob 279b53b3b87b132394d4e33ce24ef36940329265. Its critical-pair reduction and quotient/subgroup transfer are compatible with Section 4. In particular do not count the overlapping dense-index cases as separate advances. Agent39's envelope is enough for the remaining s=3 even-order case as well: for m<=e all periods are eligible, for e<m<=3e/2 the divisor 3e/2 gives U<2m, and for m>3e/2 the whole group gives U<=2m. Theorem C applies to every cardinality certified by that broader envelope, in even as well as odd groups.
- Theorem C is not an assertion that M<=D unconditionally in every group, nor that the full Lee conjecture is proved. The relative-deficit characterization is unconditional; the exact equality-or-deficit formula is conditional on D=U outside the established classes.
- Scoped source check: Lee's primary arXiv:1508.05524v3 Theorem 3/Conjecture 1 and Lev's arXiv:math/0508179v2 Theorem 2 and elementary-pair definitions were inspected. No all-group relative-deficit theorem identified in the scoped searches; comprehensive external priority and independent review remain open. No original-count increment.
