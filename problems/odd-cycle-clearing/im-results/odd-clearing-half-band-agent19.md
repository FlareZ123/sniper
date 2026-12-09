# Exponentially widened extremal clearing band on odd cycles

Agent 19, 2026-12-02 — structural companion to the unconditional odd-cycle clearing candidate, not an additional original-problem count. Independent review pending. This supersedes the narrower range in the exact [extremal band manuscript](odd-clearing-extremal-band-agent19.md), blob 82be49e43b33aa2d0bb0785effbf4c0ff44b3885. The signed certificate lemmas and normalization table are in the [complete clearing manuscript](odd-clearing-complete-agent19.md), blob b6769cbb222709dd489be3e7d7ebb0ffb4f2ea20.

## Theorem

Let n>=7, B=2^n, N=2n+1, T=3B-2, M=T-1. For **every integer deficit 1<=d<=B/2-10**, a configuration on C_N of mass U=T-d is nonclearable if and only if it is a descendant, by exactly d-1 legal moves, of a pure stack of M pebbles. Equivalently, for some vertex r its distance weight V_r(c)=sum_v 2^dist(r,v) c_v is at most M and divisible by 3. The root is unique, its other pebbles lie within distance floor(log_2 d), and the number of labeled obstructions is
```
N [z^(d-1)] (1-z^3)^(-1) product_(j=1..floor(log_2 d)) (1-z^(2^j-1))^(-2).
```
For n=6 and d=1,2, and the all-order first-two-layer classification, retain the previous manuscript's theorem and finite replay, including the C3/C5 exceptions. The new band is exponential in n and replaces min(B/8,6n) by B/2-10. No ASH assumption.

## Proof

The pure-stack obstruction, descent from it, and converse construction from the distance-weight criterion are exactly Section 1 of the pinned extremal manuscript. We prove that every configuration outside the criterion clears using the same signed recipes, with the following sharpened estimates.

### 1. Enlarge the admissible balanced-root set

Set
```
cap=max(floor((U+3N)/2),3B/2-3),
h=U-cap-B=min(B/2-3n-floor((d+5)/2),B/2+1-d).
```
Since d<=B/2-10 and n>=7, the second term is >=11; the first is >=B/4-3n+5/2, which is >11 at n=7 and increases thereafter. Hence h>=11. There is a root with pile x>=4 and both arm masses <=cap by the heavy balanced-root lemma (the light mass is <=3N, and U>=5B/2+8>3N). Choose an admissible root of largest pile. The earlier opposite-tip rerooting argument still applies with this enlarged cap, so both tips t_A,t_D are <=x. We have x+m_i>=B+h, and cap>=3B/2-3.

Use q_i=m_i-t_i for interior mass, w_i=sum_{j=1}^{n-1}2^j c_(i,j), p_i=w_i-q_i for weighted penalty. Then q_i<=p_i and w_i<=2p_i. As before, let s be the normalized alternating residue around the root.

### 2. Large-tip normalization: constant debt on a proportional tip

Use the identical normalization prefix and definitions of t'_i,e_i,L_i from the pinned manuscripts. Each tip decreases by at most 6 during the prefix. The bounds on L_i and their sum are unchanged. The one-positive-debt argument is unchanged because h>=11. For two positive debts, a nonpositive root score requires
```
L_A+L_D>=B+2-d,
t_A+t_D>=2B-2d-5,
x>=B-d-2>=B/2+8.
```
At least one normalized tip is therefore >=B-d-8>=B/2+2. Denote the smaller and larger normalized tips by t'_s,t'_l (in this order even if the original tip ordering differs).

