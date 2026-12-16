import Std
import Std.Tactic

/-! Discrete core of the analytic disjoint (1,2,2) M3/d5 closure.
    No finite graph/exponent enumeration. The actual rank-word transport,
    Fourier digit bounds, and cyclotomic congruences are the hypotheses
    justified in the accompanying manuscript, not graph formalizations here. -/
namespace DisjointM3Closure2

inductive S where
  | ab | bb | bc | cc | cd
  deriving DecidableEq, Repr
open S

def labels : S → Fin 4 × Fin 4
  | ab => (0,1)
  | bb => (1,1)
  | bc => (1,2)
  | cc => (2,2)
  | cd => (2,3)

/-- Equality of unordered root-residue multisets, with multiplicity. -/
def same {α : Type} (r : Fin 4 → α) (s t : S) : Prop :=
  (r (labels s).1 = r (labels t).1 ∧ r (labels s).2 = r (labels t).2) ∨
  (r (labels s).1 = r (labels t).2 ∧ r (labels s).2 = r (labels t).1)

theorem same_symm {α : Type} (r : Fin 4 → α) (s t : S) :
    same r s t → same r t s := by
  intro h
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · exact Or.inl ⟨h₁.symm,h₂.symm⟩
  · exact Or.inr ⟨h₂.symm,h₁.symm⟩

theorem same_trans {α : Type} (r : Fin 4 → α) (s t v : S) :
    same r s t → same r t v → same r s v := by
  intro h g
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩ <;>
    rcases g with ⟨g₁,g₂⟩ | ⟨g₁,g₂⟩
  · exact Or.inl ⟨h₁.trans g₁,h₂.trans g₂⟩
  · exact Or.inr ⟨h₁.trans g₁,h₂.trans g₂⟩
  · exact Or.inr ⟨h₁.trans g₂,h₂.trans g₁⟩
  · exact Or.inl ⟨h₁.trans g₂,h₂.trans g₁⟩

theorem ab_bc_iff {α : Type} (r : Fin 4 → α) :
    same r ab bc ↔ r 0 = r 2 := by
  simp only [same,labels]
  constructor
  · intro h
    rcases h with ⟨h₁,h₂⟩ | ⟨h₁,_⟩
    · exact h₁.trans h₂
    · exact h₁
  · intro h; exact Or.inr ⟨h,True.intro⟩

theorem bb_bc_iff {α : Type} (r : Fin 4 → α) :
    same r bb bc ↔ r 1 = r 2 := by
  simp [same,labels]

theorem bc_cd_iff {α : Type} (r : Fin 4 → α) :
    same r bc cd ↔ r 1 = r 3 := by
  simp only [same,labels]
  constructor
  · intro h; rcases h with ⟨h₁,h₂⟩ | ⟨h₁,_⟩
    · exact h₁.trans h₂
    · exact h₁
  · intro h; exact Or.inr ⟨h,True.intro⟩

/-- The lower p-fibre witness has both projections at 3 and purity at most 4,
    hence BB or BC. Its residue key forbids CC and forces BC beneath CD. -/
theorem high_transport {α : Type} (r : Fin 4 → α) (x y : S)
    (sep : r 1 ≠ r 2) (hy : y = bb ∨ y = bc)
    (hx : x = cc ∨ x = cd) (h : same r x y) :
    x = cd ∧ y = bc ∧ r 3 = r 1 := by
  rcases hy with rfl | rfl <;> rcases hx with rfl | rfl
  · simp [same,labels,Ne.symm sep] at h
  · simp [same,labels,Ne.symm sep] at h
  · simp [same,labels,Ne.symm sep] at h
  · exact ⟨rfl,rfl,((bc_cd_iff r).mp (same_symm r cd bc h)).symm⟩

/-- Strengthened high-corner conclusion: once the lower p-fibre state is BC,
    the AB coatom comparison at the lowered primary forces A=C. -/
theorem high_corner_divides_X {α β : Type} (rp : Fin 4 → α)
    (ru : Fin 4 → β) (y : S) (sep : rp 1 ≠ rp 2)
    (hy : y = bb ∨ y = bc) (hp : same rp cd y)
    (hu : same ru ab y) : ru 0 = ru 2 := by
  have t := high_transport rp cd y sep hy (Or.inr rfl) hp
  rw [t.2.1] at hu
  exact (ab_bc_iff ru).mp hu

/-- x is the u-lowered cross corner, y the v-lowered cross corner.
    CC is forbidden; CD at a cross corner forces X-divisibility there.
    No rectangle between AB and BC can then have two X-nondivisors. -/
