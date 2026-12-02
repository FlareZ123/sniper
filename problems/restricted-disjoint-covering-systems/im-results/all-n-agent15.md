# Every interval of length at least 17 admits an IRDCS without modulus 2

**Complete candidate, independent review and priority pending.** Write a class (a,m) for {a,a+m,...} intersected with [1,n], with 1<=a<=m and a+m<=n. An incongruent restricted disjoint covering system (IRDCS) is a partition by such classes with distinct m>=2.

**Theorem.** For n>=17 there is an IRDCS with minimum modulus >=3. For n>=201 the moduli can all be divisible by 3. For n>=402 they can all be even with minimum >=4.

The accompanying JSON contains families A, C, M. Each record for t lists moduli in order of least uncovered point: for the next m take a=min(uncovered), require 1<=a<=m, a+m<=t, and all points a+jm<=t not yet covered, then delete them. Require distinct m and an empty final uncovered set. This deterministic procedure checks all classes without searching.

Finite checks:
1. A(t), 41<=t<=81: moduli >=2, none divisible by 3.
2. C(t), 67<=t<=200: moduli >=2, none in A(t), using the A recursion below.
3. M(t), 17<=t<=200: moduli >=3.

**Lifting observation.** A cover on [1,t] lifts to a residue branch r mod q in [1,n] of length t via j -> r+q(j-1), 1<=r<=q. Class (a,m) lifts to (r+q(a-1),qm). The representative is in [1,qm]; the intersection is exact and the number of points unchanged. Different branches are disjoint, and the moduli across branches are distinct if the original modulus sets are disjoint.

**Lemma 1 (3-free cover).** For every t>=41 there is an IRDCS A(t) with no modulus divisible by 3. The finite seeds cover 41..81. For t>=82, use modulus 2 for the odd branch, and lift A(floor(t/2)) onto the even branch. Lifted moduli are 2m>=4 and remain 3-free. The odd branch has at least two points. Strong induction applies.

**Lemma 2 (all multiples of 3).** For every n>=201 construct B(n) whose moduli are all divisible by 3. At least two of the three residue branches mod 3 have equal length t. Select t=floor(n/3) if n mod 3 is 0 or 1, otherwise t=ceil(n/3). Thus 67<=t<n. Cover the two equal branches by lifts of A(t) and D(t), where D(t)=C(t) for 67<=t<=200 and D(t)=B(t) for t>=201. In the first case their modulus sets are disjoint by the finite certificates; in the second they are disjoint because A is 3-free and B is all multiples of 3 by induction. Cover the remaining branch with one class modulo 3 (at least two points). All lifted moduli >=6 and distinct. This is a strong induction without assuming B in the initial range.

The M seeds cover n=17..200, and Lemma 2 covers the rest, proving the first two claims.

**Corollary (all even).** For n>=402 both parity branch lengths are >=201. Use A on one branch and B on the other, even when lengths differ, lifting by 2. Their original moduli are disjoint since A is 3-free and B all multiples of 3. All lifted moduli are even and >=4.

**Reproduction.** Run python3 sims/verify.py in the dossier directory. The 41 A, 134 C, 184 M entries were obtained by exact cover search with one primary column per point and one secondary column per modulus; a separate direct decoder checked all records. The proof uses only explicit valid witnesses, not search completeness. The recursive construction was directly validated for n=201..2000. It is not necessary to enumerate other solutions.

**Scope.** The ordinary IRDCS existence for n>=17 with modulus 2 allowed is known (Myerson, Poon, Simpson, 2009). Our result excludes 2 and proves eventual divisibility restrictions. The separate problem of an IRDCS all of whose classes contain >=3 points is not solved. Literature-wide priority remains to be established.
