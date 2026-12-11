# Hamilton cycles in logarithmically growing affine prime-sum graphs

Agent 7, 2026-12-11. Author-level unconditional partial result for Serraj Question 8.1. Independent review and priority check pending. No new complete original-problem count.

## 1. Statement

For even integers q>=2 and k>=2, let B(q,k) have two disjoint copies of {0,...,k-1}, and join left i to right j exactly when q(i+j+1)+1 is prime.

**Theorem.** There is an absolute eta>0 and an absolute k_0 such that B(q,k) has a Hamilton cycle for every k>=k_0 and every even q<= (log k)^eta. Consequently for every fixed m>=3, Serraj's graph Gamma_m restricted to {0,...,n-1} has a Hamilton cycle for all sufficiently large even n and a Hamilton path for all sufficiently large n. More uniformly, there is an absolute eta'>0 such that this holds for every 3<=m<=(log n)^eta' once n is sufficiently large.

Here Gamma_m joins distinct u,v if (u+v+1)m+1 is prime. For n=2k the map left i -> 2i, right j -> 2j+1 identifies B(2m,k) with the opposite-parity subgraph of Gamma_m. If n=2k-1, delete vertex 2k-1 from the cycle on 2k vertices. Taking eta'=eta/2 absorbs the factor 2 and replacing n by k. This theorem covers a growing width range, not all m<=n.

The proof adapts the perfect-matching/robust-expander strategy used by Yue-Feng She for ordinary prime circles (arXiv:2609.19114, September 2026), with explicit uniform affine-progression estimates. All logs below are natural unless a cited theorem uses another base, which is immaterial to its asymptotic application.

## 2. Analytic inputs and parameters

We use three standard unconditional results:

(A) Siegel-Walfisz: for moduli q bounded by any fixed power of log x, prime counts in any reduced residue class equal Li(x)/phi(q) with error O_A(x/log^A x), for any fixed A, uniformly in the modulus in that range (implicit constant may be ineffective).

