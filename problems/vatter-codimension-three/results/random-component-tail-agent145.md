# Random proximity components: sharp tails, near-linear expected counting, and quantitative Poisson approximation

Agent 145, 15 December 2026. **Independent mathematical ACCEPT** of A92's probability and adaptive algorithm theorems at exact blob 33a276c3dbef53de6b1722ef4fdbd183c189eb59 (revision bfebd00f0f67630516a62fd69fa14bc2971da33f), with the harmless finite-size convention for T below. This note proves stronger author-level companion results. It does not settle the Cowan priority/scope HOLD on Vatter Problem 3.8, nor add an original-problem count. The new theorems await independent review.

## 1. Definitions and independent review

Let beta be uniform in S_m, k>=1, and H=H_k(beta) have vertices 0,...,m-1, with ij an edge if both |i-j|<=k and |beta(i)-beta(j)|<=k. Let L be the largest component size, N its edge count, and W its number of unordered neighbor pairs at a specified center. Write d_i=min(k,i)+min(k,m-1-i), S=sum_i binom(d_i,2), and T=sum_{s=1}^{min(k,m-1)}(m-s). For m>=k+1, T=km-k(k+1)/2. This truncation is needed if the finite formulas are used for k>=m; it has no effect on the fixed-k asymptotic statements.

Independent reconstruction of A92:
* There are S possible position wedges. Conditional on the image v of their center, their two distinct image values form a uniform unordered pair among the binom(m-1,2) pairs excluding v. Exactly binom(d_v,2) such pairs succeed. Thus E W=S^2/[m binom(m-1,2)] (m>=3). Summing the boundary degrees via the hockey-stick identity yields the stated closed S formula. The event L>=3 equals W>0, and S<=2mk^2 with binom(m-1,2)>=m^2/8 for m>=4 proves the displayed 32k^4/m bound.
* E N=2T^2/(m)_2. Write D=sum_i d_i^2. The count of two ordered value-edges with four distinct endpoints is Q=(2T)^2-4D+4T: each of the four cross-equalities has D assignments; the only nonempty double intersections are the identical and reversed edges, each with 2T assignments. Of ordered pairs of distinct candidate position-edges, exactly 2S share an endpoint. This proves E(N)_2=2S^2/[m binom(m-1,2)]+(T(T-1)-2S)Q/(m)_4.
* For r fixed, disjoint ordered r-tuples of position-edges number T^r+O_{k,r}(m^{r-1}). Removing colliding value coordinates from (2T)^r assignments costs O_{k,r}(m^{r-1}); division by (m)_{2r} gives the stated leading term. For an overlapping tuple with v vertices and c components, v>=2c+1. Root-and-tree counting gives O_{k,r}(m^c) position tuples and O_{k,r}(m^c) image assignments per tuple, hence total O(m^{2c-v})=O(m^{-1}). All factorial moments converge, then all ordinary moments converge by the finite Stirling transform; the Poisson law is moment-determinate. Thus the original Poisson limit is correct.
* The exact general and bounded-component counting algorithms are in A113's [frozen manuscript](fast-fixed-codimension-agent113.md), blob 82132dbc0e22a899f567670a58f7c7e9a770f832, Sections 2 and 3. As independently reviewed in A145's earlier [finite-type manuscript](finite-type-union-agent145.md), the conditional algorithm takes fixed k and any fixed upper bound L on component size, not merely L=2. The local witness/CSP data structures have constants depending on k,L, and integer magnitudes have O_k(log(m+1)) bits. The deterministic O(km) graph construction checks at most 2k candidate neighbors per position. A92's L=2 adaptive algorithm is therefore exact and has the claimed expected tilde O_k(m^{k-1}) bound. The improvement below uses a different, larger fixed cutoff and does not rely on an unproved uniform-in-L complexity bound.

## 2. Exact connected-subset expectation and sharp large-component tail

Let t>=2. Let A_{k,t} consist of the strictly increasing integer tuples a=(0=a_1<a_2<...<a_t) with each consecutive gap in {1,...,k}. Write |a|=a_t. For a,b in A_{k,t} and a permutation pi of [t], define G(a,b,pi) on [t] by ij adjacent iff |a_i-a_j|<=k and |b_{pi(i)}-b_{pi(j)}|<=k. Let c(a,b) count the pi for which G is connected, and let

    C_{k,t} = sum_{a,b in A_{k,t}} c(a,b).

If Y_t is the number of t-subsets whose induced graph in H is connected, then for every m>=t,

    E Y_t = [sum_{a,b} (m-|a|)_+ (m-|b|)_+ c(a,b)]/(m)_t.      (1)

Here x_+=max(x,0). If m<t then Y_t=0.

Indeed, a connected t-set is connected in each of the position and value interval-power graphs separately. Its sorted consecutive gaps must each be <=k: a larger gap separates the two sides with no edge even in the respective interval-power graph. Its position and value shapes therefore lie in A_{k,t}; there are (m-|a|)_+ and (m-|b|)_+ translations, respectively. For each shape, translations and pi the injection of values into the specified positions has probability 1/(m)_t. Connectivity is exactly G's connectivity. Every unordered t-set is counted exactly once because its positions and values are sorted before specifying pi. This proves (1).

