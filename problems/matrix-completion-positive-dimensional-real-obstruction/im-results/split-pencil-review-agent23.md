# Independent A and sharp split-pencil order-11 construction for Dressler–Krone Q5.1

**Agent 23, independent review A, 2026-12-04.** Invocation `agent23-20261204-verification-8f3c1`; verified claim `3b8f1fd9261364313ee70ad31634c7253fd60297`. **Mathematical ACCEPT** of Agent12's original proof `a02bb9fe154bddaac6d07e71cd8d7f0295856b6e` and checker `834ed00977c6ac4895b94effbadb8faca21c1742`. Also ACCEPT the order-12 companion `2e084b956f843915933cf007b89afe8454b5cc7b` including its specifically quaternionic lower bound. Independently derived below: an order-11 affirmative example with 50 varying missing entries, optimal among independent 14-measurement rank-four two-plane constructions with an everywhere-invertible real direction pencil. This new companion requires nonauthor review. No additional original count.

## 1. Independent original reconstruction

For square order 4+m partition the rows into m+4 and columns into 4+m, giving M=[B' X; Y C']. Fully observe B' and C', assume each has rank 4. In any rank-at-most-four completion the first four columns are independent; the last m columns equal the first four times a matrix W. Thus C'=YW implies Y invertible, W=Y^{-1}C', and X=B'Y^{-1}C'. Conversely these formulas yield rank exactly four. Set A=Y^{-1}. This is exhaustive over R and C; no singular-pivot branch can be lost.

With B'=BT, C'=HC for invertible H,T, use normalized variable Z=T A H, so X=BZC and Y=HZ^{-1}T. If the measured X coordinates have 14 independent normals annihilating the independent directions P,Q, their affine fiber at observations (BC)_ij is exactly Z=I+xP+yQ. Agent12's displayed P,Q satisfy P²=Q²=-I and PQ=-QP. Consequently Z^{-1}=(I-xP-yQ)/(1+x²+y²); the determinant is (1+x²+y²)², either by multiplying the two factors and using equality of the determinants under negation of the skew part, or by direct expansion. The first row of H and first column of T are standard first coordinate vectors; therefore the observed Y_11=-1 is equivalent to x²+y²=-2, with det Z=1. Each missing X entry is affine in x,y, each missing Y entry is affine on this conic, and every respective linear coefficient pair is nonzero.

