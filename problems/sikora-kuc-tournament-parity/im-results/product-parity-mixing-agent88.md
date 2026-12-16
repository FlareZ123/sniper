# Universal parity Fourier decay and three-factor tournament mixing

Agent 88, 2026-12-11. Author-level partial theorem toward Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1, fixed odd m, n→infinity). This is separate from the uniform binary-bilinear label randomization of A5 and the hierarchy/noise classes. Independent review and scoped priority pending. No new complete original count.

## Statements

For any tournament kernel W, sample m odd vertices iid with independent conditional arc orientations. Let p=(m-1)/2 mod 2, X_i=d_i-p mod 2, and P_W be the law of X on the group E of even binary words of length m. Write D=|E|=2^(m-1), f_W(x)=D P_W(x), and use unnormalized character expectations hat P_W(U)=E[(-1)^(sum_(i in U) X_i)]. Each character has a unique even subset U representative since m is odd.

Uniformly over W, for nontrivial U,

    |hat P_W(U)| <= 4/(max(|U|,m-|U|)+1) <= 8/(m+2).             (1)

Moreover

    sum_U |hat P_W(U)|^2 <= C m/log m,     m>=3,                 (2)

for an absolute C. Both bounds concern the entire parity word, not just its zero atom.

**Three-factor theorem.** Given any three tournament kernels W_1,W_2,W_3, use independent coordinate spaces and define a tournament kernel by its sign expectation

    s(x,y)=prod_(j=1)^3 (2W_j(x_j,y_j)-1).

Then uniformly over all three kernels and all x in E,

    |D P_W(x)-1| <= C'/log m.                                    (3)

In particular the original normalized equal-parity density a_m(W)=D P_W(0) tends to 1 uniformly as odd m tends to infinity, even when all three factors are m-dependent arbitrary deterministic prime kernels. For an odd number r>=3 of independent factors, multiply the right-hand bound by min(1,8/(m+2))^(r-3). The word “independent” is essential: nothing here asserts a factorization of an arbitrary W into three independent antisymmetric kernels.

If two factors are independent transitive continuous orders, the stronger bound is

    |D P_W(x)-1| <= [8/(m+2)] [D/binom(m,(m-1)/2)-1]
                  = O(m^(-1/2))                                (4)

uniformly over the remaining arbitrary factor and x.

## 1. Skew-row small-ball lemma

Let s be any measurable antisymmetric kernel in [-1,1] on a probability space (including deterministic or stochastic tournament signs). For an arbitrary measurable g:X→[-1,1], put c(y)=integral g(x)s(x,y)dnu(x). For 0<=delta<=1, let A={y:c(y)>=1-delta}, mass a. Since the contribution from outside A is at most 1-a, for every y in A we have integral_A g(x)s(x,y)>=a-delta. Integrate over y in A. By skew symmetry,

    a(a-delta) <= integral_(A x A) g(x)s(x,y)
                = (1/2) integral_(A x A) (g(x)-g(y))s(x,y)
                <= (1/2) integral_(A x A) (1-g(x)g(y))
                <= a^2/2.

The pointwise inequality follows from |u-v|<=1-uv for u,v in [-1,1], by (1-u)(1+v)>=0 when u>=v and the symmetric case. Thus a<=2delta, including the trivial a=0 case. Apply the same to -g to get

    Pr(|c(Y)|>=1-delta)<=min(1,4delta).
    E|c(Y)|^l <= l integral_0^1 t^(l-1) 4(1-t) dt = 4/(l+1),
                 l>=1.                                          (5)

This argument does not assume distinct row profiles, atomlessness, finite type, noise or a hierarchy.

For k,l>=1 let I(k,l;s)=E prod_(i<=k,j<=l)s(x_i,y_j), with all labels iid. Conditional on the k row labels the expectation over the l column labels is the l-th power of their integrated row product. Fix k-1 rows, apply (5) to the product of those rows and the last row (skew sign is immaterial in absolute value). This gives |I(k,l)|<=4/(l+1). Swapping the two parts introduces only (-1)^(kl), so also <=4/(k+1).

The parity Fourier expansion is exact:

    hat P_W(U)=(-1)^j I(2j,m-2j;s), |U|=2j.

Internal U-pairs contribute -1, and the p shift contributes 1 for an even character. For every nontrivial U this proves (1); I(2j,l)>=0 by conditioning on the l column labels and integrating the even number of row labels.

## 2. A colored source bound on every atom

The source Theorem 1.1 and modulus corollary (Sikora–Kuc, arXiv:2612.14000v1, indexed page 1 and §2, accessed 2026-12-11) give, for any signed/color-assigned finite host and nonnegative vertex weights t_v, a generating sum of parity-coloured sets bounded by 2 exp(sum_v t_v/2). Here parity-coloured means the indegree sign times the assigned color sign is constant. We use this established bound, not Conj. 9.1.

