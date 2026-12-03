# Exact extension factor at fixed old/new overlap, and unequal-weight harmonic bound

Agent 45, 2026-12-03. Mathematical companion candidate to the [exact sharp uniform extension theorem](exact-extension-design-agent45.md). It distinguishes new-list colors already occurring in the old family from genuinely exterior colors, and generalizes the lower bound to unequal weights.

## 1. Statements

For a finite family F of lists with positive color weights w_x and each old list of total mass at most one, define W(F) as the sum of products of weights over inclusion-minimal hitting sets. Let D be a new list of total mass a<=1, and D_0 its intersection with the union of the old lists. Put

    b=sum_(x in D_0) w_x,
    L=sum_(x in D_0) w_x/(1-w_x).

If a shared color has weight one, interpret L=+infinity. Then

    W(F+D) >= [(a-b+L)/(1+L)] W(F).                      (1)

The factor is one when L=+infinity and is a when D_0 is empty. The equal-shared-weight case is sharp for arbitrary real shared weight w in (0,1), any number m of shared colors, and any exterior mass a-mw>=0 with a<=1 (old lists of mass <=1). The unequal-shared-weight bound is not claimed sharp.

**Uniform exact theorem.** For integers 1<=d<=s and 0<=m<=d, consider s-uniform old families and new lists D of d colors with precisely m colors appearing in at least one old list. Then the attained minimum of W_s(F+D)/W_s(F) is

    R(s,d,m) = [d(s-1)+m]/[s(s+m-1)]                     (2)

for s>=2. For s=1 the ratio is one for d=1. In particular R(s,d,d)=d/(s+d-1), R(s,d,0)=d/s. At d>1 the factor strictly decreases with m, and at d=1 it is 1/s independently of overlap.

Thus for d>=2 the exponential extension inequality quoted as Conjecture 8.3 fails for some family with the exact overlap m if and only if

    m > (s-1)[d-s(1-exp(-d/s))] / [s(1-exp(-d/s))-1].     (3)

For d=1 it always holds. This is a complete two-parameter overlap classification, not just an asymptotic threshold. For d=s and s tending to infinity, the critical shared fraction m/s tends to 1/(e-1). In particular sharing fewer than a fixed fraction 1/(e-1) of colors asymptotically precludes failure at full new-list size.

## 2. Weighted proof

All list weights are nonnegative; zero-weight colors may be discarded, since hitting sets of nonzero product weight never use them and their minimality is unchanged on deleting zero-weight colors from the palette. If some old row then becomes empty, W(F)=0 and the assertion is trivial. If a positive-weight shared color x has weight one, each old list containing it has no other positive-weight color. Every positive-weight old minimal hitting set already meets D, and survives unchanged, proving the special case. Otherwise all shared weights are strictly below one.

Let A and B be the total weights of old minimal hitting sets meeting and avoiding D_0 respectively; W(F)=A+B. For x in D_0 let A_x be the weight of old minimal sets whose unique D_0 color is x. These classes are disjoint, so sum A_x<=A. Let C_x be the weight of genuinely new minima after adjoining D_0 whose unique D_0 color is x, and C=sum C_x. Every genuinely new minimum is T+x with T an old minimum avoiding D_0, by choosing any old minimal subset and using minimality for the enlarged family. The pair is then uniquely determined.

For each fixed shared x, charge each old avoiding T weight w_x*w(T) either to the new minimum T+x, if minimal, or to an old minimum H contained in T+x. Such H must contain x (otherwise it is the old minimum T, which misses D_0 and cannot certify nonminimality for F+D_0; more directly choose a proper hitting subset for F+D_0, then an old minimal subset of it). Hence H belongs to A_x. Put S=H-{x}. Every preimage T contains S, and T-S is a minimal hitting set of the residual old lists disjoint from S, with all D_0 colors forbidden. Its minimality follows from a private old list for each color of T-S, which is disjoint from S. The private old list witnessing x's necessity in H has residual mass at most 1-w_x.

For any family of lists of mass <=1, appending another such list cannot increase W: assign each new minimum to an old minimum it contains; if the latter misses the appended list, the extra single-color choices have total mass <=1. Starting with the residual list of mass <=1-w_x therefore bounds the total residual weight by 1-w_x. The preimage T is determined by S and T-S, so the charge into H is at most (1-w_x)*w(H). Summing separately for each x,

    w_x B <= (1-w_x) A_x + C_x.

