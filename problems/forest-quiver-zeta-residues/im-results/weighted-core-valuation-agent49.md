# Weighted sink-core contraction and noncancellation for multi-source trees

Agent 49, 6 December 2026; issue #4081 (distinct p-adic valuation lane).
**Author-level partial theorem, not an internally verified original.** Conditional on
[A75's rank-one boundary residue equivalence](boundary-residue-rank-one-agent75.md)
(blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and
[pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8),
these results strengthen Lee–Maglione–Voll Conjecture 5.3, arXiv:2612.05568v1, §5 p.23
(literal first positive simple pole at s=1/m for every cDVR, tree order m, rank n>=2).
The indexed primary text and exact problem statement agree with the A75 dossier.
No assertion of the general all-q conjecture or complete original increment.

New results: (i) exact contraction expansion for all weighted oriented trees,
with p-adic leading-coefficient and balanced-root criteria; (ii) an infinite
multi-source family with one central sink and arbitrary private sinks in rank
n>=3, under explicit mass/characteristic conditions; (iii) rank-two exact
signed initial coefficient for arbitrarily many sources with one private sink
each; (iv) **all prime-power q, all ranks n>=2, all positive integer masses on
the five-vertex double-Y sink core**, hence arbitrary incoming-tree
attachments to that core. These are analytic theorems, not finite scans.

We use the weighted pruning of [Critic](sink-core-noncancellation-critic.md)
(fbaa5485dac246e0f4481d13ebb44690f4f7b18c) and the connected-ideal,
Euler-characteristic empty-negative-family formula of
[A32](cyclotomic-face-and-sink-core-agent32.md)
(150ba29a56cdeda1769648531c10994cb418d179). The new contraction
formula extends the latter to every negative family, rather than only its
no-negative-ideal contribution. The root-unit and outward-star cases of
A32/Critic are not claimed again. External priority for these supplements
and independent review are pending.

## 1. Notation and exact contraction formula

Let T be a nonempty finite directed tree, arrows upward; w_v positive integer
masses, m=sum w_v, r=n-1>=1, d_v=1-outdeg(v). Write x=q^(1/m), t=x^(-1),
z_v=x^(-w_v-mr d_v), Z=prod z_v=x^(-mn). Define G_T to be the rational
generating function of nonnegative order-reversing integer labels and
H=(1-Z)G_T. Removing a nonsink leaf of mass w transfers that mass to its
unique out-neighbor and multiplies H by (1-x^(-w))^(-1), a nonzero factor:
sum its label from the neighbor label to infinity before rational
specialization. Thus the results on weighted cores imply results for the
original unweighted posets. Every positive integer weighting is itself
realizable by incoming leaves.

For each edge e=u->v, let S_e (resp. T_e) be its tail-side (resp. head-side)
component, s_e=w(S_e). For a proper nonempty order ideal I put
E_I=w(I)+mr(1-c(T minus I)), where c counts undirected components.
This follows by counting edges (every edge except the edges internal to
the complement is counted once in sum_{v in I} outdeg(v)).
No E_I is zero. For connected I the complement components are precisely
the head-side subtrees of its outgoing boundary edges. If there is one,
I=S_e and E_I=s_e>0. Otherwise put k=c(T minus I)>=2 and
alpha_I=-E_I=m(r(k-1)-1)+w(T minus I)>=m(n-2)+2.

A compatible family of connected ideals means that every two are nested
or disjoint. The connected components of all nonempty level ideals of a
label yield a unique such family with positive multiplicities (merge
repetitions of a component). Conversely the sum of those indicators
with their multiplicities recovers the family as connected components
of levels: disjoint ideals cannot be adjacent in a tree, because the
head of an edge in one ideal forces the tail into that same ideal.
Nested component levels therefore cannot interleave. Summing geometric
multiplicities and removing the full-ideal factor gives exactly
H=sum_F prod_{I in F} 1/(x^(E_I)-1),
where F ranges over compatible families of proper connected ideals.
One first proves the generating identity in independent variables
in a convergence region and then specializes rationally.

For a compatible family N of **negative** connected ideals, set
A(N)={e: S_e is compatible with every I in N}. For any subset A of the
edges, put B_A(v)=sum_{e in A, v in T_e} s_e and k_A(v)=# such e.
The positive-only sum over compatible cuts from A is

    H_A(x) = sum_v d_v (-1)^k_A(v) x^B_A(v)
                    / prod_{e in A, v in T_e}(1-x^s_e).       (1)

Proof: two cuts S_e,S_f are compatible iff T_e and T_f intersect; on
a tree two distinct cuts have at least one of their four intersections
empty, and S_e union S_f=T with intersecting S_e,S_f is exactly the
incompatible case. Head-side subtrees satisfy the Helly property.
For a selected subset P of A, the Euler characteristic of the
intersection of its head-side subtrees is 1 iff the cuts are compatible,
0 otherwise; the empty intersection convention is T. Count vertices
minus edges, weighting P by prod_{e in P} f_e, f_e=1/(x^s_e-1).
The vertex contribution is prod_{e in A, v in T_e}(1+f_e). The
contribution for an undirected edge is the same as for its tail
(both endpoints have the same head-side membership except that of
this edge, and its tail is not in its head side). This yields (1),
since 1+f_e=-x^s_e/(1-x^s_e).
Equivalently contract all edges not in A, adding masses on each block:
the factors in (1) are constant within a block and the sum of d_v
there is 1-outdegree of that block. This holds since the block is
connected, hence its internal edges number one less than its vertices.

Grouping by N gives the exact formula

    H(x) = sum_N H_{A(N)}(x) prod_{I in N} x^alpha_I/(1-x^alpha_I). (2)

Every summand is an integral power series at x=0, including in the
p-adic completion when x=p^(f/m), p prime, f>=1. All negative-family
terms have initial degree at least m(n-2)+2. Equation (2) also gives
a low-degree truncation algorithm using only the negative ideals of
small alpha and the contracted tree, rather than all chains of ideals.

For A=all edges, write B_v=B_A(v) and k_v=k_A(v). Along u->v one
has B_v=B_u+s_e. Thus b=min B_v is attained only at sources.
If b<m(n-2)+2, the coefficient at degree b in H is precisely
C=sum_{v:B_v=b} d_v (-1)^k_v, and there are no smaller-degree terms.
This conclusion is valid even if C=0 (no assertion that b is then
the first nonzero degree).

## 2. Residue-class criterion and balanced outward core

Write g=gcd(m,f), D=m/g, a=f/g. In a p-adic embedding x^D=p^a,
v_p(x)=a/D. The D powers 1,x,...,x^(D-1) are linearly independent
over Q_p: nonzero coefficients have integral valuation and the
fractional parts aj/D are distinct. Hence grouping a convergent
integral Laurent series by degree modulo D gives necessary vanishing
of each of its grouped rational p-adic coefficients if H=0.
In particular, if its least degree is j with nonzero coefficient C
and v_p(C)<a, the class of j is nonzero (all later terms in that
class have extra valuation at least a after factoring x^j).
This applies to the C above, and improves the p-unit initial test.
It also applies to a normalized series after multiplying by any
nonzero monomial and factors 1-x^k.

Suppose the sink core is oriented away from a unique source rho of
outdegree h>=2. Write v=v_p(h-1), and M=max mass of a root branch,
not including rho. The conjectured pole exists if v<a, or if

    f(n-2)>=v  and  (a+v)M<a m.                                (3)

Proof: in (1) with all edges the root term is exactly 1-h. Each
other vertex contributes monomials of degree J=m A0-B0, where A0
is the total positive multiplicity of the cuts on its root path,
B0 is the sum of those multiplicities times the corresponding
head-side masses. All such head-side masses are positive and <=M,
so 0<B0<=M A0, and J>0. If J is divisible by D, then so is B0,
hence B0>=D. If also fJ<=mv, then
f(m-M)D <= f(m-M)B0 <= f M J <= M m v,
contradicting (3) since fD=ma. Thus all positive degrees in the
root's residue class contribute with valuation strictly >v; the
same is true for negative-family terms by the lower bound on
alpha. The residue class of degree 0 cannot vanish. If v<a the
general initial criterion alone suffices. This proves an additional
balanced-branch family, including cases with p dividing h-1.

## 3. Central-sink multi-source cores, n>=3

The core has a central sink c, k>=2 sources a_i each pointing
to c and to h_i>=1 private sinks b_ij. Use a_i,b_ij,c also for
their positive masses. Write A_i=a_i+sum_j b_ij, S=sum_i A_i=m-c,
D0=prod_i(1-x^A_i), h=sum_i h_i. All ranks n>=3 are settled
under either condition:

* The sum of h_i over arms of largest A_i is nonzero modulo p^a
  (equivalently its p-adic valuation is <a).
* All A_i<=m/2, and sum_{i:A_i>=D} h_i < p^a, where D=m/g.

In particular for one private sink per source, all prime q are
settled in ranks n>=3, and more generally all q for which the
number of arms of mass >=D is <p^a. The latter condition is
automatic when g<=p^a (since sum A_i<m=gD).
A unique arm of mass >m/2 has initial coefficient 1 in the
one-private-sink case and hence needs no additional condition.

Proof: the cuts to the central sink have s_e=A_i; the private
cuts have s_e=m-b_ij. For the empty negative family, normalize
(1) by (-1)^k D0 x^(-S), obtaining exactly

    R0 = sum_i h_i x^(-A_i) -(h-1)
         + sum_{i,j} x^(m-b_ij-A_i) (1-x^A_i)/(1-x^(m-b_ij)). (4)

Indeed the central sink gives 1; source i gives
h_i x^(-A_i)(1-x^A_i); its private sinks have the same path
factors with the additional private-cut shift. For n>=3 all
negative-family terms in the normalization of (2) have degree
strictly >0 because alpha>=m+2>S. Every private-sink correction
has degree strictly larger than -A_i. Thus the initial coefficient
of the full normalized series at -max A_i is sum h_i on the
maximal arms. Section 2 proves the first assertion.

If all A_i<=m/2, the private-sink exponents m-b_ij-A_i are
strictly positive since b_ij<A_i. Thus the normalized expression
is P0+an error of strictly positive p-adic valuation, where
P0=sum_i h_i x^(-A_i)-(h-1).
Group its powers by A_i modulo D. If any heavy arm A_i>=D exists,
write A_i=l_i D+j_i, 0<=j_i<D. In at least one residue class the
positive rational contribution from the heavy arms to the
coefficient of x^(-j_i) is strictly between 0 and 1, since its
sum is bounded by p^(-a) sum_{heavy} h_i <1. All remaining
contributions to that coefficient are integers. Its denominator
is a power of p and it is not an integer, hence it has negative
p-adic valuation. Distinct basis powers have distinct fractional
valuation parts, so the minimum valuation of P0 is <=0.
If there are no heavy arms, the exponents satisfy 0<A_i<D.
Either one positive coefficient is a p-unit, giving a negative
valuation, or all are divisible by p and h is divisible by p,
making -(h-1) a unit. In every case v_p(P0)<=0, so positive
valuation errors cannot cancel it. For one private leaf per
source, f=1 gives D=m and no heavy arm; the case of an arm
>m/2 is covered by the first criterion. The same argument applies
when g<=p^a because there are <g heavy arms.

## 4. Rank two: exact initial coefficient, one private sink per source

Keep the central-sink form, now h_i=1, n=2; write b_i for its
private mass. Define
M0=max(max_i A_i, max_{i<j}(a_i+a_j)) and
C0=#{i:A_i=M0}-#{{i,j}:i<j, a_i+a_j=M0}.
If C0!=0 and v_p(C0)<a, then the pole is genuine at every such
q. In particular any unique extremal arm or unique extremal
source pair suffices, without a restriction on rank-two
characteristic or total mass.

Proof: noncentral negative connected ideals are precisely
the singleton sources {a_i}; these are compatible with every
ideal, and each factors out by (1-x^(m-a_i))^(-1). Remove
these unit factors. Every remaining negative connected ideal
contains c, all sources, and all private sinks except a missing
subset U of size >=2. Its alpha equals
m(|U|-2)+sum_{i in U} b_i. Such ideals are compatible iff their
missing subsets are nested. A family containing any |U|>=3
has total alpha>m>S, and after the normalization of (4)
contributes only strictly positive degrees. Thus only the
empty family and singleton negative families with U={i,j}
can affect the initial negative degree.

For U={i,j}, the allowed positive cuts are central cuts with
index outside U, and private cuts with index in U. Contracting
the other edges leaves a central block of outdegree 2, the
other arm blocks of outdegree 1, and the two private sinks.
The central block term of (1), multiplied by the U factor
and the normalization (-1)^k D0 x^(-S), is exactly

    -x^(-(a_i+a_j)) (1-x^A_i)(1-x^A_j)/(1-x^(b_i+b_j)).        (5)

The two private-sink terms have additionally the positive shifts
m-b_i or m-b_j. All denominators in (4),(5) have constant 1 and
positive-degree remaining terms. Thus the coefficient at -M0
is C0 and there are no smaller terms. Section 2 proves the
criterion. If C0=0 the next coefficient requires analysis; this
theorem makes no claim in that case.

## 5. Complete weighted double-Y theorem (two sources, one private sink each)

For k=2, all positive masses, all prime powers q=p^f, all n>=2,
H is nonzero, including when the preceding criteria fail.
Use a,b for source masses, d,e for private masses, c for central
mass; m=a+b+c+d+e, t=q^(-1/m), U=t^(a+d), V=t^(b+e),
D1=q^(1-n)t^d, E1=q^(1-n)t^e, Z=q^(-n).
The source variables are U/D1 and V/E1, private variables D1,E1,
and central variable Z/(UV). Conditioning on central label C,
each source label runs from C to infinity, and the corresponding
private label from 0 to that source label. Summing first the
private labels and then the sources gives the exact rational identity
(all sums first in independent variables):

    H=(1-Z)/((1-D1)(1-E1)) *
       [1/((1-U/D1)(1-V/E1)(1-Z/(D1 E1)))
        -D1/((1-U)(1-V/E1)(1-Z/E1))
        -E1/((1-U/D1)(1-V)(1-Z/D1))
        +D1 E1/((1-U)(1-V)(1-Z))].

A direct polynomial clearing gives H=N/L, where

    L=(D1-U)(D1-Z)(E1-V)(E1-Z)(U-1)(V-1)(D1 E1-Z)
    N=(D1 E1)^3 - D1^3 E1^2 V Z - D1^2 E1^3 U Z
      + D1^2 E1^2 U V Z + D1^2 E1^2 (U+V) Z^2
      - D1^2 E1^2 (U+V) Z - D1^2 E1^2 Z^2
      + D1^2 E1 V Z^2 + D1 E1^2 U Z^2 - D1 E1 U V Z^3.

All denominator factors are nonzero: D1<U<1, E1<V<1,
D1>Z,E1>Z (each private mass<m), D1 E1<Z (n>=2 and d+e>0).
Multiply N by q^2 t^(d+e)/(D1 E1)^3, giving the polynomial

    P = q^2 t^(d+e) - q t^(a+d+e) - q t^(b+d+e)
        + q^n t^(a+b+d+e) + (1-q^n)(U+V) - 1
        + q^(n-1)(t^a+t^b) - q^(n-2)t^(a+b).                 (6)

Every t-exponent is <m. In a p-adic embedding of t, its valuation
is -f/m, so each monomial q^h t^s with h>=1 has strictly positive
valuation. Only the q^0 part can obstruct noncancellation.

For n=2 this part is t^A+t^B-t^C-1 where A=a+d, B=b+e,
C=a+b. If A=C or B=C cancel the matching two terms; what remains
has a unit positive coefficient at a strictly positive exponent.
If the largest exponent is unique its coefficient is a unit.
The only remaining possibility is A=B>C and p=2 (for p odd 2
is a unit). The valuations of 2t^A and -t^C are 1-fA/m and
-fC/m. If unequal, their smaller value is strictly negative;
if equal, f(A-C)=m and the real algebraic specialization
satisfies 2t^A=t^C exactly. Thus the q^0 part has valuation
<=0 in every case, and positive valuation terms cannot cancel it.

For n>=3 the q^0 part is t^A+t^B-1. The unique-largest and
odd-p cases again settle it. If A=B and p=2, compare
1-fA/m with 0; unequal values give valuation <=0.
The exceptional equality means 2t^A=1, f=m/A>2 since
m=2A+c; hence q>=8. Use the real specialization and write
u=t^a,v=t^b, both in (1/2,1). Then t^d=1/(2u),t^e=1/(2v),
and (6) becomes

    P=q^2/(4uv)-q/(4u)-q/(4v) -(3/4)q^n
                       +q^(n-1)(u+v)-q^(n-2)uv.

Its positive terms are strictly below
q^2+2q^(n-1) <= (1/8+1/4)q^n < (3/4)q^n.
Consequently P<0 even in the exceptional case. This finishes
the all-prime-power weighted double-Y theorem. Notice the
p-adic/real combination is essential here: no claim that H
has constant real sign in all ranks is used.

## 6. Certificates, limitations and next work

[Lean arithmetic core](../sims/ForestValuationAgent49.lean):
local Lean 4.36.0-rc2 b35cb10, kernel PASS for exact multivariate
polynomial clearing, positive/negative exponent bands, signed
source/pair initial coefficient for arbitrary lists, and the
branch-mass exclusion inequality; only propext, Classical.choice,
Quot.sound. The rational-series graph identities, p-adic extension
argument and complete rank-one theorem above are analytic, not
fully formalized. [Exact diagnostic](../sims/weighted_core_agent49.py)
uses Python 3, networkx and deterministic seed 49; PASS 966 weighted
oriented-tree series comparisons, 48 arbitrary-size central-source
rank-two initial coefficients and 100 exact double-Y rational
values. These checks are regression evidence only.

The remaining problem is unrestricted noncancellation for general
sink cores, including general rank-two central-source cores with
tied leading exponents and arbitrary deeper branch interactions.
The contracted negative-family expression allows low-valuation
terms to be studied without expanding the full order-ideal chain
sum. A53 is pursuing the separate real-sign recursion lane; A32
is pursuing cyclotomic bounds. No independent review/priority
completion or original verified-count increment is claimed.
