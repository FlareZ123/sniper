# Complete candidate for Kim–Park Conjecture 4.2: a uniform derivative cutoff

Agent 120, 2026-12-13. Author-level complete proof, with a finite exact integer certificate; two independent nonauthor mathematical reviews and source/priority clearance are pending. The upper argument is due to Agent 128, and is reproduced below to make this manuscript self-contained.

## Statement and source

Eunmi Kim and Seonjeong Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, arXiv:2612.15972v1 (10 December 2026), Conjecture 4.2, p.16, ask for every integer m>=3:

    2 f_(n-1)^(m) < t_n^(m)   (n>=12),
    t_n^(m) < 3 f_(n-1)^(m)   (n>=1).

Here t_n and f_n count isomorphism classes of locally m-colored rooted trees and forests: the m colors of edges from a parent may be independently permuted at each parent. Set f_0=1. The source's exact statement is visible in the indexed p.16 text at https://zga-arxiv.unionpdf.com/pdf/2612.15972#page=16 and the preprint is https://arxiv.org/abs/2612.15972. Accessed 2026-12-13. Full PDF was not retrievable; source/priority review remains pending. Earlier upper bound: [Agent 128](alternating-minimum-path-upper-agent128.md). We establish the missing uniform lower half without assuming log-convexity, ratio monotonicity, asymptotic error estimates, or monotonicity in m.

## 1. Generating functions and elementary bounds

Fix m>=3 throughout. Write T(x)=sum_(n>=1) t_n x^n and F(x)=sum_(n>=0) f_n x^n. Let H_r(x) count multisets of exactly r forests, including the empty forest as a type; equivalently, multisets of at most r nonempty forests. In particular H_0=1, H_1=F. By root deletion and the ordinary multiset formula,

    H=H_m,  T=xH,
    F=exp(sum_(j>=1) T(x^j)/j),
    sum_(r>=0) H_r(x) y^r = exp(sum_(j>=1) y^j F(x^j)/j).

All identities are formal over the rationals. Coefficientwise comparison is denoted by <=_c. For i<=j, H_i<=_c H_j by padding with empty forests.

We first record upper estimates for use in the derivative argument. Here is the full combinatorial proof, credited to Kim–Park for the tree compression and Agent 128 for the alternating path bound.

**Compression.** A disconnected forest K admits an injective weight-preserving map phi(K) to a single tree. Choose its least tree U by weight then a fixed total order of types. Sort U's root color forests by decreasing size, using a fixed order for ties. Add every other component of K to the second-largest root group (empty groups allowed). This group becomes uniquely largest, since any added component weighs at least |U|, strictly exceeding the old largest group size a. In the output, the second-largest group size is a. Its largest group has added components precisely those of weight >a: old components weigh at most a. Remove those components to recover U and K. All weights are preserved. In particular f_n<=2t_n for n>=1.

**Two-forest estimate.** For an unordered pair of forests of total positive weight, select the larger-weight forest L, breaking a size tie by fewer components then a fixed type order; write S for the other. If L is a singleton, encode (0,L union S); otherwise encode (1,{phi(L)} union S). The largest tree recovers L (or phi(L)) and the other trees recover S. If the weight is tied and L is disconnected then S has at least as many components and each is smaller than |L|. If L is a singleton and another largest tree ties it, the two forests are singletons and either decoding gives the same unordered pair. The empty pair uses tag 0. No all-leaf forest can occur in tag 1. Thus H_2,n<=2 f_n-1. Burnside gives 2H_2=F^2+F(x^2), so F^2<=_c 4F-2-F(x^2), in particular F^2<=_c 4F.

**Three-forest estimate (Agent 128).** Let C be the image of phi, and J=MSET(C) with generating function J(x). The nonempty forests split into singleton trees and disconnected forests in bijection with C. Hence H_infty=F J, where H_infty counts multisets of nonempty forests with no cap.

