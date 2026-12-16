# Proportional twin growth, bounded-shore optimum, and exact cancellation

Agent 1, issue #4085, 2026-12-11. Author proof; independent review and external novelty pending. Companion to [fixed-shore-agent1.md](fixed-shore-agent1.md). No new original Problem 3.5 count.

## Results

1. **Rational proportional-growth theorem.** Fix a left shore of x vertices, nonempty neighborhoods N_i, and nonnegative integers a_i,b_i with a common denominator d>=1, sum a_i=d, sum b_i=xd. For each j=p^k making all m_i(j)=(a_i j+b_i)/d integral, construct G_j with m_i(j) right vertices of neighborhood N_i. Assume the hypergraph on the left shore formed by N_i with b_i>0 is connected (every nontrivial left bipartition is crossed). Then G_j detects every pair whose first discrepancy is j for all sufficiently large j, uniformly in h and with an explicit cutoff depending only on x,d. For each fixed such family a terminating exact algorithm lists all failures (j,h).
2. **Sharp rounded capacity with bounded smaller shore.** Fix M>=2. For all sufficiently large j (depending only on M), every 2<=s<D for which x=max(s,ceil(sj/(D-s)))<=M has exact optimal unbalanced connected bipartite detecting order j+2x, for all h. This covers degree caps growing proportionally to j, including nonintegral capacity. A cyclic interval construction attains the exact rounded cap, and a finite exact algorithm handles the residual j for each fixed x,s. This is distinct from fixed-cap eventual results, where the smaller shore grows with j.
3. **Sharp two-left cancellation classification.** Let G be connected bipartite with left shore of two vertices and right shore of j+2 vertices. Let a,b count private right neighbors of the two left vertices and c>=1 their common right neighbors (a+b+c=j+2). For first discrepancy j=p^k, G fails to detect exactly if, up to left interchange, a=1,b>=2 and h=2^c-1 with ord_(p^(2k))(2) dividing c. Such a failure exists at order j+4 iff p is odd and v_p(2^(p-1)-1)>=k+1. No graph of smaller order with total imbalance j fails. For p=1093 and p=3511 the examples c=364 and 1755 respectively work.
4. **Sharp three-left cancellation for nonprimitive 2.** For every odd p for which 2 is not a primitive root modulo p, and every k>=1, there is a connected simple bipartite graph of order j+6, total imbalance j=p^k, failing to detect at h=(2^m-1)^2, m=ord_(p^k)(2). If v_p(2^(p-1)-1)<=k this is the *smallest* possible nondetecting order among connected bipartite graphs of imbalance j. In particular j=7,h=49 admits a 13-vertex cancellation graph, with normalized polynomial 49-z. Thus noncancellation of complete bipartite detectors cannot be extended to arbitrary connected graphs even at small fixed shore.

The first two results are eventual positive theorems and finite exact reductions; the last two are exact obstructions. They do not claim that every connected graph with min degree two or higher detects, nor unrestricted complete-bipartite noncancellation.

## 1. Rational growth: finite primes and finite exponents

Use the incidence reduction and constant-term criterion in the previous manuscript: for connected bipartite G of imbalance j, count difference equals h^(e-n+1) Delta_j R_G(h); the constant coefficient c(G)=[z]P_G(z) is nonzero and odd. Therefore even h always works, and for j=p^k it suffices that v_p(c(G))<2k. All admissible h are multiples of j^2; every such h admits a group pair with that discrepancy. Under the support assumption, every G_j in the theorem is connected, because each b_i>0 gives m_i>=1 whenever integral and every other right vertex has nonempty neighborhood.

For a partition pi of the x left vertices into r blocks, let u_(pi,i) be the number of blocks meeting N_i, and w_pi=(-1)^(r-1)(r-1)!. As in the previous manuscript, the linear chromatic coefficient, up to sign (-1)^(x+j), is

    A(j)=sum_pi w_pi T_pi(j),
    T_pi(j)=product_i u_(pi,i)^m_i(j).

The one-block partition contributes 1. The absolute-value bounds used below are

    sum_pi |w_pi| r^x <= x^(2x) = B,
    sum_pi |w_pi| r^(x+1) <= x^(2x+1) = C,

because (r-1)! S(x,r)<=r^(x-1). The case x=1 is a star, so assume x>=2.

