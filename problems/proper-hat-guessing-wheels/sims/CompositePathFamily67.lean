import CompositePathGame67

namespace CompositePathFamily67
open PathRankLinear67 CompositePathGame67
set_option maxHeartbeats 2000000

/-- Finite natural sum. -/
def ns : {n : Nat} → (Fin n → Nat) → Nat
  | 0, _ => 0
  | n+1, f => f 0 + ns (fun i : Fin n => f i.succ)

@[simp] theorem ns_zero (f : Fin 0 → Nat) : ns f = 0 := rfl
@[simp] theorem ns_succ {n : Nat} (f : Fin (n+1) → Nat) :
    ns f = f 0 + ns (fun i : Fin n => f i.succ) := rfl

theorem fs_nat (f : Fin n → Nat) : fs (fun i => (f i : Rat)) = (ns f : Rat) := by
  induction n with
  | zero => simp [fs, ns]
  | succ n ih => rw [fs_succ, ns_succ, ih, Rat.natCast_add]

def bc (f : Fin n → Bool) : Nat := ns (fun i => if f i then 1 else 0)

theorem bit_bool (b : Bool) : bit (b=true) = ((if b then 1 else 0 : Nat) : Rat) := by
  cases b <;> simp [bit]

theorem fs_bc (f : Fin n → Bool) : fs (fun i => bit (f i=true)) = (bc f : Rat) := by
  unfold bc
  rw [←fs_nat]
  apply fs_congr
  intro i
  exact bit_bool (f i)

theorem ns_le (f g : Fin n → Nat) (h : ∀ i, f i≤g i) : ns f≤ns g := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ns_succ, ns_succ g]
    have h0 := h 0
    have h1 := ih (fun i => f i.succ) (fun i => g i.succ) (fun i => h i.succ)
    omega

theorem ns_one (n : Nat) : ns (fun _ : Fin n => 1)=n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [ns_succ, ih]; omega

theorem bc_le (f : Fin n → Bool) : bc f≤n := by
  apply Nat.le_trans (ns_le _ (fun _ : Fin n => 1) ?_) (Nat.le_of_eq (ns_one n))
  intro i
  cases f i <;> decide

def nextWidth (q r a : Nat) : Nat :=
  if r=0 then 0 else q-1-min (q-1) (q*a/r)

theorem nextWidth_lt {q : Nat} (hq : 0<q) (r a : Nat) : nextWidth q r a < q := by
  unfold nextWidth
  split
  · exact hq
  · exact Nat.lt_of_le_of_lt (Nat.sub_le _ _) (by omega)

def width (q l : Nat) (a : Nat → Nat) : Nat → Nat
  | 0 => q-1-l
  | i+1 => nextWidth q (width q l a i) (a i)

theorem width_lt (hq : 0<q) (l : Nat) (a : Nat → Nat) (i : Nat) : width q l a i<q := by
  cases i with
  | zero => simp [width]; omega
  | succ i => exact nextWidth_lt hq _ _

abbrev BM (q : Nat) := Fin q → Fin q → Bool
abbrev Family (q : Nat) := Fin q → BM q

def blocked (M : BM q) (y z : Fin q) : Bool := decide (y≠z) && !M y z

def cost (A B : BM q) (x z : Fin q) : Nat := bc (fun y => A x y && blocked B y z)

/-- All obligations are finite and depend only on q. One representative per width suffices. -/
def FamilyOK (F : Family q) : Prop :=
  (∀ r x, F r x x = false) ∧
  (∀ r x, bc (F r x) = r.val) ∧
  (∀ r z, bc (fun x => F r x z) = r.val) ∧
  (∀ (r a : Fin q) (x z : Fin q),
    ∀ t : Fin q, t.val=nextWidth q r.val a.val → cost (F r) (F t) x z≤a.val)

/-- Lean-checkable synthesis from a matrix family. -/
def matAt (hq : 0<q) (F : Family q) (l : Nat) (a : Nat → Nat) (i : Nat) : BM q :=
  F ⟨width q l a i,width_lt hq l a i⟩