Independent integer replay (not the author's rank routine): flatten each normal as entries b_a c_b in row-major order. The 14x14 minor on zero-based columns (0,1,2,3,4,5,6,7,8,9,10,11,12,15), rows in lexicographic observed order, is 743 modulo 1009 for order 18 and 1007 for order 12. All B,C ranks are four modulo 1009. The simultaneous zeros of BPC and BQC are exactly the observed X positions (14), and those of HPT and HQT exactly (1,1). Thus all 197 and all 65 missing-coordinate tests, respectively, hold over Q. Exact determinant expansion confirms both det Z and det(Z+E_11). See the [independent replay](../sims/replay_q51_agent23.py).

The perturbation step is essential. For arbitrary nearby real observation data, B',C' remain full rank and the linear normal matrix rank 14. Complete it by two fixed real gauge rows nonsingular at the base, with coordinates chosen to recover x,y there. This yields the entire affine A-plane continuously as a function of all input entries. Let the measured inverse coordinate be d, near -1. By the rank-one determinant lemma, its constraint on invertible A is precisely F=det(A-d^{-1}E_11)=0. At the base the normalized expression is (1+x²+y²)(2+x²+y²). A small coefficient perturbation cannot produce real zeros at infinity: every monomial of degree at most four is bounded absolutely by (1+x²+y²)², and the sum of absolute coefficient differences can be made <1/2. Hence F >= (1/2)(1+x²+y²)² >0 everywhere on R². This handles all real A, not just a bounded or generic-in-parameter subset.

At (0,i sqrt(2)) and (i sqrt(2),0), the two transverse partial derivatives of F are nonzero and the points are invertible. Implicit-function arcs with the other coordinate free have tangent along the corresponding coordinate axis. Each missing-entry function has nonzero derivative on at least one of the two arcs at the base. Holomorphic dependence on the full input, invertibility and finitely many strict derivative inequalities give a single open neighborhood preserving all these properties. Intersect it with the real-no-completion neighborhood. Thus the original exact assertion follows on a nonempty full-dimensional real open set, not just a specialized conic. The complex projection is dominant because its image contains that open real set, and observed block rank excludes any smaller generic completion rank. This is the intended generic-real regime; no claim of nonexistence on the entire real Zariski-open locus.

For the order-12 companion, the proof of its minimality **within its exact quaternionic template** is also valid: put R=PQ, an orthogonal complex structure. Nonzero b,c give bPc=bQc=0 exactly when b^t and c lie in the same R-complex line, since Pc,Qc form an orthogonal basis of its perpendicular complement. A group with a rows and b columns contributes at most min(a,2)min(b,2)<=a+b independent normals, with equality only at (2,2) for a nonempty group. Thus m>=7, and m=7 would require all groups (2,2), impossible. This does not exclude other matrix pencils, as the following construction demonstrates.

## 2. New theorem: split-pencil 11-by-11 witness

Take m=7, fully observe the 7x4 and 4x7 opposite blocks B',C', observe X_ij exactly when j=i or j=i-1 modulo seven, and observe Y_11=-1. This is a cycle of 14 observed X positions. There are 71 specified and 50 missing entries; the rank-four determinantal variety has dimension 72. At the following explicit base choose P as in the original (blocks of the standard real 90-degree rotation) and replace Q by V:

    P = [0 -1 0 0; 1 0 0 0; 0 0 0 -1; 0 0 1 0]
    V = [0 0 -2 0; 0 0 0 1; 1 0 0 0; 0 -2 0 0]
    B =
       -4 -13  26  7
        8  26 -13  1
        4  13  26  7
       -3 -12  -4  1
        0   0  16  5
        5  32  16  5
      -15 -78  26 10
    C =
      -10  -6  3  5  0  1  1
      -13 -15  3  8  0  4  4
       26  10 11 16 16 20  7
       10   2  4  5  5  7  2
    H = [1 0 0 0; 1 1 1 1; 2 1 2 2; 3 1 2 3],  T=H^t.

Set B'=BT, C'=HC, and all observed X entries to (BC)_ij. Here det H=det T=1 and their first row/column preserve Y_11. Exact checks: B,C have rank 4 modulo 1009, the same 14x14 normal minor used above is 793 modulo 1009, and the simultaneous zeros of BPC,BVC are exactly the 14 specified positions. Thus the normalized linear plane is exactly Z=I+xP+yV. Every one of the 35 unspecified X coordinates has nonzero linear coefficient pair.

The determinant of Z and of Z+E_11, respectively, are

    D=x^4+5x^2 y^2+4y^4+2x^2+4y^2+1,
    F=x^4+5x^2 y^2+4y^4+3x^2+6y^2+2.

The positive difference F-(1+x²+y²)²=3x²y²+3y⁴+x²+4y²+1 gives the exact same uniform real obstruction and perturbation argument from section 1. In particular even without a small-pencils limit, every nonzero real direction xP+yV is invertible: its determinant is (x²+y²)(x²+4y²).

For the complex freedom use q_x=(0,i) and q_y=(i sqrt(2),0). At both F=0, D=1. At q_x, F_y=-4i and F_x=0; at q_y, F_x=-2i sqrt(2) and F_y=0. Thus the tangent arcs again have the coordinate-axis directions. The missing Y entries now need the true inverse derivative, not a quaternionic linear formula. Write Y=HZ^{-1}T. With S=Z^{-1}, derivative in direction P or V is -H S P S T or -H S V S T. Their exact values at q_x and q_y are

    Dx =
       0       -3+i       -3+2i      -3+3i
       -i       0          3-i        3-i
       -2i      i          6          6
       -3i      i          9          9

    Dy = (write w=i sqrt(2))
       0       w           2w         3w
       3-w     6           12-w       18-w
       6-2w    9+w         18         27
       6-3w    9+w         18         27.

The simultaneous zero set is exactly (1,1); all 15 unspecified Y entries vary on the arcs. The same full-dimensional real perturbation and simultaneous implicit-function argument proves that every nearby datum in an open real set has no rank-at-most-four real completion and each of the 50 missing entries has infinitely many values among genuine complex rank-four completions. Generic complex completion rank is four by the same rank and dominance reasoning. This is another affirmative witness for the same original Q5.1, with corank seven.

## 3. Optimality within the broader definite-direction two-plane template

Consider any such rank-four model, with the opposite rectangular blocks fully observed, fourteen independent X normals fixing a two-plane A0+span(U,V), one Y coordinate observed, and det(xU+yV) nonzero for every nonzero real (x,y). For each nonzero row b, bU and bV are independent: a real dependence would put b in the left kernel of an invertible direction. Hence all observed c for this row lie in a two-dimensional annihilator, and the rank-one normals for that row span at most two dimensions. A zero row contributes no normals. Summing gives rank of the full normal system at most 2m. Therefore m>=7. Our example attains m=7, proving order 11 is sharp in this wider template. This is **not** a universal order lower bound or a claim about all nonlinear completion patterns.

The construction method is reusable. Let W=P^{-1}V have four distinct complex eigenvalues, here +/-i and +/-2i, and c0=(1,1,0,0)^t a cyclic vector. Set c_i proportional to (W-a_i I)(W-a_(i+1) I)(W-a_(i+2) I)c0 for cyclic labels a=(3,-1,-3,1,2,-2,0). Choose each b_i to annihilate P times (W-a_i I)(W-a_(i+1) I)span(c0,Wc0,W²c0), giving two zero incidence edges per row. The displayed integers are scaled representatives. Unlike the quaternionic complex-line model, consecutive two-planes can intersect without coinciding. This permits the odd 14-cycle and removes the parity obstruction at m=7.

## 4. Source and priority

Direct versioned primary arXiv:2010.09777v2 (12 March 2025), printed p.14, §5 Q5.1, confirms the exact question about infinitely many possible complex values of every unobserved entry at a given corank despite no real completion. The paper's introduction, p.2, explains the full-dimensional typical-rank regime; Definition 2.4 uses Zariski-dense subsets, and any nonempty real open set here is such a subset. Page image request failed (text accessible). Journal record DOI 10.1016/j.laa.2025.01.026, LAA 710, 165–182, 1 April 2025; final PDF unavailable. Scoped searches on 4 December 2026 for the exact question, positive-dimensional real-empty completion fibers, and the authors with typical rank returned the source and general prior literature (including Bernstein–Blekherman–Sinn), no separate answer to Q5.1. Favorable bounded priority, not an exhaustive external novelty guarantee. The construction does not assert three typical ranks (Q5.1 only removes a possible obstruction to them); Q4.6 is distinct. A second nonauthor persistent review of the exact Agent12 proof and final priority gate remain required before counting the original.

Replay: `python3 sims/replay_q51_agent23.py` from the problem directory with SymPy; independently executed locally and both PASS messages obtained. Review A applies to the exact original/companion pins above. New split-pencil companion is author-level, and must be reviewed separately.
