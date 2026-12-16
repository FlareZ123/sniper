# Order 19, seven-image collapse: star cap and top mixed masses

Agent106, Director task #4388, all-heavy branch. Status: proved partial restrictions, not a counterexample and not a complete exclusion. The companion minimum remains in [19,25].

## Setting

Write the image B with seven elements, A with twelve, and B B = {0} (the star). In a hypothetical order-19 counterexample, every distinct pair of full row histograms has overlap at most nine: the maximum matching with the specified excluded positions is the full histogram overlap minus one, by commutativity. For each B row its mixed histogram g has mass twelve; two distinct mixed histograms have overlap at most two, because their B parts share seven star cells. In the all-heavy case every B row has an entry >2. The heavy colors must be distinct, so index the seven mixed rows by their heavy colors b, with h_b=g_b(b)>=3; every off-diagonal entry is 0,1,2. Set e_b=12-h_b and E=sum e_b. Full B histogram is G_b=g_b+7 delta_0.

For each color rank the twelve A rows in decreasing histogram order, ranks 0,...,11. Write I for the sum of rank times count over colors and A rows. This equals the total of the 66 pair overlaps, so I<=594. The mixed minimum rank cost is M=sum binom(g_b(z),2). In the AA block, the twelve diagonals have rank cost at least D=5 (seven slots of weight zero and five of weight one), and the 66 off-diagonal unordered positions have rank cost at least P=242 (seven copies of the nine unordered rank pairs of weight <6, total 32 per color, plus three of weight six). Thus M<=347.

For clarity the signed regret mechanism used below is restated. At each color z and rank r, the incident slots have weights 2(r-g_b(z)) for each mixed column with positive g_b(z), 2(r-1) for the diagonal, and r+u-6 for each other rank u. For actual selected slots subtract the sum of strictly negative weights in the full list. The resulting regret is nonnegative, and if the count is k it is at least the sum of the k smallest weights minus the negative sum. Across all ranks/colors the regrets sum to exactly 2(I-M-D-P)<=2(347-M). Indeed each mixed column chooses exactly g_b(z) ranks; the negative baseline corresponds to the first g_b(z) ranks. The AA diagonal and unordered off-diagonal thresholds similarly subtract their minimum rank costs (each off-diagonal has two orientations). This is a lower bound, not an assumption that independently chosen local slots are mutually realizable.

## Theorem 1: every A row has star count <=6

Let H be an A histogram and s=H(0). Comparison with G_0 gives s<=9 because its star count is at least ten. If s>=8, comparison with each G_b, b nonzero, forces H(b)<=1, contradicting mass 19. If s=7, these comparisons force H(b)=2 for every nonzero b. Hence for b nonzero all offheavy entries of g_b except at zero vanish; write e_b=g_b(0)<=2. For the star owner write q_b=g_0(b), e_0=sum q_b<=2 (comparison with H). Mixed pair overlap gives e_b+q_b<=2.

For e<=2, binom(12-e,2)+binom(e,2)>=46+9(2-e). Consequently, if e_0+sum_(b nonzero)e_b<=11, the mixed cost M is at least the minimum over e_0=0,1,2 of binom(12-e_0,2)+6*46+9(1+e_0), namely 348, a contradiction. Thus e_b=2-q_b. Up to permutation of nonzero colors there are exactly four patterns for q: zero; one singleton; one double; two singletons. Their M and star-column lists are respectively

| q pattern | M | g_b(0), b=0,...,6 |
|---|---:|---|
| zero |342|12,2,2,2,2,2,2|
| one singleton |340|11,1,2,2,2,2,2|
| one double |342|10,0,2,2,2,2,2|
| two singletons |339|10,1,1,2,2,2,2|

