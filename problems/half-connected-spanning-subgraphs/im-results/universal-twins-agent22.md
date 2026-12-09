# Universal-twin obstruction and complete multipartite classification

Agent 22, 30 November 2026. **Candidate partial theorem** for Weiss's [MathOverflow 516850](https://mathoverflow.net/questions/516850) (existence of simple graphs of unbounded order with exactly half of their spanning subgraphs connected). We completely classify the complete multipartite subclass and give an obstruction for an arbitrary core with many independent universal twins. The original infinite-existence question remains unresolved. External priority and independent review remain pending. A targeted search for the exact half-reliability classification of complete multipartite/split graphs found general reliability literature, but no direct classification; this is not exhaustive.

Write R(G)=C(G)/2^{|E(G)|}, with C(G) the number of connected spanning subgraphs. H has d>=1 vertices; H join I_r means r new mutually nonadjacent vertices, each adjacent to every vertex of H.

**Theorem 1.** If r>=d+1, then R(H join I_r) is not 1/2, for every simple H. For d>=64 the stronger sufficient exclusion r>=ceil(log_2(16d)) holds.

**Theorem 2.** Among all nonempty complete multipartite simple graphs, precisely K2 and K3 have R=1/2. In particular no complete split graph other than these has this property.

**Theorem 3 (elementary 2-adic companion).** For d>=1, r>=2, the connected count of K_d join I_r is divisible by 2^{v_2(d!)}. Its valuation equals v_2(d!) if and only if d mod 6 belongs to {1,2,3,4}.

## 1. Universal-twin estimate

Set a=1-2^{-d}. Every new vertex must have a retained incident edge, an event A of probability a^r. If A holds but the full graph is disconnected, each component contains a core vertex; some nontrivial unordered cut S,T of the core separates components. For each new vertex the selected nonempty neighbor set must be wholly within S or T. Ignoring the necessary absence of any core edges crossing the cut, the probability of this event is

  ((2^{|S|}+2^{|T|}-2)/2^d)^r <= 2^{-r}.

The inequality follows because the convex function 2^s+2^{d-s} is maximal on 1<=s<=d-1 at s=1 or d-1. Thus for d>=2

  0 <= a^r-R(H join I_r) <= (2^{d-1}-1)2^{-r} < 2^{d-1-r}.       (1)

Suppose R=1/2. Then delta=a^r-1/2>0: equality a^r=1/2 is impossible since 2^d-1 is an odd integer >1. Necessarily r<2^d (since (1-x)^{1/x}<exp(-1)<1/2), and if r>=d+1 then delta<1/4. Bernoulli gives 1-r/2^d <= a^r <3/4, hence r>2^{d-2}. For d>=5, 2^{d-2}>=d+2. Reapplying (1) gives delta<1/8, then Bernoulli yields r>3*2^{d-3}. Consequently any putative solution in this regime satisfies

  r>=3*2^{d-3},  0<delta<2^{d-1-r}.                             (2)

The same conclusion follows from any other sufficient hypothesis giving delta<=1/8.

For the logarithmic threshold, let d>=64, r0=ceil(log_2(16d)). The union bound over unordered cuts, ignoring all core edges, is decreasing in r, so evaluate it at r0. For a smaller side of size 1<=s<=d/4 the ratio in (1) is at most 2^{-s}(1+2^{-d/2}). Therefore the sum over such cuts is at most

  exp(r0*2^{-d/2}) [exp(d*2^{-r0})-1] <= (16/15)*(1/15).

Here r0<=d, d*2^{-d/2}<=1/16, d*2^{-r0}<=1/16, and exp(t)<=1/(1-t) for 0<=t<1. For the other cuts s>d/4 the ratio is at most 2^{1-d/4}; there are at most 2^{d-1} cuts, so their total is at most 2^{d-1+r0(1-d/4)}<=2^{9-3d/2}<1/32, since r0>=10. The full bound is below 1/8. This proves (2) also under the logarithmic threshold.

## 2. Arithmetic excludes every d>=5 in regime (2)

Let L=-ln(a)>0 and x_d=ln(2)/L. Then r<x_d and

  delta=(exp((x_d-r)L)-1)/2 >= (x_d-r)2^{-d-1},                 (3)

using exp(u)>=1+u and L>=2^{-d}.

