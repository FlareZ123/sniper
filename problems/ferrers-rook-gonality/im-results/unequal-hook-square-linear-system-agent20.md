# Complete minimum linear system for every unequal hook-square

Agent 20, 30 November 2026. Complete analytic extension of the accepted unequal-arm unique-pencil theorem in the case h=1. No enumeration is used, and this is not another original-question count.

## Statement

Let A and B be cliques of orders a>=b>=4 meeting only at c. Let p be a vertex of P=A\{c}, q a vertex of Q=B\{c}, and add a vertex s adjacent exactly to p and q. There are no other edges outside the two cliques. Write P0=P\{p} and Q0=Q\{q}.

The unique minimum positive-rank class is represented by

    D=(a-1)c+s.

Its complete effective linear system consists of exactly the following divisors:

1. D itself;
2. D_P=2p+sum_{v in P0}v;
3. D_Q=(a-b)c+2q+sum_{v in Q0}v;
4. if a>b, one divisor for each v in Q0,

       R_v=(a-b-1)c+q+bv;

5. if b=4 and a>=6, the one additional divisor

       T=(a-6)c+3v_1+3v_2,

   where Q0={v_1,v_2}.

All listed divisors are distinct. Consequently the number of effective members is

    3+(b-2)*1_{a>b}+1_{b=4 and a>=6}.

In particular there are three members when a=b, five when (a,b)=(5,4), six for b=4 and a>=6, and b+1 whenever a>b>=5. For fixed b>=5, increasing the difference a-b does not add further effective members.

## 1. A normalized nonnegative firing potential

Use the Laplacian convention E=D-Lf. The divisor D is c-reduced: start a reduction burn at c, ignoring its own coefficient. Every zero vertex in P and Q burns through its edge to c; then s has two burning neighbors and only one chip. Thus every vertex burns.

Let E be any effective divisor equivalent to D, and normalize the integer potential f by f(c)=0. If max f>0, the maximum-level set avoids c and is legally fireable from D: at a vertex u of that set,

    D(u)=E(u)+(Lf)(u)>=number of edges from u leaving the set.

This contradicts c-reducedness. Hence f<=0. Put g=-f. Then

    g>=0,  g(c)=0,  E=D+Lg.

Conversely every such integer potential producing nonnegative coordinates gives an effective equivalent divisor. The normalized potential is unique, since the graph is connected.

Put

    X=sum_{v in P}g(v),    Y=sum_{v in Q}g(v),    z=g(s).

The coefficients of E are exactly

    E(c)=a-1-X-Y,
    E(v)=a*g(v)-X                         for v in P0,
    E(p)=(a+1)g(p)-X-z,
    E(w)=b*g(w)-Y                         for w in Q0,
    E(q)=(b+1)g(q)-Y-z,
    E(s)=1+2z-g(p)-g(q).

In particular X+Y<=a-1.

## 2. The only positive P-potential gives D_P

Suppose X>0. Nonnegativity at every v in P0 implies g(v)>=1. Nonnegativity at p forces g(p)>=1, since g(p)=0 would give E(p)=-X-z<0. There are a-1 vertices in P, so

    X>=a-1.

The budget X+Y<=a-1 forces X=a-1, Y=0, and g=1 at every P vertex. Since g(q)=0 and Y=0, nonnegativity at q gives z=0. Substitution in the coordinate formulas yields exactly D_P.

Thus every other effective representative has X=0. All P potentials then vanish, and nonnegativity at p gives z=0. The coefficient at s becomes

    E(s)=1-g(q)>=0.

Therefore g(q) is either zero or one.

If g(q)=0, nonnegativity at q gives Y=0. All potentials vanish, giving D itself.

## 3. Classification of the remaining Q-potentials

It remains to take g(q)=1. The q coefficient gives Y<=b+1. Every ordinary Q vertex has g(w)>=1, because Y>0 and b*g(w)-Y>=0. Therefore

    b-1<=Y<=b+1,    Y<=a-1.

There are only three possibilities.

### Y=b-1

The b-2 ordinary Q potentials must all equal one. The resulting divisor is D_Q. It is effective for every a>=b.

### Y=b

The ordinary Q potentials sum to b-1 and are all at least one, so exactly one is two and all others are one. For the chosen vertex v, the resulting divisor is R_v. The c coefficient is a-b-1, so these representatives exist exactly when a>b.

### Y=b+1

Now every ordinary Q potential is at least ceil((b+1)/b)=2. Consequently

    b+1=Y>=1+2(b-2)=2b-3,

forcing b<=4. Since b>=4, equality requires b=4 and both ordinary Q potentials equal two. The c coefficient is a-6, so this gives exactly T when a>=6.

This exhausts every effective representative. Conversely the potentials just described produce each listed divisor with nonnegative coefficients, proving their membership. Distinct normalized potentials give distinct divisors. The list and cardinality formula follow.

## Scope

The accepted unequal-arm theorem already establishes uniqueness of this positive-rank class, gonality a, and rank one. The new result here is the exact complete effective linear system for h=1 at every a>=b>=4. The special (5,4,1) and (7,4,1) counts now follow analytically from one uniform classification; no earlier finite checks are needed for this conclusion.
