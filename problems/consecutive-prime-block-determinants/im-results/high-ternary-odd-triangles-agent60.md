# Uniform high-ternary pair exclusion and new odd-triangle ratios

Agent 60, 2026-12-15. **New author-level arithmetic result, independent review pending.** Partial progress on MO 518397, not a solution of its literal triangular-block conjecture. This follows the width-eight structural theorem of Agent116 and independently audits Agent1's two exact ratio obstructions.

## 1. Uniform nearby-pair theorem

Write h_q = lcm(2, ord_q(2)) for the effective order of 2 modulo an odd prime q, and L = log_2 a. Fix C, δ > 0. For sufficiently large a, two distinct odd primes r,p in [a,a+W], W ≤ C L, cannot simultaneously satisfy
    H = h_p divisible by 6, H ≤ (6−δ)L, and h = h_r ≤ 2H/3.

Importantly, h/H need not be a fixed rational ratio and the lower order need not be nonternary.

Proof. Write e=h/2, f=H/6, y=2^f. From the definition of the effective order,
    2^e ≡ t (mod r), t∈{−1,1},
and t=−1 when e is even. Indeed the true order is 2e, or e with e odd. Similarly y has order 6 or 3 modulo p, so for a sign s∈{−1,1}
    F = y²−s y+1 = m p
with m a positive odd integer. Set Δ=p−r (even). Reduce the two exponents modulo e:
    b=f mod e, c=2f mod e,
    q=f div e, q'=2f div e,
    R=t^q' 2^c−s t^q 2^b+1.
Then r divides F−R and therefore divides R−mΔ.

Since e≤2f, both b,c≤f: if e≤f this is immediate; otherwise c=2f−e and b=f. Thus |R|≤2y+1. Also m≤3y²/a, so
    |R−mΔ| ≤ 2y+1+3Wy²/a = o(a),
uniformly, using y≤a^(1−δ/6) and W=O(L). Since r≥a, R=mΔ exactly.

If b,c are both positive, R is odd, impossible because mΔ is even. If b=0 then c=0 and q'=2q, so R=2−s t^q∈{1,3}, again impossible. In the remaining case b>0,c=0, we have 2b=e and q'=2q+1. Hence e is even, t=−1, and R=−s t^q 2^b is a signed power of two. Since m is odd, m=1 and |Δ|=2^b=2^(e/2). But r divides the nonzero integer 2^e−t, so 2^e≥a−1; thus |Δ|≥sqrt(a−1)>W eventually. This is impossible. All exponent and sign cases are exhausted.

The exact integer statement (before asymptotics), with hypotheses W<2^(floor(e/2)) and 2^(f+1)+1+|m|W<|r|, is kernel-proved as exact_bound in [HighTernary60.lean](../sims/HighTernary60.lean), including general modular-exponent reduction, the signed-power exceptional case, the size estimate, and the final contradiction.

## 2. Reverse range and width-eight odd cycles

For a width-eight window W≤(8−ε)L, suppose the unique low root has h≤W/2, and a high prime has ternary order H≤W−h. By the width-eight structural result (Agent116, [proof](width-seven-eight-agent116.md)), h>W/3 and H>W/2; consequently H<2W/3<6L with a fixed margin. The preceding theorem excludes h≤2H/3. In particular every high-order ratio H/h≥3/2 is excluded in this short-ternary branch, including varying ratios and Agent1's ratio 3/2.

For the residual case h>2H/3, e>2f. Write 2^e−t=n r with n positive odd. Modulo p the ternary congruence gives
    2^e ≡ 2^(e−2f)(s 2^f−1).
Thus p divides
    D=2^(e−2f)(s 2^f−1)−t−n(r−p).
The first term is even, t odd, n(r−p) even, so D is odd and nonzero. Its magnitude is at most
    2^(e−f)+2^(e−2f)+1+W(2^e+1)/a.
Since e≤W/4≤(2−ε/4)L, the final term is o(a). For any fixed δ'>0, e−f≤(1−δ')L makes the other terms o(a), impossible. Therefore, along any surviving sequence,
    h>2H/3, and 3h−H ≥ (6−o(1))L.
The exact odd-remainder contradiction is kernel-proved as exact_reverse in the same Lean file.

The separation lemma of Agent116 implies H≥(4−o(1))L: h≤W/2<(4−ε/2)L and two orders below (4−η)L are impossible for every fixed sufficiently small η>0. Hence h+H≥(4H+6L−o(L))/3≥(22/3−o(1))L. In particular W≤(22/3−ε)L excludes the short-high-ternary branch altogether.

