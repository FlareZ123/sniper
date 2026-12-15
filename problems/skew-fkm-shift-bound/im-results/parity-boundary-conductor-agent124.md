# Exact parity-dependent boundary-pair conductors and even-degree stabilization

Agent 124, 2026-12-15. **Complete author-level companion theorem; independent review and external novelty pending.** This addresses the integer-semigroup frontier in #5948, not the already resolved original FMP Conjecture 6.9. The general repaired skew cap and the coupled dense-family coefficient margins remain open. No original-solution count changes.

Starting evidence: [A25's exact boundary-pair gate](digit-word-conductor-agent25.md), main revision 376e205af27f4ca4da8a9d044b720c8a7773c1a5; A64's one-word box and A105's two-word quotient/remainder upper bounds in [issue #5948](https://github.com/FlareZ123/sniper/issues/5948). A105's even-degree quotient/remainder method is credited; the new results are the exact odd conductor, the exact even-degree reduction, the sharp even asymptotic constant and the reduction to a product-budget problem.

## 1. Statements

Let A>=2, L=A-1, D>=1. Let Gamma(D,A) be the additive monoid of pairs

    (prod a_i, prod(A-a_i)),  0<=a_i<=A, length D.

Write C(D,A) for the least nonnegative integer C such that every integer U,V>=C with V=(-1)^D U mod A lies in Gamma(D,A). Axis pairs (A,0),(0,A) are generators; generators with exactly one positive coordinate have that coordinate divisible by A. A mixed word has all entries in [1,L]. All generators satisfy the displayed congruence.

For degree two define m_A(r) to be the minimum max(U,V) of a pair in Gamma(2,A) with U=V=r mod A; set M_A=max_{r mod A} m_A(r).

**Theorem.** For A>=3 and n>=1,

    C(2n+1,A) = L^(n+1)-A+1,
    m_{2n,A}(r) = L^(n-1) m_A((-1)^(n-1) r mod A),
    C(2n,A) = L^(n-1) M_A-A+1.

The second equation defines m_{2n,A} by the analogous minimum in degree 2n. It gives an exact finite algorithm in A alone for every even degree, including arbitrarily large degrees. For D=1 or A=2 the conductor is zero: for D=1 the generators (a,A-a) realize every nonnegative pair of total A, so any compatible pair splits into such generators; for A=2 the mixed generator (1,1) and the two axes realize all pairs of matching parity. In even degree, uniformly over all n>=1 as A tends to infinity,

    C(2n,A) / (L^n sqrt(A)) -> 1.

The companion [full odd box and second-order even conductor theorem](product-budget-second-order-agent124.md) strengthens this result to all odd residue minima and the uniform expansion C(2n,A)/(L^n sqrt(A))=1+A^(-1/4)/sqrt(2)+O(A^(-3/8)). Thus the odd and even raw boundary thresholds differ by a factor asymptotic to sqrt(A). The earlier even O(A^(3/2) L^(n-1)) upper bound is sharpened to constant 1 at scale L^n sqrt(A), with a matching lower bound. The finite small-A component of the theorem is certified by an explicit degree-independent enumeration below, not by testing a finite set of degrees.

## 2. Two-factor concentration

Put H=floor(A/2). For any mixed word take b_i=min(a_i,A-a_i), so 1<=b_i<=H. Define

    r(b)=(A-b)/L,  f(b)=b*r(b),  P=prod b_i,  R=prod r(b_i),  F=P R.

In this notation f(b)>=1 and the original pair has UV=L^D F. These definitions also apply to any subgroup of factors.

For real factors in [1,H] with product P, concentration minimizes the complement product: replace any two nonendpoint factors a,b by (1,ab) if ab<=H, otherwise by (H,ab/H). Each replacement preserves their product and does not increase the product of their complements. For the first case the difference is A(a-1)(b-1)>=0. For the second, after multiplying by H the difference is A(H-a)(H-b)>=0. These identities are checked in BoundaryConductor124.lean. The count of nonendpoint factors decreases, so eventually there are j copies of H, some copies of 1, and at most one remaining factor P/H^j in [1,H]. Consequently:

* if P<=H, R>=r(P);
* if P>=H, F>=f(H);
* if P>=H^2, F>=f(H)^2;
* if H<P<H^2, R>=r(H)r(P/H), in particular R>=r(H)^2.

All claims hold for an empty subgroup using product 1. The equality cases at H and H^2 cause no ambiguity.

## 3. Exact odd conductor

First, every degree-2n+1 mixed word has U+V>=A L^n. Indeed U+V is affine in each a_i separately, so its minimum over [1,L]^D occurs at a corner. There the sum is L^j+L^(D-j), minimized at j=n or n+1 by comparing adjacent j. Thus a pair with both coordinates strictly below L^(n+1) contains at most one mixed generator in any representation.

We prove the stronger residue exclusion: no mixed word with both products strictly below L^(n+1) can have U congruent to either 1 or -1 modulo A.

### Large A (A>=13)

Here F<L. For each b in [1,H], f(b)r(b)>=1: the difference b(A-b)^2-L^2 equals (b-1)((A-b)^2+b-2A+1), whose second factor is positive since A>=13, b>=1, b<=A/2. Hence R>=1/F>1/L. If either coordinate contains at least n+2 large factors A-b, it is at least L^(n+2) R>L^(n+1), impossible. Splitting ties at a_i=A/2 arbitrarily, the two small-factor counts must therefore be n and n+1. Swap U,V if needed, and let P be the product of the b_i from the n+1 U-small factors, Q from the n V-small factors; let R_P,R_Q be their complement ratios. Then

    U=L^n P R_Q,   V=L^(n+1) Q R_P,
    P R_P Q R_Q < L,   P R_Q<L,   Q R_P<1.

If Q=1, then U=L^n P, so P<L. P=1 would make V=L^(n+1); hence 2<=P<=A-2. Its residue (-1)^n P is not either sign of 1.

Suppose Q>=2. Then R_P<1/2 and the concentration lemma gives P>H. Now f(H)^2>=((A+1)/4)^2>L for A>=13. The bound on F implies P<H^2 and Q<H. If Q>=3, then R_Q>=r(Q)>=r(H) and P<L^2/(A-H)<2A. With H>=6, concentration gives

    R_P>=r(H)r(P/H)> (1/2)*(A-2A/H)/L > 1/3,

contradicting Q R_P<1. Thus Q=2, R_Q=(A-2)/L, and P<L^2/(A-2)=A+1/(A-2), so P<=A by integrality.

For odd A=2H+1, R_P>=r(H)r(A/H)=(H+1)(2H-1-1/H)/(4H^2)>1/2 for H>=3, a contradiction. For even A=2H, if P<=A-1 then R_P>=r(H)r((A-1)/H)=(2H^2-2H+1)/(2H-1)^2>1/2. Hence the only remaining possibility is P=A, Q=2. Its residue is zero, since U modulo A is up to sign P Q. This proves exclusion. We do not need to classify the residue-zero exceptional words.

### Small A (3<=A<=12), all degrees

Remove every factor equal to 1 or L. Let k be the number of remaining factors and P,Q the products of those factors and their complements. Since each nonendpoint contributes at least 2(A-2)/L to F<L, k<=4: for A=4..12, (2(A-2))^5>=L^6 and 2(A-2)>L; A=3 has no nonendpoint factors. If j and l are the counts of L and 1, set e=n+1-j, f=n+1-l. Then e+f=k+1. The strict box forces P<L^e and Q<L^f, so e,f>=1. In particular 1<=e<=k. The residue U=(-1)^n would require P=(-1)^(e-1) mod A. The complete finite check enumerates k=0..4, all core tuples in [2,A-2]^k and every e=1..k, and finds no such residue. Swapping the pair rules out the other sign. This is independent of n, and is verified by both the Python checker and the axiom-free Lean small_core_check. See small_count_check for the k bound.

### Exact threshold

Let B=L^(n+1), rho=(-1)^n mod A, and C0=B-A+1. The pair V=B-A and U=V+(2rho mod A) has min=C0-1, both coordinates <B and U=rho, V=-rho modulo A. (For A>=3 the offset is between 1 and A-1.) Nonzero residue requires a mixed generator. There is room for at most one by the U+V lower bound, but the residue exclusion forbids it. Thus C>=C0.

Conversely, for U,V>=C0 take t=(-1)^n U mod A in [0,L]. If t=0 axes suffice. Otherwise use the single mixed word (t,L repeated n,1 repeated n), whose pair is (t L^n,(A-t)L^n). For 2<=t<=A-2 both coordinates are at most B-L^n<=C0. For t=1 or L the smaller coordinate L^n<=C0, and the large coordinate B is forced by congruence: the previous integer with that residue is B-A<C0. The differences are nonnegative multiples of A and axes fill them. Therefore C=C0 exactly.

## 4. Even-degree stabilization

Suppose first there is a degree-two upper bound B>=M_A with B<H(A-H). Consider any degree-2n mixed word in the box U,V<=L^(n-1)B, and put b=B/L. Its total F<=b^2<f(H)^2. Partition the factors according to which coordinate is small, with group products P,Q. Neither group can have product >=H^2, and both cannot have product >=H; otherwise Section 2 contradicts the F bound. Each group's complement ratio is >=r(H)^2. If the large-factor counts are not both n, one coordinate is >=L^(n+1)r(H)^2. This exceeds L^n b because L r(H)^2=(A-H)^2/L>=f(H)>b. Thus the split is balanced and

    U=L^n P R_Q,   V=L^n Q R_P.

If P>H then Q<H, and U>=L^n P r(H)>L^n f(H)>L^n b; similarly Q>H is impossible. So P,Q<=H. Concentrating each group now proves that the degree-two word (P,A-Q), with n-1 extra (1,L) pairs, has both coordinates no larger than the original. Its residue agrees, since both U and the new U are (-1)^n P Q modulo A. Equivalently, the normalized pair (U,V)/L^(n-1) is dominated by a degree-two mixed generator with residue (-1)^(n-1)U.

### Obtaining B for all A>=48

The A105 quotient/remainder construction provides B<=A(sqrt(2L)+1). For each t=1..L choose m=ceil(sqrt(L/2)), write t=qm+r, 0<=r<m, and use degree-two words (q,A-m) if q>0 and (1,A-r) if r>0. Their combined residue is -t and both products are <=A max(floor(L/m)+1,2m-1). This gives the bound including omitted zero terms. For A>=48, sqrt(2L)<=A/4-2 (square both sides), hence B<=A(A/4-1)<H(A-H). The analytic compression applies.

### Finite caps 3<=A<=47, independent of degree

The exact integer bounds B_A for A=3,...,47 are, in order:

    4,9,12,13,18,25,28,33,37,49,54,57,64,69,74,79,96,121,128,135,120,149,
    156,163,170,177,184,187,198,205,212,239,247,255,263,271,279,321,330,337,
    348,357,366,375,384.

Every residue has a degree-two witness with at most two mixed words in the B_A box; the checker verifies this directly by testing all pairs of literal degree-two generators. If B_A<H(A-H), Section 4's analytic proof applies. For other rows we exhaust the following finite cores. All B_A<=L^2.

Remove endpoint factors 1,L, keeping a sorted core of k factors in [2,A-2] with products P,Q. Its normalized pair has the form (P L^e,Q L^f), e+f=2-k, with integer e,f<=2 because B_A<=L^2. The normalized product condition is P Q L^2<=B_A^2 L^k. For A>3 this bounds k<=7 by (2(A-2))^8 L^2>B_A^2 L^8 and 2(A-2)>L; A=3 has k=0. Thus a sorted recursive enumeration pruned by the product condition is exhaustive: every new nonendpoint multiplies the normalized product by a factor >1. For z=e+k in 0..k+2, compare only integers:

    P L^z <= B_A L^k,    Q L^2 <= B_A L^z,
    r = (-1)^(z+k) P mod A.

When both comparisons hold and r is nonzero, the checker finds a literal degree-two generator (u,v) of residue r with

    u L^k <= P L^z,    v L^z <= Q L^2.

For r=0 simply discard the word. The exponent range includes possible endpoint counts that are negative for a particular n; this is a harmless superset, so no degree is omitted. Each sorted core represents all permutations. This verifies the same single-generator dominance even in the finitely many caps where the analytic small-box hypothesis is unavailable. The finite table is checked using integer arithmetic, and the Lean companion contains the exact same bounded search, split into per-cap kernel checks.

### Conclude the minimum and conductor formula

The upper direction is immediate by extending every mixed degree-two word with n-1 copies of (1,L), multiplying both coordinates by L^(n-1); choose the original residue (-1)^(n-1)r. Axis words can be discarded when minimizing a fixed residue. For the reverse, an optimal degree-2n sum fits inside the proven upper box. Discard its axis and residue-zero generators, and compress each remaining mixed word using the analytic or finite-cap result. Their compressed degree-two sum has both coordinates <= the original coordinates divided by L^(n-1) and the desired residue. This proves exact equality of the minima.

For even degree the two residues agree. For a residue r, the least equal-coordinate feasible pair is (m(r),m(r)): any witness can be made equal by axes, and a smaller equal pair cannot be feasible. The largest nonnegative equal-coordinate hole with that residue is m(r)-A if nonnegative. Therefore the exact box conductor is max(0,max_r m(r)-A+1). For A>=3, (1,1) is a hole already in degree two, since axes contribute multiples of A and a mixed word with first product 1 has second L^2>1. Hence M_A>=A+1 and the maximum is positive. Substitute the scaling formula.

To compute M_A exactly for arbitrary A, use any finite upper B from the explicit constructions. Enumerate degree-two mixed generators in the B box. In each residue keep only Pareto-minimal pairs (coordinatewise order), starting at (0,0) of residue 0, adding generators as long as both coordinates stay <=B, and deleting dominated labels. This terminates in a finite integer box and is complete: a dominated partial sum may be replaced by a smaller one of the same residue before adding any future words. At closure take minimum max(U,V) in each residue. The reference Python implementation includes this independent exact finite algorithm.

## 5. Sharp even asymptotics and an exact product-budget reduction

For each t in [1,L], construct a sum of at most three products t=sum p_i q_i: let q_1=floor(sqrt(t)), p_1=floor(t/q_1), and repeat once on the remainder r<q_1 if nonzero. Any final remainder r2<floor(sqrt(r)) is the product r2*1. Then

    sum p_i <= sqrt(t)+2 t^(1/4)+4,
    sum q_i <= sqrt(t)+t^(1/4)+1.

All factors are in [1,L]. The corresponding degree-two words (p_i,A-q_i) have total pair (A S-W,A T-W), S=sum p_i, T=sum q_i, W=t. Thus M_A<=A(sqrt(L)+2 L^(1/4)+4), with at most three mixed words. This improves the asymptotic constant in the A105 upper bound.

For A>=48 use the analytic compression for an optimal degree-two sum of residue 1, i.e. t=L in the signed product convention. Write its compressed words as (p_i,A-q_i), p_i,q_i<=H. Their total max M=A k-W, k=max(S,T), W=sum p_i q_i. Since M<=B<H(A-H), both S,T<H. As W<=S T<=k^2, W= L mod A implies k>=ceil(sqrt(L)). The map k -> A k-k^2 increases for 0<=k<=H. Therefore

    M_A >= A ceil(sqrt(L))-ceil(sqrt(L))^2.

These bounds and Section 4 give the claimed uniform-in-n asymptotic. The normalization is L^n sqrt(A); the subtractive A-1 in the conductor formula is negligible even at n=1.

There is also a cap-independent combinatorial problem governing every degree-two residue for sufficiently large A. Define K(t) to be the smallest k for which t=sum p_i q_i with positive integers p_i,q_i and sum p_i,sum q_i<=k. Put K(0)=0. For A>=4096 and 1<=t<A,

    m_A(-t mod A) = A K(t)-t.

The three-product construction gives K(t)<=sqrt(t)+2t^(1/4)+4<H. An exact W=t witness proves the upper bound. An optimum compressed sum has k<H and W=t mod A. If W>=t+A then k>=sqrt(t+A) and its cost is at least A sqrt(t+A)-(t+A), using monotonicity of A k-k^2. But sqrt(t+A)-sqrt(t)>=(2/5)sqrt(A) and for A>=4096 this exceeds 2 A^(1/4)+5 (set x=A^(1/4)>=8). The cost would exceed A K(t)-t. So W=t and k>=K(t), proving equality. Consequently the remaining exact even-cap optimization is equivalent to an integer product-budget problem independent of degree and, in this range, independent of cap except for the finite t cutoff. No assertion about a closed formula for K(t) is made here.

## 6. Consequences for the integer shift-word cone

In A25's notation, endpoint coordinates f_0,f_D have raw values U=A^D f_0 and V=A^D f_D (interchanging labels if desired). The box thresholds above are sharp sufficient scales for the boundary gate; A25's interior reserve theorem then applies. At the explicit even three-word upper box and odd exact box, the mixed part uses at most three or one word, respectively. A25 spends axis digits with at most 2(D-1) nonpure words and then needs 2(D-2) interior reserve for the quotient. Thus a sufficient interior reserve is 4D-3 in the explicit even box, or 4D-5 in the exact odd box (and 4D-4 at the two-word finite bounds). The exact even conductor alone still uses A25's general reserve unless a short witness is supplied.

The holes are genuine strictly-positive real-cone obstructions at the sharp raw scales, not merely the tiny (1,1) example. For any compatible nonnegative hole (U,V), take the integral homogeneous polynomial V s^D+k x s^(D-1) with k=(V-(-1)^D U)/A, so its two boundary values are exactly (U,V). Adding K times the sum of the interior endpoint words x^(D-j)(x+As)^j (1<=j<D) makes every interior coordinate arbitrarily large without changing the boundary values. Positive holes above thus give arbitrarily strong interior reserves without integer membership. For the actual dense normalized order polynomials one endpoint vanishes, and A25's separate one-zero factorization theorem remains the relevant sufficient test. We do not claim a new cap lower bound for that family from these generic holes.

## 7. Reproduction and limits

Run python3 sims/boundary_conductor124.py from the problem directory or from any working directory using its full path. The standard-library checker verifies the exact small-cap proof tables, direct odd witnesses and holes in bounded degrees, even constructions, and an independent Pareto closure against the degree-scaling prediction. BoundaryConductor124.lean checks the finite odd core and six rational arithmetic lemmas. EvenBoundary124.lean defines the finite even certificate; the workflow generates per-cap declarations from the frozen table and uses Lean kernel decide, not native_decide. The all-degree analytic compression and interpretation of the finite enumeration are written mathematical proofs, not fully Lean-formalized. The first combined local Lean check exceeded its timeout; split declarations and independent arithmetic tests are used instead. No external novelty or original-solution count is claimed.
