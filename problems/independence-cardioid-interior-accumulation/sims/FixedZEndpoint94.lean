import Lean

/-!
Exact scalar certificate for the fixed-z endpoint calculation in
`agent114-fixed-parameter-normalization.md`.

`QZ` represents Q[zeta] in the basis (1,zeta), with zeta^2=zeta-1.
Fractions are deliberately unreduced. `feq`/`qeq` compare them by cross
multiplication; all denominators used below are separately checked nonzero.
-/

structure Frac where
  n : Int
  d : Int
  deriving Repr, DecidableEq

def fzero : Frac := ⟨0, 1⟩
def fone : Frac := ⟨1, 1⟩
def fint (n : Int) : Frac := ⟨n, 1⟩
def fadd (x y : Frac) : Frac := ⟨x.n*y.d + y.n*x.d, x.d*y.d⟩
def fneg (x : Frac) : Frac := ⟨-x.n, x.d⟩
def fsub (x y : Frac) : Frac := fadd x (fneg y)
def fmul (x y : Frac) : Frac := ⟨x.n*y.n, x.d*y.d⟩
def finv (x : Frac) : Frac := ⟨x.d, x.n⟩
def fdiv (x y : Frac) : Frac := fmul x (finv y)
abbrev feq (x y : Frac) : Prop := x.n*y.d = y.n*x.d
abbrev fvalid (x : Frac) : Prop := x.d ≠ 0

structure QZ where
  a : Frac
  b : Frac
  deriving Repr, DecidableEq

def qzero : QZ := ⟨fzero, fzero⟩
def qone : QZ := ⟨fone, fzero⟩
def qint (n : Int) : QZ := ⟨fint n, fzero⟩
def qadd (x y : QZ) : QZ := ⟨fadd x.a y.a, fadd x.b y.b⟩
def qneg (x : QZ) : QZ := ⟨fneg x.a, fneg x.b⟩
def qsub (x y : QZ) : QZ := qadd x (qneg y)
def qmul (x y : QZ) : QZ :=
  ⟨fsub (fmul x.a y.a) (fmul x.b y.b),
   fadd (fadd (fmul x.a y.b) (fmul x.b y.a)) (fmul x.b y.b)⟩
def qnorm (x : QZ) : Frac :=
  fadd (fadd (fmul x.a x.a) (fmul x.a x.b)) (fmul x.b x.b)
def qinv (x : QZ) : QZ :=
  ⟨fdiv (fadd x.a x.b) (qnorm x), fdiv (fneg x.b) (qnorm x)⟩
def qdiv (x y : QZ) : QZ := qmul x (qinv y)
def qsq (x : QZ) : QZ := qmul x x
abbrev qeq (x y : QZ) : Prop := feq x.a y.a ∧ feq x.b y.b
abbrev qvalid (x : QZ) : Prop := fvalid x.a ∧ fvalid x.b

def zetaPlus : QZ := ⟨fzero, fone⟩
def zetaMinus : QZ := ⟨fone, fneg fone⟩
def minusOne : QZ := qint (-1)

def cValue (b : QZ) : QZ := qadd qone (qdiv minusOne (qsq b))
def dValue (b : QZ) : QZ := qadd qone (qdiv minusOne (qsq (cValue b)))
def hValue (b : QZ) : QZ := qadd qone (qdiv minusOne (qsq (dValue b)))
def hReduced (b : QZ) : QZ :=
  qdiv (qsub (qmul (qint 5) b) (qint 6)) (qadd (qint 3) (qmul (qint 5) b))

theorem zetaPlus_root : qeq (qsub (qsq zetaPlus) zetaPlus) minusOne := by decide
theorem zetaMinus_root : qeq (qsub (qsq zetaMinus) zetaMinus) minusOne := by decide
theorem zetaPlus_cube : qeq (qmul (qsq zetaPlus) zetaPlus) minusOne := by decide
theorem zetaMinus_cube : qeq (qmul (qsq zetaMinus) zetaMinus) minusOne := by decide
theorem zeta_pair_product_one : qeq (qmul zetaPlus zetaMinus) qone := by decide
theorem zeta_conjugates_sum_one : qeq (qadd zetaPlus zetaMinus) qone := by decide

theorem zetaPlus_valid : qvalid zetaPlus := by decide
theorem zetaMinus_valid : qvalid zetaMinus := by decide
theorem zetaPlus_nonzero : ¬ qeq zetaPlus qzero := by decide
theorem zetaMinus_nonzero : ¬ qeq zetaMinus qzero := by decide

