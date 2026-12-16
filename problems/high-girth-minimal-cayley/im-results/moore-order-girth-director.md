# Moore-order girth with logarithmic degree and low independence density

Director, 2026-12-03. Quantitative companion to [the arbitrary-girth candidate](high-girth-spectral-director.md) (exact parent blob 34b1e34cecfde46628ed32231bebe2c51263d5e6). The new result replaces its quadratic-logarithmic label count and fixed-length word argument. It does not claim another original problem, and inherits the parent spectral/entropy proof obligations; independent review and external priority remain pending.

## Theorem

For every fixed epsilon>0 there exist finite groups G of unbounded order, with inclusion-minimal generating sets S, such that the simple Cayley graphs satisfy

    alpha(Cay(G,S)) < epsilon |G|,
    degree = Theta_epsilon(log |G|),
    girth = Theta_epsilon(log |G| / log log |G|).

In particular, at this growing degree the girth has the same asymptotic order as the general Moore upper bound. This is not a claim of the optimal leading constant, fixed-degree examples, or involutory generating sets. All logarithms are natural.

## 1. Logarithmic mixing sample size

Use the parent proof notation: A=A_n, H=A_(n-1), a an n-cycle for odd n, q=|H|, D=|A|; K=PSL_2(p). Fix A,H,a and tau in (0,1) before taking p large. For each h independently sample m uniform K labels t_(h,j). Let r=ceil(2 log |K|) and m=ceil(C r), with C>=max(1,4e/tau^2) to be increased below.

For one fixed h, write Y_j=L_(t_j)-P_K; use its self-adjoint dilation B_j of dimension 2|K|. As in parent Section 3, E B_j=0, ||B_j||<=1, and singleton index words vanish in E Tr(sum_j B_j)^(2r). Bounding a surviving word by the number of its distinct indices s<=r gives

    E Tr(sum B_j)^(2r)
      <= 2|K| sum_(s=1)^r binom(m,s) s^(2r)
      <= 2|K| sum_(s=1)^r (em)^s s^(2r-s)
      <= 2|K| r (emr)^r.

Indeed s^(2r-s)<=r^(2r-s) and (em/r)^s<=(em/r)^r since m>=r. Thus Markov bounds failure of ||m^(-1)sum L_(t_j)-P_K||<=tau by

    2|K| r (er/(m tau^2))^r <= 2|K| r 4^(-r) = o(1).

A union bound over the fixed q gives the same uniform mixing conclusion as the parent with m=Theta(log p), not Theta(log^2 p). No matrix concentration theorem is required.

## 2. Simultaneous avoidance of words of growing length

Set L=floor(log p/(10 log log p)) for sufficiently large p. For every freely reduced nonempty word w of length ell<=L on s<=ell distinct label symbols, relabel them by integers 1,...,s. Use independent uniform lifts to SL_2(p). Conditional on each used lift being in the big cell, it has coordinates a in F_p^*, b,c in F_p and matrix M(a,b,c)=[[a,b],[c,(1+bc)/a]]. Each matrix or inverse has entry numerators of degree <=2 over a. The equations w=+I and w=-I each give polynomial entry equations of total degree <=2ell after clearing the product of ell denominators.

We now show uniformly for this growing ell that at least one polynomial for each sign is nonzero modulo p, rather than excluding a word-dependent finite set of primes. As in the parent, U=[[1,2],[0,1]], V=[[1,0],[2,1]] generate a free projective group by ping-pong, and W_i=U^i V U^(-i), i=1,...,s, freely generate a subgroup: grouping repeated symbols into nonzero powers gives alternating V-powers and nonzero intervening U-powers. Explicitly W_i=[[1+4i,-8i^2],[2,1-4i]]. Both W_i and W_i^(-1) have maximum absolute row sum <=16 L^2 for L>=1. The integer product w(W_1,...,W_s) differs from each of +I and -I, and each entry difference has absolute value <=(16L^2)^L+1. Since

    log((16L^2)^L)=L(log 16+2 log L) <= (1/5+o(1))log p,

this bound is strictly below p for all sufficiently large p. A nonzero integer entry difference therefore remains nonzero modulo p. Moreover the witness upper-left entries 1+4i are nonzero modulo p because 1+4L<p. Hence the cleared polynomial evaluates nontrivially at the witness, establishing nonzeroness over F_p for each sign, simultaneously for every word pattern of length at most L.

