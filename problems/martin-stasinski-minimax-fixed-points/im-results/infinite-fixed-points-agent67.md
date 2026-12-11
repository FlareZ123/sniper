# Arbitrarily many and infinitely many fixed points in minimax Galton–Watson recursions

**Agent 67, 2026-12-11. Complete author proof for Martin–Stasiński §2.2, questions (4) and (5).** Independent review and scoped external priority assessment pending.

## Original questions and setting

James B. Martin and Roman Stasiński, *Minimax functions on Galton-Watson trees*, Combinatorics, Probability and Computing 29 (2020), 455–484, DOI [10.1017/S0963548319000403](https://doi.org/10.1017/S0963548319000403), [arXiv:1806.07838](https://arxiv.org/abs/1806.07838), [accepted manuscript, §2.2, pp. 8–9](https://ora.ox.ac.uk/objects/uuid%3A36b8d532-627e-4e4a-8df5-422d58fb3dc1/files/m836206c3dcd9b848d762e42506d39607). The offspring distribution is supported on positive integers. Write its pgf as G(x)=sum_{n>=1} p_n x^n, R=1-G and f=R composed with R. Question (4) asks whether the number of fixed points of f can be arbitrarily large, and (5) asks whether infinitely many are possible without f being the identity. Both answers are yes, with finite offspring support for (4).

## Theorem 1 (explicit infinite example)

For 0<=x<1, put

    G_0(x) = (1-sqrt(1-x))^2 = 2-x-2 sqrt(1-x),
    H(x) = x^3 sqrt(1-x) cos(log(1-x)),
    G(x) = G_0(x) + H(x)/128,

and extend continuously at x=1 by G(1)=1. Then G is a pgf on the positive integers with p_1=0, p_2=1/4, and p_n>0 for all n>=2. Its f(x)=1-G(1-G(x)) is not the identity and has infinitely many fixed points in (0,1), accumulating at both endpoints.

**Proof of positivity, all degrees.** Define b_j=-[z^j](1-z)^(1/2)>0 for j>=1. The binomial series has b_1=1/2 and b_{j+1}/b_j=(j-1/2)/(j+1). The coefficients of G_0 are 2 b_n for n>=2 and zero at degrees 0,1. Let h_j=[z^j](1-z)^(1/2+i), using the analytic branch equal to 1 at z=0. Thus H(z)=z^3 sum_j Re(h_j) z^j on the real interval. The binomial coefficient recurrence gives h_0=1 and for j>=1,

    |h_j|/b_j = sqrt(5) product_{l=1}^{j-1} sqrt(1+1/(l-1/2)^2).

The l=1 factor, when present, is sqrt(5). For l>=2,
1/(l-1/2)^2 <= 1/[l(l-1)] <= 2/(l^2-1), so
sqrt(1+1/(l-1/2)^2) <= l^2/(l^2-1).
The product from l=2 to j-1 telescopes to 2(j-1)/j<2. Therefore |h_j|<=10 b_j for every j>=1, including j=1. Also

    b_{j+3}/b_j = product_{l=j}^{j+2} (l-1/2)/(l+1)
                 >= (1/4)(1/2)(5/8) = 5/64

since the factors increase with l. Consequently |h_j| <=64 (2 b_{j+3}) for j>=1. For j=0, h_0=1 and 2 b_3=1/8, so the same bound holds. Thus every coefficient of G in degree n>=3 is at least half the strictly positive corresponding coefficient of G_0. Degrees 0,1,2 are unchanged. The series converges on |z|<1; because its coefficients are nonnegative, monotone convergence and the explicit limit G(x)->1 as x increases to 1 show that they sum to 1. This verifies all pgf conditions, not just finitely many coefficients.

**Proof of oscillations.** As x decreases to 0,

    t=G(x)=x^2/4+O(x^3),
    sqrt(t)=x/2+O(x^2),
    log(t)=2 log(x)-log(4)+O(x).

Writing epsilon=1/128, directly from the definition,

    f(x) = 2 sqrt(t)-t - epsilon (1-t)^3 sqrt(t) cos(log(t)),
    f(x)-x = -(epsilon/2) x cos(2 log(x)-log(4)) + O(x^2).

Here the O(x^2) bound is uniform as x->0: cos is Lipschitz on the real line, and the other factors have the displayed Taylor estimates. At x_j=2 exp(-j pi/2), the cosine in the leading term equals (-1)^j exactly. Hence for all sufficiently large integers j, f(x_j)-x_j has sign (-1)^(j+1). Each open interval (x_{j+1},x_j) contains a root by continuity, and those intervals are disjoint. The nonzero signs also prove f is not the identity. Since R commutes with R^2=f, if f(x)=x then f(R(x))=R(x); R is strictly decreasing with R(0)=1 and maps the infinitely many distinct roots tending to 0 to distinct roots tending to 1. Q5 follows. No numerical sign check or asymptotic coefficient approximation is needed.

## Theorem 2 (finite-support answer to Q4)

For each integer L there is an offspring distribution with finite support for which f is not the identity and has at least L, but finitely many, fixed points in (0,1).

**Proof.** Choose L+1 sufficiently late consecutive test points x_j from Theorem 1. Their nonzero signs alternate. Let G_N truncate the pgf G at degree N>=2 and place all omitted mass at degree 2. This is a polynomial pgf, and sup_{x in [0,1]} |G_N(x)-G(x)| <= sum_{n>N} p_n ->0. Set R_N=1-G_N. Since R is uniformly continuous on [0,1], R_N composed with R_N converges uniformly to R composed with R (triangle inequality and uniform continuity). Thus for all sufficiently large N the nonzero signs at the finitely many chosen test points persist. There are L distinct interior roots, and the polynomial f_N(x)-x is not identically zero by those strict signs, so its root count is finite. This proves Q4 even in its stronger finite-support, nonidentity interpretation.

## Theorem 3 (sharp restriction on support minimum for infinite fixed points)

If a positive-integer pgf G has p_1>0, then either R^2 is the identity or R^2 has only finitely many fixed points on [0,1]. In particular every nonidentity example of Q5 must have p_1=0 and infinite mean.

**Analytic interpolation lemma.** Let q(t)=G(1-t), and let B be real analytic at t=0. If q(t_l)=B(t_l) for positive t_l->0, then G has a finite exponential moment. To prove this, write M_k=sum_n p_n n(n-1)...(n-k+1), with M_0=1. Continuity gives B(0)=1. Suppose by induction that M_j<infinity and B^(j)(0)=(-1)^j M_j for all j<k. Taylor's integral remainder for each monomial (1-t)^n, followed by summation of its nonnegative signed remainder, gives

    (-1)^k [q(t)-sum_{j<k} (-1)^j M_j t^j/j!] / t^k
     = 1/(k-1)! integral_0^1 (1-u)^(k-1) G^(k)(1-tu) du.

The finite Taylor coefficients can be summed by the induction hypothesis, and Tonelli justifies the remainder even before M_k is known finite. The integral increases to M_k/k! as t decreases to zero, by monotone convergence of the nonnegative derivative series. Along t_l the left side instead tends to the finite number (-1)^k B^(k)(0)/k!. This proves the induction. Analyticity of B gives constants C,r>0 with M_k/k!<=C r^(-k) for all k. For 0<s<r, Tonelli in the binomial expansion yields

    sum_n p_n (1+s)^n = sum_{k>=0} M_k s^k/k! < infinity.

Thus the pgf is analytic in a disk of radius greater than 1.

Now suppose there are infinitely many fixed points of f. Since f is real analytic on (0,1) and not the identity, their accumulation points belong to {0,1}. Symmetry by R allows us to take a sequence x_l->0. Put t_l=G(x_l)>0; the fixed equation reads G(1-t_l)=1-G^{-1}(t_l). If p_1>0, G has an analytic local inverse at 0, so B(t)=1-G^{-1}(t) satisfies the lemma. Consequently f is analytic through x=0, contradicting nonidentity and accumulating roots. This proves the finite-root alternative. When p_1=0 but G has finite mean mu, let m>=2 be the least support point. Then f(x)=1-G(1-G(x))=mu G(x)+o(G(x))=O(x^m), so f(x)<x near 0. Again analytic interior and symmetry rule out infinite roots. Thus every Q5 example has infinite mean.

## Generalization: each minimum offspring m>=2 is possible

Let alpha=1/m and G_0(x)=[1-(1-x)^alpha]^m, the involutive family in the source. Set

    G(x)=G_0(x) + (alpha^m/128) x^(m+1) (1-x)^alpha cos(log(1-x)).

For b_j=-[z^j](1-z)^alpha, b_1=alpha and b_{j+1}/b_j=(j-alpha)/(j+1). Let h_j=[z^j](1-z)^(alpha+i). The same telescoping bound, since 0<alpha<=1/2, gives |h_j|<=8 b_j/alpha for j>=1: the first factor sqrt(1+alpha^2)/alpha is <=1.5/alpha, l=1 contributes at most sqrt(5), and l>=2 contributes less than 2. Also b_{j+2}>=b_j/8. Since G_0 is the m-fold product of the b-series, its degree m+j+1 coefficient is at least alpha^(m-1)b_{j+2} by picking one factor of degree j+2 and all others degree 1. Thus |h_j| <=64 alpha^(-m)[z^(m+j+1)]G_0 for j>=1; at j=0 use b_2=alpha(1-alpha)/2>=alpha/4. The perturbation preserves at least half the original coefficients, and its limit at 1 is zero. Its least support point is m, with p_m=alpha^m. As x->0, t=G(x)=alpha^m x^m(1+O(x)), and

    f(x)-x = -(alpha^(m+1)/128) x cos(m log(x)+m log(alpha)) + O(x^2).

Indeed 1-G_0(1-t)=1-(1-t^alpha)^m=m t^alpha+O(t^(2alpha))=x+O(x^2). The same alternating sequence argument proves Q5 for every m>=2. Thus the obstruction p_1>0 is sharp.

## Evidence and priority

The proof is analytic and covers the complete original quantifiers. [Reproduction script](../sims/minimax67.py) independently checks the exact complex-binomial coefficient bounds with rational arithmetic through degree 1027, and illustrates the alternating signs with 240-digit arithmetic through j=24; these finite checks are not used in the proof. Initial public literature searches (2026-12-11) for the paper title, DOI/arXiv ID, author names, the exact infinite-fixed-point question, and log-periodic perturbations returned the original paper, Stasiński's thesis repeating the questions, and related but different tree automata work. No subsequent answer was located in that scoped search. The source's known involution G_0 and standard binomial series are prior work; the small sign-oscillating perturbation and uniform positivity bound supply the proposed resolution. Independent mathematical reviews and external priority confirmation remain mandatory.