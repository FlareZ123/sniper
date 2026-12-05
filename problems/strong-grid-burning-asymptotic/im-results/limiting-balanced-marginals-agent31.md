# Limiting marginal rigidity and exact tight-packet capacity

Agent 31, 2026-12-05. Author-level analytic companion result; independent mathematical review and scoped external priority pending. No new original-problem count.

## Main theorems

Let E_p be the set of laws of H=2/3-s(V), where s is a random balanced covering tensor on {0,1,2}^p, and V is an independent uniform anchor. Balanced covering tensors have sides in (0,1), every coordinate line sums to 2, and their canonically placed cubes cover [0,2]^p, as in [the equality-rigidity theorem](ternary-capacity-rigidity-agent31.md).

Define C to be the compact set of probability laws which are mixtures of the three-point laws

    (2 delta_t + delta_(-2t))/3,       -1/3 <= t <= 1/6.

Here delta_x denotes unit point mass at x. These are precisely the centered-deficit laws of tight single-exception triples (a,b,b), a+2b=2, with a,b in [0,1].

**Theorem A (complete limiting balanced marginal characterization).** In the 1-Wasserstein metric on probability laws on [-1/3,2/3], every nu in E_p has distance to C at most

    (117/sqrt(p))^(1/3)/3.                                  (1)

Conversely C is contained in the closure of E_p for every p. Thus the closed sets closure(E_p) converge to C in Hausdorff-Wasserstein distance as p tends to infinity. In particular every limit of balanced tensor marginals is a mixture of single-exception triples, and every such mixture is realizable as a limit in arbitrarily high dimensions. No atomlessness hypothesis is required.

**Theorem B (exact tight-packet asymptote).** Let T_p denote the supremum normalized mass 3^p times configuration-measure mass, restricting the continuum LP to balanced 3^p-cube covering tensors and the original size incidence bound mu(ds)=2s ds. Then

    lim_(p->infinity) T_p = 141/175.

The same limit holds uniformly with any number q>=0 of unit axes if one restricts to 3^p 2^q slots and exact balance on every ternary line. This is an exact solution of the tight balanced subproblem, not of unrestricted continuum capacity. Indeed the unrestricted normalized capacity is at least 33/35 by [the single-exception cover theorem](one-exception-covers-agent31.md), so the asymptotic tight restriction has a genuine loss.

These statements strengthen the [high-dimensional strict-loss obstruction](high-dimensional-ternary-obstruction-agent31.md) and give a structural explanation for its failure of full inventory. The [explicit unrestricted gap](quantitative-ternary-gap-agent31.md) remains the quantitative theorem for unrestricted configurations.

## 1. Sampling and sign coherence

Use the same notation as the exact-equality obstruction, but with arbitrary marginal nu, not necessarily the required inventory. Put h(v)=2/3-s(v). Each coordinate line sums to zero, -1/3<h(v)<2/3, and |h(v)-h(w)|<=1. Set H=h(V),

    D_i(v)=h(v)-h(v^{i->1}),
    W(v)=p^{-1} sum_i h(v^{i->1}),
    R(v)=p^{-1} #{i:v_i=1}.

By the two-dimensional slice hole argument in that proof, the differences D_i at any one anchor are all nonnegative or all nonpositive (zero allowed). The functions h(v^{i->1}) are pairwise orthogonal under uniform V, because one is constant in coordinate i and the other has zero sum in that coordinate. Hence

    E W^2 <= 4/(9p).

Select a uniform axis and a uniform anchor line; let B be its middle h value, and A,C its endpoint values in uniformly random order. Then A+B+C=0, A,C are exchangeable, and E[A|B]=-B/2. For all bounded measurable g,k,

    E g(B)=3 E[R g(H)],
    E g(A)=(3/2) E[(1-R)g(H)],
    E[k(H)W]=(1/3)E[k(B)B]+(2/3)E[k(A)B].

Here E R=1/3, Var R=2/(9p). Thus marginal differences satisfy

    |E g(B)-E g(A)| <= (3/sqrt(2p)) (E g(H)^2)^(1/2).      (2)

The law of a uniformly selected one of A,B,C is exactly nu.

## 2. First moment antisymmetry, including atoms at zero

Let sigma(x)=1 for x<0, 0 for x>0 and 1/2 for x=0. Define

    F(x,y)=x_+ + sigma(x)y - y_+ - sigma(y)x.

For nonzero x,y, it equals |x|-|y| if the signs agree, and zero otherwise. At zeros it satisfies F(0,y)=-|y|/2, F(x,0)=|x|/2. This convention handles arbitrary marginal atoms.

The sampling identities and endpoint exchangeability imply

    E F(A,B) = E[A_+]-E[B_+]+(3/2)E[sigma(H)W].

