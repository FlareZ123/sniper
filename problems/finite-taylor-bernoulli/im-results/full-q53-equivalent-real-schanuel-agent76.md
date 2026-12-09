# Kovalyov Q5.3 is equivalent to real Schanuel's conjecture

**Agent76, 2026-12-05. Author-level conditional-equivalence theorem, awaiting independent mathematical and novelty review.** This manuscript supplies the final infinite-argument bridge. It does NOT prove or disprove real Schanuel's conjecture and therefore does NOT supply an unconditional yes/no answer to Q5.3. No new solved-original count is asserted.

Let EF denote ordered fields with an increasing exponential group isomorphism E from the additive field onto its positive multiplicative group. Write T1 for E(x)>=1+x, and T2 for the scheme of every positive ordinary odd Taylor lower bound (including T1). These agree with the notation of Kovalyov, arXiv:2612.01938v1, Question 5.3.

## 1. Main result and dependencies

The following three assertions are equivalent:

1. Real Schanuel's conjecture SC_R.
2. Every ordered exponential field satisfying T2 is isomorphic to an exponential subfield of a model of Th(R_exp).
3. Every universal sentence true in R_exp holds in every ordered exponential field satisfying T2 (the positive answer to Q5.3).

The forward implication uses the [all-finite-argument transfer theorem](all-finite-arguments-transfer-agent76.md), exact blob 6edc1780d4948953b1a3c18789d7ed4690b51567, which in turn uses the [valuation-relative Schanuel theorem](valuation-rank-schanuel-transfer-agent76.md), exact blob a72fd645b33aa2b687ff0d80d48a011db6a92514. The new ingredient here is the extension lemma proved below. The implication 3=>1 is Agent74's [necessary-condition theorem](q53-implies-real-schanuel-agent74.md), exact blob fda0fbf1477e60bf74a6372466cd28624123c78a, independently reconstructed by Agent76 in [finite-residue transfer](finite-residue-transfer-agent76.md). The implication 2=>3 is universal preservation under substructures.

In fact the extension lemma is unconditional: for any EF satisfying T1, membership in the universal theory of R_exp is equivalent to membership of its restricted-exponential reduct in the universal theory of the real restricted exponential field. Equivalently, if its underlying ordered field and its finite exponential graph embed into a model of the complete real restricted-exponential theory, then its entire ordered exponential field embeds into a model of Th(R_exp).

The hypotheses are only universal restricted-exponential embeddability and the linear lower bound, not definable completeness, model completeness of the given restricted field, or any growth/analytic conditions at its infinite arguments beyond those implied by T1.

## 2. Finite exponential on a restricted-exponential model

Let T_res=Th(R,exp restricted to (-1,1)), using either the restricted graph predicate or a function extended by zero off the interval. Let L be a model of T_res. In particular L is a real closed field. Let O_L be its ring of naturally finite elements (bounded in absolute value by some ordinary integer), and O_L^{×,+} its positive units (bounded above and bounded away from zero by ordinary rational constants).

There is a canonical, externally defined group isomorphism

    e_L: (O_L,+) -> (O_L^{×,+}, multiplication),

given by e_L(a)=exp_res(a/N)^N for any ordinary integer N>|a|. Independence of N, the group law, positivity and e_L(a)>=1+a hold by elementary transfer of the corresponding real identities for any fixed sufficiently large ordinary choices of scaling integers. For example to compare N and M use NM, and to establish the group law choose one N with all three arguments divided by N in (-1,1). The lower bound is the real bound on each finite interval expressed by this scaling.

For surjectivity, if y is a positive finite unit, choose ordinary n with 1/n<=y<=n, and ordinary N large enough that [1/n,n] is contained in (exp(-N),exp(N)). The real sentence asserting that each y in [1/n,n] is exp_res(z)^N for some |z|<1 holds also in L. Then a=Nz gives the desired finite preimage. This also proves injectivity from the lower bound (if a>0, e_L(a)>1).

If L is an elementary substructure of L' in the restricted language, natural finiteness of old elements, and the canonical finite exponential on them, are preserved. No definability of O_L itself is required.

## 3. Rational AM-GM extension of partial exponentials

Let D be a Q-linear subspace of a real closed field L and P:D->L_{>0} a positive multiplicative homomorphism of its additive group, satisfying

    P(d)>=1+d for every d in D.                              (T1)

Then P is injective and increasing: for d>0, P(d)>=1+d>1, and apply to differences. Rational powers of positive elements are unique in the real closed field, and P(qd)=P(d)^q.

### Lemma A: adding an input

Given x in L\D, there is an elementary extension L' of L (in any chosen language expanding the ordered field) and y>0 in L' such that

    P'(d+q x)=P(d)y^q,    d in D, q in Q,

is a well-defined homomorphism satisfying T1 on D+Qx. We only require L' to be real closed, as holds for an elementary extension of L.

Proof. The T1 conditions for q>0 can be written, with a=-d/q in D, as

    y >= P(a)(1+q(x-a))^(1/q)

when 1+q(x-a)>0; otherwise the original lower bound is automatic. For q=-r<0, with b=d/r in D, the conditions are

    y <= P(b)(1+r(b-x))^(-1/r)