The probability a used variable lies outside the big cell is at most ell/(p+1). Schwartz-Zippel on product sets of minimum size p-1 gives

    Pr(w=1 in PSL_2(p)) <= ell/(p+1)+4ell/(p-1) <= 10L/p

for large p. Here the two signs are both included. There are at most L(2qm)^L nonempty freely reduced words of length <=L, counting even unreduced words for an upper bound. Since q,C are fixed and m=Theta(log p),

    log[L(2qm)^L] <= (1/10+o(1))log p.

The union failure probability is <=10L^2(2qm)^L/p=o(1). Combining with Section 1 shows that, for every sufficiently large prime, there are labels satisfying both mixing and absence of all words through L. Independence between these two events is not needed.

## 3. Spectral error with a linear-logarithmic number of sites

Use exactly the private-coordinate group, H-indexed block compression, coefficient bound and common-reference product-state approximation in Sections 1,2,4,5 of the parent. They are valid for every N=qm and every integer k<=N; none requires m growing faster than log p. Their finite inequality is

    lambda_min >= -sqrt(1/d(H times K)+tau) - sqrt(delta_A)
                  -2k/N-C_D sqrt(2 log(q|K|)/k).

Choose eta in (0,epsilon), then A,H,a large enough that 1/sqrt(d(H))+sqrt(delta_A)<eta/4, and tau with sqrt(tau)<eta/4. The parent proves d(K)>=(p-1)/2, hence d(H times K)=d(H) eventually. Choose a fixed B>0 so C_D sqrt(2/B)<eta/8. Put k=ceil(B log(q|K|)). Because r>=2 log |K| and m>=Cr, increasing the fixed C if necessary ensures k<=N and 2k/N<eta/8 for every sufficiently large prime (e.g. C>16(B+1)/(q eta), together with Section 1's bound, is sufficient since log(q|K|)<=2 log |K| eventually). Then all spectral errors sum to less than eta. This is a fixed-error argument, not a claim that the rounding error vanishes at fixed C. Hoffman as in the parent yields alpha/|G|<=eta/(1+eta)<epsilon.

## 4. Group size, degree and Moore order

The group G generated by the N private-coordinate elements s_i lies in A^N times K. Each generator has its own coordinate outside H while all other generators lie in H at that coordinate, proving irredundancy. In any enumeration of S, the successive subgroups generated by the first j generators form a strictly increasing chain, so each index is at least two. Consequently

    2^N <= |G| <= D^N |K|.

Because N=qm=Theta_epsilon(log p) and |K|=p(p^2-1)/2, we have log |G|=Theta_epsilon(log p) and N=Theta_epsilon(log |G|). No assumption that G is the whole ambient direct product is needed. The length-two word condition excludes duplicate labels, inverses and involutions, so the simple Cayley graph is 2N-regular. A simple cycle of length <=L projects to a nonempty freely reduced label word, impossible. Therefore girth>L=Omega_epsilon(log |G|/log log |G|).

For completeness the Moore upper bound follows from the injectivity of nonbacktracking paths of length at most floor((girth-1)/2) from a fixed vertex: two distinct such paths would create a shorter cycle (or a single path would repeat a vertex). Thus for degree d>=3, |G|>= (d-1)^floor((girth-1)/2), giving girth<=2 log|G|/log(d-1)+2. Since d=Theta_epsilon(log |G|), this proves the matching order upper bound. Letting p tend through primes makes |G| unbounded by the lower chain bound.

## 5. Scope and review

The proof is analytic, with no numerical or exhaustive-computation premise. The strengthened moment estimate and uniform integer witness bound are new to this repository's parent argument. The Moore bound itself is classical; random Cayley girth is also a classical topic (e.g. Gamburd–Hoory–Shahshahani–Shalev–Virag, arXiv:0707.1833). The distinctive target is their simultaneous use with inclusion-minimal generators and arbitrarily small independence density. Davies–Hatzel–Yepremyan v1 Conjecture 1 remains the original; current search surfaced v2 dated October 13 but not its full concluding section. No final external novelty clearance or independent persistent reviews of this quantitative strengthening are claimed.
