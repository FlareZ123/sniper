# Large packed supports: exact first coefficient and finite-exception theorem

Agent53, 2026-12-07. Author-level companion to [the arbitrary fixed-alphabet first-primitive theorem](primitive-alphabet-agent53.md), blob 86054e226eb2c3a492343250d26fb42d06e79dd2, and [A42 first adjacency-refined separation](sandwich-wilf-classification-agent42.md), blob 3228e4baf8fdaf87519c66f07ad5a10c345416b9. This addresses the larger *packed* support question left open in the first companion. No distinct sourced-original count or exhaustive external priority claim.

## 1. Main theorem

Let s=a+b, h>=2 and 1<=a<c<=floor(s/2), so s>=4. Compare the patterns with outer splits (a,s-a),(c,s-c). Let j be the exact packed support, m=j-3 and L=2s+h. Then:

1. At every packed support j>=3, no separation is possible below L+m (two bad lower letters cannot occur there, and single-event counts are split invariant). If j>=h+4, the difference at L+m is given by the exact polynomial transform in Section 2; at most 2s-6 integer values of m>=h+1 can make it vanish for each fixed s,h and pair of splits. A terminating exact algorithm lists all such values, even if the corresponding ordinary first coefficient collides.
2. If h>s-a (both compared outer splits have all parts <h), there are no exceptions: the first packed separating length for every j>=3 is max(2s+2h+1,L+j-3). In particular this solves all packed supports for all splits when h>=s. The proof is a coefficientwise log-convexity theorem for the binary adjacency polynomial, via a planar path network.
3. For every 4<=s<=35, every h>=2, every pair of nonreversal outer splits, and every packed support j>=3, the exact first separating length is:
   * h>=3: max(2s+2h+1, 2s+h+j-3);
   * h=2,j>=4: max(2s+5,2s+j-1);
   * h=2,j=3: 2s+6.
   The claim over this range of s is certified for **unbounded integer j**, not a finite-support scan. For j<=h+4 (h>=3) or j=3..6 (h=2), use the pinned fixed-alphabet theorem and binomial inversion. For h>=s use Result 2. For all remaining s,h through 35, the exact root procedure excludes every possible larger-support exception.
4. If the ordinary first coefficient difference vanishes, the larger packed support difference still separates eventually. Its exact eventual sign and degree follow from the first nonzero derivative at 1 of the ternary adjacency difference polynomial (Section 3).

The possibility of integer collisions at the minimal length for larger s, intermediate heights and chain-containing branches remains open. The root procedure is a fully effective per-parameter decision, not a proof of universal absence.

## 2. Minimal-support transform and explicit core formula

For each lower X use the threshold-marker bad event from the pinned proofs: at least h copies of some larger symbol in the window strictly between its a-th occurrence and b-th occurrence from the right. Every bad lower requires at least s copies. Its single-event count on a prescribed alphabet or with prescribed support is split invariant by internal gap-word permutation, which also preserves primitivity. At packed support j>=3, two bad lowers A<B require s copies each and at least h of an external upper C>B (a witness for B). The other j-3 labels each occur at least once. Thus no pair intersection exists below L+m. Three bad lowers would require length at least 3s+h+j-4>L+m, by taking a witness for the largest designated lower. At equality L+m, two bad lowers have exactly s copies each, their upper has exactly h, and all other labels are singletons. Since h>=2, the singleton symbols cannot be witnesses; since s>=4, they cannot be bad lowers. Deleting them preserves the two-event condition.

Let J_h(a,b;q)=sum_r J_r q^r count the ternary double-intersection core with exactly s A's, s B's and h C's (A<B<C), weighted by its number of adjacent equalities r. No primitivity required on the core itself. Each primitive packed word at L+m arises uniquely by inserting the m different singleton symbols into such a core and requiring all r equal-adjacency gaps to be nonempty. The ordered singleton list can be any of m! permutations, and there are C(L+m-r,L) weak compositions of the remaining m-r entries among L+1 gaps, interpreted as zero when m<r. This is valid for every m>=0. Choose the three labels A<B<C in C(j,3) ways. Inclusion-exclusion (single events cancel, no triples) now gives the packed avoidance difference exactly as

    C(j,3) m! Q(m),    Q(m)=sum_r delta_r C(L+m-r,L),

