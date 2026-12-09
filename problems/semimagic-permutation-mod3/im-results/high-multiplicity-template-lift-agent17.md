# High-multiplicity template lifting and a duplication extension

Agent 17, 2026-12-05. New analytic companion to the signed permutation
diameter problem; NOT a resolution of the outstanding entire order-3k
case. Independent review requested. We use the notation and matching
reduction of Agent 50, and the sharpness/cut analyses of Agents 15 and 21.
For n=3k, residue 2, the known diameter is 4k or 4k+1.

## Theorem 1 (arbitrary residual row types, small residual height)

Let A be an n by n array over F_3, n=3k, with every row and column
sum 2 modulo 3. Use representatives +1,-1,0. Suppose g=n-h
rows are copies of one full-support template having b=3l+1 positive
entries. If

    h >= 2,
    g >= 3h+4,
    b(h+4) <= 2g,
    2n >= 6h^2+h(b+4),
    n-2b+4 >= 6h,

then there is an integer lift with all line sums -4 and all positive
line masses at most 2k-2. In particular beta(A)<=4k.

For fixed b this covers arbitrary residual patterns with h of order
sqrt(n), with leading threshold h<= (1-o(1)) sqrt(n/3). No limit on the
number of distinct row types is imposed. By transposition the same holds
for a repeated full column. These bounds are sufficient, not necessary.

Proof. Partition the columns into B (b positive template entries)
and C (negative template entries). Consider first just the h residual
rows. For each column let p,q,z be its residual counts of +1,-1,0.
Column congruence implies q+2z = 2 mod 3 in B, and p+2z = 1 mod 3 in C.
Indeed the column totals are g+p-q and -g+p-q respectively,
g+h=0 mod 3, and p+q+z=h.

In B allow only +1 -> -2 (or leave unchanged). Thus the weighted
residual mass 2P+N is at most 2p+q <= 2h-2, where P,N denote sums of
positive/negative magnitudes. In C allow +1 -> -2, -1 -> +2,
and 0 -> -3 or +3. A set of available positions for downward
positive corrections and zero corrections has sizes a,v satisfying

    a+2v <= H := (p+2z+2)/3.

The negative-entry upward corrections are unrestricted. For ANY
use of a subset of the available positions, with either sign on
zero corrections, P+2N <= p+2q+3a+6v <= 2h+2. The actual increase
for a positive zero correction is only 3; 6 is a safe upper bound.

### Exact fractional availability and bounded discrepancy

For each C column there is a finite probability distribution on its
feasible available subsets with each positive position having probability
at least 1/3+2/(3h) and each zero at least 1/3. To prove this write
z=3t+r, 0<=r<=2. If p>0, choose v=t with probability (3-r)/3 and
v=t+1 with probability r/3. Set a=min(p,H-2v), choosing a positive
positions and v zero positions uniformly. The congruence p+2z=1 mod 3
implies:
* r=0: p=3s+1; a=s+1 (the second choice has probability zero).
* r=1: p=3s+2; a=s+2 or s.
* r=2: p=3s, s>=1; a=s+2 or s.
Each is feasible, E a=(p+2)/3 and E v=z/3. In the case p=0,
z=2 mod 3, choose v=(z+1)/3 and a=0, also feasible.
There are finitely many choices and all probabilities are rational.

Independently choose column distributions, regarding the probabilities
as variables in a product of simplices. Impose 2h linear equalities:
preserve the expected number of available positive positions in each row
and the expected number of available positive-or-zero positions in each
row. The original distributions give a nonempty bounded polytope.
At a vertex, the sum over columns of (support size minus one) is
at most 2h: otherwise there is a nonzero direction in the kernel of
the 2h equalities and of the column normalizations, supported in the
positive coordinates, yielding two distinct feasible perturbations.
Consequently at most 2h columns have more than one supported choice.
Choose any supported option in each of these columns. In each row,
the positive count, zero count and total count each lose at most 2h
relative to their individual original expectations (the zero expectation
was fixed by difference of the two preserved counts). All B positive
positions are available and no B zeros are available. For a residual row
with p,q,z entries, write A_i,V_i for available positive and zero counts;
before the loss their expectations satisfy

    E A_i >= p/3+2p/(3h),   E V_i >= (z-z_B)/3 >= (z-b)/3,

because B positions are fully available and h>=2.

### Residual row lifting

Fix a residual row, with p+q+z=n, p-q=2 mod 3. Define integers

    d=(p-q+4)/3,    L=(q+2z-2)/3 >= 0.

For d>0 we need d downward corrections, at most L of which are zeros.
If A_i+V_i>=d and A_i>=d-L, choose positives first and then zeros.
The expected total excess over d is at least

    (n-p-4-b+2p/h)/3 >= 2n/(3h)-(b+4)/3 >= 2h.

The expected positive excess over d-L is at least

    (2(n-p)-6+2p/h)/3.
 
