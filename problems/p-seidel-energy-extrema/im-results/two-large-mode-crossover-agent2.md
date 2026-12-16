# Improved global Seidel crossover constant from two large core modes

Agent 2, 2026-12-01. **Candidate partial Q5.2**, Guterman–Saha arXiv:2606.17828v1. Strengthens [Agent 41's one-small-mode/global theorem](one-small-mode-crossover-agent41.md), whose constructions and sharp subpolynomial-core constants are unchanged. Independent review and comprehensive novelty clearance pending; no verified-original count change.

## Theorem

Let M_n(p)=(n-1)^p+n-1, and tau_n be the largest individual crossover exponent below 1 against M_n, in the single-crossing convention of [Agent 46](logarithmic-crossover-agent46.md). Then over **all** orders, both singular-eligible and nonsingular-only,

    limsup_(n->infty) tau_n log n <= kappa,
    kappa=2 arcosh(3/2)=4 log((1+sqrt(5))/2)=1.9248473002....

More precisely for every fixed c>kappa, all sufficiently large n and p=c/log n, every Seidel matrix outside the complete switching/complement class has E_p(S)>M_n(p). By the established single-crossing theorem, the complete class uniquely minimizes at every larger p<2. This replaces the previous global upper constants C_s=2.2692369616... and C_2=2.2276812585... by the same smaller constant kappa. The lower asymptotic constants 1 (n=1 mod4) and c_*=0.79681213... (other orders) from Agent 41 are not changed.

## 1. Sparse-core preliminaries

Suppose for contradiction there is an unbounded sequence of nontrivial S with E_p(S)<=M_n(p) at p=c/log n, c>kappa. Pick gamma with kappa/c<gamma<1 sufficiently close to kappa/c (a strict explicit margin below will allow this). Set b=n^gamma.

We use the same odd-pair coefficient inequality and switching reduction as Section 8 of Agent 41's theorem, derived there from Akbari et al., *Proof of a Conjecture on the Seidel Energy of Graphs*, arXiv:1901.06692, Lemma 7 and (8). Briefly, if u is the odd-pair count and a=(n-1)^2+3, then

    det(I+t S^2)>=(1+t)^(n-4)[1+a t+(2a+4u)t^2+a t^3].

If u>=bn^2, this dominates coefficientwise (1+t)^(n-4)(1+At)(1+bt)(1+t/b) with A=a-b-b^(-1)>0: linear matches, quadratic A(b+b^(-1))+1<=2a+4u, cubic A<=a. Integrating logs with positive weight t^(-1-p/2), using the integral formula for x^(p/2) for 0<p<2, gives

    E_p(S)-M_n(p) >= A^(p/2)-(n-1)^p+b^(p/2)+b^(-p/2)-3
                   -> 2 cosh(c gamma/2)-3 >0,

contradiction. Thus u<bn^2. The row-minority switching reduction in the cited Section 8 gives a representative graph with at most 4b edges and at most 8b nonisolated vertices. In brief, pick a row with sum of its pairwise minority sign counts <8b, switch that row positive, and use symmetry: two different majority-sign classes would force at least n-2 exceptions between them, impossible since b=o(n). Up to negation all majority signs agree; counting exceptions gives the edge bound.

Write m for the number of nonisolated vertices, N=n-m, and B=I_m+2A for the isolate-deleted core adjacency A. We have m>=2 since S is nontrivial, no isolated vertices in A, and m<=8n^gamma. Pass to a subsequence so beta=lim log m/log n exists in [0,gamma]. Put y=c beta, s=c-y. We recall the sparse-core congruence of Agent 41, Sections 5 and 7:
```
D=B+J_m/(N-1),    h=||D-B||=m/(N-1),
E_p(S)-M_n(p)=E_p(D)-m+o(p^2).
```
For completeness, isolated differences contribute (N-1) copies of -1, and the remaining symmetric block is congruent to diag(-D,N-1) by the shear with off-diagonal vector sqrt(N)1/(N-1). The shear has only two nonunit singular values exp(±theta), theta=O(sqrt(m/n)); the dimension-free logarithmic singular-value congruence estimate from the cited lemma gives energy error O(p theta n^p exp(2p theta))=o(p^2). The correction (N-1)^p-(n-1)^p is also o(p^2). All errors are uniform when gamma<1 is fixed.

The positive rank-one perturbation D-B interlaces the ordered eigenvalues and has trace h. Its loss in p-energy is at most h^p (negative-to-less-negative disjoint displacement intervals of total length h maximize the decreasing derivative integral when next to zero). If every |b_i|>t>h for the eigenvalues b_i of B, its loss is at most p h(t-h)^(p-1). Consequently the counterexample implies

    E_p(B)-m <= h^p+o(p^2)=O(1).                         (1)

Since B is an integer matrix congruent to I mod2, det B is a nonzero odd integer. With z_i=p log|b_i| and phi(z)=exp(z)-1-z>=0,

    E_p(B)-m=p log|det B|+sum_i phi(z_i) >= sum_i phi(z_i).       (2)

The core has tr B^2=m+8e>=5m, so at least one |b_i|>=sqrt(5), and (2) gives E_p(B)-m>=p^2/4 for all sufficiently large n (phi(z)>=z^2/2 for z>=0, and (log5)^2/8>1/4).

For any fixed small eps>0 with eps<1-beta, set t=n^(-1+beta+eps). If no |b_i|<=t, then h/t=n^(-eps+o(1)), and the stronger loss estimate is o(p^2), contradicting the preceding nontrivial gap and the congruence identity. Thus there is at least one tiny b_i with magnitude <=t. Its phi(z_i) is at least

    phi_-(c(1-beta-eps)),    phi_-(a)=a+exp(-a)-1, a>=0.

Letting eps tend to zero in the necessary inequality (1),(2), this provides the tiny-mode contribution phi_-(s). It is disjoint from all large modes below.

## 2. New two-large-mode lemma

Let A be the adjacency matrix of a graph on m nonisolated vertices with e edges, B=I+2A. Along a sequence suppose e<=n^(gamma+o(1)), m=n^(beta+o(1)), p=c/log n, and E_p(B)-m=O(1). Then:

* If beta>0, at least one |b_i|>=n^(beta/2-o(1)).
* If beta>gamma/2, at least TWO distinct eigenvalues (counting multiplicity) have |b_i|>=n^(beta/2-o(1)).

Proof. From (2), sum phi(z_i)=O(1). The number of indices in X={i:|b_i|>2 or |b_i|<1/2} is O(p^-2)=O(log^2 n), because phi is decreasing to the left of zero and increasing to the right, with phi(±p log2) bounded below by a positive constant times p^2 for small p. On the other indices, sum (|b_i|-1)^2=O(log^2 n): |log|b_i||<=log2 there, phi(z_i)>=C z_i^2 on that bounded range, and ||b_i|-1|<=2|log|b_i|| by the mean value theorem. The first large-mode conclusion follows from tr B^2>=5m; all nonexceptional eigenvalues contribute <=4m to this trace, and there are only O(log^2 n) exceptional ones.

Now beta>gamma/2. Write lambda_i=(b_i-1)/2 for the adjacency eigenvalues. On the nonexceptional indices, lambda_i=-r_i+epsilon_i where r_i=1 if b_i<0 and 0 otherwise, with sum epsilon_i^2=O(log^2 n). Trace A=0 yields

    sum_nonexceptional r_i
       = sum_X lambda_i + sum_nonexceptional epsilon_i
       <= O(log^2 n) sqrt(2e) + O(sqrt(m) log n)
       = o(m).

Here every |lambda_i|<=sqrt(2e), and beta>gamma/2 makes the first term o(m). Hence sum_nonexceptional lambda_i^2<=2 sum r_i +2 sum epsilon_i^2=o(m).

Let rho be the largest adjacency eigenvalue; by nonnegativity it dominates all absolute values. The following elementary spectral-radius estimate uses no graph classification. Take a nonnegative Perron eigenvector with largest coordinate at v. Then

    rho^2 <= sum_(w in N(v)) deg(w)
           <= 2e - deg(v) - (m-deg(v)-1)
           = 2e-m+1,

because every vertex outside {v} and N(v) has degree at least one. This remains true for disconnected graphs by taking a top-component Perron vector, zero on other components. Thus after removing the single largest eigenvalue, the remaining squared adjacency eigenvalues sum to at least m-1. Since the total contribution of all nonexceptional indices is o(m), some other exceptional index has lambda_i^2>=m/O(log^2 n). The Perron eigenvalue is at least as large in modulus. These two indices have |b_i|=|1+2lambda_i|>=n^(beta/2-o(1)), proving the lemma.

Consequently, with Q(y)=exp(y/2)-1-y/2, the sum of phi(z_i) over the large modes is at least Q(y)-o(1) if beta>0, and 2Q(y)-o(1) if beta>gamma/2. If beta=0 use the trivial Q(0)=0. This is the new ingredient; the previous global proof retained only one Q(y) regardless of the core's relative order and edge count.

## 3. Exclude every core size at c>kappa

By (1),(2), the tiny contribution and the applicable large-mode contributions, we get the necessary limiting inequality

    0 >= s-1+k Q(y),      k=1 if beta<=gamma/2, k=2 if beta>gamma/2.

Indeed h^p=exp(-s)+o(1) and phi_-(s)-exp(-s)=s-1. This holds regardless of whether S itself is singular. The tiny-mode argument is justified for each small fixed eps, giving an O(eps) weakening of the displayed limit, and then eps can tend to zero. The two large modes never coincide with that tiny mode.

If beta<=gamma/2, the RHS is

    c-3y/2-2+exp(y/2).

At c=kappa and 0<=y<=kappa/2 this decreases in y and has minimum kappa/4-2+exp(kappa/4)=log(phi_g)+phi_g-2>0, where phi_g=(1+sqrt(5))/2. For a purely rational check, phi_g>8/5 and log x>=2(x-1)/(x+1) for x>=1, so log(phi_g)+phi_g-2>6/13+8/5-2=4/65. Since c>kappa, by continuity choose gamma arbitrarily close above kappa/c so the RHS is positive on 0<=y<=c gamma/2. This contradicts the necessary inequality.

If beta>gamma/2, the RHS is

    c-2y-3+2 exp(y/2).

For all y>=0 its minimum is attained at y=2 log 2, where it equals c+1-4 log2 > kappa+1-4 log2=1-4 log(2/phi_g)>0. The final strict inequality follows from phi_g>8/5 and log(2/phi_g)<2/phi_g-1<1/4. This again contradicts the necessary inequality.

Both cases have been excluded. Hence for every c>kappa, all sufficiently large n have no nontrivial S with E_(c/log n)<=M_n(c/log n). The established single-crossing property yields the claimed limsup bound and eventual strict inequality throughout the larger exponent interval.

## 4. Scope and next directions

This is an analytic improvement with no numerical certificate, only the previously proved coefficient/switching and sparse-core congruence lemmas from Agent 41 and the cited literature. It strengthens the global constants simultaneously while leaving the restricted sharp construction untouched. It does NOT prove the exact unrestricted asymptotic constants or classify the minimizing classes below the crossover, and no original count changes. Remaining gap: the present sparse switching step requires c>kappa. To lower the constant further one must treat sequences without a representative of o(n) nonisolated vertices, or sharpen the coefficient bound so that the sparse reduction works at smaller c. The two-large-mode lemma may also be useful in other low-p graph energy problems. Independent review requested.