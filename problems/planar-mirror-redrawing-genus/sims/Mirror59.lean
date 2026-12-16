import Std

/- The arithmetic and discrete count interface of the face-defect obstruction.
   Surface rotation-system facts and the cell/face correspondence are proved
   separately in the accompanying manuscript. -/
namespace Mirror59

theorem face_defect_bound (F f h g b D : Nat)
    (hh : h ≤ g) (he : f + 2*h = F) (hb : b ≤ 6*h)
    (hd : D + f = F + b) : D ≤ 8*g := by omega

theorem edge_deleted_defect_bound (F f h g b D : Nat)
    (hh : h ≤ g) (he : f + 1 + 2*h = F) (hb : b ≤ 6*h+1)
    (hd : D + f = F + b) : D ≤ 8*g+2 := by omega

theorem face_excess (F f m h E : Nat)
    (hF : 3*F = 2*m) (hf : f + 2*h = F)
    (hE : E + 3*f = 2*m) : E = 6*h := by omega

theorem edge_deleted_excess (F f m h E : Nat)
    (hF : 3*F = 2*m) (hf : f+1+2*h = F)
    (hE : E + 3*f + 2 = 2*m) : E = 6*h+1 := by omega

-- A trace of counts with decreases bounded by six per redraw.
inductive CountTrace : Int → List Int → Int → Prop where
  | nil (a : Int) : CountTrace a [] a
  | cons {a b z : Int} {xs : List Int} : b ≥ a-6 →
      CountTrace b xs z → CountTrace a (b::xs) z

theorem crossing_threshold {a z T : Int} {xs : List Int}
    (h : CountTrace a xs z) (ha : a > T) (hz : z ≤ T) :
    ∃ x ∈ xs, T-5 ≤ x ∧ x ≤ T := by
  induction h with
  | nil a => omega
  | @cons a b z xs hd ht ih =>
    by_cases hb : b ≤ T
    · exact ⟨b, by simp, by omega, hb⟩
    · obtain ⟨x, hx, hlo, hhi⟩ := ih (by omega) hz
      exact ⟨x, by simp [hx], hlo, hhi⟩

theorem balanced_signs (F P M D g : Int) (hg : g ≥ 1)
    (hF : F % 2 = 0) (hP : F/2-5 ≤ P) (hP' : P ≤ F/2)
    (hD : D ≤ 8*g) (hs : P+M+D = F) :
    P ≥ F/2-8*g ∧ M ≥ F/2-8*g := by omega

abbrev Cell := Int × Int

def OrderedBlockers (c a b : Cell) : Prop :=
    a.2 = c.2 ∧ b.1 = c.1 ∧ a.1.natAbs < b.1.natAbs

theorem blocker_pair_unique (c c' a b a' b' : Cell)
    (h : OrderedBlockers c a b) (h' : OrderedBlockers c' a' b')
    (he : (a=a' ∧ b=b') ∨ (a=b' ∧ b=a')) : c=c' := by
  rcases h with ⟨hay,hbx,hab⟩
  rcases h' with ⟨ha'y,hb'x,ha'b'⟩
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Prod.ext (hbx.symm.trans hb'x) (hay.symm.trans ha'y)
  · omega

-- Minority triangular faces: clean-cell pairs, dirty cells, and cap faces.
theorem minority_upper (d g clean dirty cap M : Nat)
    (hd : d ≤ 8*g) (hc : clean ≤ d*(d-1))
    (hdi : dirty ≤ d) (hca : cap ≤ 2*d) (hm : M = clean+dirty+cap) :
    M ≤ (8*g)*(8*g)+16*g := by
  have h1 : d*(d-1)+d = d*d := by
    cases d with
    | zero => simp
    | succ k => simp [Nat.succ_mul, Nat.mul_succ, Nat.add_comm, Nat.add_assoc, Nat.add_left_comm]
  have h2 : d*d ≤ (8*g)*(8*g) := Nat.mul_le_mul hd hd
  omega

theorem grid_balance_gap (g q F : Nat)
    (hq : q = 8*g+1) (hF : F = 2*q*q+4*q) :
    F/2-8*g > (8*g)*(8*g)+16*g := by
  subst q
  subst F
  have h : (8*g+1)*(8*g+1) = (8*g)*(8*g)+16*g+1 := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  rw [Nat.mul_assoc 2, h]
  omega

example : (8*1+2)^2+1 = 101 := by decide

#print axioms face_defect_bound
#print axioms edge_deleted_defect_bound
#print axioms face_excess
#print axioms edge_deleted_excess
#print axioms crossing_threshold
#print axioms balanced_signs
#print axioms blocker_pair_unique
#print axioms minority_upper
#print axioms grid_balance_gap
end Mirror59
