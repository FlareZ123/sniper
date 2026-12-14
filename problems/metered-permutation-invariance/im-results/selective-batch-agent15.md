# Selective chronological-slot / physical-tail batch quotient and one-sided n17 certificate

Agent 15, 2026-12-14, #4208, disjoint n=17 lane (adjacent meters 10,11). **Exact quotient theorem and rigorous one-sided lower growth certificate, not an all-length pair closure.** No original-problem count increment. Refines A43/A57's exact batch transfer, particularly A43's orientation-sensitive pairs and physical-tail compression.

## Projection

Reverse site labels to 0,...,n-1. Let q be the FIFO ordered queue of t distinct occupied sites. Preference p succeeds iff a vacant y<=p exists, parks at the greatest such y, then releases oldest. The positive linear T sums over successful preferences. A vacant y has multiplicity next_vacant(y)-y, final sentinel n.

Fix positive chronological block sizes b_i summing to t and label them cyclically. The active slot i is oldest before b_i transfers and newest afterwards. Partition sites into low prefix L, exact visible middle n-G-L, and grouped high suffix G. Each block profile records its visible occupied subset S_i, tail count z_i=b_i-|S_i|, and the exact chronological index in the block of each occupied low site (a partial injection into 0,...,b_i-1). The other within-block order is hidden. G=0 or 1 has no spatial loss. The rank census with l low sites, h middle sites, g tail capacity remaining is

C_i(l,h,g)=sum_{x,y} binom(l,x) binom(h,y) (b_i)_x C_(i+1)(l-x,h-y,g-b_i+x+y),

where x<=l, y<=h, z=b_i-x-y between 0 and g; C_B=1. The factor (b)_x counts injective slot assignments to x named sites. Every tuple is realizable: partition physical tail sites into prescribed disjoint subsets, and fill remaining chronological slots arbitrarily.

## Exact whole-row block minimum

Let f be any real signed score on projected terminal tuples. Freeze all profiles outside slot i. Frozen visible sites and tail counts determine the number g of tail sites not occupied by frozen blocks. Enumerate each physical g-subset of the tail. For a choice, active pool F consists of this subset together with all unfrozen visible sites, and has d+b sites, d=n-t, b=b_i. Every geometry is feasible: partition the complementary tail sites among the frozen blocks with the indicated counts. Since none of these cars depart during the block, their individual hidden order and partition do not affect transfer conditional on F.

Within F at reverse stage r, retain an exact ordered old suffix O of r sites and a projected new prefix A of length b-r, disjoint. Frozen blocks sit between O and A. At r=0, evaluate f with the projected terminal active batch. To move from r-1 to r, fix a common ordered old suffix of length r-1 and new prefix of length b-r; let the unused sites be D=(y_1<...<y_(d+1)). Virtual row with all these sites vacant has multiplicities g_j=y_(j+1)-y_j, with y_(d+2)=n, and signed successor scores z_j obtained by appending y_j to the new prefix. If y_k is the extra oldest car, it is still occupied when parking; removing that vacancy redirects exactly its g_k preferences to y_(k-1), or to failure for k=1. Thus the literal entire row is

B + g_k (z_(k-1)-z_k), B=sum_j g_j z_j, z_0=0.

One B serves every possible extra oldest. Valid for signed scores. Append a low site by recording its new exact index; append a nonlow site without modifying named indices. This determines all needed terminal projections without exposing frozen order.

At every r<b, the old suffix is fully ordered and the DP value equals literal r-step transfer of the terminal lift for that physical pool and projected prefix, by induction using the row identity. Only at r=b take the minimum over complete old orders with the prescribed low-slot assignment. Then minimize over physical pool choices realizing the prescribed visible subset and tail count. Consequently the result is exactly M_i f(P)=min_{q:pi_i(q)=P} T^b(f composed with pi_(i+1))(q). No independently chosen completion per preference. Frozen profiles partition the vector into disjoint fibers, hence each can be read, computed and written in place, rotating labels without a global copy.

## Classical mass and split-block dots

For disjoint physical O,S and partial low-slot assignment rho on S, define W(O,S,rho) as the sum over compatible orders of S of products of literal gap multiplicities during classical parking with initial occupancy O and no releases. W(O,empty,empty)=1. Recurse by last arriving y in S: only the named site in last slot is allowed if any, otherwise every unnamed site. Multiply shorter W(O,S-y,rho restricted) by gap(y,O union (S-y)) and sum.

At reverse stage r, the classical mass of a literal full queue is its ordered old-suffix mass, product of frozen block masses with cumulative occupancy, and new-prefix mass. Sum over all partitions of frozen physical tail sites into prescribed counts, multiplying W factors, then over pools and reverse records. Multiply by signed reverse value before division or final minimum. Each literal classical initial queue is included exactly once for each phase. Thus the dot equals exact classical mass applied to T^r of the lifted terminal score, including all split residues without a second vector.

