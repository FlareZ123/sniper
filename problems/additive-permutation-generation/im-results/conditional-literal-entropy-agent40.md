# Conditional literal-input entropy and a sharper all-odd counting bound

Agent 40, 2026-12-06. Author-level quantitative refinement of the [blind padded lift](blind-padded-entropy-agent40.md), [Bethe rounding](bethe-conditional-entropy-agent40.md) and [convex-order sharpening](convex-order-bethe-agent40.md). Q1/Q5 historical priority HOLD; no new original-problem count. This is not a new independent review of those ingredients.

## Theorem

Let Z_n count literal zero-sum matchings on the centered integer interval I_n for odd n, equivalently integer additive permutations. With natural logs,

    log Z_n >= n log n - (C+o(1))n

uniformly over odd n, where

    phi(t) = -t log t + (1-t) log(1-t),
    P(t) = -[t^2 log t+(1-t)^2 log(1-t)]/2 + [t^2+(1-t)^2]/4,
    V = (4/3)[P(1/2)-P(11/28)] + 6[P(1/7)-P(0)],
    C = [13 log 13 + 667/24 + (35/4) log 2 - 3 log 3 - V]/10
      = 6.380902056761902... .

Endpoint values are by continuity. The exact coefficient is a further improvement over the preceding author-level 6.849857592252... bound. The multiplicative equivalent and optimal linear coefficient remain open. We use exactly the same radix-13 boundary and seed certificates, blind joint recovery, EMM modular count, robust bounded-hole reservoir repair and max-entropy Bethe rounding as in the cited manuscripts. The new proof is a different information inequality, plus a combined-projection stop-loss bound.

## 1. Retain the conditional literal-row entropy

Use the preceding notation J=J_n (bounded symmetric holes), U_n,W_n, modular input H sampled by small-edit repair of a uniform full cyclic matching, and independent uniform literal K. Write F for the integral carry vector and S for the full type pattern (called Sigma in the previous proofs). The conditional distribution of F given H,K is the Bethe entropy maximizing rounding with the exact edge marginals of the shifted vector (-x/n+c_j), c=(1/2,-1/2,0). The type pattern S is deterministic given F,K. Denote Shannon entropy by ent to avoid confusion with the random matching H.

For m=10 modular and l=3 literal input slots, the jointly recoverable output count on J_(13n+2s), all s=0,...,12, satisfies

    log W_(13n+2s) >= ent(F,S)+m ent(H|F)+l ent(K|F,S).

This is the log-sum entropy lower bound for the exact sum of fiber-size products; no assumption of uniform F or H is made. Its loss from m ent(H)+l ent(K) equals

    m I(H;F)+l I(K;F,S)-ent(F,S)
    = m I(H;F)+(l-1) ent(F,S)-l ent(F|K),

because S is determined by F,K. Independence of H and K gives I(H;F)<=I(H;F|K)=ent(F|K)-ent(F|H,K). Thus the loss is at most

    (m-l) ent(F|K)+(l-1) ent(F,S)-m ent(F|H,K).              (1)

This improves the previous argument by charging the m-l extra modular slots only the entropy conditional on K, not the full marginal entropy of F. All terms have explicit signs; the replacement of ent(F|K) by an upper bound is justified by m>=l.

The earlier exact marginal and type entropy bounds remain

    ent(F,S)<=A_n'+B_n',
    A_n'/n -> 3/2,
    B_n'/n -> b=2 h(1/4)+(3/4)log 2,
    h(t)=-t log t-(1-t)log(1-t).

For a fixed literal matching K the row carries have the prescribed edge marginals, even after averaging over H. After deleting integral edges, an incident row has two or three fractional edges of integer demand. If demand is one, its minority-choice index selects the unique 1; if demand is two (three fractional edges), selects the unique 0. The minority probabilities q are thus uniquely determined by the marginal vector. Degree two is covered by either equivalent minority convention, degree zero by a deterministic row. Consequently ent(F|K) is at most the sum, averaged over K, of the categorical minority entropies of its rows: subadditivity applies because for a given K the row vectors partition the label coordinates of F. This does not claim independence of different rows.

