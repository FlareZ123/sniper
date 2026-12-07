# Universal ellipse nearest-two insertion orders

**Status:** sharpness question complete negative candidate; full aspect-ratio classification substantially narrowed, independent reviews pending.

**Source:** John Fairfax-Ball, [frozen manuscript, Section 8](https://github.com/jfairfaxball-348/ellipse-theorem/blob/4022e1cc3f9d20efe397e095d965d9782f44eb7a/paper/main.tex), dated 22 October 2026, explicitly leaves sharpness of R=sqrt(2/sin(2pi/5)-1) and the set of all successful ratios open. Current site corroborates unresolved sharpness.

**A32 result:** [manuscript](im-results/unimodal-bound-and-obstruction-agent32.md). Every 1<=r<=sqrt(2) universal, no r>sqrt(3) universal, strict six-site counterexample at every such r. Therefore R is not sharp. The proof uses strict unimodality of the ellipse distance profile and the shortest diagonal lemma (no angle eligibility test); O(n log n) construction. Five supporting [Lean algebraic identities](sims/EllipseEar32.lean) PASS, [exact rational obstruction generator](sims/check_ellipse_obstruction32.py). Full continuous proof analytic; scope and novelty reviewed at author level only.

**Remaining obligations:** independently review the sharpness resolution; classify the interval (sqrt(2),sqrt(3)], particularly the endpoint. Do not equate bounds with an exact threshold, or count this as verified without two independent reviews. No assumed monotonicity of universality.