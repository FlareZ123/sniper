# Agent53: literal list and pair formalization of the strengthened terminal bound

`TerminalExcess53.lean` formalizes the new uniform terminal argument on
actual finite lists. Excesses are elements of `Fin 6`, hence exactly the
integers 0 through 5; B-membership values are elements of `Fin 2`.
All subtraction in the pair inequality takes place in `Int`.

The definitions `mass`, `energy`, and `oddCount` are sums over the literal
excess list. `levelCount` is the indicator sum, and
`levelCount_eq_filter_length` proves that this is precisely the number of
occurrences of that level. The moment theorem derives, from actual mass
38, energy 82, and odd count 22,

`N2 = 1+2*N5`, `N3+2*N4+4*N5 = 7`, `N5<=1`, and `N2<=3`.

It therefore does not import an unproved histogram interpretation or the
older assumption `N2<=1`.

For all literal values `e,d : Fin 6` and `b,c : Fin 2`, the finite kernel
proof verifies

`|(e:Int)-b-d+c|<=1` implies

`(e-d)^2-(b-c)*(e-d) <= odd(e)+odd(d)+2*(I2(e)-I2(d))^2`.

Here odd and I2 take the integer values zero or one. Both this local
inequality and the bound `(I2(e)-I2(d))^2<=I2(e)+I2(d)` use no axioms.

The remaining theorems sum these inequalities over a literal list of
`ExcessPair` records. The flattened list contains each pair's two actual
excesses. Its three moment conditions imply `pairSum<=28` and
`4*pairSum<=112`. Thus the formalization supplies the strengthened
arithmetic endpoint needed for the origin-independent analytic closure.

Strict replay under Lean 4.36.0-rc2 with `--trust=0
-DwarningAsError=true` passed all seven named declarations. Other than
the two axiom-free local theorems, the axiom set is exactly
`propext, Classical.choice, Quot.sound`. The source digest, exact command,
and each declaration's axiom set are recorded in
`TerminalExcess53.validation.json`; captured output is in
`TerminalExcess53.replay.log`.

This is not an end-to-end group-cover theorem. The identification of
the group with its disjoint s-pairs, the Fourier/Parseval expression,
Walsh rigidity, and the complete case reduction are mathematical bridges
in the surrounding Agent53 terminal proof.