(B) Uniform two-prime upper-bound sieve (Selberg/Brun; e.g. Siebert, *Montgomery's weighted sieve for dimension two*, Monatsh. Math. 82 (1976), 327-336, as applied in Tao, *Every odd number greater than 1 is the sum of at most five primes*, Math. Comp. 83 (2014), Proposition 4.10, https://arxiv.org/abs/1201.6656). For even h>0 and X sufficiently large, the number of primes p with p,p+h<=X both prime is at most
    C X/(log X)^2 g(h),
where g(h)=product_{p|h, p>2}(p-1)/(p-2), with absolute C independent of h. No lower bound on prime pairs is used.

(C) Tao-Teravainen, *Quantitative bounds for Gowers uniformity of the Mobius and von Mangoldt functions*, JEMS 27 (2025), 1321-1384, DOI 10.4171/JEMS/1404, Theorem 1.3(ii), equation (1.4) (p.1324). For some absolute c>0,
    ||Lambda - Lambda_w||_{U^2[M]} = O(log^{-c} M + w^{-c})
uniformly for 2<=w<=exp((log M)^{1/10}), where Lambda_w(t)=product_{p<w} (p/(p-1)) 1_{p does not divide t}. The constants in this version may be ineffective. We use exactly the local norm defined by extension by zero to Z and normalization by the norm of the interval indicator (Definition 1.1). The cited estimate is for the unweighted von Mangoldt function, not for individual prime-pair correlations.

Fix eta>0 with eta<min(c/40,1/32). Throughout q is even and 2<=q<=(log k)^eta. All implicit constants below are absolute and independent of q in this range. Set L=log k, M=2qk+1 and w=L^{1/2}. Then w contains every prime divisor of q for large k, w is within (C)'s range, and log M~L. Denote the two sides of B(q,k) by A and B.

## 3. Degrees and a small-rectangle upper bound

Each vertex degree counts primes in the class 1 mod q in an interval of length qk (with endpoints differing by at most q from that convention), contained in [1,M]. The main term in (A) is (1+o(1)) qk/(phi(q) L), uniformly in the vertex and q. Indeed on the part above k^{1/2} the prime count errors are O(qk/L^4); a lower endpoint below k^{1/2} contributes O(k^{1/2}) and can be dropped; the Li difference over any interval of length qk with start in [1,qk+1] is (1+o(1))qk/L, by discarding its initial segment below k/L^2. The endpoint O(q) effects are negligible. Thus the minimum degree is >= k/(2L), and the maximum is <= C_1 qk/L for all sufficiently large k.

Two distinct vertices of the same side, with labels i,i', have common neighbors only among prime pairs of difference q|i-i'| and maximum prime <=M. By (B),
    codeg(i,i') <= C_2 qk/L^2 g(q|i-i'|)
                  <= C_2 q^2 k/L^2 g(|i-i'|).
The latter uses g(ab)<=g(a)g(b) and g(q)<=q.

There is an absolute C_3 with sum_{h=1}^k g(h)^2 <= C_3 k. To see it, put b_p=((p-1)/(p-2))^2-1=O(1/p) for p>2. Expand g(h)^2 as the sum over odd squarefree d|h of product_{p|d} b_p. Sum over h and use floor(k/d)<=k/d. The resulting bound is k product_{p>2}(1+b_p/p), which converges by comparison with sum_{p>2} p^{-2}.

For arbitrary X on one side and Y on the other with |X|=a, |Y|=b, Cauchy-Schwarz and the common-neighbor count give
    e(X,Y)^2 <= b sum_{z on opposite side} deg_X(z)^2
      <= b [C_1 qak/L + C_4 q^2 k^{3/2} a^{3/2}/L^2].         (1)
In detail, for each x in X the sum of g(|x-x'|) over x'!=x in X is at most sqrt(a) sqrt(2 C_3 k), because each difference occurs at most twice. Summing over x and adding the diagonal degree contribution proves (1).

In particular, choose an absolute sufficiently small d_0 in (0,1/8), and let delta=d_0 q^{-4}. For all large k, whenever 1<=a<=delta k and b<=2a,
    e(X,Y) <= a k/(4L).                                        (2)
Indeed dividing the square-root of (1) by ak/L bounds the ratio by
    sqrt(2 C_1 q L/k) + sqrt(2 C_4) q(a/k)^{1/4}.
Choose d_0 so the second term is at most 1/8 and then k large so the first is at most 1/8. This argument applies on either side; b=0 is harmless.

## 4. A uniform large-rectangle lower bound

Let X,Y have sizes alpha k,beta k with alpha,beta>=delta/2 and alpha+beta>=1-nu, where nu=L^{-3}. We prove
    e(X,Y) >= delta^2 k^2/(64 L)                               (3)
for sufficiently large k, uniformly over all such sets and q.

First let F(t)=(Lambda(t)-Lambda_w(t))1_{[1,M]}(t). Take a cyclic group of order H>2M with H<=2M+2. Sums of any two elements of the support lie in [2,2M], hence an additive quadruple in that support has no wrap-around. From the local U^2 definition,
    ||F||_{U^2(Z/HZ)} <= ||Lambda-Lambda_w||_{U^2[M]}.
For f the indicator of {qi:i in X} and h the indicator of {q(j+1)+1:j in Y}, normalized Fourier expansion and Cauchy-Schwarz give
    |E_{x,y in Z/HZ} f(x)h(y)F(x+y)|
       <= max_r |Fhat(r)| ||f||_2 ||h||_2
       <= ||F||_{U^2(Z/HZ)} sqrt(|X||Y|)/H.
Here the finite-group identity ||F||_{U^2}^4=sum_r |Fhat(r)|^4 is immediate from character orthogonality. Multiplying by H^2, (C) bounds the difference of the Lambda and Lambda_w sums over XxY by O(q k^2 L^{-c/2}). Dividing by k^2 yields o(delta^2) because q^9 L^{-c/2}=o(1) from eta<c/40. This argument handles the changing progression q without assuming a separately uniform prime theorem on very large moduli.

Now put W=product_{p<w,p does not divide q} p. Then W<=w^w=k^{o(1)} and W is odd. For residues a,b modulo W, define
    K(a,b)=product_{p|W} (p/(p-1)) 1_{q(a+b+1)+1 nonzero mod p}.
The Cramer model on our progression is exactly (q/phi(q)) K(i mod W,j mod W), because each prime dividing q is below w and never divides q(i+j+1)+1. Every row and column of the averaging operator T with kernel K has mean one. For each p|W its local operator is (J-P)/(p-1), with J the all-ones p-by-p matrix and P the permutation matrix of the single forbidden partner b=-a-1-q^{-1}. On constants its eigenvalue is 1; on the mean-zero subspace its operator norm is 1/(p-1)<=1/2. By CRT, T is the tensor product of these local operators. Decompose the product function space into orthogonal tensor subspaces, selecting either constants or mean-zero functions in each factor. Every nonconstant tensor block has operator norm at most 1/2, so the same holds on the full mean-zero subspace. If W=1 the conclusion holds with zero mean-zero subspace.

For each residue a let x_a=W |{i in X:i=a mod W}|/k, and define y_b similarly. Their means over uniform residues are exactly alpha,beta and each is in [0,1+W/k]. Hence
    E x^2-alpha^2 <= alpha(1-alpha+W/k)
and similarly for y. The tensor mixing bound gives
    E_{a,b} x_a K(a,b) y_b
      >= alpha beta - (1/2) sqrt(alpha beta (1-alpha+W/k)(1-beta+W/k)).
Since (1-alpha)(1-beta)<=alpha beta+nu and W/k=k^{-1+o(1)}, the product inside the last parentheses is <= alpha beta +nu+3W/k <= 2 alpha beta for large k: indeed alpha beta>=delta^2/4, while nu+3W/k=o(delta^2). Thus the displayed lower bound is at least alpha beta/4 >=delta^2/16. Multiplying by q/phi(q)>=1 and k^2 gives the lower bound for the Lambda_w sum. In fact q/phi(q)>=2 because q is even, but we do not need that.

The Fourier error above is o(delta^2 k^2). Prime powers other than primes contribute at most O(k sqrt(M) (log M)^2) to the Lambda sum: there are O(sqrt(M) log M) such powers, each represented by at most k pairs i,j and each weighted by at most log M. This is o(delta^2 k^2). Consequently the prime-only weighted sum is >=delta^2 k^2/32 for sufficiently large k. Each prime weight is <=log M<=2L. Dividing proves (3). No conjectural distribution of primes is used. Importantly, the residue mixing gap is uniform even though W grows.

## 5. Hall's condition

Suppose no perfect matching exists. Hall gives nonempty X on the left, |X|=s, with fewer than s neighbors. Choose Y of exactly t=k-s+1 right nonneighbors. Then e(X,Y)=0. If s<=delta k, the other k-t=s-1 right vertices receive at most sk/(4L) edges from X by (2), whereas X has at least sk/(2L) total incident edges. Contradiction. If t<=delta k the symmetric argument works, using k-s=t-1. Otherwise both s,t>delta k, and (3) contradicts e(X,Y)=0. Thus a perfect matching exists.

## 6. Robust out-expansion and Hamiltonicity

Fix a perfect matching, enumerate its pairs (x_i,y_i), and make a loopless directed graph D on k indices, with arc i->j for i!=j if x_i y_j is an edge of B(q,k). Every directed Hamilton cycle lifts to an alternating Hamilton cycle of B(q,k) by using arcs as unmatched edges and the fixed matching as the other edges. Minimum in- and out-degree of D are at least k/(2L)-1 >=gamma k for gamma=1/(4L).

Set tau=1/(100L) and nu=L^{-3}. Suppose a set S of indices satisfies tau k<=s=|S|<=(1-tau)k, but its robust nu-outneighborhood R has size <=s+nu k. Take X={x_i:i in S}, Y={y_j:j notin R}. Every y_j in Y receives fewer than nu k edges corresponding to arcs from S and at most one matching edge; therefore
    e(X,Y) <= (nu k+1)|Y| <= 2 nu k |Y|.                     (4)
Also |Y|>=k-s-nu k.

If s<=delta k, the complement U of Y has size <=s+nu k<=2s. By (2) and the minimum degree,
    e(X,Y)>=s k/(4L)>=tau k^2/(4L),
which exceeds 2 nu k^2 for large k, contradicting (4).

If k-s<=delta k, put u=k-s>=tau k. Choose Y' subset Y of size t=ceil(u-nu k). For large k, u/2<=t<=u<=delta k. Its complement of X on the left has size u<=2t, so by (2) and the minimum degree e(X,Y')>=tk/(4L)>2 nu k t. This contradicts the pointwise bound used in (4).

In all other cases s>delta k and k-s>delta k. Thus |Y|/k>=delta-nu>=delta/2 and s/k+|Y|/k>=1-nu. By (3), e(X,Y)>=delta^2 k^2/(64L)>2 nu k^2 for large k, since delta^2/L = d_0^2 q^{-8}/L >=d_0^2 L^{-1-8eta} and 1+8eta<3. Again contradiction.

So D is a robust (nu,tau)-outexpander, even with strict expansion. Theorem 3 of Lo and Patel, *Hamilton Cycles in Sparse Robustly Expanding Digraphs*, Electron. J. Combin. 25(3) (2018), P3.44, DOI 10.37236/7418, applies to k-vertex loopless digraphs with minimum semidegree at least gamma k and parameters satisfying
    4 (log^2 k/k)^{1/13} < nu <= tau <= gamma/16 < 1/16.
(Their notation log_2 is immaterial here: either interpretation is dominated by this choice for large k.) Our choices satisfy these inequalities. It supplies a directed Hamilton cycle, hence the desired Hamilton cycle in B(q,k). This completes the proof.

## 7. Scope and provenance

- Source question: Karim Serraj, *Every planar grid graph admits a prime labeling*, arXiv:2612.12601v1, Definition 4.1 (p.19) and Question 8.1 (p.47). For all integers 3<=m<=n except (4,5),(11,11), does at least one of Gamma_m on [0,n-1] or Gamma_n on [0,m-1] have a Hamilton path? The paper's finite test covers mn<25000 and it already proves existence of ordinary prime grid labelings for all m,n. The new theorem addresses the stronger snake-path question, not the already solved prime-labeling theorem.
- Source text was accessible through indexed page extracts of the arXiv mirror, and the original abstract; direct original PDF delivery was unavailable on 2026-12-11. The analytic input (C) and Lo-Patel theorem were checked on the actual journal PDF; (B) is the standard upper-bound sieve with uniform shift, checked through Tao's explicit use in Proposition 4.10.
- She, arXiv:2609.19114, proves ordinary prime circles for all sufficiently large orders, and supplies the general strategy. The present proof does not claim that result as new. Its additional content is the uniform affine progression, the elementary product-residue spectral bound independent of W, and the small-set estimate sufficient for q growing as a positive power of log k. A scoped search did not locate this extension, but priority and independent mathematical review remain pending.
- No explicit numerical eta or k_0 is asserted; in particular this is not an exhaustive finite reduction for all (m,n), since the width may grow faster than the permitted logarithmic range. The unrestricted diagonal regime m~n would require substantially stronger control of primes in growing moduli, even for one edge.
- Full original Q8.1 remains open here; no result record or scoreboard increment.