theorem pair_has_X_divisor {α β : Type} (u : Fin 4 → α) (v : Fin 4 → β)
    (x y : S) (xu : same u x bc) (xv : same v x ab)
    (yu : same u y ab) (yv : same v y bc)
    (xnotCC : x ≠ cc) (ynotCC : y ≠ cc)
    (xhigh : x = cd → u 0 = u 2) (yhigh : y = cd → v 0 = v 2) :
    u 0 = u 2 ∨ v 0 = v 2 := by
  by_cases hu : u 0 = u 2
  · exact Or.inl hu
  by_cases hv : v 0 = v 2
  · exact Or.inr hv
  have xx : x = bb := by
    cases x with
    | ab => exact False.elim (hu ((ab_bc_iff u).mp xu))
    | bb => rfl
    | bc => exact False.elim (hv ((ab_bc_iff v).mp (same_symm v bc ab xv)))
    | cc => exact False.elim (xnotCC rfl)
    | cd => exact False.elim (hu (xhigh rfl))
  have yy : y = bb := by
    cases y with
    | ab => exact False.elim (hv ((ab_bc_iff v).mp yv))
    | bb => rfl
    | bc => exact False.elim (hu ((ab_bc_iff u).mp (same_symm u bc ab yu)))
    | cc => exact False.elim (ynotCC rfl)
    | cd => exact False.elim (hv (yhigh rfl))
  rw [xx] at xu
  rw [yy] at yu
  exact False.elim (hu ((ab_bc_iff u).mp
    (same_trans u ab bb bc (same_symm u bb ab yu) xu)))

/-- At a separated X-divisor, the cross corner next to primitive is AB or CD. -/
theorem separated_X_cross {α β : Type} (u : Fin 4 → α) (v : Fin 4 → β)
    (x : S) (sep : u 1 ≠ u 2) (noXv : v 0 ≠ v 2)
    (xu : same u x bc) (xv : same v x ab) (xnotCC : x ≠ cc) :
    x = ab ∨ x = cd := by
  cases x with
  | ab => exact Or.inl rfl
  | bb => exact False.elim (sep ((bb_bc_iff u).mp xu))
  | bc => exact False.elim (noXv ((ab_bc_iff v).mp (same_symm v bc ab xv)))
  | cc => exact False.elim (xnotCC rfl)
  | cd => exact Or.inr rfl

def keyACBD : S → Fin 3
  | ab | bc | cd => 0
  | bb => 1
  | cc => 2

/-- Any two separated AC|BD residue partitions have exactly the same keys
    on the entire five-state pair alphabet. -/
theorem ACBD_keys {α : Type} (r : Fin 4 → α) (hAC : r 0 = r 2)
    (hDB : r 3 = r 1) (sep : r 1 ≠ r 2) (s t : S) :
    same r s t ↔ keyACBD s = keyACBD t := by
  cases s <;> cases t <;>
    simp [same,labels,keyACBD,hAC,hDB,sep,Ne.symm sep]

theorem ACBD_refinement {α β : Type} (p : Fin 4 → α) (u : Fin 4 → β)
    (pAC : p 0 = p 2) (pDB : p 3 = p 1) (psep : p 1 ≠ p 2)
    (uAC : u 0 = u 2) (uDB : u 3 = u 1) (usep : u 1 ≠ u 2)
    (s t : S) (h : same u s t) : same p s t := by
  exact (ACBD_keys p pAC pDB psep s t).mpr
    ((ACBD_keys u uAC uDB usep s t).mp h)

/-- Isolated D forbids CD along a fibre starting at AB. -/
theorem isolated_D_no_CD {α : Type} (r : Fin 4 → α)
    (hABC : r 0 = r 1 ∧ r 1 = r 2) (hD : r 3 ≠ r 2) :
    ¬ same r ab cd := by
  rcases hABC with ⟨hA,hB⟩
  simp [same,labels,hA,hB,Ne.symm hD]

def offset (X Y Z : Int) : S → Int
  | ab => X
  | bb => Y
  | bc => 0
  | cc => -Y
  | cd => Z

/-- The final lift stays AB by exact trace, absence of CC and isolated D. -/
theorem final_lift (X Y Z : Int) (s : S) (hX : X ≠ 0) (hXY : X ≠ Y)
    (hCC : s ≠ cc) (hCD : s ≠ cd)
    (hT : offset X Y Z s = X) : s = ab := by
  cases s <;> simp_all [offset]