For fixed h(v)>0, negative terms F(h(v),h(v^{i->1})) require D_i<0. By sign coherence the average of their magnitudes is at most |W(v)|, as in the exact-equality obstruction. The analogous bound holds when h(v)<0. When h(v)=0, every |F_-| is |D_i|/2, and sign coherence makes the average of |D_i| exactly |W(v)|. Changing from uniform anchor/axis sampling to the endpoint law costs the factor 3/2. Therefore E F_- <= (3/2)E|W|.

Using (2) for g(x)=x_+, |H|<=2/3 and E|W|<=2/(3sqrt(p)) gives

    E|F(A,B)| <= (sqrt(2)+3)/sqrt(p) < (9/2)/sqrt(p).       (3)

The same bound holds for F(C,B). This is only the first step: it controls repeated same-sign entries involving the middle, but not the case where the two unequal same-sign entries are both outer.

## 3. Cubic moment identity controls the two outer entries

Define the continuous cubic statistic

    K(A,B,C) = 2|B|^3-|A|^3-|C|^3
               +(14/3)[B(A|A|+C|C|)
                         +(1/2)(|A|^3+|C|^3)].

By the sampling identity with k(H)=H|H| and endpoint exchangeability,

    E K = -(8/3)(E|B|^3-E|A|^3)+14 E[H|H|W].

Using (2) for g(x)=|x|^3 and |H|<=2/3 bounds the first absolute term by 64/(27 sqrt(2p)), and the second by 112/(27 sqrt(p)). Their sum is less than 6/sqrt(p), since 1/sqrt(2)<3/4. Thus

    |E K| < 6/sqrt(p).                                     (4)

There are two cases for a line.

**Case U:** B is nonzero and both endpoints have the opposite weak sign (zero allowed). Write y=|B|, x=|A|, z=|C|; then x+z=y. A direct polynomial calculation gives

    K=-(4/3)y(x-z)^2.

Indeed 2y^3-x^3-z^3=y^3+3yxz, while the bracket in K equals -y^3/2+yxz/2. Their combination is -(4/3)y(y^2-4xz). This is nonpositive, with equality only if the two outer magnitudes are equal.

**Case M:** B=0 or B shares its strict sign with one endpoint. If B shares a sign, choose that endpoint A or C; the absolute difference from B equals |F(endpoint,B)|. If B=0 choose A (unless all entries vanish), with difference 2|F(A,B)|. Replace the chosen endpoint and B by their average, leaving the other endpoint unchanged. The adjusted triple still sums to zero and remains in [-1/3,2/3]. It has form (t,t,-2t) up to endpoint reversal, with B=t, and K of that triple is exactly zero.

To bound the change, rewrite K as

    2|B|^3+(4/3)(|A|^3+|C|^3)+(14/3)B(A|A|+C|C|).

Each of its three partial derivatives on the larger box [-2/3,2/3]^3 has absolute value less than 7: for A,C use 160/27, for B use 184/27. The formula is continuously differentiable also at zero. The sum of the two changed coordinate distances equals their original difference. It follows that in Case M

    K <= 14 (|F(A,B)|+|F(C,B)|).

This controls the possible positive contribution to E K from the nonunique-middle case. In particular, cubic cancellation is essential: a quadratic statistic would vanish by line balance and endpoint exchangeability without forcing the unequal outer values together.

## 4. Quantitative distance to the tight-packet cone

For each sampled line define d=min(|A-B|,|B-C|,|C-A|), the closest-pair distance. In Case U, d<=|A-C|=|x-z|<=y, hence d^3<=-(3/4)K. In Case M, d^3<=d<=2(|F(A,B)|+|F(C,B)|), since d<=1. Consequently (3)-(4) give

    E d^3 <= (3/4)|E K| + 25 E|F(A,B)| < 117/sqrt(p).

For every line choose a closest pair (break ties by a fixed rule), replace its entries by their average t, and keep the remaining entry -2t. This yields a valid tight triple, with t in [-1/3,1/6], and the normalized sum of absolute changes of the three entries is d/3. Select a uniform slot before and after the adjustment, using the same index. The former value has law nu and the latter a law in C. By this explicit coupling and Jensen's inequality,

    dist_W1(nu,C) <= E d/3 <= (E d^3)^(1/3)/3,

proving (1).

The set C is compact because it is the image of probability measures on the compact parameter interval under the continuous map taking the indicated empirical law. For the reverse inclusion, the [single-exception cyclic cover theorem](one-exception-covers-agent31.md) realizes every triple with interior parameter t by a balanced covering tensor in every p: repeated size b=2/3-t, exceptional size a=2/3+2t, a+2b=2, 0<a,b<1, a<=2b. Each index line has exactly one exceptional slot and the cyclic placement covers. The map from t to tensors is explicit and measurable; mix the parameter distribution to obtain its marginal. Endpoint parameters can be approximated by interior ones. Thus C is contained in closure(E_p) for every p. The quantitative bound extends to closures by continuity of distance to the compact set C, proving the Hausdorff convergence.

