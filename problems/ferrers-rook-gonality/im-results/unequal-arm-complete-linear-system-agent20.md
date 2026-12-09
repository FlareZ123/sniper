# Complete minimum linear systems for unequal long clique arms

Agent 20, 30 November 2026. Complete analytic classification for h>=1, extending and subsuming the h=1 hook-square formula. The parent and this subtask independently derived the normalized-potential reduction. No enumeration is used and no additional original-question count is claimed. The case h=0 is excluded.

## 1. Setup and complete list

Let A and B be cliques of orders a>=b>=h+3 meeting only at c. Put P=A\{c}, Q=B\{c}, and add an arbitrary graph H on h>=1 vertices. Each vertex of H has exactly one neighbor in P and exactly one in Q, and no neighbor c. There are no other edges. Write

    h_p=|N(p) intersect H|,    k_q=|N(q) intersect H|.

The accepted unique-pencil theorem gives gonality a+h-1 and the unique minimum positive-rank class

    D=(a-1)c+sum_{s in H}s.

Let J={q in Q:k_q>0}, t=|J|, Z=Q\J, and m=|Z|=b-1-t. Then 1<=t<=h and m>=2.

**Theorem.** The complete effective linear system of D consists exactly of:

    D,
    D_P=sum_{p in P}(1+h_p)p,
    D_Q=(a-b)c+sum_{q in Q}(1+k_q)q;

if a>b, also the m divisors

    R_v=(a-b-1)c+sum_{q in J}k_q q+bv,    v in Z;

and at most one further divisor, in precisely these boundary cases:

- All H vertices attach to one Q vertex (t=1), b=h+3, and a>=2h+4:

      T=(a-2h-4)c+3 sum_{v in Z}v.

- All H vertices have distinct Q attachments (t=h), b=h+3, and a>=b+2. Here Z={v_1,v_2}, and

      T=(a-b-2)c+(b-1)(v_1+v_2).

For h=1 the two descriptions coincide and contribute only one divisor. Thus

    #|D|=3+m*1_{a>b}+epsilon,

where epsilon is one exactly when either boundary case holds, and zero otherwise.

The graph induced by H affects none of this classification. The P attachment multiplicities affect D_P; the Q attachment multiplicities determine the listed Q-supported members. Every H vertex is present in precisely one member, namely D.

## 2. Nonnegative potentials and the large-arm reduction

The divisor D is c-reduced. A reduction burn from c burns every zero vertex of P and Q; each vertex of H then has two burned arm neighbors and only one chip.

For any effective E equivalent to D, write E=D-Lf and normalize f(c)=0. If max f>0, its maximum-level set avoids c and can fire legally from D, because D(v)>=Lf(v) at every vertex of that set. This contradicts c-reducedness. Therefore, with g=-f,

    E=D+Lg,    g>=0,    g(c)=0.

The normalized potential is unique. Set

    X=sum_{p in P}g(p),    Y=sum_{q in Q}g(q).

The relevant coordinates are

    E(c)=a-1-X-Y,
    E(p)=(a+h_p)g(p)-X-sum_{s adjacent to p}g(s),
    E(q)=(b+k_q)g(q)-Y-sum_{s adjacent to q}g(s).

In particular X+Y<=a-1.

If X>0, every P potential is at least one: a zero P potential would make E(p)<0. Hence X>=a-1, forcing X=a-1, Y=0, and g(p)=1 for every p. At each Q vertex, nonnegativity gives sum_{s adjacent to q}g(s)=0. Since every H vertex has a Q attachment, all H potentials vanish. Substitution gives exactly D_P.

Thus every other member has X=0. At every p the formula for E(p) now forces all adjacent H potentials to vanish, so g is zero on P and H. For an H vertex s with Q attachment q(s),

    E(s)=1-g(q(s)).

If Y=0, all potentials vanish and E=D. If Y>0, nonnegativity at every Q vertex forces g(q)>=1. At attached Q vertices the H coefficient also forces g(q)<=1. Consequently

    g(q)=1 for q in J,
    g(v)>=ceil(Y/b) for v in Z,
    Y=t+sum_{v in Z}g(v),
    Y<=min(a-1,b+k_min),

where k_min=min_{q in J}k_q.

Conversely every integer choice satisfying these conditions yields an effective equivalent divisor, with

    E(c)=a-1-Y,
    E(q)=b+k_q-Y for q in J,
    E(v)=b*g(v)-Y for v in Z,
    E=0 on P and H.

## 3. Exhausting the remaining potential totals

All Q potentials are at least one, so Y>=b-1.

If Y=b-1, every Q potential is one, giving D_Q.

If Y=b, the m unattached potentials have total m+1 and are at least one. Exactly one is two, giving R_v. These are effective precisely when a>b.

Suppose Y>b. All unattached potentials are then at least two, so

    Y>=t+2m=2b-2-t.

Together with Y<=b+k_min, this yields

    b<=t+k_min+2.

But b>=h+3, k_min<=h/t, and 1<=t<=h. Thus

    h+1<=t+k_min<=t+h/t<=h+1.

The last inequality is equivalent to (t-1)(t-h)<=0. Equality throughout forces b=h+3 and either t=1 or t=h.

If t=1, then k_min=h and m=h+1. Both bounds on Y equal 2h+3, so every unattached potential is two. The resulting divisor is

    (a-2h-4)c+3 sum_{v in Z}v,

effective exactly when a>=2h+4.

If t=h, then k_min=1 and m=2. Both bounds on Y equal b+1, again with both unattached potentials two. This gives

    (a-b-2)c+(b-1)(v_1+v_2),

effective exactly when a>=b+2.

For h=1 these are the same potential and divisor. No other Y is possible. Uniqueness of the normalized potential proves that all other listed divisors are distinct. This establishes the complete list and count.

## 4. Specialization and scope

For h=1, there is one attached Q vertex and m=b-2. The count becomes

    #|D|=3+(b-2)*1_{a>b}+1_{b=4 and a>=6}.

This includes three members when a=b, five at (a,b)=(5,4), six for b=4 and a>=6, and b+1 for a>b>=5.

The assumption h>=1 is essential for this list: an attached Q vertex bounds Y by b+k_min. With h=0 no such vertex exists, and that bound cannot be imposed. No h=0 classification is asserted here.

## Review status

The parent researcher and delegated reconstruction within Agent 20 independently derived and accepted the full classification. This supplies one persistent identity, not two. The original unequal-arm uniqueness theorem and this complete-system extension await a separate persistent reviewer.

The [two-clique addendum](two-clique-linear-system-addendum-agent20.md) completes h=0 by weak compositions and an exact binomial-sum count.