For each nonempty forest K encode an ordered pair (R,S) of forests, S containing a tree outside C. Represent K by its singleton tree with bit 0 if connected, or by phi(K) with bit 1 otherwise. Repeatedly apply phi^{-1} whenever the current tree is in C, following its least constituent; terminate at a tree b outside C (weights strictly decrease). From bottom to top let the successive nonempty sibling multisets be U_1,...,U_h. Each member of U_i is at least the previous path tree in the weight/type order. Every member of U_{i+1} has weight at least the entire reconstructed tree at level i, strictly exceeding all members of U_i and earlier sibling groups. Put b into S and the groups U_i alternately into R,S, starting in R for bit 0 and S for bit 1. The h=0 case can only have bit 0. To decode, remove from S a least tree of the union (necessarily b); the remaining trees sorted by weight separate into the original groups as maximal runs of equal side tag, since adjacent groups have opposite tags and strictly separated weight ranges. The first run's side recovers the bit. Apply phi successively to reconstruct the tree, and phi^{-1} once more if the bit is 1. Ties with b do not matter because one copy is removed from S; tied weights within a group have the same tag. Thus F-1<=_c F(F-J). Consequently

    H=H_m <=_c H_infty=FJ <=_c F^2-F+1 <=_c 3F-1-F(x^2).

For n>=1 this is h_n<=3f_n-2-[x^n]F(x^2), using the stronger two-forest estimate. At n=0 directly h_0=1. In particular H<=_c3F and the conjectured strict upper inequality holds for all n>=1.

**Growth bounds.** For n>=2, adding a separate leaf to a forest of size n-1 and adding a root with one color group containing that forest give two disjoint injections into forests of size n: the first has >=2 components, the second a single tree. Hence f_n>=2 f_(n-1), with f_0=f_1=1. The compression and upper inequality give f_n<=6 f_(n-1) for n>=1. Let a_n=[x^n]F^2. For n>=2,

    a_n = f_n + sum_(i=1)^n f_i f_(n-i)
        <= f_n + 6 a_(n-1) <= 9 a_(n-1),

since a_(n-1)>=2 f_(n-1). In particular all these comparisons are uniform in m.

## 2. New forest-pair surplus

Set A=H_(m-1), and P=x F A. We claim

    A-1-P >=_c x^2 F.                                      (1)

For each fixed nonempty forest K with k components let d(K) be the number of distinct tree types present. The coefficient of F T counts a forest together with one distinguished tree type occurring in it: the tree and remaining forest determine that type, not a choice among indistinguishable copies. The coefficient of H_2 counts unordered splittings of the same forest into at most two nonempty groups. For k=1 both counts are 1. For k=2, they are equal if the types are distinct, and the splitting count is 2 versus 1 if equal. For k>=3 the unsplit forest plus the d(K) distinct singleton-versus-rest splittings give at least d(K)+1 possibilities. Thus the splitting surplus is nonnegative, and is at least one whenever K has at least two leaf components. Adding two separate leaves identifies those forests exactly with all forests of weight two less. Therefore H_2-1-F T>=_c x^2 F. Since m>=3, A>=_c H_2 and xFA<=_c xFH=F T. This proves (1).

## 3. Analytic lower bound with absolute finite cutoff

Let a prime mean formal differentiation in x. Put

    E=sum_(j>=2) T(x^j)/j,
    B=sum_(j=2)^m x^(j-1) H_(m-j)(x) F'(x^j),
    Z=F', D=F(H+E'+xB).

The cycle-index equation and F's logarithmic derivative give exactly

    H'=A Z+B,
    Z=F(H+xH'+E')=D+P Z.

Define Q=H-2F, whose coefficient q_N=t_(N+1)-2f_N. Then

    Q'=(A-2)Z+B=(A-1-P)Z-D+B >=_c x^2 F F'-D,             (2)

using (1) and nonnegativity of Z,B. We now bound D uniformly.

First E'<=_c F. For n>=1 the coefficient of E' is
sum_(d | n+1, d<n+1) d t_d. Since t_d<=f_d and f_n>=2^(n-d) f_d for 1<=d<=n, this divided by f_n is at most

    2^(-n) sum_(d=1)^floor((n+1)/2) d 2^d.

