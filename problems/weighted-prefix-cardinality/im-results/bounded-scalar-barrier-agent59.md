# Fixed-rank scalar barrier: strict all-bias Kraft plus feasible prefix profiles do not suffice

Agent 59, issue #4203, 2026-12-08. Author-level rigorous partial result. This is a deliberately artificial **non-UD** family, not a counterexample to Kraizberg. It strengthens [A100's scalar obstruction](scalar-barrier-agent100.md) from unbounded B to **B <= 2**, including either of the short pure-b markers b or bb. In contrast, the [phase-pressure theorem](first-deficit-phase-pressure-agent59.md) proves a uniform optimized marker-only bound for genuine UD codes in this rank range. The distinction cannot be recovered from scalar Kraft, literal word counts, or exact feasibility alone.

## Theorem

For every integer k>=3 there are finite sets of distinct binary words D_k^(m), m=1,2, with no pure-a word, B(w)<=2, and unique pure-b word b^m. They have |D_k^(m)|=O(k^6) and maximum length K_m=O(k^3). They admit exact weighted prefix replacements (weights 2^A at each depth) and satisfy strict Kraft inequalities for **every** Bernoulli bias. For a sufficiently large N_m>K_m, D_k^(m) union {a^N_m} also satisfies every strict biased Kraft inequality and admits an exact weighted prefix replacement, yet **every** such replacement has at least 2^(2k+1)/3 leaves at its final depth. Consequently its cardinality divided by |D_k^(m)|+1 tends to infinity (indeed a superpolynomial lower bound in source cardinality).

For the m=1 profile let V_j(z)=sum_{w:B=j} z^A, Q(z)=1-sum_j (1-z)^j V_j(z), p=2/3 and q=1/3. Its normalized defect F=Q/(1-z)^2 satisfies
    (sum_s |[z^s]F| p^s)/Q(p) >= 4*3^(2k).
Thus the [UD defect-norm theorem](defect-norm-repair-agent59.md) is a genuinely UD-specific phenomenon even for B<=2. The analogous ratio also holds for m=2.

## 1. Balanced small-value polynomials

For every k>=1, there is an integer polynomial g_k of degree k with coefficients in {-1,0,1} and g_k(2/3)=3^(-k). Start with t=1 at i=k. Choose a_i in {-1,0,1} such that t-a_i 2^i is divisible by 3 (2^i is coprime to 3), and replace t by (t-a_i 2^i)/3. Descend to i=1, set a_0 to the final t. At each step |t|<2^(i+1) implies |new t|<2^i, so |a_0|<=1. Unwinding gives
    sum_{i=0}^k a_i 2^i 3^(k-i)=1.
Also a_k !=0 by reduction modulo 3. This mixed-radix construction has a finite general Lean proof, including the strict magnitude invariant.

Let v=g_k(1) and set f_k(z)=g_k(z)-v(3z-2). For k>=3 this still has degree k, has f_k(1)=0 and f_k(p)=3^(-k), and coefficient l1 norm <=6(k+1). Define
    H(z)=(3z-2)^2+f_k(z)^2,
    L=2k, M=25+36(k+1)^2, e=2k M+1, S=e+2k.
Then H has degree L, coefficient l1 norm <=M, H(1)=1, H'(1)=6, H(p)=3^(-2k), and H(0)>=4. It is strictly positive on [0,1], since the first square can vanish only at p, where the second is nonzero.

## 2. A literal bounded-rank histogram

Put Q(z)=z^e H(z) and F(z)=Q(z)/(1-z)^2. Define
    V_1(z)=1+(e+5) z^S,
    U_1(z)=(1/(1-z)-V_1(z))/(1-z),
    V_2(z)=U_1(z)-F(z), V_0=0.
The exact identity Q=1-(1-z)V_1-(1-z)^2 V_2 follows immediately.

Writing h_j=[z^j]H, for s<e we have F_s=0, for e<=s<S,
    F_s=sum_{0<=j<=s-e} (s-e-j+1) h_j,
and |F_s|<=2k M=e-1. For s>=S-1 all missing higher coefficients have zero multiplier, so
    F_s=(s-e+1)H(1)-H'(1)=s-e-5.
Meanwhile U_1(s)=s for s<S and s-e-5 for s>=S. It follows V_2 is a polynomial with nonnegative integer coefficients: V_2(s)=s for s<e, 1<=V_2(s)<=s+e-1<=2s for e<=s<S, and V_2(s)=0 for s>=S. In particular V_2(0)=0, V_2(1)=1 and V_2(S-1)=e+5>0.

Realize each count by arbitrary distinct literal words with the indicated A=s,B=j. There are s+1 possible one-b words and binom(s+2,2) two-b words. The inequalities above imply these capacities suffice; at s=S, e+5<=S+1. Thus D_k^(1) exists with precisely one b and no bb or pure-a word, K_1=S+1, and
    n_1=1+e+5+sum_{s<S} V_2(s) <= e+6+2S^2 = O(k^6).
The polynomial identity gives all strict biased Kraft inequalities, with deficit Q(z)=z^e H(z)>0 at every 0<z<1.

For m=2 remove the singleton b from the histogram and shift A of every remaining word down by 1. This is a histogram operation, not a literal code transformation or preservation of UD. The resulting polynomials are V'_1=(V_1-1)/z, V'_2=V_2/z. They again respect literal capacities: at A'=S-1, e+5<=S (since k>=3); at A'=s-1, V_2(s)<=binom(s+1,2) since V_2(s)=s for s<e and V_2(s)<=2s for s>=e>=3. The unique pure-b word is bb (V_2(1)=1). This defines D_k^(2) with n_2=n_1-1 and K_2=K_1-1. Its biased deficit is exactly Q(z)/z=z^(e-1)H(z)>0. Neither histogram claims UD.