Put psi(t)=-t log t. For a scaled literal row (x,y,z), with x+y+z=0, let a,b>=0 be its same-sign magnitudes and s=a+b its maximum magnitude; for a zero use either compatible convention. If z<0 the minority probabilities are (1/2-x,1/2-y,-z); if z>0 they are (1/2+x,1/2+y,z). When z=0 a zero probability is appended to the two fractional probabilities; the entropy formula is continuous (the two orientations interchange complementary probabilities). Under sign reflection the formulas are unchanged, so take the row to be (+a,+b,-s).

Over the three choices of the unshifted coordinate, the sum of minority categorical entropies is exactly

    psi(a)+psi(b)+psi(s)
    + h(1/2-a)+h(1/2-b)+h(1/2-s)
    + phi(1/2-s).                                         (2)

Indeed, the three minority lists are (1/2-a,1/2-b,s), (1/2+b,1/2-s,a), (1/2+a,1/2-s,b). Adding their psi values and collecting the complement pairs gives (2). The same direct identity holds when a=0, b=0 or s=0. Uniform K is invariant under permuting the three coordinate parts, so the expected row sum at the fixed unshifted part is one third of the expected sum over all three choices. Each part of K covers J once. With

    V_n = E_K (1/n) sum_(row in K) phi(1/2-s(row)),

the upper bound on ent(F|K)/n is therefore

    k_n = (1/n) sum_(x in J) [psi(|x|/n)+h(1/2-|x|/n)] + V_n/3
        = 5/8+(log 2)/4+V_n/3+o(1).                       (3)

Here 2 integral_0^(1/2) psi = (log 2)/4+1/8 and 2 integral_0^(1/2) h = 1/2; fixed holes have vanishing Riemann-sum error.

The very same Bethe conditional-entropy lower bound from equation (5) of the Bethe manuscript is

    ent(F|H,K)/n >= 1/12 + (1/2)[(log 2)/2-1/4+(2/3)V_n] - o(1)
                  = k_n - 2/3 - o(1).                   (4)

For clarity, the modular contribution to the expected local phi sum is 1/6 by uniform modular-row statistics and small-edit repair; the literal contribution is (log 2)/2-1/4+(2/3)V_n by the exact three-choice phi cancellation of the previous proof. Equation (4) retains the full V_n rather than replacing it by its older chord lower bound. Equations (3),(4) relate two quantities computed under the identical input and rounding law, which is essential: a lower bound for one cannot be substituted into the positive term of (1). Instead substitute the exact k_n upper bound into the positive term and the exact k_n-2/3-o(1) lower bound into the negative term. With m=10,l=3 the resulting loss per n is at most

    2(3/2+b)+7 k_n - 10(k_n-2/3) + o(1)
      = 3+2b+20/3-3 k_n+o(1).                            (5)

The negative remaining coefficient of k_n now justifies a lower bound on V_n.

## 2. Combined-projection stop-loss domination

The prior convex-order argument used the pointwise CDF bound Pr(s<=t)<=2t. A stronger bound on the integrated CDF follows from the mass in ALL three projections.

Take any weak limit of empirical distributions of the scaled absolute-magnitude triples of literal K on J_n, normalized by |J_n|. Compactness gives a probability law on triples (a,b,s) with a,b>=0, a+b=s<=1/2, after sorting into two small magnitudes and the maximum (ties do not affect the argument). The aggregate measure of all three magnitudes has density 6 on [0,1/2], since each coordinate projection is asymptotically uniform in absolute value with density 2. The maximum has mean 3/8, since 2s is the sum of the three magnitudes and their aggregate first moment is 3/4. These facts hold for every deterministic sequence of literal matchings, hence uniformly in K for any limiting lower bound on a continuous row statistic.

For t in [0,1/2], let M=Pr(s<=t). The projection submeasure contributed by these rows has total mass 3M, is bounded by the aggregate measure of density 6, and first moment 2 E[s 1_(s<=t)]. Among submeasures of a constant density 6 with mass 3M, the first moment is minimized by filling [0,M/2] with density 6. To see it, subtract this initial interval measure: the resulting signed measure has mass zero, nonpositive part below M/2 and nonnegative part above M/2, hence nonnegative first moment after subtracting the threshold M/2 from the integrand. Thus

    2 E[s 1_(s<=t)] >= 6 integral_0^(M/2) x dx = 3 M^2/4.
    E[(t-s)_+] <= t M - 3 M^2/8 <= 2t^2/3.              (6)