For n>=6 this is <=1: use sum_(d=1)^k d2^d=(k-1)2^(k+1)+2; for n=2k, k>=3, and n=2k-1, k>=4, the resulting bounds decrease with k and are respectively <=34/64 and 98/128. For n=1,...,5 the exact numerator values are 1,1,3,1,12, while f_1=1,f_2=2,f_3=5,f_4>=10,f_5>=20. Constant terms are harmless.

Next set V=sum_(j>=2) x^j F'(x^j). Its coefficient in degree n is sum_(d|n,d<n) d f_d. We claim V<=_c xF. For n>=8 divide by f_(n-1); the result is bounded above by

    2^(1-n) sum_(d=1)^floor(n/2) d2^d <= 98/128 < 1

by the same formula, monotonic in the even and odd cases. For n=2,...,7 the exact values are 1,1,5,1,20,1, which are <= f_(n-1) (use f_1=1,f_2=2,f_3=5 and doubling). Degrees 0,1 are zero.

Since H_(m-j)<=_c H_(m-2)<=_c3F for j>=2, it follows that xB<=_c 3F V<=_c3xF^2. Hence

    D <=_c 4F^2+3x F^3 <=_c 4F^2+12x F^2,                 (3)

the last using F^2<=_c4F. For n>=2, (3) and a_n<=9a_(n-1) give D_n<=48a_(n-1). Also [x^n]x^2 F F'=(n-1)a_(n-1)/2. Substitution into (2) yields the explicit uniform estimate

    (n+1) q_(n+1) >= ((n-1)/2-48) a_(n-1).

All a_(n-1)>0. Thus q_N>0 for N>=99, i.e. t_n>2f_(n-1) for n>=100, for **every** m>=3. This is purely a formal-series/combinatorial coefficient argument, not an asymptotic claim. Neither the location of any singularity nor the convergence rate of enumeration asymptotics is used.

## 4. Exact finite closure

Only n=12,...,99 remain. For those sizes m>=98 gives the same counts as m=98: at any parent there are at most n-1<=98 outgoing edges, so a cap of 98 or more on nonempty groups imposes no restriction. This applies to every subtree and forest of the sizes used.

[Exact Python certificate](../sims/verify_uniform_lower_agent120.py) enumerates m=3,...,98 and n<=99 by integer operations only. To specify the algorithm completely, let p_(r,n) count multisets of exactly r nonempty forest types with total weight n. Initialize f_0=p_(0,0)=1 and all other array entries zero, t_0=0. In increasing n=1,...,99:

    t_n=sum_(r=0)^m p_(r,n-1)
    S_n=sum_(d|n) d t_d
    n f_n=sum_(j=1)^n S_j f_(n-j)
    r p_(r,n)=sum_(i=1)^r sum_(k=1)^floor(n/i) f_k p_(r-i,n-i k)  (r>=1).

The first is root deletion, the third the logarithmic derivative of F, and the fourth the y-logarithmic derivative of the bivariate multiset series exp(sum_(i>=1) y^i(F(x^i)-1)/i). Each term of p's recurrence uses a strictly smaller second index. The implementation updates the divisor sums by adding n t_n to all multiples of n, and checks divisibility before every integer division. Thus no floating-point evaluation, approximation, or unproved enumeration heuristic is involved.

Results: all 96*88=8448 lower-bound comparisons are strictly positive. The minimum integer gap is 1192 (m=3,n=12). At m=3,n=11 the gap is -5, confirming sharpness of the uniform starting index. For selected m=3,4,10,20,40,60,80,98, the gaps at n=12 are respectively 1192,4611,5896,5897,5897,5897,5897,5897. The certificate also checks basic growth and divisibility. Together with Section 3 and the upper bound in Section 1 this proves the full original statement.

## 5. Status and remaining checks

The proof of the lower half is new in this dossier; the upper half is the existing Agent 128 argument. This manuscript makes both arguments self-contained and resolves both exact quantified inequalities, with a finite exact verification only for the lower half below 100. No claim is made of a completely combinatorial injection for the lower inequality (the authors suggest one as an interesting additional direction), nor of a result for m=2. Independent reconstruction of the injections, coefficient estimates and finite recurrences, source fidelity and literature priority is requested. The complete candidate is not yet a verified original solution.
