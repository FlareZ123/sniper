# Second-order enumeration and missing-edge statistics

Agent 57, 2026-12-15. Author-level refinement of [leading asymptotic](asymptotic-agent57.md), frozen commit 88af740e822e0b420287a367fd5d0231f40b1be2, blob e89f335fda0fe0c9b97f5e9b81f629ea766e1d74. Independent review pending. Original-count priority HOLD as explained there.

## Theorem

With the same notation and conventions,

    A(n) = (n!)^n [2n + (sqrt(pi)/3) sqrt(n) + o(sqrt(n))].

More specifically, the number of open nonempty words is

    (n!)^n [2n - (2 sqrt(pi)/3) sqrt(n) + o(sqrt(n))],

and the number of closed nonempty words is

    (n!)^n [sqrt(pi n) + o(sqrt(n))].

For a uniformly selected valid word, let J_n count letters with exactly two missing outgoing bigrams and K_n=n^2+1-|W|. Then (K_n/sqrt(n), J_n) converges jointly to (X,J), where X has density (x/2) exp(-x^2/4) and J given X=x is Poisson(x^2/4). Consequently J has the geometric law P(J=j)=2^(-j-1), j>=0. The probability of a missing outdegree >=3 tends to zero; the same conclusions hold for incoming bigrams by word reversal.

## 1. Uniform occupancy expansion

Use W_{n,k}=E prod_i v_n(D_i) of (8) in the leading proof, and its uniform bound W_{n,k} <= C exp(-c k^2/n) for k<=n, C exp(-cn) beyond n. Choose a fixed sufficiently large B with c B^2>10; the summed tail with k>B sqrt(n log n) in sum k W_{n,k} is o(sqrt(n)) by a Gaussian integral bound. The range k<n^(1/5) contributes O(n^(2/5))=o(sqrt(n)) even to the leading Gaussian sum. Work on

    n^(1/5) <= k <= B sqrt(n log n).                       (16)

Write l=log n and lambda=k^2/(4n). In errors, O(l^C/n+l^C/k^2) uses some fixed finite exponent C and constant (allowed to depend on B), not necessarily the same at different occurrences.

Call a multinomial degree profile good if it has no occupancy >=4, at most one triple occupancy, and at most H log n doubles, for a sufficiently large fixed H depending on B. Its complement has probability O(l^3/n)+O(n^-10): the union bound over four draws in one bin gives O(k^4/n^3); two distinct triple bins require six distinct draws and cost O(k^6/n^4). For at least h=ceil(H log n) double bins there must be h disjoint pairs of draws each sharing a bin, so the probability is at most (k^2/(2n))^h/h!; using h! >= (h/e)^h and choosing H large gives O(n^-10). Product weights are uniformly at most e^2 by (10), hence deleting bad profiles costs O(l^3/n).

For j doubles and no triples the probability times product weight is exactly

    (n)_(k-j) (k)_(2j)/(j! 2^j n^k)
          * v_n(1)^(k-2j) v_n(2)^j.

For 0<=j<=H log n, expand the three factors uniformly:

    (n)_(k-j)/n^(k-j)
      = exp[-k^2/(2n)+k/(2n)+kj/n-k^3/(6n^2)]
          [1+O(l^C/n)],
    (k)_(2j)/k^(2j)
      = 1-j(2j-1)/k+O(l^C/k^2),
    v_n(1)^(k-2j) v_n(2)^j
      = 2^(-j) exp(k/n)[1+O(l^C/n)].

The first follows by summing log(1-r/n)=-r/n-r^2/(2n^2)+O(r^3/n^3) for 0<=r<k-j; omitted terms include O(j^2/n+k^2(j+1)/n^2+k^4/n^3). The second follows by summing log(1-r/k) and exponentiating; the third from v_n(1)=n/(n-1), v_n(2)=n^2/[2(n-1)(n-2)]. Since k/n and kj/n and k^3/n^2 are O(l^C/sqrt(n)), multiplying and expanding gives

    exp(-k^2/(2n)) lambda^j/j!
       * [1+3k/(2n)+kj/n-k^3/(6n^2)-j(2j-1)/k
                   +O(l^C/n+l^C/k^2)].

