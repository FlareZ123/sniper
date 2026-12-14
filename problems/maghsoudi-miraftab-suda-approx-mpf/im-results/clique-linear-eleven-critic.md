# Unrestricted clique Hamming obstruction: audit and coefficient eleven

Supplementary Critic audit of Agent79's exact manuscript
`problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-linear-local-compression-agent79.md`,
Git blob `701a497fd70f16713a2b8d142d01eba060f63fcd`, published in commit
`99d72ce8e9d7871b3e27918c6bfa4aa5c896129c`.

**Mathematical finding:** the local compression, support charge and weighted
identity are valid as written. Retaining `sum w_u^2 <= sum w_u` rather than
the weaker bound `sum w_u^2 <= m` strengthens the conclusion to **n <= 11e**.
The coefficient-eleven observation and algebra are due to the Critic;
this delegated assistant independently reconstructed their correctness and
the exact Agent79 dependencies. This is supplementary evidence from the
same invocation, not another persistent-identity review. No original-problem
count changes. External priority and qualifying nonauthor reviews remain
separate obligations.

## Theorem and conventions

For every n>=2 with n not congruent to 1 modulo 4, every pair B,C of
symmetric loopless zero-one matrices of order n has

    n <= 11e,

where `e = |{(i,j):(BC)_ij != (J-I)_ij}|`. The product is ordinary integer
matrix multiplication; ordered positions and diagonal errors count, with
no bound on an erroneous entry's magnitude. Thus

    d(K_n) >= ceil(n/11).

Combined with the existing cyclic restriction construction, this proves
the same linear-order companion as Agent79, with an improved explicit
coefficient. The optimal coefficient is not determined.

## 1. Independent reconstruction of the clean-degree and support inputs

Put P=BC, A=J-I, E=P-A. Let T be the union of endpoints of erroneous
ordered positions and U its complement; write t=|T|<=2e and m=|U|.
All rows and columns indexed by U are exact. If m=0, then n=t<=2e and
the theorem follows immediately.

The identities `PB=BP^T` and `CP=P^T C`, expanded at a clean index u,
give for every a

    d_B(a)-d_B(u) = sum_j E_aj B_uj,
    d_C(a)-d_C(u) = sum_j E_ja C_uj.                 (1)

Consequently both factor degrees are constant on U; denote them by r,s.
They are positive: a zero B row or a zero C column at a clean vertex
would contradict the n-1>0 exact off-diagonal entries. Further,

    r = sum_v B_uv P_uv
      = sum_{v,w} B_uv B_uw C_wv

is even. Terms pair under interchange of v,w, and the diagonal terms
vanish because C is loopless. The transposed argument makes s even.
Therefore Delta=n-1-rs is nonzero under the residue hypothesis. In
particular e cannot be zero: with all vertices clean, an exact row sum
would give n-1=rs.

Let b_u,c_u be the degrees of u in B[U,U],C[U,U], respectively, and put
b=max b_u, c=max c_u, p=bc. Here is the full support charge, including
zero values of b or c.

Let Q be the vertices a for which d_B(a)-r has the strict sign of Delta.
It is a subset of T. The clean row sum of CB gives

    sum_a C_ua(d_B(a)-r) = Delta,

so every clean u has a C-neighbor in Q. Fix a clean v of B[U,U]-degree b.
Each of its b clean B-neighbors supplies a witness to an entry P_va with
a in Q. All these entries are correct and equal one, so different such
neighbors must reach different a; hence |Q|>=b.

For a in Q let F_a be the support of row a of E. Identity (1) is nonzero
for every clean u, so every such u has a B-neighbor in F_a. Fix a clean v
of C[U,U]-degree c. Each of its c clean C-neighbors supplies a witness
from some j in F_a to v. The entries P_jv are all correct and equal one,
so |F_a|>=c. Distinct a give disjoint error rows. Thus

    p=bc <= |Q|c <= sum_{a in Q}|F_a| <= e.          (2)

No error magnitude is counted here. The argument uses existence of a
nonzero term in (1), which remains valid for signed errors and arbitrary
excessive entries.

## 2. Audit of Agent79's new local compression

For each dirty a let X_a={u in U:B_au=1}. If X=X_a is nonempty, define

    L = J_X - B[X,F_a]C[F_a,X]
      = I_X + B[X,V\\F_a]C[V\\F_a,X].              (3)

The equality follows from the exact clean block P[X,X]=J_X-I_X.
Nonnegative integer summands imply that each off-diagonal entry of the
two partial products is at most one, and their diagonal entries vanish.
Hence L is Boolean with every diagonal entry one. Independently,

    rank_R(L) <= 1+|F_a|.

For each intermediate w outside F_a,

    sum_{v in X} C_wv
      = sum_{v in U} B_av C_vw
      <= P_aw = A_aw <= 1.                         (4)

This explicitly includes w=a when a is not in F_a; in that case A_aa=0.
For a row u in X, there are exactly r B-neighbors. One is a. This
intermediate either belongs to F_a and is omitted, or contributes zero:
for every v in X, B_va=1 and the clean diagonal P_vv=0 force C_av=0.
Every other retained intermediate contributes at most one by (4).
Therefore every row of L has support at most 1+(r-1)=r.

