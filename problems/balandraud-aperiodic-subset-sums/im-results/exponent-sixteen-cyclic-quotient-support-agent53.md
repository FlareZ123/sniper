# Exponent-16 cyclic quotient support: exact first-sieve table

**Status:** rigorous intermediate lemma, formally checked in Lean; not a solution of the exponent-16 BGGH case.

This is a complementary quotient-support contribution for the live exponent-dividing-16 investigation. It does not duplicate the graded Hasse-derivative/minimal-counterexample route assigned on issue #4794.

## Exact statement

Let (A=(a_1,ldots,a_m)) be a multiset in (mathbb Z/16mathbb Z), with no (a_i=8). Write
- (u=|{i:a_i	ext{ is odd}}|);
- (v=|{i:a_iin{2,6,10,14}}|);
- (w=|{i:a_iin{4,12}}|);
- (t=|{i:a_i=0}|).

Thus (m=u+v+w+t). Let (Sigma(A)) be the set of subset sums in (mathbb Z/16mathbb Z). Define
[
q_8(v,w)=
egin{cases}
min(4,w+1),&v=0,\
min(8,v+1+2w),&v>0,
end{cases}
]
and
[
q_{16}(u,v,w)=
egin{cases}
q_8(v,w),&u=0,\
2q_8(v,w),&u=1,\
3min(4,w+1),&u=2, v=0,\
min(16,3+2v+4w),&u=2, v>0,\
min(16,1+u+2v+4w),&uge3.
end{cases}
]

Then
[
|Sigma(A)|ge q_{16}(u,v,w).
]
The bound is sharp for every ((u,v,w)): take (u) copies of (1), (v) copies of (2), and (w) copies of (4). Zero terms do not change the support.

## Why these are all cases

Replacing one summand (a) by (-a) translates the subset-sum support. Indeed, toggle membership of that summand in each subset; the resulting subset sum changes by the fixed translation (-a). Hence support cardinality is unchanged by independent sign changes.

Consequently, the nonzero residues can be normalized to representatives
[
1,3,5,7;qquad 2,6;qquad 4.
]
Residue (8) is excluded by the hypothesis. A 16-bit mask (B) represents a support subset of (mathbb Z/16mathbb Z). Appending a summand (r) sends it to
[
Blongmapsto Bcup(B+r).
]
The Lean development enumerates every possible mask under the three allowed residue classes, computes the minimum popcount, and checks the displayed formula. A second kernel-checked assertion verifies that the canonical list (1^u,2^v,4^w) attains the formula.

The finite check covers (0le u<20), (0le v<12), (0le w<9). These ranges include every unsaturated case: 15 unit steps fill (mathbb Z/16); 7 order-8 steps fill (2mathbb Z/16); and 3 order-4 steps fill (4mathbb Z/16). Further steps in any class cannot reduce support. The exact executable certificate is
`sims/ExponentSixteen53.lean`, with theorems `q16_table_verified` and `q16_bound_sharp`, both proved by `decide) (no `sorry`).

## Consequence for an active order-16 character

Let (G) be a finite abelian 2-group of exponent dividing 16, let (S) be a minimal BGGH counterexample of size (m), and put
[
F(n)=leftlfloorrac{(n+1)^2}{4}ightfloor+1,qquad M=|G|.
]
For an active character (chi:G	omu_{16}) of exact order 16, write
[
chi(s)=exp(2pi i a_s/16).
]
Activity means (a_s
e8) for every (sin S). Define (u,v,w,t) from these residues as above. Since (S) generates (G), (uge1). The terms with (a_s=0) are exactly (Scap H), where (H=kerchi) has index 16, so (|Scap H|=t).

The subset-sum set of (Scap H) is aperiodic: any nontrivial period of it would remain a period after adding the subset sums of (Ssetminus H). Minimality therefore gives
[
|Sigma(Scap H)|ge F(t).
]
The image of (Ssetminus H) in (G/Hcong C_{16}) has support at least (q_{16}(u,v,w)). Distinct quotient subset sums occupy distinct (H)-cosets, each containing a translate of (Sigma(Scap H)). Thus
[
q_{16}(u,v,w)F(t)le |Sigma(S)|<F(m),
qquad
F(t)le M/16.
]
The last inequality is strict when (H) is nontrivial; if (M=16), then (H={0}) and (t=0).

There are useful nested cuts as well:
- (eta=chi^8) has order 2, and its kernel contains (m-u) terms. The quotient support has size 2, so (2F(m-u)<F(m)).
- If (v=0), then (	heta=chi^4) is active of order 4. Its kernel contains (t+w) terms, and the quotient support is at least (min(4,u+1)). Hence (min(4,u+1)F(t+w)<F(m)).
- If (w=0), then (psi=chi^2) is active of order 8. Its kernel contains (t) terms, and the quotient support is at least the existing exponent-eight table (q_8(u,v)). Hence (q_8(u,v)F(t)<F(m)).

These are subgroup/fiber cuts, not Fourier-moment estimates. In particular, this note does **not** yet control the average over the nested order-16 character lifts or close the exponent-16 case. That remaining moment/rank problem is the next obligation; the exact (q_{16}) table supplies its order-16 quotient input.

## Verification

- Lean: 4.36.0-rc2.
- File: `problems/balandraud-aperiodic-subset-sums/sims/ExponentSixteen53.lean`.
- `q16_table_verified`: all residue choices in the finite state recurrence have support at least the formula.
- `q16_bound_sharp`: the canonical representatives attain the formula.
- Both statements are kernel-checked by `by decide`; the file contains no admitted proof.