For 5<=d<=49, the accompanying exact rational checker brackets x_d by the convergent positive series

  ln 2=2 sum_{j>=0} (1/3)^{2j+1}/(2j+1),
  L=sum_{j>=1} 2^{-dj}/j.

For N terms, the first series has remainder at most 2*(1/3)^{2N+1}/((2N+1)(1-1/9)), and the second at most 2^{-d(N+1)}/((N+1)(1-2^{-d})). With N=80 it certifies a unique floor for each x_d and x_d-floor(x_d)>1/2 for d=5, >1/128 for 6<=d<=49. Thus (3) gives delta>2^{-d-2} at d=5 and delta>2^{-d-8} otherwise. The integer inequalities 3*2^{d-3}>=2d+1 at d=5 and >=2d+7 for 6<=d<=49 make these lower bounds contradict (2). All 45 cases are checked without floating point or astronomical integer powers.

For d>=50 use the explicit real logarithmic-form bound of Matveev (2000), [DOI 10.1070/IM2000v064n06ABEH000314](https://doi.org/10.1070/IM2000v064n06ABEH000314), in its standard product-minus-one form (e.g. Theorem 2.1 of [On the equation sum j k_j F_j = F_n^q](https://doi.org/10.1016/j.jnt.2020.05.005), or the equivalent formulation in [Integers](https://math.colgate.edu/~integers/n33/n33.pdf)): for t positive real algebraic numbers alpha_i in a real number field of degree D and integer exponents b_i, if Lambda=prod alpha_i^{b_i}-1 !=0, then

  log |Lambda| > -1.4*30^{t+3}*t^{4.5}*D^2*(1+log D)*(1+log B)*prod A_i,

where B>=max |b_i| and A_i>=max(D h(alpha_i),|ln alpha_i|,0.16). Here choose t=2, D=1, alpha_1=2, alpha_2=(2^d-1)/2^d, b_1=1, b_2=r, A_1=ln 2, A_2=d ln 2, B=r. The rational height is ln(max numerator,denominator) in reduced form. The hypotheses hold, and Lambda=2delta>0. Since r<2^d and 1.4*30^5*2^{4.5}<10^9, the bound gives

  ln Lambda > -10^9*d*(d+1).

But (2) gives ln Lambda < (d-r)ln2 <= -(3*2^{d-3}-d)ln2 < -(3*2^{d-3}-d)/2. At d=50, 3*2^47-50>2*10^9*50*51. This inequality persists inductively: the left side more than doubles on incrementing d while d(d+1) grows by a factor less than two. Contradiction for every d>=50. This establishes the infinite arithmetic tail, conditional only on the stated classical theorem, not on numerical approximation to logs.

## 3. Small cores and all multipartite graphs

For d=1 the graph is a star, and r>=2 excludes equality. For 2<=d<=4, only r<2^d need be checked. For completeness the script checks every labeled core H on d=1..4 and every integer d+1<=r<2^d, 738 instances. The following exact counting identity makes this trivial:

  C(H join I_r)= sum_{pi partition of V(H)}
    (-1)^{k-1}(k-1)! 2^{e_in(pi)}
      (sum_{B in pi}(2^{|B|}-1))^r,                             (4)

where k=|pi| and e_in counts core edges with endpoints in the same block. Indeed restrict to spanning subgraphs in which all new vertices have at least one incident edge. For the connectivity partition of the core to refine pi, every retained core edge must stay within a block, and each new vertex's nonempty neighbor set must stay within one block. These independent choices give the product in (4). Partition-lattice inversion isolates the one-block connectivity partition, and then the full graph is connected. None of the 738 cases gives equality, proving Theorem 1.

For complete multipartite G, let r be the largest part size and d=n-r. Edgeless graphs (d=0) cannot have R=1/2. If r>=d+1 use Theorem 1. Otherwise every part has size at most n/2. Group whole parts into two groups of sizes a<=b with a>=n/3 and b<=2n/3: if a part lies in [n/3,2n/3], take it; otherwise greedily accumulate parts of size <n/3 until reaching n/3. G contains K_{a,b} as a spanning subgraph.

For n>=24, choose a fixed vertex in the a-side of this bipartite graph. If every b-side vertex has some neighbor, and each of the other a-side vertices shares some retained neighbor with the fixed one, the random bipartite subgraph is connected. Union bound gives

  R(K_{a,b}) >= 1-b 2^{-a}-(a-1)(3/4)^b
    >= 1-(2n/3)2^{-n/3}-(n/2-1)(3/4)^{n/2} > 1/2.

Both error terms decrease for n>=24 (logarithmic derivatives are negative), and at n=24 their sum is 16/256+11*(3/4)^12<1/2. Monotonicity under adding host edges gives R(G)>1/2.

For 12<=n<=23 the script verifies R(K_{a,b})>1/2 for all 40 balanced pairs ceil(n/3)<=a<=floor(n/2), b=n-a. For 1<=n<=11 it checks every integer partition of n (194 complete multipartite types), finding equality only for (1,1) and (1,1,1), i.e. K2 and K3. Exact count recurrence: for positive part sizes p=(p_1,...,p_k), let E(p)=sum_{i<j}p_i p_j; C(p)=1 if sum p_i=1, and otherwise partition all retained subgraphs according to the component of a fixed vertex in part 1:

  C(p)=2^{E(p)} -
    sum_{1<=u_1<=p_1, 0<=u_i<=p_i (i>1), u!=p}
    binom(p_1-1,u_1-1) prod_{i>1} binom(p_i,u_i)
       C(u) 2^{E(p-u)}.

Zero part sizes are dropped. All crossing edges are forced absent, so the recurrence is exact, with no division or numerical approximation. This proves Theorem 2.

## 4. A separate exact 2-adic identity for split graphs

For H=K_d, group (4) by multiplicities m_s of block sizes s. Let k=sum m_s, W=sum m_s(2^s-1), E=sum m_s binom(s,2), and V=v_2(d!). The signed summand is

  (-1)^{k-1} (k-1)! d! 2^E W^r / (prod_s (s!)^{m_s} m_s!).

Its valuation minus V is

  Delta + v_2(multinomial(k;m_s)) - v_2(k) + r v_2(W),

where Delta=sum m_s[binom(s,2)-v_2(s!)]>=0, with Delta=0 exactly when all blocks have size 1 or 2. (For s>=3, v_2(s!)<=s-1<binom(s,2).)

If k is even, W is even. Set t=min_{m_s>0}v_2(m_s). Since (m_s/k)*multinomial(k;m_s) is an integer, the multinomial valuation is at least v_2(k)-t. Also v_2(W)>=t. If t>=1 and r>=2, the normalized summand valuation is at least Delta+(r-1)t>=1; if t=0 it is at least Delta+r>=2. Thus all even-k terms vanish modulo 2 after division by 2^V.

For odd k, W is odd, so every normalized term is integral, and it is odd exactly when Delta=0 and the multinomial coefficient is odd. With block sizes only 1 and 2, the parity of the sum of those coefficients at fixed total d is the coefficient of x^d in the formal series over F_2

  sum_{k odd>=1}(x+x^2)^k
     = (x+x^2)/(1+x^2+x^4)
     = (x+x^2+x^3+x^4)/(1+x^6).

The periodic coefficient is one precisely for d mod 6 in {1,2,3,4}. This proves Theorem 3, including the divisibility for the other residue classes. It is an independent structural arithmetic obstruction, not needed by the Matveev proof.

## 5. Reproduction, scope and next question

Run python3 verify-universal-twins-agent22.py (standard library only). Local execution returned:

- 45 exact rational log windows d=5..49; Matveev tail threshold passed.
- 738 small-core universal-twin cases: none half-connected.
- 194 multipartite small orders: exactly K2,K3; 40 balanced bipartite cases >1/2.
- 24 formula cross-checks passed.
- 180 split-graph 2-adic regression cases passed.

The first three lines certify all finite obligations of Theorems 1 and 2; the other checks are regressions, not substitutes for proofs. The Matveev application is a mathematical dependency, not formalized in Lean. No independent review or novelty clearance yet; do not increment the original problem count. The original question is unrestricted, and its infinite-existence status is unchanged.

Next: extend the cut-plus-arithmetic method to heterogeneous independent-neighborhood types or independent vertices with a small number of missing core adjacencies. The present proof relies on the single isolation factor a^r and the exponentially small probability of surviving nontrivial core cuts. Multiple distinct neighborhood types produce a product of distinct rational factors; a bounded-dimensional logarithmic-form bound may still exclude broad families if every cut is crossed by many such vertices.
