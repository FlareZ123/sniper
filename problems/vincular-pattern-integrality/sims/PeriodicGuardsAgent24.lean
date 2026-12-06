import Std
namespace PeriodicGuardsAgent24

theorem floor_difference (m t a b : Int) (hm : 0 < m)
    (h : 0 ≤ m*t+a-b) : 0 ≤ t+a/m-b/m := by
  have ha := Int.mul_ediv_add_emod a m
  have hb := Int.mul_ediv_add_emod b m
  have hma := Int.emod_nonneg a (Int.ne_of_gt hm)
  have hmb := Int.emod_nonneg b (Int.ne_of_gt hm)
  have hla := Int.emod_lt_of_pos a hm
  have hlb := Int.emod_lt_of_pos b hm
  apply Classical.byContradiction
  intro hn
  have hlt : t+a/m-b/m ≤ -1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hlt (Int.le_of_lt hm)
  rw [Int.mul_sub,Int.mul_add] at hmul
  have heq : m*(a/m) = a-a%m := by omega
  have heq' : m*(b/m) = b-b%m := by omega
  rw [heq,heq'] at hmul
  simp at hmul
  omega

theorem rectangle_round (m p00 p01 p10 p11 a0 a1 b0 b1 : Int)
    (hm : 0 < m)
    (h00 : 0 ≤ m*p00 + a0 + b0)
    (h01 : 0 ≤ m*p01 + a1 - b0)
    (h10 : 0 ≤ m*p10 - a0 + b1)
    (h11 : 0 ≤ m*p11 - a1 - b1) :
    let t00 := p00 + b0/m - (-a0)/m
    let t01 := p01 + a1/m - b0/m
    let t10 := p10 + (-a0)/m - (-b1)/m
    let t11 := p11 + (-b1)/m - a1/m
    0 ≤ t00 ∧ 0 ≤ t01 ∧ 0 ≤ t10 ∧ 0 ≤ t11 ∧
      t00+t01+t10+t11 = p00+p01+p10+p11 := by
  dsimp
  refine ⟨floor_difference m p00 b0 (-a0) hm (by omega),
    floor_difference m p01 a1 b0 hm h01,
    floor_difference m p10 (-a0) (-b1) hm (by omega),
    floor_difference m p11 (-b1) a1 hm (by omega), ?_⟩
  omega

theorem rectangle_cancel (m p00 p01 p10 p11 a0 a1 b0 b1 : Int) :
    (m*p00+a0+b0)+(m*p01+a1-b0)+(m*p10-a0+b1)+(m*p11-a1-b1)
       = m*(p00+p01+p10+p11) := by
  simp only [Int.mul_add]; omega

def phase (lo hi : α) (u v : Int) : α := if u<v then hi else lo

theorem threshold_alignment {α : Type} (plo phi qlo qhi : α)
    (u w v0 v1 : Int) (hv0 : v0 ≤ u) (hv1 : u < v1)
    (hneq : qlo ≠ qhi)
    (h0 : phase plo phi w v0 = phase qlo qhi u v0)
    (h1 : phase plo phi w v1 = phase qlo qhi u v1) :
    plo=qlo ∧ phi=qhi := by
  have hx0 : ¬ u<v0 := by omega
  by_cases hw0 : w<v0
  · have hw1 : w<v1 := by omega
    simp [phase,hx0,hv1,hw0,hw1] at h0 h1
    exact False.elim (hneq (h0.symm.trans h1))
  · by_cases hw1 : w<v1
    · simp [phase,hx0,hv1,hw0,hw1] at h0 h1
      exact ⟨h0,h1⟩
    · simp [phase,hx0,hv1,hw0,hw1] at h0 h1
      exact False.elim (hneq (h0.symm.trans h1))

def stepOK (s t a b : α) : Prop := a=b ∨ (a=s ∧ b=t)
def walk (s t a : α) : List α → α → Prop
  | [], b => stepOK s t a b
  | x::xs, b => stepOK s t a x ∧ walk s t x xs b

theorem from_terminal {α : Type} (s t : α) (h : s≠t) (xs : List α) (b : α)
    (hw : walk s t t xs b) : b=t := by
  induction xs with
  | nil =>
    rcases hw with he | ⟨he,_⟩
    · exact he.symm
    · exact False.elim (h he.symm)
  | cons x xs ih =>
    rcases hw with ⟨st,rest⟩
    rcases st with he | ⟨he,_⟩
    · subst x; exact ih rest
    · exact False.elim (h he.symm)

theorem nonloop_no_return {α : Type} (s t : α) (h : s≠t) (xs : List α) :
    ¬ walk s t t xs s := by
  intro hw; exact h (from_terminal s t h xs s hw)

theorem no_edge_cuts_example :
    ¬ ∃ (l05 l50 l26 l62 r42 r64 : Bool),
      (l05 = false ∨ r64 = true) ∧
      (l05 = true ∨ r42 = false) ∧
      (l26 = false ∨ r42 = false) ∧
      (l26 = true ∨ r64 = false) ∧
      (l50 = false ∨ r42 = true) ∧
      (l50 = true ∨ r64 = false) ∧
      (l62 = false ∨ r42 = true) ∧
      (l62 = true ∨ r64 = true) := by
  intro h; rcases h with ⟨l05,l50,l26,l62,r42,r64,h⟩
  cases l05 <;> cases l50 <;> cases l26 <;> cases l62 <;> cases r42 <;> cases r64 <;> simp_all

def stepTwo (s t a b : α) : Prop := a=b ∨ (a=s ∧ b=t) ∨ (a=t ∧ b=s)
def walkTwo (s t a : α) : List α → α → Prop
  | [], b => stepTwo s t a b
  | x::xs, b => stepTwo s t a x ∧ walkTwo s t x xs b

theorem two_state_step {α : Type} (s t a b : α)
    (ha : a=s ∨ a=t) (h : stepTwo s t a b) : b=s ∨ b=t := by
  rcases h with he | ⟨_,hb⟩ | ⟨_,hb⟩
  · rwa [← he]
  · exact Or.inr hb
  · exact Or.inl hb

theorem two_state_walk {α : Type} (s t a b : α) (xs : List α)
    (ha : a=s ∨ a=t) (h : walkTwo s t a xs b) : b=s ∨ b=t := by
  induction xs generalizing a with
  | nil => exact two_state_step s t a b ha h
  | cons x xs ih => exact ih x (two_state_step s t a x ha h.1) h.2

theorem projected_charge_split (m pe ph q E H Bstart Bend Qstart Qend beta charge : Int)
    (hE : E = m*pe+Bstart-Bend+beta)
    (hH : H = m*ph+charge+Bstart-Bend)
    (hc : charge = m*q+Qend-Qstart) :
    E-H = m*(pe-ph-q)+Qstart-Qend+beta := by
  rw [hE,hH,hc]
  simp only [Int.mul_sub]
  omega

#print axioms floor_difference
#print axioms rectangle_round
#print axioms rectangle_cancel
#print axioms threshold_alignment
#print axioms nonloop_no_return
#print axioms no_edge_cuts_example
#print axioms two_state_walk
#print axioms projected_charge_split
end PeriodicGuardsAgent24