Write G(s)=2s-3 for s<=1 and floor(s/2)-1 otherwise, as in the original inward estimates. G is monotone and is a pointwise lower bound on F. For a positive good normalized tip t', the inward message after contraction and all remaining interior piles is at least G^n(t'), because every added pile is nonnegative. Every good normalized arm, including empty tip, has debt <=B-3 by the generic minimum bound on the contracted length-(n-1) arm. For n>=7,
```
G^n(B/2)=-9,      G^n(B-2)=-3,
G^n(11)=3-B/2,    G^n(6)=3-3B/4.
```
Indeed in the positive regime G(v)+2=floor((v+2)/2); the first two identities follow by reaching 2 after n-3 or n-2 iterations respectively, then iterating G. The last two follow from G^3(11)=-1 and G^2(6)=0 and the negative affine recurrence.

If t'_s>=11, combined debt <=(B/2-3)+9=B/2+6<x. Otherwise t_s<=t'_s+6, and the other original tip is at least 2B-2d-11-t'_s>=B+9-t'_s. Since original tips <=x,
```
x>=B+9-t'_s,   t'_l>=B+3-t'_s.
```
If 6<=t'_s<=10, the combined debt <=3B/4-3+9=3B/4+6 < B-1 <=x, since B>=128. If t'_s<=5, then x>=B+4, t'_l>=B-2, so the combined debt <=(B-3)+3=B<x. All cases contradict the assumed nonpositive score. The normalization prefix gives nonzero residue, so every large-tip case clears.

### 3. Small-tip cases other than the three sharpened exceptions

The same 165-state table gives a legal normalization or the 17 exceptional triples. For any successful normalization, L_i<=9: one-debt margin h+2-9>0, two-debt margin B+2-d-18>0 since U>=5B/2+8. Every cheap two-term exception is affordable as before, using 2B<=U+2-t_A-t_D, x+q_i>=B+h-9 and x>=4. The (1,1,2) sweep retains its positive score, since B-1-d>0. Thus just (0,0,0), (1,1,1), and (1,0,1) require revised estimates.

### 4. Both tips empty and normalized residue zero

Take the arm A with p_A>=p_D, as in the earlier extremal proof, and target adjacent piles (2,1) using R=C_A(2), P=C_D(1), K=R+P. The low-term cases and reset of R are excluded exactly as before (U>=2B+3 and x+q_i>=B+h). If both costs are high and the recipe fails, K>=x+3 by congruence, and
```
K+q_A+q_D>=3B+1-d,
R+q_A>=2B+1-d, P+q_D>=B+1-d.
```
The reset refinement excludes a reset on R, since its reset bound is B+2 and d<=B/2-10. Therefore R=2B-w_A and p_D<=p_A<=d-1.

Here is the stronger no-reset argument for P. For any suffix of length k>=2, let j0=n-k+1 and let W_k be the sum of 2^j c_(D,j) over j>=j0 (excluding the tip). The straight linear candidate for that suffix cost is (B-W_k)/2^(n-k), an even integer. If it is <=2, then W_k>=B-2^j0. Since all these pebbles have depths >=j0,
```
p_D >= (1-2^(-j0))*W_k
    >= B-2^j0-B/2^j0+1
    >= B/2-1.
```
The final bound holds because a+B/a<=B/2+2 for 2<=a<=B/2 (equivalently (a-2)(a-B/2)<=0). This contradicts p_D<=d-1<=B/2-11. Thus each straight suffix candidate is >=4. Starting from I(1)=2, induction shows every recurrence uses the high linear branch I(s)=2s. Hence P=B-w_D, with no reset. Consequently K+q_A+q_D=3B-p_A-p_D, giving p_A+p_D<=d-1. Since s=0, V_r(c)=U+p_A+p_D is divisible by 3 and <=M. This is precisely the claimed obstruction criterion. If the criterion fails, the recipe must be affordable.

### 5. Both tips singleton, residue one