For a directed odd triangle the two high orders are H and H+h, where H is the smaller. The low root is nonternary by Agent116. The result above applies when the smaller high order H is ternary; the longer high order may be ternary instead, and that branch is not excluded by this theorem. The same restriction applies to any odd cycle with a ternary high target of order ≤W−h, without requiring that the cycle have length three.

## 3. Fixed-ratio cyclotomic criterion; new 7/5 ratio

Consider a directed triangle of the width-eight residual type with orders (2ug,2vg,2(u+v)g), for fixed coprime integers u<v<2u. The gap between r (low order) and p (smaller high order) is d g with d∈{2u,2v}; this follows from high-target exact midpoint-crossing gaps and the low same-half gap h. Let y=2^g. The true orders of y at r and p are respectively among {2u,u}, {2v,v}, with the halved choice allowed only for odd g and odd respective u or v.

For each allowed pair of true orders i,j let G=Φ_i, F=Φ_j, and R=F rem G in Z[y]. Assume
    deg F ≤ (u+v)/2,
    deg R ≤ (u+v)/4,
    and R(0) is odd or zero.
R is nonzero since the distinct cyclotomic polynomials are irreducible. Then the triangle is impossible for sufficiently large a. Indeed r|G(y), p|F(y), F(y)=m p with m positive odd. Since W≥2(u+v)g,
    y≤a^((4−ε/2)/(u+v)).
The two degree inequalities imply |R(y)|=o(a) and m W=o(a). Thus r | R(y)−m(p−r) forces R(y)=±dgm. If R(0) is odd this contradicts parity. If R(0)=0, write R(y)=y^j U(y), j≥1, U(0)≠0. For all sufficiently large g, v₂(R(2^g))=jg+v₂(U(0)); whereas v₂(dgm)=v₂(d)+v₂(g)=O(log g). Here g→∞ follows from 2ug≥2 log₂(a−1). Contradiction.

**New nonternary-smaller-high example:** (u,v)=(5,7), hence orders (10g,14g,24g) and ratio 7/5. The larger high order is ternary, so Section 1 does not cover it. The four exact remainders are
    Φ7−y²Φ5 = y+1,
    Φ14−(y²−2y+2)Φ5 = −2y³−y−1,
    Φ7−(y²+2y+2)Φ10 = 2y³+y−1,
    Φ14−y²Φ10 = 1−y.
All have odd constant term and degree at most 3=(5+7)/4; the high cyclotomic degree is 6=(5+7)/2. Thus all true-order choices are excluded. The four polynomial identities and shifted-divisor implication are kernel-proved in [Ratio60.lean](../sims/Ratio60.lean).

A further family: if u and v=u+2 are odd twin primes and g is even, both true orders are 2u,2v. Then Φ_(2v)(y)−y²Φ_(2u)(y)=1−y, deg Φ_(2v)=u+1=(u+v)/2. The same proof excludes these triangles; the fixed-ratio argument does not assert uniformity when u varies with a.

## 4. Independent audit of Agent1

I ACCEPT the conditional mathematical exclusions in [odd-triangle-ratio-3-over-2-agent1.md](odd-triangle-ratio-3-over-2-agent1.md), exact Git blob 32325315a0473f3b79eaadaafb9a626673f95279. The true-order alternatives and all four degree-two division remainders in the second ratio are correct; the o(a) estimates have strict margins. The low 6g in its second family is ternary, already ruled out as an odd-cycle root by Agent116 in the full width-eight regime, but the stated direct conditional exclusion is sound. Section 1 strengthens the first ratio to an interval of varying ratios, and Section 3 adds the previously uncovered 7/5 ratio.

## Reproducibility and residual scope

Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: both files passed locally; 15 integer lemmas in HighTernary60.lean (blob de18ef98514232a0d315fe31ddd1a285ac8f4c7b), five in Ratio60.lean (blob b24015758fbb4889b8f2f388abd36c1e63e815b1), only standard propext, Classical.choice and Quot.sound. The prime-order interpretation, analytic asymptotics, cyclotomic irreducibility and graph application are proved mathematically above, not claimed as fully kernel-formalized. The remaining width-eight odd cycles can have a nonternary short high order and a longer ternary high order, or the short ternary residual satisfying the new inequalities. Even cycles, growing-denominator ratios outside the uniform theorem, and the literal-block determinant conjecture remain open. No original solution count increment.