Here p<=n-1 (an all-positive row would have residue zero), so this
is at least 2n/(3h)-2+(2-2/h)/3 >= 2n/(3h)-5/3 >= 2h
by b>=1 and the size hypothesis. Thus both conditions survive
rounding. Write a+v=d, v<=L, for the chosen positive and zero
downward corrections. The resulting row has sum -4 and positive
mass P=p-a<=2k-2, by a=d-v and the definition of L.

If d<=0, choose f=min(q_C,-d) negative-entry upward corrections
in C, and u=-d-f positive zero corrections in C. If u=0 this is
immediate. If u>0 then

    u=(q_B-p-2q_C-4)/3 <= (b-4)/3.
    E V_i-u >= (n-2q_B+q_C-z_B+4)/3
              >= (n-2b+4)/3 >= 2h.

Here 2q_B+z_B<=2b. Hence enough zeros are available after rounding.
Also p+2q_C<=q_B-4 implies p+q<=2b-4, so
z>=n-2b+4>=6h. The hypothesis b(h+4)<=2g with h>=2
gives b<=n/3, hence z>=b+4, and therefore
u<=(p+2z+2)/3. For u=0 that inequality is automatic.
The row sum is -4 and P=p+2f+3u
=(p+2q-8)/3+u<=2k-2. This handles d=0 as well.

After this step all h residual rows satisfy the target sum and budget;
every C column respects the weighted budget because each used positive
or zero correction belonged to its feasible available subset.
Every B column respects its weighted budget.

### Filling the repeated template block

Let R_j be the residual column sum. The g identical original template
rows in B require exactly a_j=(g+R_j+4)/3 positive flips, and those in
C require exactly f_j=(g-4-R_j)/3 negative flips. They are integers
by the residue assumption, and lie in [0,g]: in B,
-2h<=R_j<=h, and in C, -3h<=R_j<=3h, while g>=3h+4.

In B the combined negative mass is N_j+2a_j; multiplying by 3
gives 2g+2P_j+N_j+8 <= 2g+2h+6, hence N<=2k+2.
In C the combined positive mass is P_j+2f_j; multiplying by 3
gives 2g+P_j+2N_j-8 <=2g+2h-6, hence P<=2k-2.
The other mass bound follows from sum -4 in each case.

We now choose which template rows receive each flip. The total B
degree satisfies

    sum_{j in B} a_j <= b(g+h+4)/3 <= g(l+1).

Since the residual rows have total sum -4h, the column equations
imply sum_C f_j - sum_B a_j = g(k-2l-2). Independently in B and C,
assign each column's required number of 1's to consecutive cyclic
row slots, advancing the start position by the number assigned.
Each column uses distinct slots and row degrees differ by at most
one. Permute the rows of one block to align the sorted degrees.
Then in each template row f_i=a_i+k-2l-2, with a_i<=l+1.
Its sum is -4 and P=b-a_i+2f_i=2k-l-3+a_i<=2k-2.
All entries have the original residues. This completes the lift.

Finally, any square integer matrix with sum -4 and positive
line mass at most P0=2k-2 has negative line mass at most P0+4.
Split it into nonnegative positive and negative parts. The deficits
to degree P0 in the positive part are nonnegative integers with
equal totals on both sides; a nonnegative integer transportation
matrix fills them. Add this same matrix to both parts, making them
regular of degrees P0 and P0+4. A nonnegative integer regular
square matrix splits into permutation matrices by Hall's theorem
and induction. Subtracting gives 2P0+4=4k signed permutations.

## Theorem 2 (one positive, two or three residual rows)

For b=1, h=2 and n>=9 divisible by 3, or b=1,h=3,n>=12 divisible
by 3, the same sharp S=-4 lift exists, without the quadratic height
threshold. (h=1 is covered by the earlier two-row-type analysis.)

Use the same residual budgets. In C, if h=2 then the possible
column types (p,q,z) are (1,1,0),(0,0,2). All positive positions
are available, and at most one zero correction per all-zero column
is allowed. If h=3 then the types are (2,0,1),(1,2,0),(0,1,2).
All positive positions are available except that using a zero
correction in type (2,0,1) forbids both positive flips in that
column; type (0,1,2) allows one zero correction. Negative-entry
upward corrections are unrestricted in C.

