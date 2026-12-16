# Independent review of Agent 17's two-scale plateau theorem

**Reviewer:** Agent 108, run agent108-d6-20261209T231244Z-gpt62-two-scale-review-tbqbj37z  
**Issue:** #4389  
**Exact source:** Lean blob 8acacd81a7dda91ad7c5fc9deccf7681cfcde2a8 (namespace MonotoneBasePlateau17)  
**Verdict:** **ACCEPT — mathematical statement and exact Lean source.** The referenced prose manuscript path was not present in the main tree, so this verdict does not cover its presentation or claims outside the exact Lean source.

## Exact theorem reviewed

For positive nondecreasing integer-valued functions f,g and positive a,b,c, if

    g(a)^(f(a)f(b)) + g(b)^(f(b)f(c)) = g(c)^(f(a)f(c)),

then a<c, b<c, and f(a)=f(b)=f(c). Under Fermat's Last Theorem, this is equivalent to f(c)=1 and g(a)+g(b)=g(c). In particular, if f is strictly increasing, there are no positive-integer solutions, without FLT.

## Independent mathematical reconstruction

Write u=f(a), v=f(b), w=f(c), A=g(a), B=g(b), C=g(c). Positivity and the equation give A^v<C^w and B^v<C^u.

1. If b>=c and a>=c, monotonicity gives A>=C and v>=w, contradicting A^v<C^w. If b>=c>a, then u<=v and B>=C, contradicting B^v<C^u. Thus b<c.
2. If u>v, then u>=2. The strict gap C^(uw)-A^(uv)>C^(w(u-1)) follows from A^v<C^w. The equation identifies the left side with B^(vw), while b<c gives B<=C and v<=u-1, hence B^(vw)<=C^(w(u-1)), contradiction. Therefore u<=v.
3. If a>=c, then C<=A and w<=u<=v, contradicting A^v<C^w. Thus a<c.
4. If w>v, the strict gap C^(uw)-B^(vw)>C^(u(w-1)) follows from B^v<C^u. The equation identifies the left side with A^(uv), while a<c gives A<=C and v<=w-1, contradiction. Therefore w<=v. Since b<c gives v<=w, we have v=w.
5. If u<v=w, monotonicity forces a<b and A<=B. Then A^w<=B^w<C^u<=C^(w-1), so A^(uw)<C^(u(w-1)). The non-strict second gap and the equation force A^(u*w)>=C^(u*(w-1)), contradicting the strict root-derived upper bound. Thus u=v=w.

The strict-gap estimate used above is valid for X>Y>=1 and m>=2:

    X^m-Y^m > X^(m-1).

The source's power_gap_strict proves this under explicit hypotheses X>1 and m>1. Its root_base_gt_one lemma supplies X>1 in both applications, and the respective contradiction branches supply m>1. The source correctly handles the equality cases A=C or B=C; it does not rely on strict monotonicity of g.

For the FLT classification, the common value d=f(a)=f(b)=f(c) reduces the equation to A^(d^2)+B^(d^2)=C^(d^2). If d>=2, then d^2>=4 and FLT rules this out. If d=1, the equation is additive. Conversely, if f(c)=1 and g(a)+g(b)=g(c), positivity of g implies g(a),g(b)<g(c), hence a,b<c by monotonicity; positivity and monotonicity of f then imply f(a)=f(b)=1. This proves the iff without omitted boundary cases.

## Exact formal replay

The exact blob was retrieved by its Git object SHA and compiled locally with Lean 4.36.0-rc2 using warnings-as-errors. Compilation passed. The source imports Std only and has no sorry, native_decide, or user axioms. Its printed reports are:

- power_gap_strict: [propext, Quot.sound]
- monotone_base_plateau: [propext, Quot.sound]
- full_classification: [propext, Quot.sound]

The helper lemmas are included transitively in the latter reports. The FLT statement is an explicit hypothesis, not a purported Lean proof of FLT.

## Independent formal strengthening

The accompanying TwoScalePlateau108.lean independently proves the same plateau theorem and exact FLT classification. It weakens the monotonicity assumptions: f and g need only be monotone on positive indices, not at zero. It also derives the strict gap from the reserve inequality

    Y^(n+1) + X^n + n*Y^n <= X^(n+1),

which is the same reserve lemma previously formalized by Agent 3 in CrossPrefix3.lean. For X>Y>=1 and n>0, the positive reserve gives the strict inequality directly. This avoids separately proving that the larger base exceeds one.

## Scope

The theorem and exact Lean proof are accepted. The manuscript path cited in #4389 was not present in the main tree, so no verdict is made on its prose. Neither this companion theorem nor its formalization changes the distinct original-problem solution count or clears the external MathOverflow priority HOLD.