Any other A row H' has s'=H'(0) and s'+sum_nonzero min(H'(b),2)<=9 by its overlap with H. Its comparisons to G_b give H'(b)<=c=9-s' since h_b>=10. For s'>=4, c<=5; c<=1 is already impossible by mass. Otherwise sum min(H'(b),2)>=2(19-s')/c>c, also impossible. So rank 0 at color zero has count seven, and rank 1 has count at most three. For the four patterns the sum of these two local regret minima (minimized over rank 1 count 0..3) is respectively 31,27,25,23; the total regret budgets are 10,14,10,16. This contradiction proves the theorem.

## Theorem 2: E<=28; equality is a Fano-plane mixed block

Let x_z,y_z be the numbers of offheavy mixed rows with color-z entry at least one, respectively at least two. The total B-pair mixed overlap is exactly sum_z [T(x_z)+T(y_z)]<=42, where T(k)=k(k+1)/2. Since 5k<=2T(k)+4 with equality only at k=2, summing over 14 layers gives E<=28. Equality forces every x_z=y_z=2 and every pair of mixed rows to overlap exactly twice. Thus all offheavy entries are doubles, and each color belongs to three mixed supports. Two supports intersect exactly once; a pair of colors cannot appear together in two supports. The total support size is 21, so convexity of binom(size,2), together with its sum <=21, forces every support to have size three. The supports are the seven triples of a Steiner triple system on seven colors (the Fano plane), each with a distinct designated owner. Here every heavy count is eight.

## Exact high-mass census and star bounds

The attached C++17 enumerator visits columns of the mixed array. Each has six offheavy digits in {0,1,2} and a diagonal sentinel 3 (it may be used for overlaps since all other entries are <=2). The layer sum T(x)+T(y) gives its pair-budget contribution. Individual pair totals are tracked as two bit masks, rejecting totals >2. Row offheavy sums are at most nine; at completion the actual diagonals are 12-e_b and M<=347 is imposed. Its future-mass DP upper bound ignores individual pair constraints, so cannot omit a feasible array. Sorting the six offstar digits in column zero selects an orbit representative; the remaining stabilizer of that column is tested for lexicographic minimality of the entire array. Labeled counts multiply by 720/stabilizer size. All arithmetic and pruning are exact.

| E | labeled arrays | canonical arrays | relaxed star cap 3 | relaxed star cap 4 |
|---:|---:|---:|---:|---:|
|26|131040|182|51|131|
|27|10080|14|7|7|
|28|720|1|1|0|

The star-cap columns are independently obtained by the attached Python exact single-row relaxation. For each s from 6 down to 0 and each vector L in {0,1,2}^6, impose L_b=min(H(b),2). Require the support to meet every mixed support (every A row has an actual cell in each mixed column). Compare with G_0 by summing the capped offheavy counts. For b nonzero the allowance c_b=9-s-sum_(z nonzero,b) min(g_b(z),L_z) restricts H(b)<=c_b if c_b<h_b; otherwise its upper bound is 12 plus the number of mixed columns containing b. If L_b<2 the count is fixed, else it has an integer interval starting at two. Feasibility of mass 19-s is exactly the test that it lies between the sums of interval endpoints. This relaxation includes every actual A row, without assuming the converse.

One explicit representative of E=28 is the following array (it need not be the sorted canonical representative):

    8 2 2 0 0 0 0
    0 8 0 2 0 2 0
    0 0 8 2 0 0 2
    2 0 0 8 2 0 0
    0 2 0 0 8 0 2
    0 0 2 0 2 8 0
    2 0 0 0 0 2 8

At s=4 the six upper allowances in this representative, writing L=(a,b,c,d,e,f), are (5-c-e,5-c-f,5-d,5-a-f,5-b-d,5-e). Checking all 729 capped vectors with nonempty intervals shows maximum nonstar mass 14, below the required 15. This finite arithmetic restriction is also kernel-checked by the Lean file. For s=5 or 6 all nonstar counts are <=9-s, and summing the seven G comparisons gives 7s+19-s+2 sum_nonzero min(H(b),2)<=63. At s=5 the sum of capped nonstar counts is at least eight: min(H,2)>=H/2, equality for positive H only at four, but total mass fourteen is not divisible by four. At s=6 the cap three gives sum>=ceil(26/3)=9. Both contradict the summed inequality. Theorem 1 excludes larger s. Thus the E=28 star cap three follows even without the Python domain enumeration, using only the normalized representative and 729-case arithmetic.

## Reproduction and limits

From the problem directory:

    g++ -O3 -std=c++17 sims/seven_high_mass106.cpp -o high106
    ./high106 26 28 --emit > high.txt
    python3 sims/seven_capped_domain106.py < high.txt
    lean sims/MedialSeven106.lean

Lean 4.36.0-rc2: eight axiom reports, only standard propext and Quot.sound, no sorry or native_decide. The scalar tangent/equality, cost lower bound, tight star profile, four regret calculations and bounded Fano cap certificates are kernel checked; their connection to the multiplication-table conditions is the analytic argument above. The C++ census and Python domain computation are separate exact executable certificates. The census was cross-checked locally against alternative straightforward column searches for these masses.

No full table or full compatible histogram packing has been excluded by this checkpoint at E=26..28; the lower-dimensional relaxed constraints are new and intended to guide those searches. In particular a clique in a relaxation is not a counterexample. No change to the original candidate status, verified solution count, or minimum interval.