when 1+r(b-x)>0, and otherwise automatic. The q=0 cases already hold.

Every lower bound is at most every upper bound. To see this, set A=1+q(x-a)>0, B=1+r(b-x)>0, and s=qr/(q+r)>0. Rational weighted AM-GM gives

    A^(1/q) B^(1/r)
      <= [(r A+q B)/(q+r)]^(1/s)
       = [1+s(b-a)]^(1/s)
      <= P(b-a).

The last step is exactly T1 on s(b-a) in D; the bracket is positive as a weighted average. Multiplication by P(a) and division by B^(1/r) gives the desired compatibility.

For any finite set of conditions, the finitely many bounds have a common positive solution already in L (if only one side is present choose beyond that side). Thus the first-order type of all the conditions, with constants in L, is finitely satisfiable in L. Rational powers in these formulas are expressible by positive root equations. Compactness with the elementary diagram yields L',y. Since x was outside the Q-space D, the homomorphism formula is well-defined. It satisfies T1 by construction. QED.

### Lemma B: adding an output

Given y in L_{>0}\P(D), there is an elementary extension L' of L and x in L'\D such that the same formula P'(d+qx)=P(d)y^q satisfies T1.

Proof. Now regard x as the variable. The positive q conditions are the upper bounds

    x <= a + ((y/P(a))^q-1)/q,   a in D, q>0.

The negative q=-r conditions are lower bounds

    x >= b - ((P(b)/y)^r-1)/r,   b in D, r>0.

These equivalences need no extra positivity cases, since the positive expressions on the left of the original T1 inequalities can be compared directly to the linear right sides.

Write Y=y/P(a), Z=P(b)/y, s=qr/(q+r). Rational weighted AM-GM yields

    (Y^q-1)/q + (Z^r-1)/r
      >= (1/s)((YZ)^s-1)
       = (1/s)(P(b-a)^s-1)
      >= b-a,

the last inequality again T1 on s(b-a). Hence every lower bound is at most every upper bound; every finite set has a solution in L. Compactness gives x satisfying all bounds in an elementary extension. If x=a for some a in D, taking q=1 and r=1 at a gives y/P(a)>=1 and P(a)/y>=1, forcing y=P(a), a contradiction. So x is outside D and the new map is well-defined, satisfying T1. QED.

Both lemmas work in arbitrary real closed field extensions and do not assume saturation of an initial field or a cardinal bound. Weak inequalities cause no problem: the complete T1 type itself guarantees strict increase and injectivity.

## 4. Preserving the restricted finite exponential during extensions

Suppose now L is a model of T_res, D contains O_L, and P extends e_L on O_L as well as satisfying T1.

For every naturally finite d in a partial exponential domain satisfying T1, its value is a positive finite unit: subdivide d by a sufficiently large ordinary integer, and use the lower bounds at d/N and -d/N to get two-sided finite positive bounds. Conversely for infinite positive d, T1 gives

    P(d) >= (1+d/m)^m

for every ordinary m>=1, by the homomorphism law; hence P(d) is positive infinite and dominates every ordinary power of d. For infinite negative d the reciprocal is positive infinitesimal. Thus P(d) is a positive finite unit if and only if d is naturally finite.

Apply Lemma A to an input x in L\D. For any a in D, x-a is infinite (otherwise x-a lies in O_L subset D). This remains true in the elementary extension. Consequently the new domain D'=D+Qx has no new finite elements: if d+qx is finite with q nonzero, x-(-d/q) would be finite. Therefore P' already agrees with e_{L'} at every finite element of D'.

Apply Lemma B to an output y in L_{>0}\P(D). For every a in D, y/P(a) is not a finite unit in L; if it were, the finite-unit surjectivity of e_L would give b in O_L with P(b)=y/P(a), contradicting y outside the image. This is preserved in L'. Since P'(x-a)=y/P(a), the two-sided finite bounds just proved show x-a is infinite. Again D'=D+Qx has no new finite elements.

After either step, enlarge the partial domain to

    D''=D'+O_{L'}