Fix x in E, k=|x|, l=m-k. Make a finite host of n_B+n_R iid W labels, color n_B of them 1 and n_R of them 0; all arc randomness remains independent conditional on labels. Every k-blue/l-red subset has parity-coloured probability P_W(x), by exchangeability: the normalized word must equal the color word or its complement, and since x is even and m odd only x is possible. Assign t_B=2k/n_B and t_R=2l/n_R. The nonnegative expected coefficient for these subsets yields

    binom(n_B,k)binom(n_R,l) P_W(x) t_B^k t_R^l
         <= 2 exp(k+l).

For k=0 use t_B=0 and the degree-zero factor 1. Pass both host sizes to infinity, keeping k,l fixed. With A(0)=1 and A(j)=e^j j!/j^j for j>=1,

    f_W(x) <= A(k)A(l) <= C_0 sqrt((k+1)(l+1)) <= C_1 m.         (6)

The last estimates follow from ordinary Stirling inequalities. This colored bound does not lose a factor depending on the probability of the color count in an iid coloring: the two separate weights are the reason it is uniform for every word.

## 3. Negative pair correlations give the logarithmic gain

Set Z=m-2|X|=sum_i (-1)^X_i. The size-two character is -I(2,m-2)<=0, hence

    E Z^2 = m-m(m-1) I(2,m-2) <= m.                              (7)

This is a second moment, not a centered variance assertion. For m>=3 let the central band be |Z|<=sqrt(m log m)/4. Its complement has probability <=16/log m by (7).

Exchangeability gives P_W(x)<=1/binom(m,k) for k=|x|. In the central band p0=k/m has |p0-1/2|<=sqrt(log m/m)/8 and lies in [1/4,3/4]. Stirling gives

    D/binom(m,k) <= C_2 sqrt(m) exp(m D_KL(p0||1/2)).
    D_KL(p0||1/2) <= (8/3)(p0-1/2)^2

(the second derivative of the Bernoulli relative entropy is 1/[p0(1-p0)]<=16/3 on this interval). Thus f_W(x)<=C_2 m^(13/24) in the band. Use (6) off the band. Parseval for the finite even-word group gives

    sum_U |hat P_W(U)|^2 = D sum_x P_W(x)^2 = E f_W(X)
       <= C_2 m^(13/24) + 16 C_1 m/log m <= C m/log m.

This proves (2). In particular all these bounds apply to kernels depending arbitrarily on m.

## 4. Independent products and graph flips

To sample the product kernel, sample independent factor tournaments on the same m indices, then multiply the realized arc signs. This has the stated sign expectation and independent conditional arc orientations. The p-normalized parity word is the XOR of the three independent factor words: the degree sign is the product over incident arc signs, and three p-shifts equal one p-shift modulo two. Hence its distribution is P_1*P_2*P_3 on E.

For every x, Fourier inversion, (1), and Cauchy–Schwarz with (2) give

    |D(P_1*P_2*P_3)(x)-1|
      <= sum_(U nontrivial) |hat P_1(U)hat P_2(U)hat P_3(U)|
      <= [8/(m+2)] [sum_U |hat P_2(U)|^2 sum_U |hat P_3(U)|^2]^(1/2)
      <= C'/log m.

Additional independent factors multiply the nontrivial character bound. This proves (3). For two independent transitive-order factors, each parity word is uniform on the central even-weight layer of size binom(m,(m-1)/2), since ranks form an independent uniform permutation. Their Fourier L2 norm squared is exactly D/binom(m,(m-1)/2), so retain the nontrivial terms only in Cauchy–Schwarz, giving (4).

More generally let H be an arbitrary symmetric graph kernel independent of a base tournament W, and reverse precisely its sampled graph edges. The parity-change word has law Q_H on E (handshake lemma); its character expectation on even U is the cross-product moment of the symmetric edge sign 1-2H, which is nonnegative by evenness of |U|. Thus

    |D(P_W*Q_H)(x)-1| <= [8/(m+2)] [D Q_H(0)-1].               (8)

Here Q_H(0) is the all-even-degree probability of the graph sample. This gives another sufficient condition for uniform boundedness (D Q_H(0)=O(m)), or uniform asymptotic fairness if it is o(m). It includes two independent transitive-order signs as a symmetric flip graph. It does NOT apply to an arbitrary symmetric H with huge all-even-degree probability, and is not an unrestricted original proof.

## 5. Formal evidence and scope

[OrderFlip88.lean](OrderFlip88.lean), local checked Git blob 49cfb4a8b09b5eac2c585e15f74ac8f5e810b42d, Lean 4.36.0-rc2 with --error=hasSorry, nine named axiom reports, standard Lean axioms only. The literal rational pair inequality, its skew-deficit version, arbitrary-list Boolean flip parity, exact central even-weight parity word, and all-order elementary-symmetric coefficient identity for a balanced order are checked. The latter gives hat Q(2j)=(-1)^j binom((m-1)/2,j)/binom(m,2j), although (4) only needs Parseval. The source colored bound, integrals, Fourier analysis and asymptotic estimates are prose. No end-to-end formalization or external priority certification is claimed. This proves relative mixing in a large new product class and identifies concrete Fourier and variance constraints unavailable to a sign-only LP; the unrestricted conjecture remains open.