/-- First-jump differences are bounded by 32. -/
theorem jump_bound (a b : Int) (ha : -16 ≤ a ∧ a ≤ 16)
    (hb : -16 ≤ b ∧ b ≤ 16) : (a-b).natAbs ≤ 32 := by omega

/-- A nonzero extra power of an odd prime multiplies a free gap >16
    to magnitude >=51. -/
theorem large_scaled_gap (k m : Int) (hk : 3 ≤ k) (hm : 17 ≤ m.natAbs) :
    51 ≤ (k*m).natAbs := by
  rw [Int.natAbs_mul]
  exact Nat.mul_le_mul (by omega : 3 ≤ k.natAbs) hm

theorem first_BC_entry_locks (k m a b : Int) (hk : 3 ≤ k)
    (hm : 17 ≤ m.natAbs) (ha : -16 ≤ a ∧ a ≤ 16)
    (hb : -16 ≤ b ∧ b ≤ 16) (he : k*m = a-b) : False := by
  have h := large_scaled_gap k m hk hm
  rw [he] at h
  have h' := jump_bound a b ha hb
  omega

/-- If CD precedes the first AB, the earlier entry has a power factor
    of at least 3. Thus |z|<=10 and |x|<=42 at the first AB. -/
theorem preceding_CD_bound (k x z a b c d : Int) (hk : 3 ≤ k)
    (ha : -16 ≤ a ∧ a ≤ 16) (hb : -16 ≤ b ∧ b ≤ 16)
    (hc : -16 ≤ c ∧ c ≤ 16) (hd : -16 ≤ d ∧ d ≤ 16)
    (h₁ : k*z = a-b) (h₂ : x-z = c-d) : x.natAbs ≤ 42 := by
  have hz : (k*z).natAbs ≤ 32 := by rw [h₁]; exact jump_bound a b ha hb
  rw [Int.natAbs_mul] at hz
  have hh : 3*z.natAbs ≤ k.natAbs*z.natAbs :=
    Nat.mul_le_mul_right _ (by omega)
  have hz' : z.natAbs ≤ 10 := by omega
  have hxz : (x-z).natAbs ≤ 32 := by rw [h₂]; exact jump_bound c d hc hd
  omega

theorem first_CD_entry_locks (k l m z a b c d : Int)
    (hk : 3 ≤ k) (hl : 3 ≤ l) (hm : 17 ≤ m.natAbs)
    (ha : -16 ≤ a ∧ a ≤ 16) (hb : -16 ≤ b ∧ b ≤ 16)
    (hc : -16 ≤ c ∧ c ≤ 16) (hd : -16 ≤ d ∧ d ≤ 16)
    (h₁ : k*z = a-b) (h₂ : l*m-z = c-d) : False := by
  have h := preceding_CD_bound k (l*m) z a b c d hk ha hb hc hd h₁ h₂
  have g := large_scaled_gap l m hl hm
  omega

/-- The exact final CD-to-AB tail gives a convex combination of two digits. -/
theorem convex_digit_bound (k m a b : Int) (hk : 1 ≤ k)
    (ha : -16 ≤ a ∧ a ≤ 16) (hb : -16 ≤ b ∧ b ≤ 16)
    (h : k*m = (k-1)*b+a) : m.natAbs ≤ 16 := by
  have k₀ : 0 ≤ k-1 := by omega
  have lo := Int.mul_le_mul_of_nonneg_left hb.1 k₀
  have hi := Int.mul_le_mul_of_nonneg_left hb.2 k₀
  have l : k*(-16) ≤ k*m := by omega
  have r : k*m ≤ k*16 := by omega
  have ml : -16 ≤ m := by
    by_cases hbad : -16 ≤ m
    · exact hbad
    · have hlt : m < -16 := by omega
      have g := Int.mul_lt_mul_of_pos_left hlt (by omega : 0 < k)
      omega
  have mr : m ≤ 16 := by
    by_cases hbad : m ≤ 16
    · exact hbad
    · have hlt : 16 < m := by omega
      have g := Int.mul_lt_mul_of_pos_left hlt (by omega : 0 < k)
      omega
  omega

/-- The only two distinct odd divisors of a positive free gap <=16
    are 3 and 5, and that free gap is 15. -/