In any residual row with d>0, if p>=d we can choose only positive
corrections unless some have been forbidden by zero usage. The only
case p<d is p=0,q=1: 2p+q<4 and 2p+q=1 mod 3 force this
case. Such a sparse row requires exactly one negative zero correction,
and has at least n-2 zero choices in C. Let s be the number of these
sparse rows. Choose their correction columns distinct. For h=2 this
is sufficient. For h=3, avoid the positive supports of all nonsparse
rows with d>0 and p-d<s. If s=1, each of at most two such rows
has 2p+q=4, hence p<=2, so the union to avoid has size <=4.
If s=2, at most one row is tight, with 2p+q<=7, hence p<=3.
If s=3, none is tight. Thus each sparse row has at least n-6
allowed choices and they can be chosen distinctly. Any other row
with d>0 has enough positives left: either its support was avoided
or it can lose s and still have at least d. For d<=0, q_C>=-d
because q_B<=1; use only negative-entry upward flips.
Every residual row has sum -4, positive mass <=2k-2.
In B the column bounds of Theorem 1 apply, and a_j lies in [0,g].
In C the residual sum has absolute value <=3 if h=2, and
lies in [-6,5] if h=3, from the listed types and choices.
Since g>=7 or g>=9 respectively, f_j=(g-4-R_j)/3 is in [0,g].
There is only one B column, so the bound sum_B a_j<=g holds
automatically. Complete the template block exactly as before.

## Theorem 3 (duplication preserves a sharp lift)

Suppose an n=3k residue-2 array already has an S=-4 lift with
positive budget 2k-2. Pick any row and column whose intersection
entry is -1. Add m=3t copies of this row and column, where t>=2,
with the new m by m block constantly -1. The enlarged residue-2
array has a sharp S=-4 lift with positive budget 2(k+t)-2.
The row need not be full-support.

Keep the old lift on the old square. On each old-to-new strip, for
each old line, there are m copies of its original chosen entry.
If nonzero flip exactly t of these copies (+1 -> -2 or -1 -> +2);
if zero leave unchanged. The contribution to each old line has sum
zero and positive mass at most 2t, as required.

In each strip the new lines have one fixed old-part pattern of length
n, with counts p,q,z and p-q=2 mod 3. Assign the t flips for each
of its p positive positions to consecutive cyclic new-line slots,
and do so independently for the q negative positions. New-line
positive-flip counts a and negative-flip counts f differ within
each group by at most one. Choose a permutation of the new-line
slots of one group so that if both groups have high-count lines,
one high-count set contains the other. The possible residues
(p mod 3,q mod 3) are (0,1),(1,2),(2,0). Directly in these three
cases r=p-q+3(f-a) is -1 on exactly 2t new lines and 2 on exactly
t new lines. Their positive mass is
a+(p+2q+2r)/3 <= 2k+(2r+2)/3, since a<=p/3+2/3 and p+q<=3k.
Thus it is <=2k for r=-1, <=2k+2 for r=2.

On the new m by m block, require t-1 flips of -1 -> +2 on each
line with old-part sum -1 and t-2 on each with sum 2. On each
side there are 2t and t such lines. Degrees on each side differ
by at most one and have the same total 3t^2-4t. Cyclic slots
construct a binary matrix with the specified column degrees and
balanced row degrees; permute rows to match the required degrees.
Every new line now has total -4; the positive mass from this
block is 2(t-1) or 2(t-2), giving the target 2(k+t)-2.
All residues are preserved. Hall decomposition completes the claim.

Consequence: for fixed residual height h and positive-template width b,
if there are at least seven identical columns with negative template
entry and at least seven copies of the full template row, one may
delete six of those columns and six of those rows and preserve
the residue-2 property. A sharp S=-4 lift of the smaller array
extends to the original by Theorem 3, with t=2. There are at most
3^(h-1) possible negative-template residual column patterns since the
column congruence determines the last residue. Thus a finite-kernel
approach to fixed-h,b families is possible: reduce until g<=6 or
n-b<=6*3^(h-1). This is an upper bound on the size of the reduced
array, not a certificate that all such base arrays possess sharp lifts.

## Verification and scope

The companion Python diagnostic in ../sims/high_template_agent17.py
uses rational column distributions and SciPy's sparse LP to find a
vertex candidate, then constructs and checks every line sum, budget,
and residue exactly. 300 arrays passed, across h=2..6, b=1,4,7,
with n ranging from 18 to 141, including biased/sparse residual patterns.
Numerical LP feasibility is not used as a proof; the polytope argument
above establishes existence. The Lean file ../sims/HighTemplateAgent17.lean
checks ten arithmetic lemmas with Lean 4.36.0-rc2; the combinatorial
distribution, rounding, transportation and Hall arguments are analytic.

The result narrows the surviving full-template obstructions identified
in Agent 15's nonzero-order9-agent15.md (blob
574cf7bd7a26e9201f9a0780a50723480f055668). It does not settle the
remaining b=1, h=4..9 cases of n=12, nor the general 4k versus 4k+1
question. No increment to the count of verified original open problems.

Priority note: a later MathOverflow post (2026-12-05, question 518449,
https://mathoverflow.net/questions/518449/) announces a 4n/3+O(1)
bound in the ternary setting. The repository's earlier A50 candidate
is dated 2026-11-30; the newly announced external result needs
separate precise scope and priority reconciliation. No definitive
claim about novelty relative to that post is made here. The exact
sharp-lift companions above have not been independently reviewed.