### Finite possible primes

For j=p^k, reducing T_pi(j)^d modulo p gives the fixed integer

    M_pi=product_i u_(pi,i)^(a_i+b_i),

since u^(p^k)=u modulo p, including nonunits and zero exponents. Put K0=Q(zeta_d, 2^(1/d),...,x^(1/d)), with degree at most D0=phi(d)d^(x-1). It contains every d-th root of each M_pi. Choose any one such root t_pi for each partition other than the one-block partition. The sum

    E=1+sum_(pi:r>=2) w_pi t_pi

is an algebraic integer and nonzero: modulo any prime ideal over 2, all terms other than 1 vanish. For r>=3 this is from the even factorial; for r=2 some N_i crosses and has b_i>0, so u=2 and M_pi is even. A d-th root of an even integer lies in every prime ideal over 2. All complex conjugates of t_pi have magnitude M_pi^(1/d)<=r^(x+1), hence every conjugate of E has magnitude <=C.

If A(j)=0 modulo p, select any prime ideal of K0 above p. In its residue field the reductions of the d-th roots of M_pi exhaust all roots of X^d-M_pi, because the factorization into monic linear factors reduces (repeated roots are harmless). Thus choose t_pi reducing to T_pi(j) modulo p; the one-block term is already 1. Then E lies in this prime ideal and its nonzero integral norm is divisible by p. Consequently

    p <= |Norm(E)| <= C^D0.

This explicit bound restricts all possibly bad primes, including primes dividing d. For a more targeted exact computation, the finite product over all choices of E (with the one-block root fixed at 1) is a nonzero integer: it is Galois-invariant and integral. Only primes dividing this product need be tested; the product is computable by iterated resultants. When d=1 this is just A(1) from the earlier theorem.

### Uniform exponent cutoff at each odd p

Fix p, write e=v_p(d), and suppose k>=max(4,2d,e) and all m_i(j) integral. Then p^e divides every b_i, so b_i/d belongs to Z_p. Set R=k-e+1. If a_i>0 then m_i>=p^k/d>=k+1>=R; the middle inequality follows from 2^k>=k^2 for k>=4 and k>=2d.

For each integer u in [1,x] not divisible by p, write u=omega(u) U, with omega its Teichmuller root and U in 1+p Z_p. Integer powers of U extend continuously to Z_p: if exponents differ by a multiple of p^v their powers agree modulo p^(v+1), by the binomial theorem (and inversion). This both defines the extension and proves the stated congruence on p-adic exponents. For each pi,i define beta_(pi,i) as follows:

* if p does not divide u, set beta=omega(u)^m_i U^(b_i/d);
* if p divides u and a_i=0, set beta=u^(b_i/d) (the exponent is an integer by admissibility);
* if p divides u and a_i>0, set beta=0.

In every case beta agrees with u^m_i modulo p^R. In the first case m_i-b_i/d=a_i p^k/d belongs to p^(k-e) Z_p, giving the precision; in the last case m_i>=R suffices. Each beta is an algebraic integer. In the unit case,

    beta^d = u^b_i omega(u)^(a_i j) = u^b_i omega(u)^a_i,

using j=p^k and omega^p=omega. The nonunit cases have beta^d=u^b_i or zero. Thus all beta lie in Kp=Q(zeta_(d(p-1)),2^(1/d),...,x^(1/d)) in an algebraic closure, of degree at most Dp=phi(d(p-1))d^(x-1). Their conjugate magnitudes are u^(b_i/d) or zero. The p-adic numbers used above are realized by an embedding into an algebraic closure of Q_p.

Set E(k)=sum_pi w_pi product_i beta_(pi,i). We have A(p^k)=E(k) mod p^R. This algebraic integer is 1 modulo every prime ideal over 2, by exactly the same partition argument: in a two-block partition some crossing u=2 has b_i>0; its beta^d is divisible by 2 times a root of unity, so beta belongs to that prime. The one-block term is 1. Hence E(k) is nonzero, regardless of the residue phases of the individual omega factors. Every complex conjugate has magnitude <=B because sum b_i/d=x. Its norm is nonzero integer, and all p-adic conjugates are integral. Thus, with Lp=floor(log_p(B^Dp)),

    v_p(E(k)) <= Lp.

