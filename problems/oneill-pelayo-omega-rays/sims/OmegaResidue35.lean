import Std

namespace OmegaResidue35

def Allowed (S : Int → Prop) (g : List Int) (y b : Int) : Prop :=
  b ∈ g ∧ ¬ S (y-b)

def Bullet (S : Int → Prop) (g : List Int) (x : Int) (l : List Int) : Prop :=
  S (l.sum-x) ∧ ∀ b ∈ l, Allowed S g (l.sum-x) b

def Maximal (S : Int → Prop) (g : List Int) (x : Int) (l : List Int) : Prop :=
  Bullet S g x l ∧ ∀ u, Bullet S g x u → u.length ≤ l.length

def Tail (S : Int → Prop) (g : List Int) (y a : Int) (v : List Int) : Prop :=
  ∀ b ∈ v, a < b ∧ Allowed S g y b

def ray (a : Int) (q : Nat) (v : List Int) := List.replicate q a ++ v

theorem sum_replicate (a : Int) (q : Nat) : (List.replicate q a).sum = a * (q : Int) := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [List.replicate_succ, List.sum_cons, ih]
    simp [Int.mul_add, Int.add_comm]

theorem ray_sum (a : Int) (q : Nat) (v : List Int) : (ray a q v).sum = a * (q : Int) + v.sum := by
  rw [ray, List.sum_append, sum_replicate]

theorem ray_bullet {S : Int → Prop} {g : List Int} {x y a : Int} {q : Nat} {v : List Int}
    (hy : S y) (ha : Allowed S g y a) (hv : Tail S g y a v)
    (hs : (ray a q v).sum - x = y) : Bullet S g x (ray a q v) := by
  constructor
  · rw [hs]; exact hy
  · intro b hb
    rw [hs]
    simp only [ray, List.mem_append, List.mem_replicate] at hb
    rcases hb with ⟨_, rfl⟩ | hb
    · exact ha
    · exact (hv b hb).2

-- A smaller weight in the same residue and length creates a strictly
-- longer bullet by filling the freed weight with copies of the allowed base.
theorem improve_tail {S : Int → Prop} {g : List Int} {x y a : Int} {q : Nat} {u v : List Int}
    (ha : 0 < a) (hy : S y) (haa : Allowed S g y a) (hu : Tail S g y a u)
    (hs : (ray a q v).sum - x = y)
    (hlen : u.length = v.length) (hmod : u.sum % a = v.sum % a)
    (hlt : u.sum < v.sum) : ∃ w, Bullet S g x w ∧ (ray a q v).length < w.length := by
  have hd : a ∣ v.sum-u.sum := Int.dvd_iff_emod_eq_zero.mpr
    (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hmod.symm)
  obtain ⟨k, hk⟩ := hd
  have hpos : 0 < a*k := by omega
  have hkpos : 0 < k := Int.pos_of_mul_pos_right hpos ha
  have hcast : (k.toNat : Int) = k := Int.toNat_of_nonneg (by omega)
  have hkn : 0 < k.toNat := by omega
  refine ⟨ray a (q+k.toNat) u, ray_bullet hy haa hu ?_, ?_⟩
  · rw [ray_sum] at hs ⊢
    rw [Int.natCast_add, Int.mul_add, hcast]
    omega
  · simp [ray, hlen]
    omega

def MinimumTail (S : Int → Prop) (g : List Int) (y a : Int) (v : List Int) : Prop :=
  Tail S g y a v ∧ ∀ u, Tail S g y a u → u.length = v.length →
    u.sum % a = v.sum % a → v.sum ≤ u.sum

theorem maximal_tail_minimum {S : Int → Prop} {g : List Int} {x y a : Int} {q : Nat} {v : List Int}
    (ha : 0<a) (hy : S y) (haa : Allowed S g y a) (hv : Tail S g y a v)
    (hs : (ray a q v).sum-x=y) (hm : Maximal S g x (ray a q v)) : MinimumTail S g y a v := by
  refine ⟨hv, ?_⟩
  intro u hu hlen hmod
  by_cases h : v.sum ≤ u.sum
  · exact h
  · have hlt : u.sum < v.sum := by omega
    obtain ⟨w, hw, hwlt⟩ := improve_tail ha hy haa hu hs hlen hmod hlt
    exact False.elim ((Nat.not_lt_of_ge (hm.2 w hw)) hwlt)

-- Residue-length DP: reachable weights at step l+1 are exactly one
-- allowed tail atom plus a reachable weight at step l.
def Reach (S : Int → Prop) (g : List Int) (y a : Int) (l : Nat) (r W : Int) : Prop :=
  ∃ v, Tail S g y a v ∧ v.length=l ∧ v.sum%a=r ∧ v.sum=W

theorem reach_zero {S : Int → Prop} {g : List Int} {y a r W : Int} :
    Reach S g y a 0 r W ↔ r=0 ∧ W=0 := by
  constructor
  · rintro ⟨v, _, hlen, hr, hw⟩
    have he : v=[] := List.length_eq_zero_iff.mp hlen
    subst v
    simp at hr hw
    exact ⟨hr.symm, hw.symm⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨[], by simp [Tail], rfl, by simp, rfl⟩

theorem reach_succ {S : Int → Prop} {g : List Int} {y a r W : Int} {l : Nat} :
    Reach S g y a (l+1) r W ↔ ∃ b V, a<b ∧ Allowed S g y b ∧
      Reach S g y a l ((V)%a) V ∧ (b+V)%a=r ∧ b+V=W := by
  constructor
  · rintro ⟨v, hv, hl, hr, hw⟩
    cases v with
    | nil => simp at hl
    | cons b v =>
      have hb := hv b (by simp)
      refine ⟨b, v.sum, hb.1, hb.2, ⟨v, ?_, ?_, rfl, rfl⟩, ?_, ?_⟩
      · intro c hc; exact hv c (List.mem_cons_of_mem _ hc)
      · simpa using hl
      · simpa using hr
      · simpa using hw
  · rintro ⟨b,V,hb,ha,⟨v,hv,hl,hr,hw⟩,hr',hw'⟩
    refine ⟨b::v, ?_, by simp [hl], ?_, ?_⟩
    · intro c hc
      rcases List.mem_cons.mp hc with rfl | hc
      · exact ⟨hb,ha⟩
      · exact hv c hc
    · simpa [hw] using hr'
    · simpa [hw] using hw'

-- Every suffix of an optimal residue-length tail is itself optimal.
theorem minimum_tail_cons_suffix {S : Int → Prop} {g : List Int} {y a b : Int} {v : List Int}
    (h : MinimumTail S g y a (b::v)) : MinimumTail S g y a v := by
  refine ⟨?_, ?_⟩
  · intro c hc; exact h.1 c (List.mem_cons_of_mem _ hc)
  · intro u hu hl hr
    have hb := h.1 b (by simp)
    have ht : Tail S g y a (b::u) := by
      intro c hc
      rcases List.mem_cons.mp hc with rfl | hc
      · exact hb
      · exact hu c hc
    have hmod : (b::u).sum%a=(b::v).sum%a := by
      simp only [List.sum_cons]
      rw [Int.add_emod, Int.add_emod b v.sum, hr]
    have hw := h.2 (b::u) ht (by simp [hl]) hmod
    simp only [List.sum_cons] at hw
    omega

#print axioms improve_tail
#print axioms maximal_tail_minimum
#print axioms reach_zero
#print axioms reach_succ
#print axioms minimum_tail_cons_suffix
end OmegaResidue35
