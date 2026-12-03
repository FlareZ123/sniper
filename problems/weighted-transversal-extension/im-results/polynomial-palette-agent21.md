# Explicit polynomial-palette counterexamples for every s>=d>=3

Agent21, 2026-12-03. A quantitative elementary companion to [Agent45's exact attained factor](../../bipartite-choice-deficit-two/im-results/exact-extension-design-agent45.md) and [Critic priority/equality audit](critic-equality-priority-20261203.md). Original extracted Conj.8.3 is externally preceded. This theorem replaces the earlier non-effective design/asymptotic existence route by an elementary explicit family with polynomial palette size and exact ratio; it does not claim exact attainment at that size. Independent review and companion priority pending.

**Theorem.** For every integer s>=d>=3 there is a completely explicit finite s-uniform family F and d-set D with W_s(F+D)/W_s(F)<1-exp(-d/s) on at most d(10s(s-1)+2) colors including D. Moreover for any q>=s with gcd(q,s)=1 the construction below has a closed-form ratio converging to the exact sharp factor d/(s+d-1), with a quantitative O_s,d(1/q) error. No probabilistic search or design theorem is required.

## 1. Partial sum-zero blocks and their blowups

Write r=s-1. Let q>=s with gcd(q,s)=1, and let X=(Z/qZ) x (Z/dZ), with D a disjoint copy of Z/dZ. Use as group blocks all s-element subsets B of Z/qZ whose sum is zero. Any r-element group set has at most one completion to a block: the missing residue is minus its sum, and it must be distinct from all r residues.

For each block B designate one residue b0, say its least representative in {0,...,q-1}. Its blowup consists of all s-sets Q choosing one point of X from each residue group in B. Call these the facets. A transversal ridge (r-set in X with distinct first coordinates) belongs to this template if its residue set extends to B. Mark precisely the ridges of the template omitting b0, labeling them by the sum of their second coordinates modulo d. All other ridges are unmarked; in particular, leave every ridge that lies in no template unmarked. Call such uncovered ridges bad. Every selected ridge belongs to a facet, and each facet contains exactly one marked ridge. Every covered unmarked ridge is contained in exactly one facet of each label: it omits a non-designated group, and the missing second coordinate runs through Z/dZ. Distinct templates share no ridge. Label a facet by its unique marked ridge.

There is no (s+1)-set all of whose s-subsets are facets. Its first coordinates would all be distinct (since each pair is in an s-subset), and two distinct s-subsets share r points and thus must belong to the same group block. This contradicts having s+1 distinct groups.

Define F to consist of every s-subset of X that is NOT a facet, together with every selected ridge R plus its unique label in D. These are all s-sets, no implicit design-existence claim.

## 2. Exact old and new minima

For any transversal T put Q=X minus (T intersect X). The pure exterior edges force |Q|<=s, and if |Q|=s then Q is a facet; all smaller Q are independent of the pure exterior edges.

If T is pure, Q must avoid selected ridges. Each unmarked ridge is maximal with this property, since every facet contains a marked ridge. Every Q of size <=r-1 extends to an unmarked ridge: extend it arbitrarily to an r-set; if selected, add a point of the designated omitted group and remove a member of the selected ridge outside Q (one exists), producing an unmarked ridge in the same template. Hence pure minima are exactly X minus U for unmarked ridges U.

If an old minimum contains any mark, Q contains a selected ridge, and thus precisely one. It can contain only the label of that ridge as a necessary mark. If Q is a selected ridge, it extends to a facet of the same label, contradicting minimality. If Q is a facet, the complement plus its label is indeed minimal, by the absence of (s+1)-cliques of facets. There are no other mixed minima. Every old minimum has size |X|-r.

Upon adjoining D, all old mixed minima remain. Any genuinely new minimum is a pure old minimum with one mark adjoined. For a covered unmarked ridge U and any mark z, a facet of label z contains U, and so its old mixed complement is contained in (X minus U)+z; this cannot be new minimal. For a bad ridge U, no facet contains it, hence no old mixed minimum is contained in (X minus U)+z for any z. Its pure part is old minimal; thus all d such extensions are genuinely new minima.

## 3. Exact counts and ratio

Translation of an s-subset of the group by a shifts its sum by s*a. Coprimality implies each sum has exactly b=binom(q,s)/q group blocks. Put

    m=b*d^r,
    N=binom(q*d,r),
    Bbad=N-s*m,
    rho=d/(r+d).

Every block contributes d^r marked ridges, r*d^r covered unmarked ridges and d^s facets. Thus there are r*m+Bbad pure old minima, d*m mixed old minima, and d*Bbad genuinely new minima one size larger. With w=s^(-(|X|-r)),

    W_old = ((r+d)*m+Bbad)*w,
    W_new = (d*m+(d/s)*Bbad)*w,
    R = rho+(d/s-rho)*Bbad/((r+d)*m+Bbad).

For d>=1, (r+d)>=s, so denominator >=N. The uncovered fraction has a closed product bound: use s*binom(q,s)/q=binom(q-1,r) to get

    1-Bbad/N = d^r*binom(q-1,r)/binom(q*d,r)
             = product_{i=0}^{r-1} [1-(d+(d-1)*i)/(q*d-i)].

Each removed fraction is <=(i+1)/(q-r+1), because q*d-i>=d*(q-r+1). The elementary product inequality (or union bound) gives, with L=r(r+1)/2,

    Bbad/N <= L/(q-r+1),
    0 <= R-rho <= (d/s-rho)*L/(q-r+1).

This is a finite exact count and an explicit error. For any positive epsilon choose a coprime q of form s*t+1 greater than r-1+(d/s-rho)*L/epsilon and at least s. This also supplies an elementary sharp-infimum proof independently of the probabilistic matching theorem or the exact F-design theorem.

## 4. Polynomial palette strict counterexample

For 3<=d<=s put t=d/s and let Delta=1-exp(-t)-rho. Since d/s-rho=d(d-1)/(s(r+d)) is positive,

    Delta/(d/s-rho)
    = exp(-t)*s*(s-1)/(d*(d-1)) * (exp(t)-1-d/(s-1)).

Use exp(t)>1+t+t^2/2+t^3/6. With u=1/s in (0,1/d] the factor after exp(-t) exceeds

    h(u)=(d-2-d*u)/(2*(d-1))
          + d^2*u*(1-u)/(6*(d-1)).

This quadratic is concave, hence its minimum on [0,1/d] is at an endpoint. Its values are (d-2)/(2(d-1))>=1/4 at zero and (d-3)/(2(d-1))+1/6>=1/6 at 1/d. Also exp(-t)>=exp(-1)>1/3, since e<3 by its series. Thus Delta/(d/s-rho)>1/18.

Take q=20L+1=10s(s-1)+1, coprime to s. Then q-r+1>19L, so Bbad/N<1/19<1/18, and the ratio formula implies R<rho+Delta=1-exp(-d/s). The total palette including D has q*d+d=d(10s(s-1)+2) colors. This proves the claimed all-parameter effective bound.

## 5. Reproduction

[Exact Python replay](../sims/polynomial_palette_agent21.py) checks the finite parameter formula and strict rational comparison with the cubic Taylor lower bound on exp(t) for all 3<=d<=s<=80 (3,081 cases), and explicitly enumerates small group-block systems to check coverage and label uniqueness. These diagnostics are not proof premises; Sections 1–4 are analytic. The earlier exact design theorem still gives exact attainment, whereas the new explicit construction gives a polynomial-size palette guarantee for strict disproof.