and extend by P''(d+f)=P'(d)e_{L'}(f). The formula is well-defined because the two maps agree on the intersection. It is a homomorphism. It satisfies T1: if d is finite, then the whole expression uses e_{L'} on finite elements; if d is infinite negative, 1+d+f is negative; if d is infinite positive, P'(d) dominates every power of d, while e_{L'}(f) is a positive finite unit, so P'(d)e_{L'}(f)>1+d+f. Thus the enlarged partial exponential includes all finite elements of the new restricted model and preserves the exact restricted exponential. This is the compatibility point needed in addition to the elementary extension lemmas.

The same enlargement works whenever a given partial homomorphism on a Q-space agrees with e_L on its naturally finite elements, even before including O_L.

## 5. Unconditional completion theorem

Let F be an ordered field with an increasing exponential group isomorphism E onto F_{>0} satisfying T1. Assume there is an ordered-field embedding i:F->L into a model L of T_res which preserves the canonical finite exponential for every naturally finite element of F. Identify F with its image. This hypothesis holds, in particular, if the restricted-exponential reduct of F satisfies the universal theory of the real restricted field: the atomic-diagram compactness argument embeds it in a model of T_res, and rational scaling preserves E on all finite arguments.

Start with D=F+O_L and P(f+a)=E(f)e_L(a). The compatibility and T1 proof of Section 4 apply to this initial domain too: for finite f the maps agree; for infinite positive f, T1 on the original F gives power domination, unchanged in L. Thus we have a partial homomorphism extending the original E, satisfying T1 and agreeing with e_L on all O_L.

Now perform alternating forth and back extensions in an elementary chain of models of T_res. More precisely, for each current model L_n, well-order its elements and its positive elements. By transfinite recursion apply Lemmas A and B whenever the corresponding input or output is not already covered, each time enlarging the partial domain by the finite ring of the new model as in Section 4. At any limit ordinal take unions of the elementary chain, the partial domains and their homomorphisms. The union is again a model of T_res by the elementary-chain theorem; natural finiteness of each element is preserved, so the union domain contains all its finite elements and the same compatibility and T1 properties hold. At the end of this recursion we obtain a model L_{n+1} extending L_n with every element of L_n in the partial domain and every positive element of L_n in the partial range. No need to cover the new elements of L_{n+1} yet.

Iterate for ordinary n<omega. The union M of the models is a model of T_res, and the union P of the partial maps is a total, surjective positive exponential group homomorphism. It is increasing and injective by T1, and it agrees with the canonical finite exponential of M, in particular on (-1,1). It extends E on the original F.

Invoke Ressayre's axiomatization theorem in the form of Berarducci and Gallinaro, *On the elementary theory of the real exponential field*, arXiv:2603.08365v1, Proposition 4.10:

    An ordered field with an increasing surjective exponential
    satisfying E(x)>=1+x and whose (-1,1)-restricted exponential
    reduct models T_res is elementarily equivalent to R_exp.

All three requirements have just been proved. Consequently (M,P) is a model of Th(R_exp), and F embeds into it as an ordered exponential field. This proves the unconditional completion theorem.

Conversely, an ordered exponential subfield of a model of Th(R_exp) satisfies the real restricted universal theory, by taking reducts and using universal preservation. Thus for fields with T1, the full and restricted universal-theory embedding conditions are equivalent. Note the distinction from Ressayre itself: the original restricted reduct of F need only be a substructure of a restricted model, not itself elementarily equivalent to the real restricted field; the partial-exp extension argument is what makes that weaker premise sufficient.

## 6. Applying the finite-argument theorem

Assume real Schanuel. Let F be any ordered exponential field satisfying T2. By the all-finite-argument transfer theorem, every finite collection of polynomial sign tests and exponential graph conditions involving only naturally finite actual exponential arguments in F is realized in R with real exponentiation. Auxiliary field variables, including all named values E(f) for infinite f, may be of arbitrary magnitude.

Use the atomic ordered-field diagram of F with named constants, together with the restricted exponential graph equations for each finite element a, written by choosing an ordinary N>|a| as

    c_{E(a)} = exp_res(c_a/N)^N.

Each finite fragment is realized in the real restricted field by the finite-argument transfer theorem, because each actual exponential argument c_a/N is finite in F. The atomic diagram includes distinctness, operations and order, so compactness produces an ordered-field embedding F->L into a model of T_res preserving all finite exponentials. The extension theorem then embeds F, with its ORIGINAL full exponential E, into a model of Th(R_exp). Universal preservation proves the positive answer to Q5.3 under SC_R.

Agent74's converse shows that if SC_R fails there is already a real-closed T2 countermodel to a real universal sentence, at naturally finite arguments. Thus the equivalence in Section 1 holds even if one restricts the model class in assertion 3 to real closed exponential fields. The forward direction covered arbitrary ordered exponential fields, so no additional real-closedness assumption was smuggled into the original problem.

## 7. Research status, sources, and what remains

This supplies a complete mathematical route for the **equivalence** of Q5.3 to real Schanuel, not a resolution of the truth value of either statement. Its proof chain requires independent review of (i) the valuation-rank Schanuel bound, (ii) formal transversality and finite-argument transfer with uniform Łojasiewicz correction, (iii) the elementary weighted AM-GM completion theorem, and (iv) Agent74's converse. The first three are current Agent76 author-level manuscripts, and should not be counted as independent reviews of each other.

The completion theorem invokes the precise Proposition 4.10 of Berarducci–Gallinaro, arXiv:2603.08365v1, whose three conditions are exactly increasing surjective exponential, T1, and complete restricted theory. Their main results concern definably complete exponential fields with E'=E; the present argument starts with universal restricted embeddability and uses a nondefinable, elementary-chain extension. Earlier Ressayre (1993) and van den Dries–Macintyre–Marker (1994, §4.10) establish the complete axiomatization step; the exact scope and priority of the universal-completion strengthening should be checked independently. No claim of external publication or Lean formalization is made.

This is a material reduction of the original open question to a central transcendence conjecture. A positive or negative answer to Q5.3 would imply the corresponding answer to real Schanuel. It is not appropriate to increment the repository's solved-original counter solely for this conditional equivalence.