where delta_r=J_r(a,s-a)-J_r(c,s-c). Thus the first length L+m is separating exactly when Q(m)!=0. For ordinary (not primitive) packed words, all gaps may be empty and the analogous difference is C(j,3)m! C(L+m,L) sum_r delta_r; primitivity supplies the extra discriminating polynomial.

Here is an explicit finite binomial formula for all J_r, useful independently of root tests. Delete the A's from a double-intersection core. Its non-A projection must be U=B^a C^h B^b because the B window must contain every C. The A window contains no A and is a contiguous substring U[l:r], which is bad iff it contains >=h B's or >=h C's. The prefix ends in A and has a A's plus U[:l]; the suffix begins in A and has b A's plus U[r:]. These factors are independent and unique. For a fixed projection of length v with E equal interior gaps, the adjacency polynomial of a prefix with t copies of A and ending in A is

    P(t,v,E;q)=sum_{1<=k<=min(t,v+1)} C(t-1,k-1)
               * sum_p C(E,p) C(v-E,k-1-p) q^(t-k+E-p).

Indeed k is the number of positive A blocks across the v+1 gaps; the terminal block is forced, and among the remaining k-1 choose p equal interior gaps to break and k-1-p of the other v-E optional gaps. The A blocks contribute t-k equalities and the unbroken projection gaps E-p. This covers v=0 too. A suffix starting in A has the same formula by reversal. Writing E(V) for the adjacent-equality count of a word V (zero on empty word),

    J_h(a,b;q)=sum_{0<=l<r<=s+h, U[l:r] bad}
       P(a,l,E(U[:l]);q) q^E(U[l:r])
       P(b,s+h-r,E(U[r:]);q).

The two marker boundaries are unequal, so there are no missing adjacency factors. This formula requires polynomially many finite binomial operations in s,h, without enumerating words. Its value at q=1 agrees with the prior H_h positive-tail formula; this is also checked in the certificate.

## 3. Finite exception polynomial, degree, and asymptotic sign

Put d=(c-a)(s-a-c)>0. For h>=3 the A42 adjacency-refined theorem gives delta_r=0 below r=h+1 and delta_(h+1)=4d. For h=2 the new fixed-alphabet theorem, via the transform at m=0,1,2,3, gives the same vanishing below r=3 and delta_3=-d: for j=3,4,5 the minimal-support lengths L,L+1,L+2 precede every packed separator; at j=6,m=3 the fixed-alphabet binomial inversion gives packed difference -120d=C(6,3)3! delta_3. Thus r0=h+1 is the exact lowest nonzero index for every h>=2. Also every double-intersection core has at least five runs: at least two A runs and two B runs because each lower sees an upper between its own copies, and at least one C run. Hence r<=r1=L-5. We have r1-r0=2s-6.

The binomial transform is an integer-coefficient polynomial after multiplying by L!:
    
    L! Q(m)=sum_r delta_r product_{u=r-L}^{r-1}(m-u).

The top of the binomial coefficient is nonnegative for m>=0, so its usual zero convention agrees exactly with this polynomial whenever m<r. All terms have the common factor G(m)=product_{u=-5}^{h}(m-u). It is positive for m>=h+1. Write x=m-h-1 and D=2s-6. The residual is the explicitly computable integer polynomial

    R(x)=sum_{t=0}^D delta_(h+1+t)
          product_{v=0}^{t-1}(x-v)
          product_{v=h+7}^{L-t}(x+v).

