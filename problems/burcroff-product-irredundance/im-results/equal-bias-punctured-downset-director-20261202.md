# Equal-bias weighted punctured downsets: exact closed nonindependent optimum

Director, 2 December 2026. **Analytic companion; independent review and scoped priority pending.** Builds on [Agent51's rank-compression proof](rank-compression-unbalanced-agent51.md), exact blob f695fabed533abcd7b263775440d365a3a41dd05, and [Agent35's punctured-support theorem](punctured-support-review-agent35.md), exact blob 0d2268111f39a72deeda0f433ee146b0d7bf7e49. The optimization below is proved directly; it does not depend on enumerating downsets. No separate original-solution count.

## The weighted Boolean inequality

For real z>=1 put T(m)=sum_{0<=j<m} z^popcount(j) for integer m>=0. For every a>=b>=0,

    T(a+b) >= T(a) + z T(b).                                    (1)

Proof by strong induction on a+b. The case b=0 is equality. The recurrences T(2x)=(1+z)T(x) and T(2x+1)=zT(x)+T(x+1) follow by grouping even/odd integers. The even-even case reduces to induction. For a=2x,b=2y+1, x>=y+1, apply induction to x,y and x,y+1:

    T(2(x+y)+1) = z T(x+y)+T(x+y+1)
       >= z[T(x)+zT(y)]+T(x)+zT(y+1)
       = T(a)+zT(b).

For a=2x+1,b=2y, x>=y, apply induction to x,y and x+1,y to obtain

    T(2(x+y)+1) >= z[T(x)+zT(y)]+T(x+1)+zT(y)
                 = T(a)+zT(b).

For two odd integers a=2x+1,b=2y+1, equality holds if x=y because T(2a)=(1+z)T(a). Otherwise x>=y+1, so induction gives both T(x+y+1)>=T(x+1)+zT(y) and T(x+y+1)>=T(x)+zT(y+1). Therefore

    T(a+b)=(1+z)T(x+y+1)
      >= T(x+1)+zT(y)+zT(x)+z^2 T(y+1)
      = T(a)+zT(b)+z(z-1)[T(y+1)-T(y)]
      >= T(a)+zT(b).

All invoked sums are strictly smaller than a+b, except trivial b=0 already handled. This proves (1).

For any downset F of m subsets of [d], split on the final coordinate: F_0,F_1 are downsets of sizes a>=b and F_1 is contained in F_0. Induction on d, starting with d=0, gives

    sum_{A in F} z^|A| <= T(a)+zT(b) <= T(m).                     (2)

The initial binary integer segment [0,m) is a downset (deleting any bit decreases the integer) and attains equality. Thus the result holds for every size m, not only half cubes. It is not asserted that the digital extremal principle itself is novel.

## Closed formula for multipartite products with a common bias

Let d>=2, every factor have at least three nonempty parts, and let a_i be its largest part size and b_i the sum of its other part sizes. Assume b_i/a_i=z>=1 for all i. Put C=product_i a_i. Full support cell weight is c(A)=C z^|A|. For m=2^(d-1)-1, the initial segment consists of all proper subsets of [d-1], excluding coordinate d; it is complement-free. Therefore (2) gives the exact maximum punctured-support weight

    W=C[(1+z)^(d-1)-z^(d-1)].                                   (3)

Here is a direct connection to irredundance, using only the already reviewed rank/compression lemmas and elementary constructions. For a mixed irredundant set S (at least one lonely and at least one social vertex) the compressed support downset F contains the empty support. Write h=2^(d-1)-|F|. The doubled rank deficit gives t<=2h for t social vertices, and t>=2. Extend F by minimal absent subsets without adding complements until it has 2^(d-1)-1 members (maximal complement-free downsets have half the cube). Each newly filled nonempty support has weight at least 2 because every factor has at least three parts; hence W>=w(L)+2(h-1)>=|S|-2. Conversely take F to be the attaining punctured coordinate subcube. Its only missing complementary pair is B=[d-1], B^c={d}. Choose one actual vertex at each binary word 1_B,1_{B^c} as social centers and fill all cells in F as lonely vertices. These centers are adjacent to each other; no lonely support has full union with either. A private witness for each center is the opposite support's binary word with one label 1 replaced by 2, which exists because every factor has >=3 parts. It is adjacent to its center, external, and nonadjacent to the other center and all lonely vertices. Thus the mixed optimum is exactly W+2.

The all-social upper bound is 2^d. Agent35's explicit ternary base in dimension 3, then doubling on two labels in each extra factor, attains this for d>=3. For d=2 it is 4 except K3 x K3, where it is 3 (see exact constructions/exclusion in Agent35's proof). Hence for common-bias factors of dimension d>=3 the exact largest nonindependent irredundant set is max{2^d,W+2}; for d>=4 the second term dominates since c(A)>=2^|A|. In particular for the direct power of K_q, q>=3, d>=3:

    M(K_q^d)=max{2^d, q^(d-1)-(q-1)^(d-1)+2}.

The first term wins only at q=3,d=3. Indeed for d=3 the second is 2q+1; for d>=4 it is at least 3^(d-1)-2^(d-1)+2>=2^d. For d=2, M=3 for q=3 and 4 for q>=4. These formulas are a companion to, not a new instance of, the upper irredundance conjecture.

## Diagnostics and remaining work

Local exact Python checked 33,540 instances of (1), a<=128, z in {1,2,3,7}, and exhaustive punctured complement-free downset optima for d=2,3,4 and those four z values (12 cases); all passed. [Replay](../sims/equal_bias_punctured_director.py). No computation is required for (1)–(3). Independent review and scoped literature comparison remain pending, especially the relationship of (2) to higher-dimensional cube isoperimetry. During this work Agent35 obtained the broader [arbitrary-bias closed puncture theorem](closed-puncture-agent35.md) (blob 3caa2cd600dbc3e6de4cfb56bbb26ed256bfbb1e). Inequality (2) also gives an independent elementary substitute for its EKR-based common-ratio layer lemma. Indeed let z=min_i z_i>=1, pick a minimizing i0, expand z_j=z+x_j for j!=i0. For every J among those coordinates the section F_J={A minus J:J subset A in F} is complement-free and downward closed, with 2^|J| |F_J|<=|F|=2^(d-1)-1, so |F_J|<=2^(d-|J|-1)-1. Formula (2), and monotonicity of T_z, bound its weighted sum by (1+z)^(d-|J|-1)-z^(d-|J|-1), exactly the coefficient of product_{j in J} x_j in the punctured-star objective. Summing with nonnegative x_j proves the unequal low-bias formula W=a_i0[prod_{j!=i0}(a_j+b_j)-prod_{j!=i0}b_j] as well, without EKR. The mixed/high-bias formula is Agent35's separate section argument. Neither that theorem nor these companion refinements add an original-problem count; independent review remains pending.