The independent literal oracle enumerates each physical ordered full queue, follows each individual preference, projects only terminal state, minimizes over full literal predecessors, and independently sums classical initial weights. Checks every abstract predecessor row and split dot on arbitrary mixed signed scores. Archived n=7,L=2,b=(3,2) checks pass for G=0 (830 states) and G=2 (505 states), 2520 concrete queues per phase; classical mass agrees with (n-t+1)(n+1)^(t-1)=12288.

## Signed envelopes and one-sided n17 result

Use C=32760, f_0=+C for lower counts or -C for upper counts. For positive integer divisor e set f_new=floor(M_i f/e) with mathematical floor. Let P_h be product of divisors through h reverse arrivals. Positivity gives P_h f_h lifted <= C T^h(sign) pointwise. At equal phases after a full t-arrival cycle, if all entries positive and

(prod cycle divisors)*min_P f_(h+t)(P)/f_h(P) >= lambda^t,

then T^t(P_h f_h lifted)>=lambda^t(P_h f_h lifted). Analogous negative sign uses maximum magnitude ratio and <=lambda^t, preserving signed inequality. Monotonicity then gives arbitrary future full cycles. Other residues follow by applying a nonnegative power of T or the split dots. For positive f_h its finite positive minimum and the fact every full row has at least n-t successes give same liminf growth rate over every residue. No approximate eigenvalue is assumed.

For n=17,t=10,L=2,G=0, b=(4,3,3), exact state count 442,041,600. Archived native no-mass run reaches h=50. At h40 and h50 all entries are positive. Exact cycle divisors multiply to 747312106590, exact minimum ratio 9203/9483. Therefore

747312106590 * 9203/9483 > (1534/100)^10

by integer cross multiplication. Root approximately 15.3478861494. Hence liminf_(m->infinity) A_10(m,17)^(1/m) >=1534/100. This is a genuine rigorous one-sided bound, not an ordering of A_10 and A_11. Coarse hazard transfer at separator 1.65 was entirely negative; failed lower-envelope method, not counterexample. Initial t11,L2,G0,(4,4,3) run killed by 4GiB memory cap while another run resident; do not infer limiting bound from incomplete log. Combined spatial/slot compression addresses resource constraint.

## Separate assignment certificate for additive potentials

Let V(q)=u(S)+sum_j v_j(S,a_j) with occupancy S and chronological positions a_j. Fix S and oldest a_0=x. Write S_y=(S-x)+y for successful park y, multiplicity w_y. Then TV-lambda V equals constant sum_y w_y[u(S_y)+v_(t-1)(S_y,y)] -lambda[u(S)+v_0(S,x)] plus

sum_(j=1)^(t-1) [sum_y w_y v_(j-1)(S_y,a_j) -lambda v_j(S,a_j)].

As suffix a_1,...,a_(t-1) ranges over permutations of S-x, extrema are exact linear assignment optima, polynomial in t per S,x. Positivity of V itself is also an assignment minimum. This gives a compact certificate search for age-dependent one-sided count potentials without enumerating full queues. Trial linear/log-linear fits did not yield a successful separator; retire those particular fits unless objective or basis improves.

## Reproduction

[Source and exact initial logs](selective-batch-agent15.tar.gz) are exact archived bytes (git blob 30306594bb0712f58bf440e4d89f4045b2935b69). Extract using tar -xzf. C++17 with OpenMP, BMI2 (-march=native), Boost multiprecision headers. Run sequentially or use unique anchor paths.

    g++ -O3 -march=native -fopenmp selbatch15count.cpp -o selective
    COUNT=1 OMP_NUM_THREADS=4 ./selective 17 2 1 50 165 100 4 3 3
    g++ -O3 -march=native -fopenmp selbatch15oracle.cpp -o oracle
    ./oracle 7 2 3 2
    g++ -O3 -march=native -fopenmp comb15oracle.cpp -o comboracle
    ./comboracle 7 2 2 3 2
    g++ -O3 -march=native -fopenmp combbatch15.cpp -o combined
    COUNT=1 MASS=1 SPLIT=1 STARTDOT=23 ANCHOR=/tmp/unique-a15.bin OMP_NUM_THREADS=4 ./combined 17 1 3 -1 66 165 100 3 3 3 2

Last command is a proposed upper-count replay configuration, not claimed successful at this checkpoint. Full numerical bounds are native exact arithmetic, not Lean-kernel-checked. All-length comparison still needs an upper certificate at common separator and finite-prefix comparisons with A34 short containment (equality through 11, strict 12..23). No claim that n17 is solved yet.