def makeStrategy (hq : 0<q) (F : Family q) (N l : Nat) (a : Nat → Nat) : Strategy q where
  L y x := blocked (matAt hq F l a 0) x y = true
  M j x z y := (matAt hq F l a (j-1) x y && blocked (matAt hq F l a j) y z)=true
  R x y := matAt hq F l a N x y=true

theorem make_wins (hq : 0<q) (F : Family q) (N l : Nat) (a : Nat → Nat) :
    Wins (makeStrategy hq F N l a) N := by
  intro c hc
  classical
  by_cases hL : (makeStrategy hq F N l a).L (c 1) (c 0)
  · exact Or.inl hL
  by_cases hM : ∃ j, 1≤j ∧ j≤N ∧ (makeStrategy hq F N l a).M j (c (j-1)) (c (j+1)) (c j)
  · exact Or.inr (Or.inl hM)
  apply Or.inr; apply Or.inr
  have h : ∀ i, i≤N → matAt hq F l a i (c i) (c (i+1))=true := by
    intro i
    induction i with
    | zero =>
      intro hi
      have hp := hc 0 (by omega)
      change ¬ (blocked (matAt hq F l a 0) (c 0) (c 1)=true) at hL
      simpa [blocked,hp] using hL
    | succ i ih =>
      intro hi
      have hprev := ih (by omega)
      have hp := hc (i+1) hi
      have hmiss : ¬ (makeStrategy hq F N l a).M (i+1) (c i) (c (i+2)) (c (i+1)) := by
        intro hh; apply hM
        exact ⟨i+1,by omega,hi,by simpa using hh⟩
      change ¬ (matAt hq F l a (i+1-1) (c i) (c (i+1)) && blocked (matAt hq F l a (i+1)) (c (i+1)) (c (i+2)) = true) at hmiss
      simpa [blocked,hp,hprev] using hmiss
  exact h N (by omega)

/-- Complement of a zero-diagonal column. -/
theorem blocked_col (M : BM q) (z : Fin q) (hdiag : M z z=false) :
    (bc (fun x => blocked M x z) : Rat) = (q:Rat)-1-(bc (fun x => M x z):Rat) := by
  rw [←fs_bc, ←fs_bc]
  have he : ∀ x, bit (blocked M x z=true) = 1-delta z x-bit (M x z=true) := by
    intro x
    by_cases hh : x=z
    · subst x; simp [blocked,delta,bit,hdiag] <;> grind
    · cases h : M x z <;> simp [blocked,hh,delta,bit,h] <;> grind
  calc
    _ = fs (fun x => 1-delta z x-bit (M x z=true)) := fs_congr he
    _ = _ := by
      rw [fs_sub,fs_sub,fs_const]
      have hd : fs (delta z)=1 := fs_delta z (fun _ => (1:Rat))
      rw [hd]; grind

theorem family_sufficient (hq : 0<q) (F : Family q) (hf : FamilyOK F)
    (N l r : Nat) (a : Nat → Nat) (h : width q l a N≤r) :
    ∃ S : Strategy q, Caps S N l r (fun i => (a i:Rat)) ∧ Wins S N := by
  refine ⟨makeStrategy hq F N l a,⟨?_,?_,?_⟩,make_wins hq F N l a⟩
  · intro y
    change fs (fun x => bit (blocked (matAt hq F l a 0) x y=true))≤(l:Rat)
    rw [fs_bc]
    unfold matAt
    rw [blocked_col _ _ (hf.1 _ _),hf.2.2.1]
    simp only [width]
    have hh : q ≤ (q-1-l)+l+1 := by omega
    have hh' := Rat.natCast_le_natCast.mpr hh
    simp only [Rat.natCast_add] at hh'
    grind
  · intro i hi x z
    change fs (fun y => bit ((matAt hq F l a (i+1-1) x y && blocked (matAt hq F l a (i+1)) y z)=true)) ≤ (a i:Rat)
    rw [show i+1-1=i by omega,fs_bc]
    apply Rat.natCast_le_natCast.mpr
    by_cases ha : a i<q
    · exact hf.2.2.2 ⟨width q l a i,width_lt hq l a i⟩ ⟨a i,ha⟩ x z ⟨width q l a (i+1),width_lt hq l a (i+1)⟩ rfl
    · exact Nat.le_trans (bc_le _) (by omega)
  · intro x
    change fs (fun y => bit (matAt hq F l a N x y=true))≤(r:Rat)
    rw [fs_bc]
    unfold matAt
    rw [hf.2.1]
    exact Rat.natCast_le_natCast.mpr h

