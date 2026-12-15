import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Review146

def decAll (n : Nat) (P : Fin n → Prop) (h : ∀ i, Decidable (P i)) : Decidable (∀ i, P i) :=
  match n with
  | 0 => isTrue (fun i => Fin.elim0 i)
  | n+1 => @decidable_of_iff _ _ Fin.forall_fin_succ.symm (@instDecidableAnd _ _ (h 0) (decAll n (fun i => P i.succ) (fun i => h i.succ)))

def decEx (n : Nat) (P : Fin n → Prop) (h : ∀ i, Decidable (P i)) : Decidable (∃ i, P i) :=
  match n with
  | 0 => isFalse (fun ⟨i, _⟩ => Fin.elim0 i)
  | n+1 => @decidable_of_iff _ _ Fin.exists_fin_succ.symm (@instDecidableOr _ _ (h 0) (decEx n (fun i => P i.succ) (fun i => h i.succ)))

local instance (n : Nat) (P : Fin n → Prop) [h : ∀ i, Decidable (P i)] : Decidable (∀ i, P i) := decAll n P h
local instance (n : Nat) (P : Fin n → Prop) [h : ∀ i, Decidable (P i)] : Decidable (∃ i, P i) := decEx n P h


def A : List (Fin 11) := [0,1,2,4,5,7]

def triple (s : Fin 11) : Prop :=
  ∃ x y z : Fin 11, x ∈ A ∧ y ∈ A ∧ z ∈ A ∧
    x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y + z = s

local instance (s : Fin 11) : Decidable (triple s) := by unfold triple; infer_instance

theorem triple_exact : ∀ s : Fin 11, triple s ↔ s ≠ 4 := by
  decide

theorem card_A : (A.eraseDups).length = 6 := by decide

theorem strict_bound : 3 * (6 - 3) + 1 = 10 ∧ 10 < 11 := by decide

def progression (a d : Fin 11) (s : Fin 11) : Prop :=
  ∃ i : Fin 6, s = a + (Fin.ofNat 11 i.val) * d

local instance (a d s : Fin 11) : Decidable (progression a d s) := by unfold progression; infer_instance

theorem not_AP : ∀ a d : Fin 11, d ≠ 0 →
    ¬ (∀ s : Fin 11, s ∈ A ↔ progression a d s) := by decide

end Review146

#print axioms Review146.triple_exact
#print axioms Review146.card_A
#print axioms Review146.strict_bound
#print axioms Review146.not_AP

namespace SunGrid146

def P : List (Int × Int) :=
  [(-1,0),(-1,1),(0,-1),(0,0),(0,1),(0,2),
   (1,-1),(1,0),(1,1),(1,2),(2,0),(2,1)]

def diff (x y : Int × Int) : Int × Int := (x.1-y.1,x.2-y.2)
def D : List (Int × Int) := P.flatMap (fun x => P.map (diff x))
def det (x y : Int × Int) : Int := x.1*y.2-x.2*y.1

theorem bounded_det : ∀ x ∈ D.eraseDups, ∀ y ∈ D.eraseDups,
    (det x y).natAbs ≤ 10 := by decide

def common : List (Int × Int) := [(0,1),(1,0),(1,1),(1,-1),(1,2),(1,-2),(2,1),(2,-1)]
def rare : List (Int × Int) := [(1,3),(1,-3),(3,1),(3,-1)]
def scales : List Int := [-3,-2,-1,1,2,3]
def scale (k : Int) (x : Int × Int) : Int × Int := (k*x.1,k*x.2)

theorem direction_cover : ∀ x ∈ D.eraseDups, x = (0,0) ∨
    ∃ r ∈ common ++ rare, ∃ k ∈ scales, x = scale k r := by decide

theorem rare_pairs : ∀ r ∈ rare,
    (D.filter (fun x => x == r)).length = 1 ∧
    (D.filter (fun x => x == scale (-1) r)).length = 1 ∧
    ∀ x ∈ D.eraseDups, det x r = 0 → x = (0,0) ∨ x = r ∨ x = scale (-1) r := by decide

theorem grid_size : P.length = 12 ∧ P.eraseDups.length = 12 := by decide

end SunGrid146

#print axioms SunGrid146.bounded_det
#print axioms SunGrid146.direction_cover
#print axioms SunGrid146.rare_pairs
#print axioms SunGrid146.grid_size