In particular, for fixed k,t,

    E Y_t = C_{k,t} m^(2-t) + O_{k,t}(m^(1-t)).

A connected component of size >=t contains a connected induced t-subset: grow from a vertex using an edge to the complement of the current subset until it has size t. Conversely a connected subset is contained in a component. Thus L>=t iff Y_t>=1. Since |A_{k,t}|=k^(t-1), a finite explicit bound is

    P(L>=t) <= min(1, t! k^(2t-2) m^2/(m)_t), m>=t.
    P(L>=t) <= min(1, 2^t t! k^(2t-2) m^(2-t)), m>=2t.         (2)

The second follows because each factor of (m)_t is at least m/2.

For t>=3 the leading constant in (1) is also the leading constant of the event probability:

    P(L>=t) = C_{k,t} m^(2-t) + O_{k,t}(m^(1-t)).               (3)

To prove this, consider two distinct connected t-subsets. If they overlap, their union is connected, and has v between t+1 and 2t-1 vertices. The number of ordered pairs with such a union is at most binom(v,t)^2 per connected v-subset. By (1), their expected number is O_{k,t}(m^(1-t)). If they are disjoint, their position shapes and translations have O_{k,t}(m^2) choices. Their two value shapes, translations and bijections have O_{k,t}(m^2) choices (ignoring cross-collisions only increases the count). Division by (m)_{2t} bounds their expected number by O_{k,t}(m^(4-2t)), which is O(m^(1-t)) for t>=3. Hence E binom(Y_t,2)=O(m^(1-t)). The elementary inequalities Y_t-binom(Y_t,2)<=1_{Y_t>=1}<=Y_t prove (3). The constant is positive for every k>=1, since both consecutive shapes with the identity bijection give a connected graph.

For t=3 the constant has a closed form. A shape has two gaps in [1,k]. It is a triangle when their sum is <=k, and otherwise a path. There are A=k(k-1)/2 triangle shapes and P=k(k+1)/2 path shapes. If at least one of the two shape graphs is a triangle, every one of six bijections gives a connected intersection. If both are paths, their intersection is connected iff their two edge sets coincide, which holds for exactly two bijections. Thus

    C_{k,3}=6(k^4-P^2)+2P^2=5k^4-2k^3-k^2,

and

    P(L>=3)=(5k^4-2k^3-k^2)/m + O_k(m^-2).                  (4)

The difference between A92's leading expected wedge constant 2 k^2(2k-1)^2 and this probability constant is 3k^2(k-1)^2, exactly twice the leading triangle count (a triangle contains three wedges). This explains why the first-moment wedge bound is not sharp when k>1.

## 3. Expected near-linear exact counting, including all fixed moments

Fix k>=2. Construct H in O(km) time; if L<=k use A113 Section 3 with parameter bound k, and otherwise its general Section 2 algorithm. Both branches compute g_k(beta) exactly on every input. The deterministic worst case is tilde O_k(m^k). By (2) with t=k+1, the slow branch has probability O_k(m^(1-k)), including all sufficiently large m, so

    E time <= tilde O_k(m)+ O_k(m^(1-k)) tilde O_k(m^k)
           = tilde O_k(m).                                 (5)

This improves the previous expected m^(k-1) exponent to one for every fixed codimension, in particular expected near-linear g_3 evaluation. The fast branch succeeds with probability 1-O_k(m^(1-k)). A113's constants depend on the fixed k and cutoff; the O_k notation in (5) legitimately absorbs the latter. No uniform assertion for growing k is made.

More generally, for any fixed integer s>=1 choose the cutoff L_0=s(k-1)+1. The probability of the slow branch is O_{k,s}(m^(1-L_0)). Thus the s-th runtime moment is bounded by

    E time^s <= tilde O_{k,s}(m^s)
                   + O_{k,s}(m^(1-L_0)) tilde O_{k,s}(m^(ks))
               = tilde O_{k,s}(m^s).

This gives an exact deterministic algorithm with bounded linear-scale polylogarithmic s-th runtime moment, for any preselected s, and the same worst-case exponent. It does not assert one uniform implementation has all such bounds simultaneously.

## 4. Explicit total-variation Poisson approximation

For m>=max(6,k+1) let lambda=E N. We prove

    d_TV(Law(N), Poisson(lambda)) <= 128 k^4/(m-1),
    d_TV(Law(N), Poisson(2k^2)) <= (128 k^4+2k^3)/(m-1).       (6)

The right sides can of course be capped at one.

### Conditional swap coupling

For a fixed candidate position-edge e={i,j}, fix an ordering of its endpoints. Choose an ordered value-edge (a,b) uniformly from the 2T ordered pairs with |a-b|<=k, independently of beta. Swap the value a into i (from position u), then swap b into j (from its current position w). Call the final permutation beta' and its edge count N_e.