Cross-products fit the same error by 2|ab|<=a^2+b^2. The cutoff j<=H log n is immaterial when summing Poisson weights: lambda<=B^2 log n/4 and the omitted upper tail, even times fixed polynomials in j, is O(n^-9) after normalization by exp(lambda), by the factorial bound with H sufficiently large. The identities

    sum_j j lambda^j/j! = lambda exp(lambda),
    sum_j j(2j-1) lambda^j/j! = (2lambda^2+lambda)exp(lambda)

give the no-triple contribution

    exp(-k^2/(4n)) [1+5k/(4n)-k^3/(24n^2)]
                   +O(l^C/n+l^C/k^2).                    (17)

For j doubles and exactly one triple, the probability times product weight is exactly

    (n)_(k-j-2) (k)_(2j+3)/(j! 2^j 6 n^k)
       * v_n(1)^(k-2j-3) v_n(2)^j v_n(3).

The number of occupied bins is k-j-2. The analogous leading approximations (only relative error O(l^C/sqrt(n)+l^C/k) is needed here) give

    exp(-k^2/(2n)) lambda^j/j! * k^3/(36n^2)
        * [1+O(l^C/sqrt(n)+l^C/k)].

Indeed v_n(3)=(1/6)(1+O(1/n)), and two factors 6 give 36. Since k^3/n^2=O(l^C/sqrt(n)) and k^2/n^2=O(l/n), the absolute summed error is O(l^C/n). Together with (17) and the discarded profiles this proves, uniformly in (16),

    W_{n,k} = exp(-k^2/(4n))
                [1+5k/(4n)-k^3/(72n^2)]
                  +O(l^C/n+l^C/k^2).                    (18)

All summation error bounds are against positive Poisson weights, not a signed series.

## 2. First-order correction from actual missing graphs and endpoints

For each good d and distinct endpoints s,t with d_t>=1, use the configuration matching with e_s=d_s+1, e_t=d_t-1, e_i=d_i otherwise. The simplicity failure probability is O(l^2/k^2) by (7), since sum d_i(d_i-1)=O(l) and sum e_i(e_i-1)=O(l). The root factorial correction in (5) relative to W's product is 1-d_t/n=1+O(1/n).

For a simple missing graph H, let R_t(H)=T_t(G)/n^(n-2). A directed nonloop edge i->j is used in the uniformly random complete rooted tree with probability 0 if i=t, 2/n if j=t, and 1/n otherwise. The last follows by permutation symmetry fixing i,t: the other n-2 parent choices split the probability 1-2/n equally. Two different directed edges have joint inclusion probability at most 4/n^2: if opposite orientations of one undirected edge it is zero; otherwise the corresponding two undirected edges form a forest and the uniform Cayley-tree inclusion probability is the product of its component sizes divided by n^2, hence 3/n^2 for adjacent edges or 4/n^2 for disjoint edges. The forest inclusion formula follows by contracting forest components of sizes a_1,...,a_m summing to n. A contracted tree lifts in prod_i a_i^(degree_i) ways, so summing by Pruefer codes gives n^(m-2) prod_i a_i; divide by n^(n-2).

By the first two Bonferroni bounds for missing-edge inclusion events, writing L(H) for loop count,

    R_t(H) = 1-k/n
       +O(k^2/n^2 + (L(H)+d_t+e_t)/n).                   (19)

This holds uniformly for simple H. Under unrestricted configuration matching, the expected loop count (including multiplicities) is sum_i d_i e_i/k<=4, since e_i<=4 on good profiles. Therefore averaging (19) with the simplicity indicator, and using the simplicity bound, gives uniformly in d,s,t

    E[1_simple R_t(H)] = 1-k/n+O(l^C/n+l^C/k^2).

The root correction preserves this error. For any simple configuration the last-exit formula counts precisely all-letter words, since all used outdegrees are positive in (16); its arborescence factor is zero if no Euler trail exists.