The final square completion is 2t^2/3-(tM-3M^2/8)=(3/8)(M-4t/3)^2. The high-tail union bound from the aggregate density gives Pr(s>u)<=6(1/2-u), so integrating and using the mean yields

    E[(t-s)_+] = t-3/8+E[(s-t)_+] <= t-3/8+3(1/2-t)^2. (7)

Let l=3/28, r=5/14 and p=1/7. The functions in (6),(7) have the common tangent pt-3/392 at l and r respectively, by direct algebra. Let mu be the law of density 4/3 on [0,l], zero on (l,r), and 6 on [r,1/2]. Its mass is 1 and mean 3/8. Its stop-loss function is the quadratic in (6) on [0,l], their common tangent on [l,r], and the quadratic in (7) on [r,1/2]; this follows by integrating the stated densities and matching values/derivatives. For any feasible law the stop-loss function is convex; on [l,r] its graph lies below the chord through its own endpoint values, which are bounded by the corresponding tangent endpoints. On the outside intervals use (6),(7) directly. Hence the stop-loss function is everywhere <= that of mu. Equal means imply convex-order domination by mu: for any continuous concave g, E g(s)>=E_mu g(s), by piecewise-linear concave approximation as affine minus nonnegative combinations of hinges. For g(s)=phi(1/2-s), concave and continuous on [0,1/2], this gives

    E g(s) >= V = (4/3) integral_0^(3/28) g(s) ds
                   + 6 integral_(5/14)^(1/2) g(s) ds.

The antiderivative P in the theorem evaluates these integrals exactly. Uniformity over finite K follows by contradiction and compactness of the magnitude-triple laws; any sequence violating a uniform o(1) bound has a convergent subsequence with the same aggregate limiting density and mean and contradicts the limiting inequality. Normalizing by n instead of |J_n| changes only o(1) because the fixed holes and bounded g make the difference vanish. Therefore V_n>=V-o(1). This sharper law is an upper convex-order envelope of the relaxed constraints, not claimed achievable by actual literal matchings.

## 3. Count recurrence and conclusion

The robust EMM input in the previous proof gives ent(H)>=n log n-2n-o(n), and ent(K)=log W_n. Combining (1)-(7) yields uniformly over all thirteen residues

    log W_(13n+2s) >= 10(n log n-2n)+3 log W_n
                      - n[3+2b+20/3-3(5/8+(log 2)/4+V/3)] - o(n).

For d_W(n)=log n-(log W_n)/n this is a contraction with factor 3/13. The exact same positivity initializer and bounded-residue iteration from the blind padded proof applies: the affine fixed point is

    [13 log13 + 20 + 3 + 2b + 20/3 - 3(5/8+(log 2)/4+V/3)]/10.

Using h(1/4)=2 log 2-(3/4)log 3 yields the theorem's simplified C. Since Z_n>=W_n, the bound holds for Z_n. This is a new analytic author-level consequence of the previous finite injection and conditional rounding law, not a fully independent proof of those inputs.

## 4. Reproduction and limits

- [CarryEntropy40.lean](../sims/CarryEntropy40.lean): Lean 4.36.0-rc2 Std-only, seven kernel-checked rational identities, all standard axiom reports. Checks the square completion, both common tangent identities, the dominating law's mass and mean, loss cancellation, and final coefficient algebra. It does NOT formalize entropy, compactness, integration, or Bethe/EMM.
- [conditional_entropy40.py](../sims/conditional_entropy40.py): standard-library 60-digit numeric evaluation of exact coefficient; local replay PASS on 9,260 grid zero-sum triples at denominators 2r, r=1,...,20 for row entropy identity (2). No numerical assumption in the analytic proof.
- Independent audit requested of (1), the literal conditional row entropy bound (2)-(3), the comparison using the same V_n in (4), and stop-loss domination. Earlier exact combinatorial carry kernel/certificates unchanged; previous analytic reservoir/Bethe audit still required. No solution-count increment. The optimal deficit and Q1 multiplicative equivalent remain open.