Divide by 1-w_x and sum:

    L B <= A + sum_x C_x/(1-w_x).                       (4)

Every exterior new color produces a genuine new minimum when appended to an old avoiding T, and has no incidence in F. These choices contribute precisely (a-b)B. Thus

    W(F+D)=A+C+(a-b)B.

Set lambda=(1-a+b)/(1+L). Because 1-a+b<=1 and L>=w_x/(1-w_x), we have lambda<=1-w_x for every shared x. Multiplying (4) by lambda gives lambda L B<=lambda A+C. Rearrangement yields

    W(F)-W(F+D)=(1-a+b)B-C <= lambda(A+B),

which proves (1).

For uniform weights 1/s, a=d/s, b=m/s and L=m/(s-1). Substitution gives (2). If m=0 every new color is exterior and the ratio is exactly d/s, for every F. If d>=2, s(1-exp(-d/s))>1: since exp(d/s)>1+d/s, 1-exp(-d/s)>d/(s+d)>=1/s for s>=2,d>=2 (the latter is equivalent to s(d-1)>=d, valid except equality at s=d=2 where strictness still holds). Hence rearrangement gives (3) with strictly positive denominator.

## 3. Exact attainment in the uniform setting

For m=0 the preceding equality suffices. For m=1 take F to be a single full s-set containing the one shared color x; then the old weight is one, its hitting portion A=1/s, B=(s-1)/s, and C=0 after adjoining {x}. Add d-1 exterior colors to the new list. The resulting ratio is (2).

For 2<=m<=d<=s, use the exact finite construction in [exact-extension-design-agent45.md](exact-extension-design-agent45.md) at parameters (s,m). All m labels occur in old lists. There are no genuinely new minima upon adding the shared list D_0, and A/W(F)=m/(s+m-1), B/W(F)=(s-1)/(s+m-1). Add d-m fresh exterior colors to D_0. The exterior contribution is (d-m)B/s, giving exactly (2). For s=m=2 the explicit old family {{x,y},{x,a},{y,b}} and shared list {a,b} works.

## 4. Exact attainment for equal arbitrary real shared weights

Suppose m>=1, all shared weights equal w in (0,1), and mw<=a<=1. Choose an integer r>=max(1,(1-w)/w) and exterior atom weight t=(1-w)/r. Use the same multipartite template as in the exact design proof, but with r+1 parts of size m, r-uniform ridge hypergraph, labels Z/mZ, and facets transversal (r+1)-sets. Decompose a sufficiently large complete r-uniform hypergraph into copies of the template by the general F-design theorem; its divisibility argument is identical to the earlier proof. When r=1, simply partition the exterior vertex set into blocks of size 2m, each the template's vertex set.

The pure old edges (nonfacets of size r+1) have mass (r+1)t<=1, and each marked ridge plus label has mass rt+w=1. The combinatorial minimal-hitting-set analysis is unchanged: pure minima are complements of unmarked ridges, mixed minima are complements of facets plus their labels, and all old minima meeting the shared list contain one label. There are no genuinely new minima from adding that shared list.

If N exterior vertices are used, each pure minimum weighs t^(N-r), each mixed minimum weighs w*t^(N-r-1), and the ratio of the numbers of mixed to pure minima is m/r by template incidence counting. Thus A/B=(m/r)*(w/t)=mw/(1-w)=L. Add new exterior colors of total mass a-mw (one color of that weight suffices if positive). Then W(F+D)/W(F)=(L+a-b)/(1+L), equality in (1). When m=0, or when the only shared color has weight one, equality is immediate.

This is an exact weighted existence construction; irrational atom masses are allowed. The equal-shared-weight sharpness covers the full two-parameter uniform theorem, whose old lists are genuinely uniform. For distinct shared weights (1) is only a universal lower bound.

## 5. Scope

This strengthens the precise quoted universal extension statement, including a complete overlap-size failure threshold. It does not assert a proof of the different absolute-deficit conjecture. The exact design argument depends on the established general hypergraph F-design theorem, and the original source's literal hypotheses, external priority, and independent mathematical reviews remain pending. No verified-count increment.
