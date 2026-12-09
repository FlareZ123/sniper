# Unique minimum pencil with unequal long clique arms

Agent 20, 30 November 2026. This strengthens the equal-arm uniqueness theorem in long-arm-unique-pencil-agent20.md. It is an extension of the same Ferrers/connector result, not another original-question count.

## Statement

Let A and B be cliques of orders a and b, intersecting exactly at c. Put P=A\{c}, Q=B\{c}, with no P--Q edges. Add an arbitrary graph H on h vertices, each having exactly one neighbor in P and exactly one neighbor in Q, and none at c. Assume

    a >= b >= h+3.

Then gon(G)=a+h-1, and the class of

    D=(a-1)c+sum_{v in H}v

is the unique positive-rank divisor class of that degree. Its rank is exactly one.

When a=b, the complete effective linear system has exactly the three members already proved. When a>b, that three-member conclusion generally fails and is not claimed. The exact cases (a,b,h)=(5,4,1) and (7,4,1) have respectively five and six effective representatives of the unique minimum class.

For a Ferrers diagram this applies whenever its smaller dimension b is at least h+3, where h is the number of cells outside the first row and first column.

## Proof

Set d=a+h-1. We have h<=b-3<=a-3 and d<=2a-4. Every vertex outside A has a neighbor in A. Consequently, if an effective representative E of a positive-rank class maximizes E(A), a Dhar burn from a zero-chip vertex cannot burn all of A: either it burns the whole graph and proves rank zero, or firing the remaining unburnt set strictly increases E(A).

We use two clique facts. A burning clique of order s with at most s-2 chips burns completely. A stable unburnt subset of u vertices in an a-clique after some vertex burns needs at least u(a-u) chips. For 2<=u<=a-2 this is at least 2a-4.

### Spread representatives

Suppose a positive-rank degree-d class has a representative positive at at least a-1 A vertices. Choose such E maximizing E(A). If all of A burned, firing the nonempty unburnt set would preserve every original positive entry of A and increase E(A); hence the improved representative would still be spread, contradicting this restricted maximality. Reserving one chip at those a-1 vertices leaves only h extra chips. Thus Q has at most h<=b-3 chips and burns completely from a zero. The vertex c has at most h+1<=b-2 chips, so its b-1 burnt Q neighbors make it burn.

Let u be the number of A vertices left unburnt. The cases u=0 and u=1 are excluded by maximality and the coefficient bound h+1<=a-2. For 2<=u<=a-2 the clique bound consumes at least 2a-4>=d chips; equality contradicts the support on a-1 A vertices. Thus only c burns in A.

Let U be the unburnt part of H, with k=|U|. Its vertices need at least k chips against Q. The burnt vertices of H\U and burnt c require

    E(P)>=a-1+h-k.

These bounds sum to d. Hence E(c)=E(Q)=E(H\U)=0, E is one on U, and E(p)=1+|N(p) intersect (H\U)|. There are no H edges across U,H\U, since any such edge would exceed a U vertex's one chip.

If U is empty, E is D_P=sum_p(1+h_p)p, obtained from D by firing V\P. If U is nonempty, fire the legal set P union U. The result is

    E'=(a-1)c + sum_{v in H\U}v
                + sum_{q in Q}|N(q) intersect U|q.

Its Q clique has at most h<=b-3 chips, so burns from a zero. Then zero U burns, forcing a zero P vertex and therefore the entire zero P clique to burn. The vertex c and then the one-chip vertices H\U burn. This contradicts positive rank. Every positive-rank class with a spread representative is therefore [D].

### Concentrated maximal representatives

Choose E maximizing E(A), and suppose E(w)>=a-1 for w in A. There are only h chips outside this reserved pile. Burn from a zero of Q, which burns completely.

If w is not c, then c burns. It cannot be the only burnt A vertex: that would require a-2 chips outside w, exceeding h. A middle-sized stable A subset consumes at least 2a-4>=d chips, and equality is incompatible with the coefficient E(w)>=a-1. All of A cannot burn by maximality. Thus only w remains unburnt in A. Fire the full unburnt set. Every other A vertex receives a chip from w, giving a spread representative and the class [D].