theorem zetaPlus_square_valid : qvalid (qsq zetaPlus) := by decide
theorem zetaMinus_square_valid : qvalid (qsq zetaMinus) := by decide
theorem zetaPlus_square_norm_valid : fvalid (qnorm (qsq zetaPlus)) := by decide
theorem zetaMinus_square_norm_valid : fvalid (qnorm (qsq zetaMinus)) := by decide
theorem zetaPlus_square_norm_nonzero : (qnorm (qsq zetaPlus)).n ≠ 0 := by decide
theorem zetaMinus_square_norm_nonzero : (qnorm (qsq zetaMinus)).n ≠ 0 := by decide

theorem cPlus_valid : qvalid (cValue zetaPlus) := by decide
theorem cMinus_valid : qvalid (cValue zetaMinus) := by decide
theorem cPlus_square_valid : qvalid (qsq (cValue zetaPlus)) := by decide
theorem cMinus_square_valid : qvalid (qsq (cValue zetaMinus)) := by decide
theorem cPlus_square_norm_valid : fvalid (qnorm (qsq (cValue zetaPlus))) := by decide
theorem cMinus_square_norm_valid : fvalid (qnorm (qsq (cValue zetaMinus))) := by decide
theorem cPlus_square_norm_nonzero : (qnorm (qsq (cValue zetaPlus))).n ≠ 0 := by decide
theorem cMinus_square_norm_nonzero : (qnorm (qsq (cValue zetaMinus))).n ≠ 0 := by decide

theorem dPlus_valid : qvalid (dValue zetaPlus) := by decide
theorem dMinus_valid : qvalid (dValue zetaMinus) := by decide
theorem dPlus_square_valid : qvalid (qsq (dValue zetaPlus)) := by decide
theorem dMinus_square_valid : qvalid (qsq (dValue zetaMinus)) := by decide
theorem dPlus_square_norm_valid : fvalid (qnorm (qsq (dValue zetaPlus))) := by decide
theorem dMinus_square_norm_valid : fvalid (qnorm (qsq (dValue zetaMinus))) := by decide
theorem dPlus_square_norm_nonzero : (qnorm (qsq (dValue zetaPlus))).n ≠ 0 := by decide
theorem dMinus_square_norm_nonzero : (qnorm (qsq (dValue zetaMinus))).n ≠ 0 := by decide

theorem reducedPlus_denominator_valid : qvalid (qadd (qint 3) (qmul (qint 5) zetaPlus)) := by decide
theorem reducedMinus_denominator_valid : qvalid (qadd (qint 3) (qmul (qint 5) zetaMinus)) := by decide
theorem reducedPlus_norm_valid : fvalid (qnorm (qadd (qint 3) (qmul (qint 5) zetaPlus))) := by decide
theorem reducedMinus_norm_valid : fvalid (qnorm (qadd (qint 3) (qmul (qint 5) zetaMinus))) := by decide
theorem reducedPlus_norm_nonzero : (qnorm (qadd (qint 3) (qmul (qint 5) zetaPlus))).n ≠ 0 := by decide
theorem reducedMinus_norm_nonzero : (qnorm (qadd (qint 3) (qmul (qint 5) zetaMinus))).n ≠ 0 := by decide

theorem hValuePlus_valid : qvalid (hValue zetaPlus) := by decide
theorem hValueMinus_valid : qvalid (hValue zetaMinus) := by decide
theorem hReducedPlus_valid : qvalid (hReduced zetaPlus) := by decide
theorem hReducedMinus_valid : qvalid (hReduced zetaMinus) := by decide
theorem hValuePlus_exact : qeq (hValue zetaPlus) (hReduced zetaPlus) := by decide
theorem hValueMinus_exact : qeq (hValue zetaMinus) (hReduced zetaMinus) := by decide

theorem hValues_product_is_31_over_49 :
  qeq (qmul (hValue zetaPlus) (hValue zetaMinus)) (⟨⟨31,49⟩, fzero⟩ : QZ) := by decide

theorem hValuePlus_nonzero : ¬ qeq (hValue zetaPlus) qzero := by decide
theorem hValueMinus_nonzero : ¬ qeq (hValue zetaMinus) qzero := by decide

#print axioms hValues_product_is_31_over_49