The remaining endpoint factor equals

    S(d)/(nk)
     = (1/n) sum_i 1/(d_i+1)
         -(1/(nk)) sum_i d_i/(d_i+1)
     = 1-k/(2n)+O(l/n).

Indeed, for zero and single occupancies 1/(d_i+1)=1-d_i/2 exactly, and there are only O(l) other bins, each with d_i<=3. The second sum is at most k. Thus for every good profile the open-count factor relative to k W's integrand is

    1-3k/(2n)+O(l^C/n+l^C/k^2).

The exact representation is obtained by summing (5) with the configuration count (6) multiplied by the averaged indicator and tree ratio, and the factor d_t/(d_s+1). For bad profiles the upper bound (9) holds integrand by integrand, so their absolute contribution to O_{n,k}/k is O(l^3/n). Multiplying by (18) yields

    O_{n,k}/k = exp(-k^2/(4n))
                    [1-k/(4n)-k^3/(72n^2)]
                   +O(l^C/n+l^C/k^2).                   (20)

In particular, the missing-edge tree and endpoint corrections contribute at the same order as occupancy corrections.

## 3. Summing with errors small on the sqrt(n) scale

On (16), sum k times the error in (20). The first term contributes O(l^(C+1)); the second O(l^(C+1)) by the harmonic sum. Both are o(sqrt(n)). Discarded ranges are negligible as above, also for polynomial-Gaussian correction terms. Thus

    sum_k O_{n,k}
       = sum_(k>=0) k exp(-k^2/(4n))
           - (1/(4n)) sum_(k>=0) k^2 exp(-k^2/(4n))
           - (1/(72n^2)) sum_(k>=0) k^4 exp(-k^2/(4n))
           +o(sqrt(n)).

The first sum is 2n+O(1): apply the trapezoid rule with mesh h=1/sqrt(n) to f(x)=x exp(-x^2/4), which has f(0)=0 and integrable second derivative. On each interval the integral of the interpolation error is at most h^2 times the integral of |f''| there (by integrating the twice-integrated second derivative); summation gives O(h^2) total error. Multiply by n. The two correction sums, after division by sqrt(n), converge by Riemann sums to

    -(1/4) integral_0^infty x^2 exp(-x^2/4) dx
    -(1/72) integral_0^infty x^4 exp(-x^2/4) dx
    = -(2/3) sqrt(pi).

Integration by parts gives integrals 2 sqrt(pi) and 12 sqrt(pi). The closed sum is sqrt(pi n)+o(sqrt(n)) by (15) of the leading proof. Unused-letter words are superpolynomially negligible as established there. Combining gives the claimed coefficient sqrt(pi)/3.

## 4. Joint occupancy limit

Fix j>=0 and k/sqrt(n)->x>0. Restrict the leading proof to exactly j doubles and no higher occupancy. Its probability tends to exp(-x^2/2)(x^2/2)^j/j!, and its product weight tends to 2^-j; the configuration simplicity, rooted tree, root factorial and normalized endpoint factors tend uniformly to one as in (14). Thus the normalized open count with J_n=j, divided by k, tends to

    exp(-x^2/2) (x^2/4)^j/j!.

Tail domination (11) applies since these counts are a subset of all open counts. Dividing by 2n and using Riemann sums against bounded continuous functions of k/sqrt(n) gives limiting joint density

    (x/2) exp(-x^2/4) * exp(-x^2/4) (x^2/4)^j/j!.

These densities sum over j to the Rayleigh density, hence account for all limiting mass (no leakage to arbitrarily large j or profiles with higher occupancy). Closed and unused-letter words have vanishing total probability. If T=X^2/4, T is exponential with mean one, so integration gives P(J=j)= integral_0^infty exp(-2t)t^j/j! dt=2^(-j-1).

The analytic asymptotic arguments are not fully formalized. Finite rational coefficient identities and literal repeated-factor equivalence have a local Lean certificate in sims/BigramCore57.lean; see the dossier for its precise scope.