noncomputable def propCount (f : Fin q → Prop) : Nat := bc (fun i => @decide (f i) (Classical.propDecidable _))

theorem propCount_cast (f : Fin q → Prop) : (propCount f : Rat)=fs (fun i => bit (f i)) := by
  classical
  unfold propCount
  rw [←fs_bc]
  apply fs_congr
  intro i
  by_cases h : f i <;> simp [h,bit]

noncomputable def colNat (S : Strategy q) (i : Nat) (z : Fin q) := propCount (fun x => Prefix S i x z)
noncomputable def blockNat (S : Strategy q) (i : Nat) (z : Fin q) := propCount (fun x => x≠z ∧ ¬Prefix S i x z)

theorem colNat_cast (S : Strategy q) (i : Nat) (z : Fin q) :
    (colNat S i z : Rat)=col (A S i) z := propCount_cast _

theorem blockNat_cast (S : Strategy q) (i : Nat) (z : Fin q) :
    (blockNat S i z : Rat)=col (B S i) z := propCount_cast _

theorem col_partition (S : Strategy q) (i : Nat) (z : Fin q) :
    colNat S i z + blockNat S i z + 1=q := by
  apply Rat.natCast_inj.mp
  rw [Rat.natCast_add,Rat.natCast_add,colNat_cast,blockNat_cast,col_B]
  grind

/-- The counting recurrence is necessary with its exact integer floor,
    for arbitrary strategies and budgets, not only tight cases. -/
theorem recurrence_lower (S : Strategy q) (i r a : Nat)
    (hprev : ∀ y, r≤colNat S i y)
    (hcap : ∀ x z, matMul (A S i) (B S (i+1)) x z≤(a:Rat)) :
    ∀ z, nextWidth q r a≤colNat S (i+1) z := by
  intro z
  by_cases hr : r=0
  · simp [nextWidth,hr]
  have h1 : (r:Rat)*col (B S (i+1)) z ≤ col (matMul (A S i) (B S (i+1))) z := by
    rw [col_product]
    unfold col
    rw [←fs_mul_left]
    apply fs_le; intro y
    apply Rat.mul_le_mul_of_nonneg_right _ (bit_nonneg _)
    change (r:Rat)≤col (A S i) y
    rw [←colNat_cast]
    exact Rat.natCast_le_natCast.mpr (hprev y)
  have h2 : col (matMul (A S i) (B S (i+1))) z≤(q:Rat)*(a:Rat) := by
    unfold col
    rw [←fs_const q (a:Rat)]
    exact fs_le (fun x => hcap x z)
  have h3 := Rat.le_trans h1 h2
  rw [←blockNat_cast,←Rat.natCast_mul,←Rat.natCast_mul] at h3
  have hn := Rat.natCast_le_natCast.mp h3
  have hd : blockNat S (i+1) z≤q*a/r := by
    apply (Nat.le_div_iff_mul_le (by omega)).2
    rw [Nat.mul_comm]; exact hn
  have he := col_partition S (i+1) z
  have hmin : blockNat S (i+1) z≤min (q-1) (q*a/r) := Nat.le_min.mpr ⟨by omega,hd⟩
  simp [nextWidth,hr]
  omega