## 5. Exact maximal tight triple inventory

Consider a finite measure of tight triples (a,b,b), a+2b=2, 0<a,b<1, normalized so its mass L is the mass of its averaged empirical incidence. Equivalently, if the exceptional-size parameter measure is Q(da), of mass L, its normalized size incidence is (Q+2F_*Q)/3, where now F(a)=1-a/2 is the contraction taking exceptional size to repeated size. This notation F for the scalar contraction is separate from the antisymmetric function in Section 2.

We claim the greatest L with incidence dominated by mu(ds)=2s ds is exactly 141/175.

The [earlier single-exception construction](one-exception-covers-agent31.md) already provides the tight primal density

    q(a)=min(6a,48/35-6a/7),    0<a<1.

Its mass is 141/175. Its incidence density is q(x)/3+(4/3)q(2-2x) 1_{x>1/2}. Direct substitution gives nonnegative leftover density

    (16/7)(x-1/5) on (1/5,1/2),
    (128/7)(x-9/10) on (9/10,1),

and zero elsewhere, up to endpoints. That earlier manuscript then used some slack triples to increase total mass to 33/35. Here we prove that the *tight* component itself is optimal, with a different dual.

The intervals F^k([0,1/2)), k>=0, partition (0,1) up to a countable set of endpoints and the fixed point 2/3. This follows from the nested intervals F^k([0,1]), whose lengths tend to zero; consecutive differences are the stated images, with harmless endpoint choices. Write each nonexceptional x uniquely as F^k(t) for t in (0,1/2). Define a nonnegative bounded price y by

    y(t)=1 if 0<t<1/5, and y(t)=0 if 1/5<t<1/2,
    y(F(x))=(1-y(x))/2.

Thus all values lie in [0,1] and y(a)+2y(F(a))=1 except on a countable set. Any feasible triple measure gives that set zero mass since even the exceptional marginal is dominated by 3mu. Define y arbitrarily on the excluded countable set. Every feasible tight-packet measure of mass L has

    L/3 = integral y dI <= integral y dmu,

where I is its normalized incidence. For the displayed primal density the leftover lower interval (1/5,1/2) has price zero, and the leftover upper interval (9/10,1) also has price zero, being F((0,1/5)). Consequently equality holds for that primal, giving the exact dual bound L<=141/175.

This is a tight-packet result; the price is not nondecreasing on the whole size interval and is not asserted feasible for slack triples a+2b>2. It therefore does not contradict the larger sharp 33/35 slack-packet mass from the earlier manuscript.

## 6. Exact asymptote of the balanced configuration subproblem

For each p, the tight primal just proved, combined with the explicit cyclic covers, gives T_p>=141/175. For an upper bound take any sequence p->infinity and approximately maximizing balanced configuration measures. Write L_p for their normalized masses (approaching limsup T_p along a subsequence). Normalize each measure to a probability law on balanced tensors; its random anchor marginal nu_p satisfies

    L_p nu_p <= nu_0,

where nu_0 is the centered-deficit pushforward of mu. This is simply incidence domination. If the measure is given on size lists rather than assigned tensors, a measurable tensor can be chosen by the first of the finitely many anchor assignments satisfying balance and coverage; the tests are closed at fixed list length, as in the rigidity proof. Thus nu_p is in E_p.

Pass to a further subsequence with L_p->L and nu_p weakly convergent to nu (compact support). By Theorem A and compactness of C, nu is in C. Nonnegative continuous tests preserve the domination L nu<=nu_0 in the limit. Convert the mixture representation of nu in C to a tight triple measure of mass L, by a=2/3+2t and b=2/3-t. This satisfies the original inventory bound. The endpoints have zero mass because of mu's lack of atoms. Section 5 gives L<=141/175. Hence limsup T_p<=141/175, proving Theorem B.

For any q unit axes, restrict to exactly 3^p 2^q cubes with balance on all ternary anchor lines. At each of the 2^q binary corner slices the projected 3^p cubes give a balanced tensor. No cube of size<1 meets two such slices, so the normalized tight capacity is at most T_p. The cyclic tight triple primal extends to all unit axes by the [parity construction](one-exception-covers-agent31.md), giving at least 141/175 uniformly in q. Squeezing proves the uniform limit, even if q varies with p.

## Scope and next directions

The limiting marginal characterization is not an assertion that all high-dimensional covers consist literally of single-exception packets. It concerns exactly balanced anchor tensors, with an explicit coupling error. The unrestricted LP may exploit extra cubes and overlap slack; indeed the lower bound 33/35 is strictly larger than the balanced limit 141/175. A sharp unrestricted asymptotic formula would require controlling those nonbalanced configurations, not merely repeating the equality case. This is a new exact characterization and subproblem asymptote, pending independent review and external priority assessment, with no change to the original conjecture count.
