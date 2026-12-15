import Std
namespace OddDoubleCut140
abbrev Bit := Fin 2
abbrev Res := Fin 4
abbrev Ty := Fin 4

def bx (x y : Bit) : Bit := Fin.ofNat 2 (x.val+y.val)
def f (t : Ty) : Nat := t.val%2
def n (t : Ty) : Nat := t.val/2
abbrev legal (t : Ty) (L : Res) : Prop := if f t=1 then L.val%2=1 else L.val=2*n t

def beta (delta : Bit) (a b : Ty) : Bit := Fin.ofNat 2 (1+delta.val+f a+f b)
def alpha (delta : Bit) (a b : Ty) : Bit := Fin.ofNat 2 (1+delta.val+n a+n b)

def ra (x q p : Bit) (L : Res) : Res := Fin.ofNat 4 (1+x.val+q.val+p.val+L.val)
def rb (y q p delta : Bit) (L : Res) : Res := Fin.ofNat 4 (1+y.val+q.val+(bx p delta).val+L.val)
abbrev lift (a b : Ty) (delta x y : Bit) (U V : Res) : Prop :=
  ∃ (q p : Bit) (L M : Res), legal a L ∧ legal b M ∧
    ra x q p L ≠ rb y q p delta M ∧ ra x q p L ≠ U ∧ rb y q p delta M ≠ V

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem baseline_lift : ∀ (a b : Ty) (delta x y : Bit) (U V : Res),
    alpha delta a b = beta delta a b → bx x y = beta delta a b →
    (¬ (delta.val=1 ∧ f a=0 ∧ f b=0 ∧ U=V)) → lift a b delta x y U V := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem wrong_sign_lift : ∀ (a b : Ty) (delta x y : Bit) (U V : Res),
    alpha delta a b ≠ beta delta a b → bx x y ≠ beta delta a b →
    U.val%2 ≠ V.val%2 →
    ((delta.val=1 ∧ f a=0 ∧ f b=0) → U.val/2=n a) →
    lift a b delta x y U V := by decide

-- A proper internal low orientation and a fixed first-end high whenever
-- that terminal's two internal incidence bits can have even sum.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flexible_first : ∀ (a b : Ty) (delta x y eta hi : Bit),
    bx x y=beta delta a b → eta.val=(1+x.val+f a)%2 →
    ∃ (q p : Bit) (L M : Res), legal a L ∧ legal b M ∧
      (ra x q p L).val%2=eta.val ∧ (ra x q p L).val/2=hi.val ∧
      (rb y q p delta M).val%2=1-eta.val := by decide

-- Complementing odd-ambient incidence bits and the flexible shift maps
-- the residue to 1-R modulo four; this preserves genuine inequalities.
set_option maxHeartbeats 0 in
theorem odd_gauge : ∀ (d2 : Res) (r4 : Res) (L : Res),
    Fin.ofNat 4 (d2.val+((2*d2.val+1+4-r4.val)%4)+((4-L.val)%4)) =
    Fin.ofNat 4 (1+4-((d2.val+r4.val+L.val)%4)) := by decide

#print axioms baseline_lift
#print axioms wrong_sign_lift
#print axioms flexible_first
#print axioms odd_gauge
end OddDoubleCut140