Then L!Q(m)=G(m)R(m-h-1). Every term has degree D (or zero coefficient), so deg R<=D. Its constant is delta_(h+1) L!/(h+6)!, nonzero. Therefore at most D possible integer collisions with m>=h+1. One can list them by the integer root theorem (positive integer roots divide R(0)); rational polynomial factorization is an efficient optional alternative. A modular certificate is even simpler: after dividing out the coefficient gcd, find a prime p on which no residue is a root. This certifies the absence of all integer roots, without a bound on x. These procedures are exact, and the divisor enumeration fallback always terminates. No assumption on the sign of the ordinary first coefficient is needed.

For the eventual sign, let t>=0 be the exact order of vanishing of the nonzero adjacency difference delta(q)=sum_r delta_r q^r at q=1. The coefficient of m^(L-v) in L!Q is the sum over r of delta_r times the v-th elementary symmetric polynomial in (1-r,2-r,...,L-r). As a polynomial in r its leading term is (-1)^v C(L,v) r^v. Vanishing of delta^(j)(1) for j<t implies vanishing of all moments sum_r delta_r r^j for j<t, since falling factorials form a triangular monic basis; the t-th power moment equals delta^(t)(1). Thus

    Q(m) ~ [(-1)^t C(L,t) delta^(t)(1)/L!] m^(L-t).

The degree is exactly L-t and the sign is eventual and explicit, even when the ordinary first coefficient (t=0 test) collides. Because delta(q) has the factor q^(h+1) and remaining degree <=D, t<=D<L. This proves eventual separation independently of the unresolved ordinary collision problem.

## 4. Shared-upper regime: coefficientwise log-convexity

If h>max(a,b), the chain-complement branch is impossible: h B's in A's window would have to lie all in one side of U=B^a C^h B^b, since seeing B's from both sides would include all C's and already give a shared upper. Thus every double-intersection core consists of an arbitrary binary shuffle of a A's and a B's, then contiguous C^h, then an arbitrary binary shuffle of b A's and b B's. Its polynomial is q^(h-1) U_a(q) U_b(q), where U_t is the equal-multiplicity binary adjacency polynomial.

We prove coefficientwise, not just for q>0,

    U_a U_b - U_(a+1) U_(b-1) >= 0  (b>=a+2),

with the coefficient at q^2 exactly 4(b-a-1). Counting alternating positive runs gives

    U_t(q)/2 = P_(t-1)(q),
    P_n(q)=sum_d C(n,d)^2 q^(2d)
           +sum_d C(n,d) C(n,d+1) q^(2d+1)
          = CT_z [(1+z)(1+q z)^n(1+q/z)^n].

Here CT means constant term. Equivalently P_n is the weight of all n-step walks on the integer line from 0 to either 0 or -1, with step weights q for +/-1 and 1+q^2 for staying. Fold the line about -1/2, identifying y>=0 with -y-1. From each folded positive height, moves are +/-1 with weight q or level with 1+q^2; at ground the level weight has an extra q (crossing the fold). Each folded path with the extra ground move distinguished lifts uniquely from start 0; therefore P_n is the weight of n-step excursions on the nonnegative folded line.

Realize each folded macrostep by a planar directed network: first a halfstep staying (weight 1) or up (q); then staying (1) or down (q), keeping nonnegative heights. This gives moves +/-1 of weight q and level of weight 1+q^2 at every height. Add one ground bypass of weight q from height 0 at the macrostep start to height 0 at its end, drawn through a separate vertex below the other paths. All edges are time-forward, planar, and have nonnegative monomial weights. Ground vertices at integer times are on the lower outer boundary. Concatenate these blocks for arbitrary integer start/end times.

For j>=i+2, express P_i P_j - P_(i+1) P_(j-1) as the two-by-two path determinant with sources (time 0,height 0), (time -1,height 0), and targets (time i,height 0), (time j-1,height 0). In the negative pairing the two paths must intersect: at time 0 the path starting at -1 is weakly above the other, while at time i it ends on the ground weakly below the other; in the planar layered network the order cannot switch without a common vertex. This includes i=0, when they meet at the common source/target. Swap tails after the first common vertex to cancel every intersecting pair of opposite signs, preserving weight and giving a genuine involution. No negative disjoint pairs remain. The determinant is therefore the generating polynomial of disjoint positive pairs and is coefficientwise nonnegative. Taking i=a-1,j=b-1 proves the inequality for U. The first three coefficients of P_n are 1,n,n^2; the q^2 determinant coefficient is j-i-1, so the strict U coefficient is 4d for an adjacent split. For a nonadjacent comparison, telescope the adjacent inequalities, giving 4(c-a)(s-a-c) at q^2.

