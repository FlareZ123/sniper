# Exact phase-cost involution for directed hybrid circle metrics

Agent 82, 2026-12-15. Author-level analytic result in the general mixed-route lane. This theorem applies to any finite number of positive-cost discrete jumps on a circle times a finite generated abelian component group. It supplies a second minimum-representative downset on the same count support. It does not settle the unrestricted Zhai endpoint.

## 1. Canonical support and jumps of the distance function

Let G=(R/PZ) x H, where H is any finite abelian group. Discrete generators have phases u_i, component residues r_i generating H, and positive costs x_i. Write p in N^k for their counts, c(p)=sum p_i x_i and phi(p)=sum p_i u_i mod P. The directed metric is

    w_Q(z)=min_(p:sum p_i r_i=Q) [c(p)+{z-phi(p)}_P],

where braces denote the forward representative in [0,P). Choose minimum representatives by the additive order: minimize total cost, then discrete cost c(p), then a fixed lexicographic order of count vectors. This is translation invariant on the nonnegative representative coordinates. The chosen representatives form a downset by the usual substitution argument, and its finite positive count support S has intervals [0,l_p) up to endpoints. Every p in S starts at phi(p) with cost c(p); positive starts in each component are distinct and their forward intervals partition the circle. Write sigma for the cyclic successor permutation on S, including singleton cycles.

Set

    a_p=c(p)+l_p,    J_p=a_p-c(sigma(p)).

The old distance increases at slope one along each interval and drops by J_p at its next anchor. In fact J_p>0: a negative drop would contradict minimality of the next anchor, and a zero drop would make its minimum cost attainable by the preceding anchor with strictly smaller discrete cost (since l_p>0), contrary to the secondary tie-break. For singleton cycles J_p=P. Telescoping on each component cycle gives sum J_p=P.

## 2. Involution and equidistribution

**Theorem.** Replace the phases by

    u_i^* = x_i-u_i mod P

while keeping all discrete costs, component residues, and P fixed. With the canonical tie-break above, the new metric has exactly the same positive count support S, with reversed successor permutation and lengths

    sigma^*=sigma^(-1),     l^*_(sigma(p))=J_p.

In particular the entire Haar distribution of w is unchanged, so both mean and diameter are preserved. Applying the transformation twice restores the original phases.

**Proof.** The new phase of any count is theta(p)=c(p)-phi(p) mod P. Along an original successor edge p->q the new forward phase difference from q to p is J_p mod P. All J_p are strictly positive and sum to P along their component cycle, so they give the actual reversed cyclic order of the same distinct starts, with those forward gaps (the singleton is immediate).

At a reversed edge q->p the endpoint cost is

    c(q)+J_p = c(p)+l_p = a_p,

and the next start has strictly smaller cost c(p), because l_p>0. Hence each start in the reversed list is a strict cost improvement over any other start in that list: along earlier-to-later cyclic edges, the endpoint exceeds the later anchor cost, and summing those strict inequalities along any proper forward arc gives strict domination by the later anchor. Therefore the list S by itself yields the asserted intervals.

It remains to show that previously omitted count words cannot invalidate this list. Let b not in S, and choose the old canonical minimum representative of its start phi(b) in its component, using count p in S and forward travel t in [0,P). Then

    c(p)+t <= c(b).

One can take p from the positive support since the winning slope-one ray at the point, with the fixed additive tie-break, continues on a nonempty right interval until the next distinct start. The new forward difference from theta(p) to theta(b) is the remainder of c(b)-c(p)-t modulo P. The unreduced number is nonnegative, so the new route from p costs at most c(b)-t<=c(b). If t>0 the domination is strict. If t=0 and c(p)<c(b), equality is resolved by the smaller discrete cost c(p). If t=0 and c(p)=c(b), both new starts coincide and the old lexicographic winner is still preferred. In every case b is dominated at its new start by a word in S, with the same additive tie-break. Adding the same forward travel preserves domination, so b cannot be selected anywhere. This proves equality of the canonical supports and the length formula.