theorem recurrence_necessary (S : Strategy q) (hq : 0<q) (N l r : Nat) (a : Nat → Nat)
    (hc : Caps S N l r (fun i => (a i:Rat))) (hw : Wins S N) : width q l a N≤r := by
  have hcol : ∀ i, i≤N → ∀ y, width q l a i≤colNat S i y := by
    intro i
    induction i with
    | zero =>
      intro hi y
      have hh := initial_col S (l:Rat) hc.1 y
      rw [←colNat_cast] at hh
      change q-1-l≤colNat S 0 y
      by_cases hL : q-1≤l
      · omega
      have hqL : q=(q-1-l)+l+1 := by omega
      have hCast := congrArg (fun n : Nat => (n:Rat)) hqL
      simp only [Rat.natCast_add] at hCast
      apply Rat.natCast_le_natCast.mp
      grind
    | succ i ih =>
      intro hi
      exact recurrence_lower S i (width q l a i) (a i) (ih (by omega)) (product_cap S i (a i:Rat) (hc.2.1 i (by omega)))
  have h1 : (q:Rat)*(width q l a N:Rat)≤total (A S N) := by
    rw [total_cols,←fs_const q (width q l a N:Rat)]
    apply fs_le
    intro y
    rw [←colNat_cast]
    exact Rat.natCast_le_natCast.mpr (hcol N (by omega) y)
  have h2 : total (A S N)≤(q:Rat)*(r:Rat) := by
    rw [←fs_const q (r:Rat)]
    exact fs_le (terminal_row S N (r:Rat) hw hc.2.2)
  have h3 := Rat.le_trans h1 h2
  rw [←Rat.natCast_mul,←Rat.natCast_mul] at h3
  have h4 := Rat.natCast_le_natCast.mp h3
  exact Nat.le_of_mul_le_mul_left h4 hq

theorem exact_of_family (hq : 0<q) (F : Family q) (hf : FamilyOK F) (N l r : Nat) (a : Nat → Nat) :
    (∃ S : Strategy q, Caps S N l r (fun i => (a i:Rat)) ∧ Wins S N) ↔ width q l a N≤r := by
  constructor
  · rintro ⟨S,hc,hw⟩
    exact recurrence_necessary S hq N l r a hc hw
  · exact family_sufficient hq F hf N l r a

/-- A row mask table is merely a finite witness for the general induction. -/
def masks (q : Nat) (T : List (List Nat)) : Family q :=
  fun r x y => ((T[r.val]?.getD [])[x.val]?.getD 0).testBit y.val

def F4 : Family 4 := masks 4 [
  [0,0,0,0], [8,4,2,1], [10,5,10,5], [14,13,11,7]]

def F6 : Family 6 := masks 6 [
  [0,0,0,0,0,0], [2,1,8,4,32,16], [6,33,24,33,6,24],
  [42,41,26,22,37,21], [30,57,57,39,39,30], [62,61,59,55,47,31]]

def F8 : Family 8 := masks 8 [
  [0,0,0,0,0,0,0,0], [8,4,2,1,64,128,16,32], [36,72,72,36,130,17,130,17],
  [138,21,19,131,100,200,52,104], [106,156,202,195,99,156,53,53],
  [188,124,122,181,199,203,151,107], [190,125,219,231,238,219,183,125],
  [254,253,251,247,239,223,191,127]]

theorem F4_ok : FamilyOK F4 := by unfold FamilyOK; decide +kernel
theorem F6_ok : FamilyOK F6 := by unfold FamilyOK; decide +kernel
theorem F8_ok : FamilyOK F8 := by unfold FamilyOK; decide +kernel

theorem exact_4 (N l r : Nat) (a : Nat → Nat) :
    (∃ S : Strategy 4, Caps S N l r (fun i => (a i:Rat)) ∧ Wins S N) ↔ width 4 l a N≤r :=
  exact_of_family (by decide) F4 F4_ok N l r a

theorem exact_6 (N l r : Nat) (a : Nat → Nat) :
    (∃ S : Strategy 6, Caps S N l r (fun i => (a i:Rat)) ∧ Wins S N) ↔ width 6 l a N≤r :=
  exact_of_family (by decide) F6 F6_ok N l r a

theorem exact_8 (N l r : Nat) (a : Nat → Nat) :
    (∃ S : Strategy 8, Caps S N l r (fun i => (a i:Rat)) ∧ Wins S N) ↔ width 8 l a N≤r :=
  exact_of_family (by decide) F8 F8_ok N l r a

#print axioms recurrence_necessary
#print axioms family_sufficient
#print axioms exact_of_family
#print axioms F4_ok
#print axioms F6_ok
#print axioms F8_ok
#print axioms exact_4
#print axioms exact_6
#print axioms exact_8
end CompositePathFamily67
