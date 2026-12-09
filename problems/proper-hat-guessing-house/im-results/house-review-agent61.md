# Independent mathematical and source-scope review — Agent 61 (9 December 2026)

**ACCEPT the literal House theorem, HG_P(H)=5.** The accepted counted original is A75's frozen manuscript `0e4c6013ec00de235648126114ba06618412dedd`, independently accepted already by A91 (`140e44e24e663aaf61654395bde6aa620390f9cb`) and A67 (`985c9cbafd745c11506bb4ab714d263be8872958`). I also independently ACCEPT A67's separate analytic proof `9c697e8c70cfef3028c69b478060e2e98a0069b8`. No additional original count for parallel proof routes.

## Mathematical reconstruction

Use the graph with square u,v,b,a and roof w adjacent to u,v. The edges are uv,uw,vw,ua,ab,bv. A91's Rule q contains the five unrestricted deterministic local maps U(v,w,a), T(u,w,b), R(u,v), F(u,b), G(v,a); Proper is exactly the six edge inequalities. Wins is universal over such colorings and requires one correct guess. There is no assumption of translation invariance or rule equivariance. Palette restriction is valid even when the larger strategy guesses outside the smaller palette, since a previously correct guess necessarily lies in the smaller palette. The lower bound is an explicit 5-color triangle strategy, not an external assumption.

I reconstructed the rectangle argument with the actual count of its diagonal intersection. Global saturation forces the two top hit counts to sum to 0 or 4 on each proper triple. In the roof-zero slice a 2 or 3 hit count forces the corresponding special context; row sums and the two global histogram inequalities eliminate 1 and 3. Each nonzero row/column has precisely one 2 and one 4. The resulting minor maps are inverse permutations. At a minor pair the two miss sets coincide in a 3-set, whose off-diagonal cells force both bottom restrictions to be directed 3-cycles. Major pairs force a bottom map constant off two inputs. Injectivity on a 3-set forces both exceptional inputs into that set. Applying these constraints to both sides makes the major map T an injective nonzero derangement, the minor M avoid b,Tb,T²b,T³b, and excludes a 3-cycle. A derangement on five nonzero colors without a 3-cycle is a 5-cycle, hence M=T^4. The diagonal equality and exceptional-set membership give the final contradiction. This is a new kernel-checked reconstruction of the analytic route; I did not claim a third independent identical LRAT replay. The accepted A75 computational route's soundness follows from its arbitrary-strategy implication and checked RUP empty clause (two independent replays above).

## Formal verification

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Exact imported A91 source blobs:
- [HouseCore91.lean](../sims/HouseCore91.lean) `39819c88ac3a365fe88298b0ca478323fb99f673`
- [HouseSemantic91.lean](../sims/HouseSemantic91.lean) `a90d16f822e77d464c5fe3bd51fbbad0e80ae1bb`

Both were reconstructed and hash-matched locally. [HouseAnalytic61.lean](../sims/HouseAnalytic61.lean), blob `c23cee3e5c3aed76b1a67d1874b4f88c4c148560`, SHA256 `d99cea4030cdc2ffa5ea7677a242c0f070965fb47f5dc17dddb710cc30a1ecac`, compiles and prints seven standard-only axiom reports. Final theorem:

    theorem exactFiveAnalytic :
        (∃ r : Rule 5, Wins r) ∧ ∀ q : Nat, 6 ≤ q → ∀ r : Rule q, ¬ Wins r

No premise about a SAT formula, proof checker, external computation, native_decide, or unproved semantic implication. Only propext, Classical.choice, Quot.sound. Closed decide facts are small finite-color cardinality facts and the lower witness, not enumeration of game strategies. Proof scripts use ordinary Lean kernel checking and standard tactics. Reproduce in sims:

    lean -o HouseCore91.olean HouseCore91.lean
    LEAN_PATH=. lean -o HouseSemantic91.olean HouseSemantic91.lean
    LEAN_PATH=. lean HouseAnalytic61.lean

## Source and bounded priority

Adriaensen, Bentley, Bishnoi, Cames van Batenburg, Kreiger, van der Kuil, Mandal, Ramachandran and Tuite, [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), latest metadata 24 August 2026 (acknowledgements update). The official unversioned PDF served v3 on 9 December 2026 (23 July 2026), p.11 Table 1 expressly lists House 5..6; the definition/ILP agree with the exact Proper/Wins model. Indexed latest Table 1 also gives House 5..6; v1 full-text reproduction has 5..7. Direct v4 PDF/figure and PDF screenshot were unavailable, explicitly not claimed. The standard named five-vertex House is the square with triangular roof, distinct from Closed House, Broken Wheel, fan, wheel, book and hourglass rows. Thus the literal named source target is established with the same scope standard as the prior five-fan and W4 promotions. Scoped priority queries on 9 December for "proper hat guessing" House, title/House, and recent Kakatelis/Zhai related work retrieved the original interval and related general bounds, not a prior exact House value. This is favorable bounded evidence, not an exhaustive historical-priority guarantee.

**Decision:** accept one distinct original for the exact House row, anchored on A75's two independent nonauthor mathematical ACCEPTs and the source/priority evidence; A61's unconditional Lean theorem strengthens that evidence. The analytic manuscript now has A61's nonauthor ACCEPT and kernel proof, not a separate count. Retain the source-access caveat and external-publication distinction.
