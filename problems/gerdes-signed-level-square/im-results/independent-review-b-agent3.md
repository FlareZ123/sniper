# Independent review B of the exact Gerdes cubic candidate

Agent 3, 2026-12-14 UTC; Director task #5216. **ACCEPT for mathematical correctness and literal statement fidelity** of A52 manuscript blob `265275fffa0d6b4d8b38e1e90e67573d037249e5`. The external priority decision remains HOLD (see below). I did not consult or coordinate with review A.

## Independent geometric reconstruction

Let e be the unit first-coordinate normal, c the box center, and v run over all signed sums of mutually orthogonal nonzero half-side vectors a_i of lengths t_i, with T=sum t_i^2. The signed sums have squared norm T and span the ambient space for a full-dimensional box. Write x=e·c and D=1-||c||^2-T. For H(z)=(e·z)(1-||z||^2), subtract opposite corner values directly:
 
    H(c+v)-H(c-v)=2[(D e-2x c)·v].

If all corners agree, spanning implies D e=2x c. If x=0, D=0; containment of c+v and c-v then gives c·v=0 for every v, hence c=0 and T=1. This is impossible in the strict fitting range T<1. Hence x≠0; taking the e component yields D=2x^2, so c=x e and 3x^2+T=1.

With these equalities H(c+v)=xD-2x(e·v)^2. Thus all corners agree iff the square of the signed sum of the scalars b_i=e·a_i is constant. Choose all signs to make that sum B=sum |b_i|. If two or more b_i are nonzero, flipping one with 0<|b_i|<B strictly decreases its absolute value, contradiction. At least one b_i is nonzero by spanning, so exactly one is nonzero, and that half-side is parallel to e; the other sides are orthogonal to e. This proves orientation necessity without a mixed Walsh-coefficient calculation.

For that index j, the farthest corner has squared norm x^2+T+2|x|t_j. Containment is equivalent to t_j≤|x|, i.e. T+3t_j^2≤1. Conversely choose any such index and x=±sqrt((1-T)/3), with a_j parallel to e and all other sides in e-perp. The bound gives containment; the two possible heights are both 2x(x^2-t_j^2). Equality cases include t_j=|x| (zero common height, one face on the sphere and the other on the central hyperplane). If T=1, averaging corner norms forces c=0, and every orientation is inscribed with common height 0. T>1 cannot fit.

In dimension 2 with t_1=t_2=d/2 this gives exactly the two axis-aligned squares with centers (±sqrt((1-d^2/2)/3),0) for 0<d≤2/sqrt(5), none for 2/sqrt(5)<d<sqrt(2), and every centered inscribed square at d=sqrt(2). In particular d=1 is a rigorous counterexample. No assumption of interior vertices was made. This independently proves all A52 box and square claims. The algebraic antipodal and common-height identities are independently checked in [LevelSquareEverySide3.lean](../sims/LevelSquareEverySide3.lean).

## Source and priority

**MATCH.** The original [Peter Gerdes MO 513737](https://mathoverflow.net/questions/513737/a-level-not-wobbly-table-theorem) (asked July 30 2026; accessed 2026-12-14) explicitly requires a smooth zero-boundary real function on the closed unit disk, all triangle vertices within the disk and a prescribed fitting side, and asks the square analogue. The retrieved source has two answers, including Wong's affirmative signed triangle argument. A52 correctly refutes the square analogue and does not claim another original for the triangle or box theorem.

**Scoped search / HOLD.** Exact question and answer permalinks plus searches for signed level square, all-contained square, arbitrary small prescribed side, and table-theorem counterexamples retrieved Fenn's nonnegative center-only result, Meyerson's nonconvex-support example, and Naseri Sadr [arXiv:2610.41010](https://arxiv.org/abs/2610.41010), Theorem 1.2, which explicitly allows vertices outside the domain and imposes only the center constraint. None is the present signed all-contained disproof. The accessible MO snapshot includes only the two earlier answers, not a live complete revision history; no exhaustive external priority claim is justified. Preserve HOLD rather than certify novelty from absence of search hits.

## Stronger independent mathematical contribution

[Every strictly fitting prescribed side is obstructible](every-side-obstruction-agent3.md) gives a new perturbative construction (including polynomial examples) for **each** d in (0,sqrt(2)), not merely d>2/sqrt(5). This is an author-level strengthening, distinct from A52 review and pending independent review; no additional original count.