theorem small_odd_product (u w F : Nat) (hu : 3 ≤ u) (hw : 3 ≤ w)
    (ou : u % 2 = 1) (ow : w % 2 = 1) (hne : u ≠ w)
    (hF : 0 < F ∧ F ≤ 16) (hd : u*w ∣ F) :
    ((u = 3 ∧ w = 5) ∨ (u = 5 ∧ w = 3)) ∧ F = 15 := by
  have hle := Nat.le_of_dvd hF.1 hd
  have u5 : u ≤ 5 := by
    by_cases h : u ≤ 5
    · exact h
    · have h7 : 7 ≤ u := by omega
      have g := Nat.mul_le_mul h7 hw
      omega
  have w5 : w ≤ 5 := by
    by_cases h : w ≤ 5
    · exact h
    · have h7 : 7 ≤ w := by omega
      have g := Nat.mul_le_mul hu h7
      omega
  have t : (u = 3 ∧ w = 5) ∨ (u = 5 ∧ w = 3) := by omega
  have prod : u*w = 15 := by rcases t with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide
  rw [prod] at hd
  exact ⟨t,by omega⟩

/-- The prime-free part at 3 or 5 still contains another odd prime and
    at least one factor of p>=7. -/
theorem other_gap_large (w ppower : Nat) (hw : 3 ≤ w) (hp : 7 ≤ ppower) :
    21 ≤ w*ppower := Nat.mul_le_mul hw hp

/-- Alien digit rigidity with any prescribed natural bound. -/
theorem digit_zero (M B : Nat) (a : Int) (hM : B < M)
    (ha : a.natAbs ≤ B) (hd : (M : Int) ∣ a) : a = 0 := by
  have hdiv : M ∣ a.natAbs := by simpa using Int.natAbs_dvd_natAbs.mpr hd
  by_cases hz : a = 0
  · exact hz
  · have hp : 0 < a.natAbs := by omega
    have hle := Nat.le_of_dvd hp hdiv
    omega

/-- The arithmetic excludes AB at this small-prime coatom; if CD occurs,
    matching AC|BD on both primaries forces exact trace invariance on the
    two-anchor slab. The resulting logical step forces B=C at the small prime. -/
theorem small_divisor_merges {α β γ : Type} (p : Fin 4 → α)
    (u : Fin 4 → β) (v : Fin 4 → γ) (x : S) (X Y Z : Int)
    (pAC : p 0 = p 2) (psep : p 1 ≠ p 2) (uAC : u 0 = u 2)
    (vnoX : v 0 ≠ v 2) (xu : same u x bc) (xv : same v x ab)
    (xnoCC : x ≠ cc) (xnoAB : u 1 ≠ u 2 → x ≠ ab)
    (pDB : x = cd → p 3 = p 1) (hZ : Z ≠ 0)
    (rigid : (∀ a b : S, same u a b → same p a b) → offset X Y Z x = 0) :
    u 1 = u 2 := by
  by_cases usep : u 1 = u 2
  · exact usep
  · rcases separated_X_cross u v x usep vnoX xu xv xnoCC with h | h
    · exact False.elim (xnoAB usep h)
    · have hDB := ((bc_cd_iff u).mp (same_symm u cd bc (h ▸ xu))).symm
      have he := rigid (ACBD_refinement p u pAC (pDB h) psep uAC hDB usep)
      rw [h] at he
      exact False.elim (hZ he)

/-- The final crossed-cell obstruction after exact trace transport. -/
theorem final_corner_contradiction {α β : Type} (u : Fin 4 → α)
    (v : Fin 4 → β) (s : S) (X Y Z : Int)
    (hABC : u 0 = u 1 ∧ u 1 = u 2) (hD : u 3 ≠ u 2)
    (vnoX : v 0 ≠ v 2) (hu : same u ab s) (hv : same v s bc)
    (hCC : s ≠ cc) (hX : X ≠ 0) (hXY : X ≠ Y)
    (hT : offset X Y Z s = X) : False := by
  have hCD : s ≠ cd := by
    intro h
    rw [h] at hu
    exact isolated_D_no_CD u hABC hD hu
  have hab := final_lift X Y Z s hX hXY hCC hCD hT
  rw [hab] at hv
  exact vnoX ((ab_bc_iff v).mp hv)

#print axioms high_transport
#print axioms high_corner_divides_X
#print axioms pair_has_X_divisor
#print axioms separated_X_cross
#print axioms ACBD_refinement
#print axioms isolated_D_no_CD
#print axioms final_lift
#print axioms first_BC_entry_locks
#print axioms preceding_CD_bound
#print axioms first_CD_entry_locks
#print axioms convex_digit_bound
#print axioms small_odd_product
#print axioms other_gap_large
#print axioms digit_zero
#print axioms small_divisor_merges
#print axioms final_corner_contradiction
end DisjointM3Closure2
