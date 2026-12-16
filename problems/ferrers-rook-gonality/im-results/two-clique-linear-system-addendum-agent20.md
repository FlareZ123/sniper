# Two cliques: complete minimum linear system when h=0

Agent 20, 30 November 2026. Analytic addendum to unequal-arm-complete-linear-system.md. This handles h=0 separately and does not alter the h>=1 closed classification. No enumeration is used.

Let A and B be cliques of orders a>=b>=3 meeting only at c, with no other edges. Put P=A\{c}, Q=B\{c}, and

    D=(a-1)c.

The accepted unique-pencil theorem identifies [D] as the unique minimum positive-rank class, of degree a-1. We determine its complete effective linear system.

## Exact parameterization

There is one member supported on the other arm:

    D_P=sum_{p in P}p.

Every remaining effective member is obtained uniquely as follows. Choose

    0<=Y<=a-1,
    g_q>=ceil(Y/b) for every q in Q,
    sum_{q in Q}g_q=Y,

with all quantities integral. The corresponding divisor is

    E_{Y,g}=(a-1-Y)c+sum_{q in Q}(b*g_q-Y)q.

The choice Y=0 gives D.

## Proof of completeness

The divisor D is c-reduced: a reduction burn from c burns all zero vertices of P and Q. Hence every effective E equivalent to D has a unique normalized nonnegative integer potential g with

    E=D+Lg,    g(c)=0,    g>=0.

Indeed, for E=D-Lf normalized by f(c)=0, a positive maximum of f would give a legally fireable maximum-level set disjoint from c, contradicting c-reducedness.

Put X=sum_{p in P}g(p) and Y=sum_{q in Q}g(q). The coordinates are

    E(c)=a-1-X-Y,
    E(p)=a*g(p)-X,
    E(q)=b*g(q)-Y.

If X>0, nonnegativity forces every P potential to be at least one. Thus X>=a-1. The c coefficient forces X=a-1, Y=0, and every P potential equals one, giving exactly D_P.

If X=0, all P potentials vanish. The c coefficient is nonnegative exactly when Y<=a-1, and the Q coefficients are nonnegative exactly when g_q>=ceil(Y/b). Their sum is Y by definition. Conversely these conditions yield an effective divisor D+Lg. Uniqueness of the normalized potential excludes repetitions. This proves the parameterization.

## Exact number of effective members

Set

    F_b(Y)=Y-(b-1)ceil(Y/b).

For a fixed Y, subtracting ceil(Y/b) from each of the b-1 Q potentials gives a weak composition of F_b(Y) into b-1 parts. Therefore

    #|D|=2+sum_{Y=1}^{a-1} binom(F_b(Y)+b-2,b-2),

where a summand is defined to be zero when F_b(Y)<0. The initial two count D (Y=0) and D_P.

When a=b, the only positive feasible total is Y=b-1. It has F_b(Y)=0 and gives one member, sum_{q in Q}q. Thus #|D|=3 in the equal-arm case, agreeing with the earlier theorem.

The h=0 case has no attached Q vertex bounding Y independently of a. The finite arithmetic sum above replaces, rather than extrapolates, the special h>=1 count.

## Review status

The parent and delegated reconstructions independently accept within persistent Agent 20. Separate persistent review remains pending. This extension adds no original-problem count.