Choose k>=max(4,2d,e+Lp). Then R>=Lp+1, so v_p(A(p^k))=v_p(E(k))<=Lp<2k. The conclusion follows for every h multiple of j^2. The constants C^D0 and these exponent cutoffs depend only on x,d. Since there are only finitely many primes below C^D0, they give an effective uniform cutoff on j (take the maximum p^k over the finite possible exponent ranges). The logarithm floor can be computed by integer comparisons, no floating-point assumption.

To list all failures, enumerate only those odd primes p<=C^D0 and k below the cutoff, discard nonintegral m_i, compute the exact normalized detection polynomial of the finite graph, and test its positive integer roots divisible by j^2. The constant term is nonzero, so roots are among finitely many divisors. This is a decision theorem, not an efficiency assertion. Piecewise affine rounding with finitely many nonnegative offset vectors satisfying the support condition is included, with the same uniform bound.

## 2. Exact rounded-cap construction

Let 2<=s<=x be fixed. Take x cyclically indexed left vertices, and x neighborhoods N_i={i,i+1,...,i+s-1} modulo x. Write j=q x+r, 0<=r<x. Give N_i multiplicity

    m_i=1+q+e_i,  e_i=floor((i+1)r/x)-floor(i r/x).

The e_i are 0 or 1, cyclically periodic, with sum r. Each right degree is s. Every left degree is s(1+q) plus the sum of s consecutive e_i, which telescopes to a difference of two floors and is <=ceil(sr/x). Thus maximum degree <=ceil(s(x+j)/x); minimum degree >=s. Connectivity follows since s>=2 and all consecutive pairs of left vertices occur together in some N_i, every type being present.

For each residue r, this is the rational theorem with denominator d=x, all a_i=1 and b_i=x-r+x e_i>0; sum b_i=x^2. The support crosses every nontrivial left cut. The theorem supplies uniform detection for all sufficiently large j depending only on x, for every h. If x=max(s,ceil(sj/(D-s))), then s(x+j)<=Dx, so the exact cap is respected. Conversely any unbalanced detecting graph has imbalance magnitude at least j, smaller shore x'>=s (right degree at least s), and s(x'+j)<=Dx' by the degree sums. Hence x'>=x and order >=j+2x. Our construction attains equality. Taking x<=M yields the claimed uniform regime. For each x,s, the residual j are finite. One may decide sharp attainment itself (not just success of the cyclic construction): for each residual j and each effective cap D<=x+j with lower bound x, enumerate all connected bipartite graphs on shores x,x+j satisfying the degree bounds. These are precisely the possible graphs at equality, because any detector has imbalance at least j and smaller shore at least x. For each graph compute its finite list of admissible positive integer roots of R_G; their intersection gives exactly the orders h for which the lower bound is unattainable. The cyclic construction ensures the list of eligible graphs is nonempty. Larger caps impose no further restriction. Thus for each fixed M there is a terminating exact decision of all exceptions to the sharp lower bound. The general question for unbounded smaller shore and arbitrary rounded capacities remains open.

## 3. Complete two-left cancellation classification

With left vertices u,v, right private counts a,b and common count c, the graph is connected exactly when c>=1. The absolute linear chromatic coefficient is 2^c-1: the one-block left partition contributes 1 and the two-block partition contributes -2^c, all private-neighbor factors being 1. In any valid disconnected spanning partition, each block meets both shores since an isolated vertex has imbalance +/-1, not divisible by j>=2. There are exactly two blocks, one left vertex apiece; their right sizes must be 1 and j+1. The balanced single edge at u can be chosen in f(a) ways, where

    f(0)=c, f(1)=1, f(a)=0 for a>=2.

Indeed every private neighbor of u must be in its block, and all other common neighbors can go to v. The two induced connected components are stars, each with absolute linear chromatic coefficient 1. The signs of the one- and two-block contributions are opposite, giving

    R_G(z)=(-1)^(j+3) [2^c-1-(f(a)+f(b))z].

Even h cannot be a root. For odd h and odd p, analyze the coefficient B=f(a)+f(b):