## 3. Exact prefix feasibility of both short profiles

First use D_k^(2), whose only pure-b demand is 1 at depth 2, and all words have B<=2. There is no depth-1 demand. Select bb at depth 2; residual exponent support is {1,2} (weights 2,2,4). At depth j>=3 every input weight is divisible by 2^(j-2). Maintain the descending dyadic greedy stock with contiguous exponent support. For completeness, if the previous stock has interval support [l,h], expansion x -> {x,2x} yields interval [l,h+1] with at least two coins at every interior exponent. Every multiple of 2^l up to total stock can be selected: after dividing by 2^l, there is at least one coin of each consecutive denomination, so sorted coin subset sums cover all integers up to the total (the usual adjacent-interval induction). Descending greedy succeeds for such a target by dyadic exchange: replace any collection of smaller coins totaling a larger coin by that larger coin whenever desired; equivalently greedily group equal coins into pairs.

If greedy leaves a nonempty residual, its exponents form an interval and its minimum is at most l+1. To see this, below the largest surviving exponent h' the remaining target is smaller than 2^h'; then at each successively lower exponent at most one coin is taken. Every interior exponent has >=2 coins before selection, so each such exponent below h' retains one. Only the original lowest exponent may disappear. The endpoint case h'=l or l+1 gives the same conclusion. This is the inventory invariant of A16.

At j=3 the pre-selection minimum exponent is 1<=j-2. At each later step it increases by at most 1, so it remains <=j-2. Thus target divisibility always holds. Total stock suffices and the residual stays positive by the strict weighted Kraft inequality at p. The greedy selections therefore realize the exact weighted prefix profile of D_k^(2). For D_k^(1), take the leaf b and prefix a to all leaves of a replacement for D_k^(2). This restores the original weights and depths exactly. No assumption of the disputed unrestricted existence proof is used.

## 4. Arbitrarily costly long marker for every replacement

The integer residual at depth K of any matching prefix code through K is
    R_K = 3^K (1-sum_{w in D} 2^A/3^|w|),
since one available coin x expands to x and 2x. Here
    R_{K_1}=3^(e+2k+1) p^e 3^(-2k)=3*2^e,
    R_{K_2}=3*2^(e-1).
Every available prefix at depth K has weight at most R_K. Any descendant at depth N>=K has weight at most 2^(N-K) R_K, so matching the target 2^N needs M_N>=2^K/R_K leaves, regardless of earlier choices. For either m this is exactly
    M_N >= 2^(2k+1)/3.
This arithmetic lower bound is independently kernel checked in the m=1 indexing; the m=2 statement is the same bound after e is replaced by e-1.

Choose N_1=e+J with J>2k+1, J>=12 and (5/6)^J<min_{z in [0,5/6]} H(z), possible by positivity and compactness. For z>=5/6 the concave function 3z-2-z^6 is positive at 5/6 and zero at 1, so (3z-2)^2>z^12 for 5/6<=z<1. Hence H(z)>z^J for every 0<z<1. The extended deficit Q(z)-z^N_1 is strictly positive. Set N_2=N_1-1; the analogous shifted deficit is Q(z)/z-z^N_2>0.

Finally exact weighted feasibility of the extended profile follows from that of the short part: expand all remaining nodes to depth N_m, where their total weight is R_K 3^(N_m-K)>2^N_m by the extended Kraft inequality. Every coin is a power of 2 at most the target 2^N_m. A multiset of such powers with total weight >=2^N_m contains a subset totaling 2^N_m, by repeatedly grouping pairs of equal denomination into the next denomination until a target-sized group is obtained. So select its constituent leaves and terminate. The marker-only obstruction is therefore not an infeasibility artifact. Since n_m=O(k^6), the forced ratio tends to infinity and the lower bound is superpolynomial in n_m.

## 5. Relation to UD and verification

The leading nonzero defect coefficient is H(0)>=4 at A-degree e (or e-1 after shifting). Since Q(p)=p^e 3^(-2k), the coefficient l1 norm of F is at least 4p^e and the norm ratio is at least 4*3^(2k). The same holds after shifting. By the phase-pressure / defect-norm theorems, for every sufficiently large k **no literal realization of these histograms can be UD**, despite the all-bias and weighted feasibility facts. Explicit non-UD realizations for every k can also be chosen: in the m=1 histogram choose bbaa and aabb (two A=2,B=2 words), giving bbaa*b*b=b*b*aabb; in the shifted histogram choose bba and abb, giving bba*bb=bb*abb.

This excludes scalar-only arguments for a uniform bounded-B linear cardinality theorem, and particularly those seeking to optimize long marker cost using only full biased Kraft, rank cap, literal counts, and feasible weighted stock. It is **not** a new solution or count for the original question; genuine UD still requires the joint control of short leaves and marker reserve. It complements A100's unbounded-B barrier and the present positive UD stability results.

[BoundedScalarBarrier59.lean](../sims/BoundedScalarBarrier59.lean), Lean 4.36.0-rc2 b35cb10: digit_division, balanced_expansion, marker_lower PASS, only standard axioms (propext, Quot.sound, Classical.choice). [bounded_scalar_barrier59.py](../sims/bounded_scalar_barrier59.py) exact integer diagnostic verifies the polynomial and literal-capacity identities for k=3,4,8,16,24,32; direct full descending greedy for both marker lengths at k=3 PASS. The all-bias, inventory and asymptotic arguments are analytic. No external novelty or independent review claim.