As in the earlier proof take p_A>=p_D, target (3,1), and write K=R+D, where R=C_A(2) and D is the short inward debt of the other arm. The low-term and reset cases are unchanged. In a failed both-high case the same estimates imply R=2B-w_A and p_D<=p_A<=d-1. We strengthen the earlier bound on D: for a nonempty interior with mass q and deepest occupied vertex at depth j, the generic inward bound at that effective length gives D<=2^(j+1)-3, whereas
```
p>= (2^j-1)+(q-1).
```
It follows that D+q<=2p (also valid for the empty arm). Therefore
```
K+q_A+q_D = 2B-p_A+(D+q_D)
           <=2B-p_A+2p_D <=2B+d-1.
```
Failure would give K+q_A+q_D>=U+1=3B-1-d because there are two tip pebbles. This would require 2d>=B, impossible. The recipe clears.

### 6. Single singleton tip, residue one: a two-sided bound for the fallback

Take t_A=1,t_D=0. First try outward delivery 0 toward A and inward from the D interior, with K=C_A(0)+D, where D is the short inward debt. If the outward term is low or D>0, the earlier cheap/combined bound still works: 5B/2-2<=U+1. If this recipe fails, D<=0 and C_A(0)>=K>=x+3. It cannot be a reset, because the reset bound C_A(0)+q_A<=B+1 contradicts x+q_A>=B+h-1. Thus
```
C_A(0)=3B/2-w_A,
x+w_A<=3B/2-3+D,
q_D>=3B/2-d+p_A-D.
```
Try the other recipe: send delivery 3 outward on D, keep A singleton, clear A interior inward. Its cost is K'=S+E with S=C_D(3), E the short inward debt of A. If S is low or reset, the previous cheap/combined bounds apply without change. Assume S high straight, hence S=3B-w_D. By the strengthened bound E+q_A<=2p_A from Section 5, in particular E<=2p_A. From w_D>=2q_D we obtain
```
K'<=3B-2q_D+E <=2d-2p_A+2D+E<=2d.
```
Let y be the near-root pile on D. Since w_D>=4q_D-2y, the second bound is
```
K'<=3B-4q_D+2y+E <= 2y-3B+4d.
```
Moreover S>=4 gives w_D<=3B-4, so
```
y>=2q_D-w_D/2>=3B/2-2d+2>=B/2+22>4.
```
Reroot at this adjacent pile y. The new arm masses are m_D-y+1<=cap and x+m_A-1=x+q_A<=3B/2-3<=cap, since the tips are (1,0). Thus it is an admissible heavy root, so y<=x by maximality. If y>=2d, the first bound gives K'<=y. If y<2d, then y<=3B-4d (using d<=B/2), and the second bound gives K'<=y. In either case K'<=y<=x. The residue-compatible final pair (1,3) clears. This eliminates the last exception without the former condition 2d<=h+3.

All cases now clear or meet the distance-weight obstruction condition. The equivalence follows from the pure-stack construction cited above. Uniqueness and enumeration are the same as Section 7 of the earlier manuscript: nonroot mass <=d-1, so the root pile is >U/2, and the weighted penalty is at most d-1 and congruent to d-1 modulo 3. This proves the claimed generating function and the entire enlarged band.

## Reproducible diagnostic (not a substitute for the analytic proof)

[Python constructive diagnostic](../sims/odd-clearing-half-band-agent19.py), exact tested blob 217ead6df0d762bc28596a69fe6133e3c7fb1ebb. The seed 19120742 gives 5,000 configurations per n=7..20, with deficits at 1,2,the upper bound and uniform random in the range, including sparse and dense distributions, near-obstruction distributions and adjacent reservoirs. On each sample the code either constructs the full signed move certificate (checks exact balance, directed reachability and residue) or proves the explicit obstruction criterion. The independent weight test at the maximum pile agrees with the returned classification. Run:
```sh
python3 odd-clearing-half-band-agent19.py
```
Actual output:
```
band diagnostics 70000 {'cheap-both': 2237, 'cheap-one': 6716, 'double-one': 343, 'empty-both': 5919, 'large-good': 8747, 'obstruction': 7590, 'single-zero': 1063, 'small-good': 37017, 'sweep': 368}
```
The analytic inequalities cover even branches not sampled (in particular the fallback). No extra original-solution count; the larger band is a novel candidate structural result requiring review.