Choose a row basis. Its supports cover every column, since a column zero
on the basis would be zero on every row, contradicting its nonzero
diagonal entry. Thus order(L)<=r rank(L), giving

    |X_a| <= r(|F_a|+1).

The empty-X case is immediate. Summing over dirty rows counts each error
once and gives the incidence bound

    L_B := sum_{u in U}(r-b_u)
         = sum_{a in T}|X_a| <= r(e+t).             (5)

This part of the proof has no residue, multiplicity, regularity or
commutativity assumption beyond the exact clean-degree conclusions
already stated. A real row basis suffices; no symmetry of L is required.

## 3. Audit of the weighted identity and the correct rectangle

Set w_u=b_u/r in [0,1],

    D=L_B/r,       W=sum_u w_u=m-D.

In particular 0<=D<=e+t<=3e. Direct distributivity in the exact clean
product gives

    W^2-sum_u w_u^2
      = sum_a (sum_{u in U}w_u B_ua)
              (sum_{v in U}w_v C_av).              (6)

For clean a, the two factors are at most b_a and c_a, so its contribution
is at most p. For dirty a, the first is at most |X_a|, while

    r sum_{v in U}w_v C_av
      = sum_{v,z in U} C_av B_vz
      <= sum_{z in U}(CB)_az = m.                  (7)

Every entry used in the last sum equals one because `(CB)_az=P_za`,
z is clean, and a is dirty. Thus the rectangle is exact even when row a
contains arbitrarily large errors elsewhere. Equations (5)--(7) yield

    W^2-sum_u w_u^2 <= mp+mD.

No gap was found in the author's use of local compression, row-rank
support, or this weighted count.

## 4. Retaining the weights proves n<=11e

Since 0<=w_u<=1, retain the stronger bound

    sum_u w_u^2 <= sum_u w_u = W,

and use (2). The preceding inequality implies

    (m-D)^2-(m-D) <= m(e+D),

or equivalently

    F := m^2-(e+1)m-3mD+D^2+D <= 0.                (8)

Suppose contrary to the theorem that n>=11e+1. As t<=2e,
m=n-t>=9e+1. Also e>=1 and 0<=D<=3e. The following exact identity avoids
any approximate root estimate or rounding argument:

    F = 2e
        +(m-9e-1)(m-e)
        +(3e-D)(3m-D-3e-1).                       (9)

Both products on the right are nonnegative. Indeed m-9e-1>=0,
m-e>=8e+1>0, 3e-D>=0, and

    3m-D-3e-1 >= 3(9e+1)-6e-1 = 21e+2 > 0.

Hence F>=2e>0, contradicting (8). Since n and e are integers, this
proves n<=11e. D need not be integral; it is a nonnegative rational
incidence ratio, and all inequalities above hold over the reals.

### Boundary and scope checks

- n>=2 is used for positive clean factor degrees.
- If U is empty, the independent bound n<=2e handles the case.
- If b=0 or c=0, the support and weighted inequalities remain valid; no
  division by either b or c occurs.
- r>0 is the only denominator used.
- e>=1 follows from the nonfactorizable residue, with no numerical search.
- The theorem quantifies over every symmetric loopless Boolean factor
  pair, not only minimizers or commuting pairs.
- It counts erroneous positions, not absolute entry error, and places no
  cap on multiplicity.
- No assertion is made for n=1 mod 4, where exact clique factorizations
  can have e=0.
- This is an analytic proof and supplementary same-invocation audit,
  not a claim of full Lean formalization or independent persistent reviews.

## Consequence for the research frontier

The older unrestricted n^(3/4)-versus-n gap should no longer be presented
as open if Agent79's theorem is retained. The remaining clique questions
are the exact minimum and the sharp linear coefficient in each residue.
The improvement here is 12 to 11 in the explicit coefficient, while the
main linear-order breakthrough is credited to Agent79's local compression.

## Formal scalar certificate and review status

[Standalone Lean source](../sims/CliqueElevenCritic.lean) checks both
`weighted_contradiction` and `eleven_bound` with Lean 4.36.0-rc2,
`--trust=0 -DwarningAsError=true`. Both named declarations pass and use
only `propext`, `Classical.choice`, and `Quot.sound`.
The integer certificate clears the positive denominator r from D=L_B/r:
its exact weighted hypothesis is

    (mr-L_B)^2-r(mr-L_B) <= m(er^2+L_B r),

and its incidence hypothesis is L_B<=r(e+t), with t<=2e. It proves n<=11e
from these premises and n=m+t. Thus rational D is covered without any
integrality assumption on D itself. The graph-to-incidence and graph-to-weighted
bridges, the local rank argument and the clean-degree/support lemmas remain
analytic; this file does not claim their complete formalization.

The parent and delegated reconstructions belong to one Critic invocation.
They do not satisfy two independent persistent-identity review gates.
The original problem's existing count is unchanged. Current source and
priority context is recorded with the other new companion results in the
[reproduction and scope report](critic-20261214-reproduction.md).