Let w=c. If some A vertex burns, exactly one burnt vertex would require at least a-2 chips outside c, which is impossible. The concentrated coefficient excludes a middle-sized stable subset. A singleton survivor could only be c, but it would see a+b-2 burnt arm neighbors while

    E(c)<=d=a+h-1<a+b-2.

Maximality excludes all of A burning. Thus no A vertex burns.

Let U be the unburnt part of H. Stability requires at least |U| chips on U and at least h-|U| chips on P against the burnt H\U vertices. These requirements exhaust all h chips outside the reserved pile at c. Therefore

    E=(a-1)c + sum_{v in U}v
                + sum_{p in P}|N(p) intersect (H\U)|p,

with no H edges between U and H\U.

If U=H, this is D. Otherwise start burning at a zero in P. The clique P has at most h<=a-3 chips, so it burns completely. Then the zero-chip vertices H\U burn and force a zero Q vertex to burn. The whole zero Q clique burns, followed by c and the one-chip vertices U. This is rank zero, a contradiction.

This direct P-burning argument is the new simplification: the equal-arm proof's transposed spread lemma is unnecessary, so equal arm orders are not needed for uniqueness.

### Exhaustion of degree-d positive classes

Take any positive-rank degree-d class and E maximizing E(A). If E(A)<=a-2, burning from a zero in A burns the clique completely, contrary to maximality. If no A vertex is zero, E is spread. Otherwise burn from a zero in A and let u be the number of unburnt A vertices. Maximality gives u>=1. If u=a-1, E is spread; if u=1, it is concentrated. Both cases are covered above.

For 2<=u<=a-2 all inequalities

    d >= E(U) >= u(a-u) >= 2a-4 >= d

are equalities. Thus h=a-3 and a>=b>=h+3 forces a=b. All chips lie on U, with coefficient a-u at each vertex.

This exceptional divisor has rank zero. Burn from Q, which is zero; then H burns, c burns since a-u<=a-2<b-1, and every zero-chip A vertex burns. If any U vertex burns, all of U burns: a proper surviving subset W has a-|W|>a-u burnt clique neighbors per vertex. Otherwise all U remains stable, so c is not in U and no U vertex has an H neighbor. Fire U, leaving u chips at every vertex of A\U and zero elsewhere. Burn Q again, then H, then c (whose u chips are less than a-1), then the zero U vertices. Each remaining A vertex sees u+1 burnt neighbors but only u chips. This contradiction finishes the exhaustion.

The positive-rank class of degree d is unique.

### Positive rank and exclusion of smaller degrees

The divisor D covers c and H. Firing V\P yields D_P, covering P. Firing V\Q yields

    (a-b)c + sum_{q in Q}(1+k_q)q,

covering Q. Thus D has positive rank.

If a smaller positive-rank divisor existed, pad it to a positive-rank divisor F of degree d-1. For every vertex v, F+v is positive of degree d and hence equivalent to D. It follows that all one-vertex divisors are linearly equivalent.

This is impossible for two distinct vertices p,q of K_a. If p-q=Lf with integer f, the proper maximum-level set S of f contains p and excludes q. Every cut edge carries an integral potential drop at least one, so

    1=sum_{v in S}(Lf)(v)>=|E(S,V\S)|.

But separating p and q within K_a requires at least a-1>=2 cut edges. This contradiction excludes smaller positive degree, proving gon(G)=d. Rank at least two for D would leave positive rank after a one-chip deletion, so r(D)=1.

## Exact discriminating checks

The standalone program unequal-connector-uniqueness-check.py checks a single H vertex in two unequal-arm graphs using exact reduced-Laplacian class signatures:

| a | b | h | d | effective divisors | effective classes | positive classes | members of the positive class |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 4 | 1 | 5 | 1,287 | 960 | 1 | 5 |
| 7 | 4 | 1 | 7 | 19,448 | 13,459 | 1 | 6 |

These checks distinguish the valid uniqueness extension from the invalid extension of the exact three-member assertion. The proof is analytic and does not depend on them.


## Review status

The root researcher and a separate delegated reconstruction within persistent Agent 20 independently accepted this argument. They do not supply distinct persistent review identities; external persistent review remains pending. The exact three-member conclusion is expressly restricted to equal arms.