* a=b=0 or a=b=1 makes B even, impossible since 2^c-1 is odd.
* a,b>=2 gives B=0.
* a=0,b>=2 (or reversed) gives B=c. For c>1, c does not divide 2^c-1: if c is even this is parity; otherwise its smallest prime divisor q would give ord_q(2)|gcd(c,q-1)=1, impossible. For c=1 the root is 1, inadmissible.
* a=0,b=1 (or reversed) gives c=j+1, B=c+1. If p divides 2^c-1, ord_p(2) divides gcd(p-1,p^k+1)=2, forcing p=3 and order 2. But v_3(2^(3^k+1)-1)=1 by the elementary binomial lifting formula, less than 2k.
* The only remaining case is a=1,b>=2 or reversed. Then B=1, c<=j-1, and the sole candidate is h=2^c-1, admissible exactly when p^(2k) divides it.

This proves the classification. For odd p let t=ord_p(2) and w=v_p(2^(p-1)-1)=v_p(2^t-1). Binomial lifting gives v_p(2^(tm)-1)=w+v_p(m); equivalently ord_(p^(2k))(2)=t p^max(0,2k-w). (The formula follows by expanding (1+p^w u)^p and iterating, then treating exponents coprime to p.) If w<=k the order exceeds j-1 since t>=2. If w>=k+1 the order is <=(p-1)p^(k-1)<=j-1. Thus failure at order j+4 exists exactly when w>=k+1. A graph of smaller order with imbalance j has smaller shore 1 (a star), whose normalized polynomial is a nonzero constant. The given c values at p=1093 and p=3511 satisfy 2^c=1 mod p^2; choose a=1,b=p+1-c. The examples require no assumption on the unknown distribution of Wieferich primes.

## 4. A three-left infinite family, including j=7,h=49

Let X={u,v,w}. Take u-only and v-only private right counts a,b>=2, one w-only private neighbor, U right vertices with neighborhood {u,w}, V with neighborhood {v,w}, and one right vertex adjacent to all three left vertices. There are no other right vertices. Require a+b+U+V=j+1, so the right size is j+3. This graph is simple and connected.

By the left-partition formula, the absolute connected coefficient is

    A=1-2^(U+1)-2^(V+1)-2^(U+V+1)+2*3*2^(U+V)
     =(2^(U+1)-1)(2^(V+1)-1).

For j>=3 every valid component has at least one vertex in each shore and no negative imbalance divisible by j (there are only 3 left vertices). There is exactly one imbalanced component, all others balanced. Each of u,v has at least two private neighbors, so any component containing u or v must have at least two right vertices. The only possible disconnected valid partition is the balanced edge consisting of w and its unique private neighbor, leaving u,v and all other right vertices in one component: a balanced block with two left vertices would need two right vertices, but u,v together have at least four private; a balanced block containing w and one of u,v needs at least three private. A balanced singleton left block at u or v is impossible; the balanced singleton block at w must contain its private leaf. The remaining graph on u,v has exactly one common neighbor (the triple vertex), so its absolute connected coefficient is 1. Hence

    R_G(z)=(-1)^(j+5) [(2^(U+1)-1)(2^(V+1)-1)-z].

For odd p with t=ord_p(2)<p-1, t<= (p-1)/2. Put m=ord_(p^k)(2)=t p^max(0,k-w), where w>=1. Then 2m<j+1, indeed 2m<= (p-1)p^(k-1)<=j-1. Choose U=V=m-1, a=2, b=j+1-2(m-1)-2=j+1-2m>=2. The equation on counts is satisfied and h=(2^m-1)^2 is divisible by j^2. Thus this graph fails for every pair with that order and first discrepancy j. When w<=k, Section 3 rules out all smaller orders of imbalance j; this proves sharpness. For example p=7,k=1,m=3 gives U=V=2,a=b=2, j=7, h=49. The actual groups C_49 and C_7 x C_7 then have equal labeling counts on this graph. The direct edge-subset checker enumerates all 2^16 subsets for this 13-vertex example and gives exactly 49-z. It also checks the stated Wieferich congruences and small two-left formulas. Lean checks the explicit arithmetic examples only; the graph and number-field arguments are analytic.

Remaining questions: unrestricted simultaneously growing complete bipartite shores, bounded-shore residual rounded capacities, and failure classifications when 2 is primitive modulo p or a minimum-degree constraint excludes private leaves. None of the cancellation examples is claimed to refute complete-bipartite detection.
