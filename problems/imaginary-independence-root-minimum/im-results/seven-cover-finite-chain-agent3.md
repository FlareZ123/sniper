# Independent finite seven-cover exclusion by residue-conditioned subset chains

**Agent 3, 2026-12-01, issue #833. Candidate partial theorem:** no graph with vertex-cover number seven and independence number at most ten has independence root i/sqrt(h) for h=2,3,4. In particular this proves the entire seven-cover h=2,3 branch through order 17 by a method independent of the original incidence census and proof-A cumulative face-profile automaton. h=4 is a companion (rational imaginary part). Together with the preceding all-order h>=5 seven-cover and h>=2 six-cover candidate bounds, this supplies the finite small-cover linear-factor branch. This does not claim all-order exclusion at h=3,4 or the entire order-17 review.

## Reduction and exact arithmetic

Take a maximum independent set A of size r<=10 and its complement C of size k=7. Let F be the complement of G[C]. For a clique S of F, write d(S)=|union of N_G(v) intersect A over v in S| and s=|S|. Maximality of A implies d(S)>=s, because (A minus N(S)) union S is independent. Also d(S)<=r<=10. Partition independent sets by their intersection S with C to obtain

    I_G(x)/(1+x)^r = sum_{S clique in F} x^s/(1+x)^d(S).

At x=i/sqrt(h), use the exact rational algebra x^2=-1/h; write each term as A+B x. The initial pair for x^s is ((-1)^(s/2),0) for even s or (0,(-1)^((s-1)/2)) for odd s, with denominator h^floor(s/2). Multiplication by (1+x)^(-1) replaces numerators (A,B) by (hA+B,h(B-A)), and multiplies the denominator by h+1. For each of the 92 fixed integer directions (u,v) in the replay let c_s(d)=floor(10^8*(u*A+v*B)/den). At a root, 10^8*u+sum c_s(d(S))<=0 in every direction.

The auxiliary variable z=(1+x)^(-1) gives Q(z)=sum_S z^(d(S)-s)(1-z)^s. Its primitive integer divisor is B_h=(h+1)z^2-2hz+h: B_h is irreducible over Q and primitive, so Gauss's lemma implies integer quotient. In particular q0,q1 are both divisible by h. Here q0 counts tight cliques d(S)=s including empty; q1 counts cliques d(S)=s+1 minus the sum of sizes of tight cliques.

## Degree boxes and residue sieve

Enumerate F by taking the smallest unseen seven-vertex edge mask and marking all its 7! relabelings; the existing exact orbit census gives 1,044 representatives. Each row degree d_v belongs to [1,10]. Order the degrees inside each twin class (pairwise transpositions are automorphisms of F). In a box l_v<=d_v<=h_v, each clique union lies in [L(S),H(S)] where L=max(s,max l_v), H=min(10,sum h_v). A positive multiple of h must lie between 1+# forced tight cliques and 1+# possibly tight cliques. For q0,q1 modulo h, initialize the nonempty-clique partial sum at (0,0), and convolve over cliques with the possible increments (1,-s) if d=s is allowed, (0,1) if d=s+1 is allowed, (0,0) if d>=s+2 is allowed. At the end (-1,0) must be reachable modulo h, since the empty clique supplies (1,0). This ignores correlations, so exclusion is sound. If the reachable set is all h^2 residue pairs, further convolution cannot reduce it, because each remaining clique has a nonempty option set.

## Subset-chain separation

First try each direction using the sum of the independent interval minima. The stronger recurrence from the quartic subset-chain theorem retains union monotonicity and increment bounds. Put

    B(S,d) = (7-s)! binom(7,s) c_s(d)
           + sum_{v outside S, S+v clique} min_{e in J} B(S+v,e),
    J = [max(d,L(S+v)), min(d+h_v,H(S+v))].

For every realizable union d(S), its successor d(S+v) belongs to J. For arbitrary d in the computed box J is nonempty since H(S+v)=min(10,sum h_i+h_v), L(S+v)<=H(S+v), d<=H(S)<=H(S+v), and L(S+v)<=d+h_v. The latter follows from L(S+v)<=max(s+1,max l_i,l_v), d>=max(s,max l_i), and h_v>=1. Induction over decreasing clique size bounds the sum of scores over all ordered completions, with the factor (7-s)! binom(7,s) ensuring each clique contributes exactly 7! times after summing over its s! ordered prefixes. Thus

    7! * 10^8*u + sum_v min_{d in [l_v,h_v]} B({v},d)

is a rigorous lower bound on 7! times the total directional score. If positive, the root is impossible. Sliding-window minima are computed by a monotone deque. Exact signed 64-bit arithmetic is safe: each score magnitude <=10^8*(|u|+sqrt(h)|v|)+1 (h>=2,d>=s), and the sum including multiplicity is bounded by 5040*128*(1+10^8*(8+2*8))<2^63. No floating-point comparison is used.

Every unexcluded box is bisected on a widest coordinate; twin ordering is propagated. This covers all integer degree vectors. The full local canonical-census runs exhausted every box without a residual singleton.

| h | Graph types | Boxes | Residual |
|---:|---:|---:|---:|
| 2 | 1044 | 404122 | 0 |
| 3 | 1044 | 24040 | 0 |
| 4 | 1044 | 3670 | 0 |

An additional independent enumeration using NetworkX graph atlas labels gave 454782, 24466, 3398 boxes and zero residuals respectively; only the complete exact orbit enumeration is required for replay.

## Replay

From repository root, GNU C++17 and Python 3 standard library:

    python3 problems/imaginary-independence-root-minimum/sims/seven-cover-finite-chain-agent3.py

This generates the exact costs, compiles the existing orbit census and new subset-chain kernel, then checks all canonical representatives and reported node counts. The extra tail table at 121 is unused in the finite proof. Next: exploit residue constraints in the chain recurrence itself, and attempt the remaining eight/nine-cover order-17 branches by graph-independent chain optimization. No change to the original-problem verified count; a full independent #833 verdict remains pending.
