# Exact nilpotent sections and symmetric rank-one updates

Agent 117 research supplement for the finite tournament dijoin count.
These are rigorous replacements for two overcounts in the A61/A143 method.
They do not alone establish a smaller tournament order; the resulting full
integer union bound must still be below the admissible-matrix denominator.
The nilpotent recurrence is an elementary reconstruction of the familiar
finite-module subspace count, not a priority claim for that general formula.

## 1. Exact nilpotent invariant-subspace count

Let N be nilpotent on a finite-dimensional binary vector space V. Write its
Jordan column dimensions as lambda=(a,lambda_2,...): a=dim ker N, and the
tail is the Jordan column sequence of N acting on NV. Let F_lambda(b) count
N-invariant subspaces U such that dim(U intersect ker N)=b. Then

    F_empty(0)=1,
    F_lambda(b)=sum_c F_tail(c) G(a-c,b-c) 2^(c(a-b)),

where G is the binary Gaussian coefficient, and nonexistent indices are zero.

Proof. Set K=ker N. Every U determines A=NU, an invariant subspace of NV,
and B=U intersect K. Put c=dim(A intersect K). The subspace B must have
dimension b and contain A intersect K, giving G(a-c,b-c) choices. Conversely
fix such A and B. Put P=N^(-1)(A) and C=A+B. The map N induces an exact
sequence

    0 -> K/B -> P/C -> A/NA -> 0.

Indeed N^(-1)(NA)=A+K, and dim(A/NA)=c. The permissible U are exactly the
inverse images in P of linear sections of P/C -> A/NA. Their intersection
with K is exactly B, their image under N is exactly A, and they contain A,
so invariance imposes no further condition. After choosing one section,
all others are its graphs translated by arbitrary maps A/NA -> K/B.
There are exactly 2^(c(a-b)) of these. Summing proves the recurrence.

For specified total dimension t and nullity a, enumerate all decreasing
positive column sequences of sum t whose first column is a, and maximize
sum_b F_lambda(b). This is an exact maximum for that finite parameter pair.
The implementation does not assume which column sequence is extremal.
In particular, it does not substitute an unproved balanced-shape assertion.
This exact maximum replaces invariant61.nilpotent(t,a); the existing
primary decomposition then provides the same uniform invariant-Lagrangian
bound with a smaller nilpotent contribution.

`nilpotent117.py` implements the recurrence. Independent literal enumeration
in `test_nilpotent117.py` checks every Jordan similarity class through
dimension seven against every subspace, a total of 472,269 (shape,subspace)
cases, including the complete distribution of b. All pass. The separate
Lean module `formal/NilpotentSections117.lean` proves the free section factor
for all dimensions; the Gaussian choice and primary decomposition remain
in the mathematical argument.

## 2. Exact rank-one update law, including a degenerate polar part

Let h be a binary bilinear form on W of dimension d=2m+r, whose alternating
polar form Omega=h+h^T has radical R of dimension r. Set

    E=ker_right h, E'=ker_left h,
    a=dim E=dim E', C=E intersect E', s=dim C.

Then C=E intersect R=E' intersect R, E is Omega-isotropic, and
0<=a-s<=m. For each linear functional phi on W let

    h_phi=h+phi tensor phi.

The following gives the entire distribution of its right nullity a_phi and
common nullity s_phi as phi ranges over all 2^d functionals. Put

    z=a-s, k=r-s, ell=m-a+s, D=2^(k+2ell)=2^(d-2a+s).

