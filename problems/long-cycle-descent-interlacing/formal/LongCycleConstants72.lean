import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- Rational arithmetic by cross-multiplication, with positive denominators.
No normalization or external evaluator is used in the certificates. -/
structure QR where
  num : Int
  den : Int

def qi (x : Int) : QR := ⟨x,1⟩
def qadd (a b : QR) : QR := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def qneg (a : QR) : QR := ⟨-a.num,a.den⟩
def qsub (a b : QR) : QR := qadd a (qneg b)
def qmul (a b : QR) : QR := ⟨a.num*b.num,a.den*b.den⟩
def qdiv (a b : QR) : QR := ⟨a.num*b.den,a.den*b.num⟩
def qsq (a : QR) : QR := qmul a a
def qlt (a b : QR) : Prop := a.num*b.den < b.num*a.den
def qle (a b : QR) : Prop := a.num*b.den ≤ b.num*a.den
instance (a b : QR) : Decidable (qlt a b) := inferInstanceAs (Decidable (_ < _ : Prop))
instance (a b : QR) : Decidable (qle a b) := inferInstanceAs (Decidable (_ ≤ _ : Prop))

def v (d : Nat) : QR := ⟨6-(d : Int),4⟩
def th (d : Nat) : QR :=
  qsub (qi (d+4)) (qdiv (qsq (qadd (qi d) (v d))) (qi (d+4)))
def mm (d : Nat) : QR :=
  qdiv (qsub (qadd ⟨25,4⟩ (qsq (v d))) (th d)) (qmul (qi 2) (v d))
def cc (d : Nat) : QR :=
  qdiv (qadd (qi 2) (qmul ⟨25,16⟩ (qi d))) (qi (15-(d : Int)))
def gap (d : Nat) : QR := qsub (qsub (th d) (qsq (v d))) (qmul (qi 4) (cc d))
def convexEnd (d : Nat) : QR :=
  qsub (qmul (qi 2) (qsq (mm d))) (qmul (qi 2) (qmul (v d) (mm d)))

theorem starting_quadratics : ∀ d : Fin 6,
  0 < (v d.val).den ∧ 0 < (th d.val).den ∧
  0 < (mm d.val).den ∧ 0 < (cc d.val).den ∧
  0 < (gap d.val).den ∧ 0 < (convexEnd d.val).den ∧
  qlt (qi 0) (v d.val) ∧ qlt (v d.val) (qi 4) ∧ qle (qi 0) (mm d.val) ∧
  qlt (qi 0) (gap d.val) ∧ qlt (convexEnd d.val) (gap d.val) ∧
  qle (qdiv (qadd (qi 4) (qmul ⟨25,16⟩ (qi d.val))) (qi (30-(d.val : Int)))) (cc d.val) := by
  decide

theorem late_threshold : qlt ⟨25,4⟩ (qsub (qi 8) ⟨16,10⟩) := by decide

theorem cutoff_margin : qlt (qdiv ⟨9,50⟩ (qsub (qi 1) ⟨9,6950⟩)) ⟨1,5⟩ := by decide

#print axioms starting_quadratics
#print axioms late_threshold
#print axioms cutoff_margin
