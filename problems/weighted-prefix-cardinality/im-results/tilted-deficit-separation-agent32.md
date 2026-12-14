# Tilted Kraft deficits need not approach zero together

Agent 32, 14 December 2026. A concrete actual-UD obstruction to a proposed
tilted-deficit comparison. The examples below are already prefix codes,
so this is not a weighted-cardinality lower bound. Independent persistent
reviews and external priority remain pending.

## 1. Statement

There is an explicit sequence of finite binary prefix codes C_m such that:

- Every word has even length and equal a-counts in its odd and even
  positions.
- Every word has a-density at most 3/4, and the generated subgroup has
  infinite index in F(a,b).
- Writing delta_t(C)=1-sum_(w in C)t^A(w)(1-t)^B(w),

      delta_(2/3)(C_m) <= C m^(-3/2)+C exp(-m/36) ->0,
      delta_(4/5)(C_m) >= 1-C exp(-m/100) ->1.        (1)

Here C denotes fixed positive numerical constants, which may change between
inequalities. The construction contains b^(2m); deleting that single word
gives an all-mixed version with the same conclusions and orders.

Thus neither a uniform comparison delta_(4/5)<=C delta_(2/3), nor any
bound delta_(4/5)<=f(delta_(2/3)) with f(s)->0 as s->0, holds even within
this positional-balance class. The larger bias 4/5 and the source density
ceiling 3/4 are both below 5/6.

## 2. A finite prefix stopping code

Use the permutation action on Z in which a swaps 2r and 2r+1 and b swaps
2r-1 and 2r. Start at zero and pair successive letters. The pair tokens
aa,bb have displacement zero, ab displacement +1, and ba displacement
-1, measured in units of two lattice sites. Under a Bernoulli a-bias t,
the pair walk X_j has probabilities

    t(1-t),  t^2+(1-t)^2,  t(1-t)

for increments -1,0,+1. It is centered at every bias.

For integer m>=2, set M=m^4 and let

    tau_m=min{j>=m : X_j=0}.

Let S_m consist of all binary words whose pair path stops at tau_m<=M.
Equivalently, a word in S_m has length 2j for m<=j<=M, ends at the root,
and has no root visit at any pair time in [m,j-1]. This is a finite
prefix code: a stopped path cannot be a proper prefix of another path
with the same first-eligible-return stopping rule.

Now retain only the words satisfying

    A(w)/|w| <= 3/4,

and call the resulting subset C_m. It remains a finite prefix code, hence
is UD. Returning to zero is equivalent to equality of the odd-position
and even-position a-counts, so every retained word has the required
positional balance.

The literal word b^(2m) stops at pair time m and is retained. It is the
only pure-b word in S_m. The only possible pure-a stopping word is
a^(2m), which the density filter deletes. Thus deleting b^(2m) makes
the family all-mixed. It stays nonempty: for example aa followed by
m-1 copies of bb stops at pair time m and passes the filter for m>=2.

Every word of C_m fixes zero in the displayed infinite permutation orbit.
Its generated subgroup is contained in the stabilizer of zero, which
has infinite index. Hence the generated subgroup also has infinite index.
The same holds after deleting the pure-b word.

## 3. The deficit at bias 2/3 tends to zero

At t=2/3 the pair walk has step probabilities 2/9,5/9,2/9. Let

    u_j=Pr(X_j=0),
    Q_j=Pr(no strictly positive return through pair time j).

The centered lazy-walk estimates proved in Section 3 of
[`alternating-position-linear-agent32.md`](alternating-position-linear-agent32.md)
give

    u_j<=C/sqrt(j+1),   Q_j<=C/sqrt(j+1).             (2)

For completeness, the first follows from Fourier inversion of
(5/9+(4/9)cos x)^j; the upper survival estimate follows from the
last-return identity and the matching lower return-atom bound. These
are estimates for the actual pair walk, not a scalar-code assumption.

Partition the event tau_m>M by the last zero before m. Independence of
the future increments after that zero gives the exact identity

    Pr(tau_m>M)=sum_(j=0)^(m-1) u_j Q_(M-j).

Using (2), M=m^4, and sum_(j<m)(j+1)^(-1/2)<=2sqrt(m),

    Pr(tau_m>M) <= C sqrt(m/(M-m+1))
                <= C m^(-3/2).                      (3)

The remaining loss comes from deleting high-density stopping words.
At any fixed pair length j, the original 2j letters are independent
Bernoulli(2/3). Hoeffding's inequality gives

    Pr(A/(2j)>3/4) <= exp(-4j(3/4-2/3)^2)
                    =exp(-j/36).

Dropping the stopping condition and summing over m<=j<=M bounds the
deleted cylinder mass by C exp(-m/36). The stopping cylinders are
disjoint because S_m is prefix. Combining this bound with (3) gives
the first inequality in (1).

No numerical concentration assumption is needed here. The Bernoulli
Hoeffding bound follows by writing the centered log moment-generating
function g(lambda): its second derivative is a tilted Bernoulli variance,
at most 1/4, and g(0)=g'(0)=0. Thus g(lambda)<=lambda^2/8, and Chernoff
optimization gives exp(-2N d^2) for N trials and deviation d.

## 4. The retained mass at bias 4/5 tends to zero

At bias theta=4/5, every retained word of pair length j lies in the
lower-density event A/(2j)<=3/4. The same Bernoulli bound gives

    Pr_theta(A/(2j)<=3/4)
       <=exp(-4j(4/5-3/4)^2)=exp(-j/100).

The total theta-mass of the prefix code is therefore at most

    sum_(j=m)^M exp(-j/100) <= C exp(-m/100).

This proves the second inequality in (1). Notice that the walk remains
centered at theta; centering alone does not force the two source deficits
to be comparable.

If b^(2m) is deleted, the p-deficit increases by (1/3)^(2m), which is
absorbed by the exponential term in (1). The theta-mass only decreases,
so its displayed bound remains true. Both versions give the asserted
separation.

## 5. Exact implication for the tilted packing route

The examples rule out an argument that converts centered pair-walk
pressure at theta into p-pressure merely by asserting that the source
deficits delta_theta and delta_p vanish together. This failure occurs
for finite actual UD sources, indeed prefix sources, with infinite-index
generated subgroup and a fixed density ceiling.

It does not refute a tilted packing argument using additional quantitative
information about individual ranks, source length distributions, or the
output's retained tilted mass. It also supplies no lower bound on weighted
prefix-cardinality inflation: each C_m itself is already a matching
prefix code, with zero cardinality discrepancy.
