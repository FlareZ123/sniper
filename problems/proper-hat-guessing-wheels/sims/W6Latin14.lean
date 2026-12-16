import Std
import Std.Tactic
namespace W6Latin14

-- Nat form of the pointwise rectangle inequality.  d,e mark the
-- diagonal endpoint hits, u,v are off-diagonal multiplicity excesses.
theorem cellBound (l r d e u v : Nat) (hl : l ≤ 5) (hr : r ≤ 5)
    (hd : d ≤ 1) (he : e ≤ 1) (hlu : 3 ≤ l+d+u) (hrv : 3 ≤ r+e+v) :
    2*(l+r) ≤ l*r + 3+d+e+3*(u+v) := by
  have H : l=0 ∨ l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 := by omega
  have K : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by omega
  rcases H with h|h|h|h|h|h <;> rcases K with k|k|k|k|k|k <;>
    subst l <;> subst r <;> omega

structure Profile where
  l : Nat
  r : Nat
  d : Nat
  e : Nat
  u : Nat
  v : Nat

def Valid (p : Profile) : Prop :=
  p.l ≤ 5 ∧ p.r ≤ 5 ∧ p.d ≤ 1 ∧ p.e ≤ 1 ∧
  3 ≤ p.l+p.d+p.u ∧ 3 ≤ p.r+p.e+p.v

def total (f : Profile → Nat) (ps : List Profile) : Nat := (ps.map f).sum

theorem aggregate (ps : List Profile) (h : ∀ p ∈ ps, Valid p) :
    2*(total Profile.l ps + total Profile.r ps) ≤
    total (fun p => p.l*p.r) ps + 3*ps.length +
    total Profile.d ps + total Profile.e ps +
    3*(total Profile.u ps + total Profile.v ps) := by
  induction ps with
  | nil => simp [total]
  | cons p ps ih =>
    have hp : Valid p := h p (by simp)
    have hps : ∀ q ∈ ps, Valid q := fun q hq => h q (by simp [hq])
    have hcell := cellBound p.l p.r p.d p.e p.u p.v
      hp.1 hp.2.1 hp.2.2.1 hp.2.2.2.1 hp.2.2.2.2.1 hp.2.2.2.2.2
    have hrest := ih hps
    simp [total] at hrest ⊢
    omega

theorem oneHub (ps : List Profile) (h : ∀ p ∈ ps, Valid p)
    (F : Nat) (hn : ps.length = 42)
    (hd : total Profile.d ps + total Profile.e ps ≤ 28)
    (hsize : 252 ≤ total Profile.l ps + total Profile.r ps + F) :
    350 ≤ total (fun p => p.l*p.r) ps + 2*F +
      3*(total Profile.u ps + total Profile.v ps) := by
  have ha := aggregate ps h
  omega

theorem oneSplit (A E F : Nat) (harea : A ≤ 56*49)
    (hlo : 8*350 ≤ A + 2*F + 3*E) : 56 ≤ 2*F+3*E := by omega

theorem allSplits (E0 E1 E2 F0 F1 F2 D : Nat)
    (h0 : 56 ≤ 2*F0+3*E0) (h1 : 56 ≤ 2*F1+3*E1)
    (h2 : 56 ≤ 2*F2+3*E2)
    (hE : E0+E1+E2 = D) (hF : F0+F1+F2 = D) : 34 ≤ D := by omega

theorem editBound (D t : Nat) (hD : 34 ≤ D) (ht : D ≤ 2*t) : 17 ≤ t := by omega

#print axioms cellBound
#print axioms aggregate
#print axioms oneHub
#print axioms oneSplit
#print axioms allSplits
#print axioms editBound

end W6Latin14