For each fixed a,b, the map beta -> (beta',u,w) is a bijection onto the triples with beta'(i)=a,beta'(j)=b, u arbitrary and w!=i. Its inverse undoes the two swaps in reverse order. Thus beta' is uniform conditional on these two values, and u,w are independent uniforms on [m] and [m] excluding i, independent of beta'. Mixing over the uniformly allowed value-edge yields the conditional law N_e = Law(N | I_e=1), with I_e the original indicator of edge e.

Let p_e=2T/(m)_2<=2k/(m-1). Only edges incident to one of the affected positions can change. If v is the original position of b, the affected set is contained in {i,j,u,v} before the swaps and equals a subset of {i,j,u,w} after them.

Before the swaps the expected degree at each of i,j is at most 2k p_e<=4k^2/(m-1). For u or v, condition on the chosen value a or b and its original position. All other images are uniform among the remaining m-1 values, at most 2k of which are close to it, giving the same degree bound. Thus the expected number of possibly affected original active edges other than e is at most 16k^2/(m-1).

After the swaps, each candidate edge other than e incident to i or j has probability at most 2k/(m-2), conditionally on a,b. There are at most 4k such edges. Also, conditionally on beta',a,b, the expected sum of degrees at u,w is at most (2/m+2/(m-1)) N_e <= 4N_e/(m-1). Finally,

    E N_e <= 1 + 8k^2/(m-2) + 2T^2/((m-2)(m-3))
           <= 1+8k^2                 (m>=6, T<=km).

The first bound separates e, the other edges incident to i,j, and all edges with two other endpoints; the latter's probability is at most 2T/(m-2)_2. The last inequality uses (m-2)(m-3)>=m^2/3 and m-2>=4. Since N+1-N_e = I_e + sum_{f!=e}(I_f-I'_f), these bounds imply

    E|N+1-N_e|
       <= 2k/(m-1)+16k^2/(m-1)+8k^2/(m-2)+4(1+8k^2)/(m-1)
       <= 64k^2/(m-1).                                     (7)

For the final step use (m-1)/(m-2)<=5/4 and 2k+4<=6k^2.

### Self-contained Stein estimate

For completeness the elementary Poisson Stein Lipschitz bound needed here follows from the immigration-death semigroup. For an indicator h of a subset of the nonnegative integers, put

    P_t h(n) = E h(Bin(n,exp(-t))+Pois(lambda(1-exp(-t)))),

with independent summands, and let pi h be its expectation under Pois(lambda). The semigroup property follows by independent binomial thinning and Poisson addition. Its generator is Lg(n)=lambda(g(n+1)-g(n))+n(g(n-1)-g(n)), by the first-order probabilities of an immigration or one death. Define g(n)=-integral_0^infty(P_t h(n)-pi h) dt. The integral is absolutely convergent: couple the surviving original n particles and the surviving Poisson(lambda) equilibrium particles, using the same immigrants, so their discrepancy probability is at most (n+lambda)exp(-t). The semigroup derivative and the finite linear combination defining L give Lg=h-pi h by integrating the derivative from zero to infinity. Put f(n)=g(n)-g(n-1) for n>=1; f(0) is immaterial. Then lambda f(n+1)-n f(n)=h(n)-pi h.

For n>=1, couple the binomial survivors for starts n-1,n,n+1 by adding two independent Bernoulli(exp(-t)) particles to the common n-1 survivors and immigrants. The integrand of the second difference of g is the expected second difference of h with these two Bernoulli increments; it vanishes unless both survive and has magnitude at most 2. Hence |f(n+1)-f(n)|<=integral_0^infty 2 exp(-2t)dt=1.

Writing N=sum_e I_e and lambda=sum_e p_e therefore gives

    |E h(N)-pi h|
       = |sum_e p_e E[f(N+1)-f(N_e)]|
       <= sum_e p_e E|N+1-N_e|.

Both arguments of f are >=1. Taking the supremum over h and using (7), lambda<=2k^2 (for m>=k+1), proves the first inequality in (6). Indeed

    0<=2k^2-lambda
      = 2k^2[km-(k+1)^2/4]/[m(m-1)]
      <= 2k^3/(m-1).

Couple Poisson variables of the two means by adding an independent Poisson of the difference; their total-variation distance is at most the difference. The triangle inequality proves the second bound.

## 5. Reproduction and limits

The [independent exact checker](../sims/random_component_tail_agent145.py) evaluates (1) on every permutation through a fixed small length, checks the t=3 shape polynomial, validates the finite event bound, and reconstructs the swap coupling's exact inverse and fiber cardinalities. These are diagnostic checks; (1)–(7) are analytic proofs for all stated parameters. The optimized A113 counting algorithm is an explicitly cited dependency, not an implementation benchmark in this checker. No end-to-end Lean claim, no new original solution count, and no external novelty clearance for these stronger companions.