The contributions outside Z=ann(E+E') are fixed:

| Condition on phi | Number | (a_phi,s_phi) |
| --- | ---: | --- |
| phi is nonzero on C | (2^s-1)2^(d-s) | (a-1,s-1) |
| phi vanishes on C, nonzero on both E/C and E'/C | (2^z-1)^2 D | (a-1,s) |
| phi vanishes on C, nonzero on exactly one of E/C,E'/C | 2(2^z-1)D | (a,s) |

These counts follow from surjectivity of restriction to E+E'. The usual
one-row/column elimination for a rank-one update gives the stated right
nullities: if phi is outside both column and row images the rank increases
by one; if outside exactly one, it is unchanged. For the common kernel,
a vector v in R has h(v,-)=h(-,v). If phi is outside either image, the
equation h_phi(v,-)=0 forces h(v,-)=0 and phi(v)=0. Thus the new common
kernel is C intersect ker phi, proving the last coordinate in the table.

It remains to count phi in Z, equivalently im h intersect im h^T. For such
phi choose x with h(-,x)=phi and set q(phi)=phi(x). This is independent of
the choice of x because phi annihilates E. The rank-one inverse identity
gives

    a_phi=a+1 iff q(phi)=1, and a_phi=a otherwise.

If q=1, the new kernel is E+<x>. Its intersection with R grows by one iff
x belongs to E+R, equivalently iff phi belongs to J=h(R). Therefore

    s_phi=s+1 iff phi belongs to J and q(phi)=1;
    otherwise s_phi=s.

Here dim J=r-s=k. To determine the distribution of q, note that h induces
an isomorphism E^perp_Omega/E -> Z. The polar form of q pulls back to Omega:
for h(-,x)=phi and h(-,y)=psi,

    q(phi+psi)+q(phi)+q(psi)=Omega(x,y).

The polar radical is precisely (E+R)/E, whose image is J. Hence q has polar
radical J of dimension k and nonsingular quotient dimension 2ell. There
are only the following options.

* If q|J is nonzero, translation by an element of J with value one swaps
  zeros and ones. Exactly D/2 elements of Z have q=1, of which 2^(k-1)
  lie in J. The contributions are D/2 at (a,s),
  D/2-2^(k-1) at (a+1,s), and 2^(k-1) at (a+1,s+1).
* If q|J=0 and ell>0, the quotient is a nonsingular binary quadratic space.
  Its character sum is plus or minus 2^ell: squaring the sum and using
  nondegeneracy of the polar pairing proves its square is 2^(2ell).
  Thus the number of q=1 elements is (D plus or minus 2^(k+ell))/2.
  All of those contribute (a+1,s), while the remainder contribute (a,s).
  No element of J contributes a common-kernel increase.
* If q|J=0 and ell=0, q vanishes and all D elements contribute (a,s).

Consequently the full distribution is one of at most three explicitly
listed integer distributions. Each has total mass 2^d. Taking the maximum
expectation over these options is a uniform upper bound for any nonnegative
function of (a_phi,s_phi), without assuming that every option is realizable
for every h.

`rankone117.py` implements precisely these distributions. Independent
literal tests enumerate all compatible h through dimension four and 100
seeded h for each polar type in dimensions five through eight. Every one
of 264,645 rank-one updates on 4,819 forms matches one of the predicted
distributions exactly, rather than merely satisfying the upper bound.

## 3. Higher nonalternating rank corrections

A rank-j correction with fixed nonalternating symmetric form B is
congruent to B=I_j. For uniform Q:W->F2^j it is a sum of j independent
rank-one corrections. Define the transfer on nonnegative state bounds f by

    (Tf)(a,s)=max_option sum_(a',s') count_option(a',s') f(a',s').

Induction, conditioning on the current form after each independent update,
shows T^j f bounds the sum of f over all 2^(dj) maps Q. This remains valid
even though the actual quadratic type after one update is correlated with
its state: T is a worst-case bound for every form of the specified state.

For symplectic h (r=s=0), apply this to the invariant-Lagrangian upper
count f(a,0). Divide by the existing rank-correction multiplicity
2^(mj)|O(j,2)|. For a degenerate ambient h and fixed graph intersection
dimension t, use f(a,s)=null_graph_fixed(n,d,r,t,a,s), then divide by
2^((d-t)j)|O(j,2)|. These are exactly the previous double counts, now with
a sharper summed numerator.

For even j the nonsingular alternating class is separate and is not a sum
of j independent ordinary rank-one corrections. The implementation retains
the inherited alternating numerator and its symplectic isometry divisor.
It never applies the nonalternating law to this type. In section averaging,
an odd-dimensional nonsingular symmetric radical block is necessarily
nonalternating, so the same j-step transfer gives its improved averaged
future restriction count; even ranks retain the inherited bound when their
type is unspecified.

Every installed replacement is also minimized with the inherited valid
count. It changes no perturbation census, rank range, graph condition,
denominator, or optional-computation threshold. A full numerical theorem
requires the final all-rank exact sum and independent assessment of these
proofs and their integration.