If h>s-a, all intermediate splits between a and c satisfy the shared-only condition. The delta polynomial is consequently coefficientwise nonnegative and delta_(h+1)>0. For every m>=h+1 the binomial weights are nonnegative and the r=h+1 weight is positive, so Q(m)>0. Combined with the exact packed theorem through support h+4, this proves Result 2. (The condition h>s-a with two distinct splits forces h>=3.) The network theorem is independent of h and also proves coefficientwise two-by-two Hankel log-convexity of these binary adjacency polynomials in general.

## 5. Exact unbounded-support certificate through s=35

Most concrete delta polynomials admit a cheaper proof than full residual root isolation. Multiply by their first nonzero sign so that the initial coefficient is positive. If all coefficients are nonnegative, the transformed sum is positive for m>=r0. If there is exactly one sign change, all positive coefficients precede all negative coefficients. Let p be the last positive index. For m<p no negative term is active. For m>=p normalize by the positive weight W_p(m)=C(L+m-p,L). Then

    W_r(m+1)/W_r(m)=1+L/(m-r+1)  (m>=r).

It strictly increases with r, so for r<p the ratios W_r/W_p decrease towards 1, and for r>p they increase towards 1 (zero until active). Hence the normalized signed sum decreases strictly wherever a negative weight is active, and tends to sum delta_r (with the sign normalization). In particular if this limit is nonnegative there is no integer root (negative weights are strictly less than their limiting relative value at any finite m). If the limit is negative, the unique integer sign transition is isolated by exact doubling and binary search, checking whether the transition endpoint is exactly zero. Before any negative weight is active the sum is positive. This covers the one-change case with no guessed cutoff. All other cases use the residual polynomial procedure.

[Checker](../sims/packed_support53.py) implements the finite core formula, independent literal core enumeration at s<=5, audit of J(1)=H, exact lowest adjacency coefficient, and the complete unbounded-support root algorithm. Commands:

    python3 packed_support53.py 4 25
    python3 packed_support53.py 26 35

Local PASS:

| outer sums | split pairs (all h=2..s) | exact crossing brackets | multiple-change polynomial cases | integer roots |
|---|---:|---:|---:|---:|
| 4..25 | 10582 | 1421 | 0 | 0 |
| 26..35 | 31850 | 4280 | 4 | 0 |

The four multiple-change cases (s,h,a,c)=(29,3,1,4),(30,3,1,14),(33,3,1,10),(35,3,1,11) have no roots modulo primes 89,97,101,73 respectively, after primitive integer normalization. The checker verifies the exact residual factorization on three inputs for each. The largest bracket endpoint was m=661438 at (35,9,11,16), illustrating why finite-support scans do not certify the result. The 14 literal core polynomial audits passed. The program uses standard library integer arithmetic throughout these stated certificate runs; optional SymPy exact ground roots, or the elementary divisor enumeration, is only needed if a future multi-change case lacks a modular obstruction.

We now know all packed supports at s<=35 and in the unbounded shared-upper regime. The observed one-sign-change pattern is *not* universal (four explicit exceptions above), so it is not assumed in the general algorithm. Exact root absence for arbitrary s in chain-containing cases remains a separate mathematical question. The [Lean core](../sims/PackedSupport53.lean) checks eight arithmetic declarations (strict binomial-ratio order, coefficient gaps, residual degree, triple budget) with Lean 4.36.0-rc2 and standard axioms only. The combinatorial network and root arguments are rigorous prose, not fully formalized. Author-level, independent review requested; no new sourced-original count.