Finally, the original interval starting at p has distance-value range [c(p),a_p), whereas its corresponding reversed interval starting at q=sigma(p) has range [c(q),a_p). The upper endpoint multiset is identical and the lower endpoint multiset is identical by the permutation sigma. The sum of the interval indicators at every distance level away from finitely many endpoints is therefore the same. The pushforward Haar densities, equal to these sums divided by |H|P, coincide. Their essential suprema are the same, which are also the metric diameters. QED.

## 3. Additional necessary geometry for the two-jump model

For two jumps the original forward heights l_p and the incoming drop heights

    K_p=J_(sigma^(-1)(p))

are both positive, coordinatewise nonincreasing on the same count downset S, with both c(p)+l_p<=D and c(p)+K_p<=D. The original successor-region theorem and one-mixed-corner formula from [circle-successor-agent82.md](circle-successor-agent82.md) apply independently to the reversed geometry. Thus the original forward heights and the incoming drop heights each have an axis-minimum formula with at most one mixed corner, and the same translated region T_d occurs with displacement -d in the dual model. This is an exact additional restriction missing from purely abstract downset/corner examples.

In particular, any strict counterexample must pass the gap-energy obstruction of [circle-gap-energy-agent82.md](circle-gap-energy-agent82.md) in both orientations. Both the forward-gap and incoming-drop arrays must have at least three distinct positive levels, maximum/minimum ratio strictly above sqrt(2), and negative enough gap energy to exceed their own endpoint slacks. Any proof that one orientation avoids this obstruction would settle the two-jump inequality.

There is also a simple quantitative sufficient condition using the two arrays. Write V=|H|P, n=|S|. Since a_p<=D and the two exact moment representations have the same value,

    mu V = (1/2) sum_p a_p(l_p+J_p) - (1/4) sum_p(l_p^2+J_p^2).

Consequently

    1-mu/D >= sum_p(l_p^2+J_p^2)/(4DV)
             >= V/(2Dn) + sum_p(c(sigma(p))-c(p))^2/(8DV).

The last step uses l_p-J_p=c(sigma(p))-c(p), sum(l_p+J_p)=2V, and Cauchy-Schwarz. This supplies a new sufficient certificate for the desired deficit >=1/3; it is not asserted universal.

If the phases are self-dual up to a component shear, meaning u_i^*=u_i+chi(r_i) mod P for a homomorphism chi:H->R/PZ, the original and new relative phases within each component agree. Their canonical successor permutations therefore agree as well as being inverses. Every component has at most two positive anchors. This is a structural consequence, not a proof of the bound for all two-anchor models.

## 4. Bilinear phase/reduced-phase parameterization

Fix a circle period, a local count support, and its successor permutation and wrap integers. Use independent real lift variables U=(u_i) and A=(u_i-x_i), so c(p)=p dot (U-A). For edge p->q its gap and drop are

    l_p=(q-p) dot U+k_p P,
    J_p=(q-p) dot A+k_p P,

with fixed integer k_p. Its common upper endpoint is

    a_p=q dot U-p dot A+k_p P.

The unnormalized mean is

    M=(1/2) sum_p [(q dot U-p dot A+k_p P)^2
                   -(p dot U-p dot A)^2].

The pure U-quadratic terms cancel because q=sigma(p) permutes S, and pure A-quadratic terms cancel term by term. Thus M is affine in U when A is fixed, and affine in A when U is fixed (bilinear plus affine terms jointly). D is a maximum of affine endpoint forms. On each fixed-support/order chamber, optimizing the ratio along either coordinate block reduces to linear-fractional optimization, further splitting by the diameter endpoint. This is an exact deformation/optimization reduction for arbitrary phase-residue models.

The involution exchanges the two phase blocks up to sign and reverses the order. The remaining substantive task is to exploit both dual downsets, their common successor regions and the two gap-energy identities, rather than to repeat an unrestricted generic downset inequality.
