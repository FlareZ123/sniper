import CzechNegative78

namespace CzechCount78
open CzechNegative78

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def s3 (f : Fin 3 → Nat) : Nat := f 0 + f 1 + f 2
def s4 (f : Fin 4 → Nat) : Nat := f 0 + f 1 + f 2 + f 3

theorem s3_le {f g : Fin 3 → Nat} (h : ∀ i, f i ≤ g i) : s3 f ≤ s3 g := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  unfold s3; omega

theorem s4_le {f g : Fin 4 → Nat} (h : ∀ i, f i ≤ g i) : s4 f ≤ s4 g := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  unfold s4; omega

theorem s3_eq_of_le {f g : Fin 3 → Nat} (h : ∀ i, f i ≤ g i)
    (he : s3 f = s3 g) : ∀ i, f i = g i := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  have hi : ∀ i : Fin 3, i=0 ∨ i=1 ∨ i=2 := by decide
  intro i; rcases hi i with rfl|rfl|rfl <;> unfold s3 at he <;> omega

theorem s4_eq_of_le {f g : Fin 4 → Nat} (h : ∀ i, f i ≤ g i)
    (he : s4 f = s4 g) : ∀ i, f i = g i := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have hi : ∀ i : Fin 4, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide
  intro i; rcases hi i with rfl|rfl|rfl|rfl <;> unfold s4 at he <;> omega

def flag (p : Prop) [Decidable p] : Nat := if p then 1 else 0

def f3 {α : Type} (a b c : α) : Fin 3 → α := fun i => if i=0 then a else if i=1 then b else c
def f4 {α : Type} (a b c d : α) : Fin 4 → α := fun i => if i=0 then a else if i=1 then b else if i=2 then c else d

theorem f3_repr {α : Type} (f : Fin 3 → α) : f3 (f 0) (f 1) (f 2) = f := by
  funext i
  have hi : ∀ i : Fin 3, i=0 ∨ i=1 ∨ i=2 := by decide
  rcases hi i with rfl|rfl|rfl <;> rfl

theorem f4_repr {α : Type} (f : Fin 4 → α) : f4 (f 0) (f 1) (f 2) (f 3) = f := by
  funext i
  have hi : ∀ i : Fin 4, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide
  rcases hi i with rfl|rfl|rfl|rfl <;> rfl

def allow3 {k : Nat} (u : Fin 3 → Fin k) (b : Fin k) : Nat := s3 (fun c => flag (u c ≠ b))
def allow4 {k : Nat} (u : Fin 4 → Fin k) (b : Fin k) : Nat := s4 (fun c => flag (u c ≠ b))

def bits3 (p : Fin 3 → Bool) : Nat := s3 (fun c => (p c).toNat)
def bits4 (p : Fin 4 → Bool) : Nat := s4 (fun c => (p c).toNat)

theorem bits3WitnessFinite : ∀ a b c : Bool,
    let p := f3 a b c
    (2 ≤ bits3 p → ∃ x y : Fin 3, x≠y ∧ p x=true ∧ p y=true) ∧
    (3 ≤ bits3 p → ∃ x y z : Fin 3, x≠y ∧ x≠z ∧ y≠z ∧ p x=true ∧ p y=true ∧ p z=true) := by decide

theorem bits4WitnessFinite : ∀ a b c d : Bool,
    let p := f4 a b c d
    (2 ≤ bits4 p → ∃ x y : Fin 4, x≠y ∧ p x=true ∧ p y=true) ∧
    (3 ≤ bits4 p → ∃ x y z : Fin 4, x≠y ∧ x≠z ∧ y≠z ∧ p x=true ∧ p y=true ∧ p z=true) := by decide

theorem bits3Witness (p : Fin 3 → Bool) :
    (2 ≤ bits3 p → ∃ x y : Fin 3, x≠y ∧ p x=true ∧ p y=true) ∧
    (3 ≤ bits3 p → ∃ x y z : Fin 3, x≠y ∧ x≠z ∧ y≠z ∧ p x=true ∧ p y=true ∧ p z=true) := by
  have h := bits3WitnessFinite (p 0) (p 1) (p 2)
  dsimp only at h
  rwa [f3_repr] at h

theorem bits4Witness (p : Fin 4 → Bool) :
    (2 ≤ bits4 p → ∃ x y : Fin 4, x≠y ∧ p x=true ∧ p y=true) ∧
    (3 ≤ bits4 p → ∃ x y z : Fin 4, x≠y ∧ x≠z ∧ y≠z ∧ p x=true ∧ p y=true ∧ p z=true) := by
  have h := bits4WitnessFinite (p 0) (p 1) (p 2) (p 3)
  dsimp only at h
  rwa [f4_repr] at h

theorem flag_eq (p : Prop) [Decidable p] : flag p = (decide p).toNat := by
  by_cases h : p <;> simp [flag,h]

def asMap {n k : Nat} (u : Fin n → Fin k) (c : Nat) : Nat :=
    if h : c<n then (u ⟨c,h⟩).val else 0

theorem asMap_fin {n k : Nat} (u : Fin n → Fin k) (c : Fin n) : asMap u c.val = (u c).val := by
  simp [asMap,c.isLt]

theorem goodFromFin {n : Nat} (P : Nat → Prop) (p : Fin n → Bool)
    (hp : ∀ c, p c=true → P c.val)
    (h : ∃ x y : Fin n, x≠y ∧ p x=true ∧ p y=true) : Good P := by
  obtain ⟨x,y,hxy,hx,hy⟩ := h
  exact ⟨x.val,y.val,fun e => hxy (Fin.eq_of_val_eq e),hp x hx,hp y hy⟩

theorem richFromFin {n : Nat} (P : Nat → Prop) (p : Fin n → Bool)
    (hp : ∀ c, p c=true → P c.val)
    (h : ∃ x y z : Fin n, x≠y ∧ x≠z ∧ y≠z ∧ p x=true ∧ p y=true ∧ p z=true) : Rich P := by
  obtain ⟨x,y,z,hxy,hxz,hyz,hx,hy,hz⟩ := h
  exact ⟨x.val,y.val,z.val,fun e => hxy (Fin.eq_of_val_eq e),fun e => hxz (Fin.eq_of_val_eq e),
    fun e => hyz (Fin.eq_of_val_eq e),hp x hx,hp y hy,hp z hz⟩

theorem allow3Witness {k : Nat} (u : Fin 3 → Fin k) (b : Fin k) :
    (2 ≤ allow3 u b → Good (fun c => c<3 ∧ asMap u c ≠ b.val)) ∧
    (3 ≤ allow3 u b → Rich (fun c => c<3 ∧ asMap u c ≠ b.val)) := by
  let p := fun c : Fin 3 => decide (u c ≠ b)
  have he : allow3 u b = bits3 p := by simp [allow3,bits3,p,flag_eq]
  have hp : ∀ c : Fin 3, p c=true → c.val<3 ∧ asMap u c.val ≠ b.val := by
    intro c h
    refine ⟨c.isLt,?_⟩
    rw [asMap_fin]
    exact fun e => (of_decide_eq_true h) (Fin.eq_of_val_eq e)
  have h := bits3Witness p
  rw [he]
  exact ⟨fun h2 => goodFromFin _ p hp (h.1 h2),fun h3 => richFromFin _ p hp (h.2 h3)⟩

theorem allow4Witness {k : Nat} (u : Fin 4 → Fin k) (b : Fin k) :
    (2 ≤ allow4 u b → Good (fun c => c<4 ∧ asMap u c ≠ b.val)) ∧
    (3 ≤ allow4 u b → Rich (fun c => c<4 ∧ asMap u c ≠ b.val)) := by
  let p := fun c : Fin 4 => decide (u c ≠ b)
  have he : allow4 u b = bits4 p := by simp [allow4,bits4,p,flag_eq]
  have hp : ∀ c : Fin 4, p c=true → c.val<4 ∧ asMap u c.val ≠ b.val := by
    intro c h
    refine ⟨c.isLt,?_⟩
    rw [asMap_fin]
    exact fun e => (of_decide_eq_true h) (Fin.eq_of_val_eq e)
  have h := bits4Witness p
  rw [he]
  exact ⟨fun h2 => goodFromFin _ p hp (h.1 h2),fun h3 => richFromFin _ p hp (h.2 h3)⟩

theorem subsetCount (F : Fin 4 → Bool) (p : Fin 4 → Prop) [∀ z, Decidable (p z)]
    (h : ∀ z, p z → F z=true) : s4 (fun z => flag (p z)) ≤ bits4 F := by
  apply s4_le
  intro z
  by_cases hz : p z
  · simp [flag,h z hz,hz]
  · simp [flag,hz]

theorem exceptTwoFinite : ∀ a b c d : Bool, ∀ e f : Fin 4,
    (∀ z, z≠e → z≠f → f4 a b c d z=true) → 2 ≤ bits4 (f4 a b c d) := by decide

theorem exceptTwo (F : Fin 4 → Bool) (e f : Nat)
    (h : ∀ z : Fin 4, z.val≠e → z.val≠f → F z=true) : 2 ≤ bits4 F := by
  have hh := exceptTwoFinite (F 0) (F 1) (F 2) (F 3) (Fin.ofNat 4 e) (Fin.ofNat 4 f)
  rw [f4_repr] at hh
  apply hh
  intro z he hf
  apply h z
  · intro eq
    apply he
    apply Fin.eq_of_val_eq
    change z.val = e % 4
    rw [← eq, Nat.mod_eq_of_lt z.isLt]
  · intro eq
    apply hf
    apply Fin.eq_of_val_eq
    change z.val = f % 4
    rw [← eq, Nat.mod_eq_of_lt z.isLt]

-- A single strong row is forced in at least 3 columns; a good row in at least 2.
def lowerRow (h : Nat) : Nat := if 3≤h then 3 else if 2≤h then 2 else 0

theorem exceptOneFinite : ∀ a b c d : Bool, ∀ e : Fin 4,
    (∀ z, z≠e → f4 a b c d z=true) → 3≤bits4 (f4 a b c d) := by decide

theorem exceptOne (F : Fin 4 → Bool) (e : Nat)
    (h : ∀ z : Fin 4, z.val≠e → F z=true) : 3≤bits4 F := by
  have hh := exceptOneFinite (F 0) (F 1) (F 2) (F 3) (Fin.ofNat 4 e)
  rw [f4_repr] at hh
  apply hh
  intro z he
  apply h z
  intro eq
  apply he
  apply Fin.eq_of_val_eq
  change z.val = e % 4
  rw [← eq, Nat.mod_eq_of_lt z.isLt]

theorem profileLowerRow (r : Slot) (rs : List Slot) (b : Nat) (L R : Nat → Nat)
    (F : Fin 4 → Bool) (n : Nat)
    (hG : 2≤n → Good (fun c => r.allowed c ∧ L c≠b))
    (hS : 3≤n → Rich (fun c => r.allowed c ∧ L c≠b))
    (hAll : ∀ s ∈ r::rs, Rich s.allowed)
    (hF : ∀ z : Fin 4, F z=true ↔ FullFail (r::rs) b z.val L R) :
    lowerRow n ≤ bits4 F := by
  unfold lowerRow
  split
  · rename_i h3
    obtain ⟨e,he⟩ := strongRowCoverage r rs b L R (hS h3) hAll
    exact exceptOne F e (fun z hz => (hF z).mpr (he z.val hz))
  · split
    · rename_i h2
      obtain ⟨e,f,hcov⟩ := rowCoverage r rs b L R (hG h2) (fun s hs => hAll s (by simp [hs]))
      exact exceptTwo F e f (fun z he hf => (hF z).mpr (hcov z.val he hf))
    · omega

-- Only the left endpoint map is needed for a sharp lower bound. Unlike the
-- manuscript's pair-of-profile table, these finite checks are independent of R.
def left33 (u : Fin 3 → Fin 4) : Nat := s4 (fun b => lowerRow (allow3 u b))
def left44 (u : Fin 4 → Fin 4) : Nat := s4 (fun b => lowerRow (allow4 u b))
def left43 (u : Fin 4 → Fin 3) : Nat := s3 (fun b => lowerRow (allow4 u b))

def TypeII (u : Fin 3 → Fin 4) : Prop :=
    ∃ l m : Fin 4, l≠m ∧ allow3 u l=1 ∧ allow3 u m=2 ∧
      ∀ b, b≠l → b≠m → allow3 u b=3

theorem left33Finite : ∀ a b c : Fin 4,
    let u := f3 a b c
    8≤left33 u ∧ (left33 u=8 → TypeII u) := by unfold TypeII; decide

theorem left44Finite : ∀ a b c d : Fin 4, 9≤left44 (f4 a b c d) := by decide

theorem left43Finite : ∀ a b c d : Fin 3,
    let u := f4 a b c d
    6≤left43 u ∧ (left43 u=6 → ∀ b, lowerRow (allow4 u b)=0 ∨ lowerRow (allow4 u b)=3) := by decide

theorem left33Bound (u : Fin 3 → Fin 4) : 8≤left33 u ∧ (left33 u=8 → TypeII u) := by
  have h := left33Finite (u 0) (u 1) (u 2)
  dsimp only at h
  rwa [f3_repr] at h

theorem left44Bound (u : Fin 4 → Fin 4) : 9≤left44 u := by
  have h := left44Finite (u 0) (u 1) (u 2) (u 3)
  rwa [f4_repr] at h

theorem left43Bound (u : Fin 4 → Fin 3) :
    6≤left43 u ∧ (left43 u=6 → ∀ b, lowerRow (allow4 u b)=0 ∨ lowerRow (allow4 u b)=3) := by
  have h := left43Finite (u 0) (u 1) (u 2) (u 3)
  dsimp only at h
  rwa [f4_repr] at h

def total3 (F : Fin 3 → Fin 4 → Bool) : Nat := s3 (fun b => bits4 (F b))
def total4 (F : Fin 4 → Fin 4 → Bool) : Nat := s4 (fun b => bits4 (F b))

theorem profile33 (r : Slot) (rs : List Slot) (u : Fin 3 → Fin 4) (R : Nat → Nat)
    (F : Fin 4 → Fin 4 → Bool) (hR : ∀ c, r.allowed c ↔ c<3)
    (hAll : ∀ t ∈ r::rs, Rich t.allowed)
    (hF : ∀ b z : Fin 4, F b z=true ↔ FullFail (r::rs) b.val z.val (asMap u) R) :
    8≤total4 F ∧ (total4 F=8 → TypeII u ∧ ∀ b, bits4 (F b)=lowerRow (allow3 u b)) := by
  have hrow : ∀ b, lowerRow (allow3 u b) ≤ bits4 (F b) := by
    intro b
    apply profileLowerRow r rs b.val (asMap u) R (F b) (allow3 u b)
    · intro h; simpa only [hR] using (allow3Witness u b).1 h
    · intro h; simpa only [hR] using (allow3Witness u b).2 h
    · exact hAll
    · exact hF b
  have hb : left33 u ≤ total4 F := s4_le hrow
  have h := left33Bound u
  refine ⟨Nat.le_trans h.1 hb,?_⟩
  intro he
  have he' : left33 u=8 := by omega
  exact ⟨h.2 he',fun b => (s4_eq_of_le hrow (by change left33 u = total4 F; omega) b).symm⟩

theorem profile44 (r : Slot) (rs : List Slot) (u : Fin 4 → Fin 4) (R : Nat → Nat)
    (F : Fin 4 → Fin 4 → Bool) (hR : ∀ c, r.allowed c ↔ c<4)
    (hAll : ∀ t ∈ r::rs, Rich t.allowed)
    (hF : ∀ b z : Fin 4, F b z=true ↔ FullFail (r::rs) b.val z.val (asMap u) R) :
    9≤total4 F := by
  have hrow : ∀ b, lowerRow (allow4 u b) ≤ bits4 (F b) := by
    intro b
    apply profileLowerRow r rs b.val (asMap u) R (F b) (allow4 u b)
    · intro h; simpa only [hR] using (allow4Witness u b).1 h
    · intro h; simpa only [hR] using (allow4Witness u b).2 h
    · exact hAll
    · exact hF b
  exact Nat.le_trans (left44Bound u) (s4_le hrow)

theorem profile43 (r : Slot) (rs : List Slot) (u : Fin 4 → Fin 3) (R : Nat → Nat)
    (F : Fin 3 → Fin 4 → Bool) (hR : ∀ c, r.allowed c ↔ c<4)
    (hAll : ∀ t ∈ r::rs, Rich t.allowed)
    (hF : ∀ (b : Fin 3) (z : Fin 4), F b z=true ↔ FullFail (r::rs) b.val z.val (asMap u) R) :
    6≤total3 F ∧ (total3 F=6 → ∀ b, bits4 (F b)=0 ∨ bits4 (F b)=3) := by
  have hrow : ∀ b, lowerRow (allow4 u b) ≤ bits4 (F b) := by
    intro b
    apply profileLowerRow r rs b.val (asMap u) R (F b) (allow4 u b)
    · intro h; simpa only [hR] using (allow4Witness u b).1 h
    · intro h; simpa only [hR] using (allow4Witness u b).2 h
    · exact hAll
    · exact hF b
  have hb : left43 u ≤ total3 F := s3_le hrow
  have h := left43Bound u
  refine ⟨Nat.le_trans h.1 hb,?_⟩
  intro he b
  have he' : left43 u=6 := by omega
  rw [← s3_eq_of_le hrow (by change left43 u = total3 F; omega) b]
  exact h.2 he' b

-- At a fixed visible pair of exterior hats A can cover at most two colors.
theorem coverTwoFinite : ∀ a b c d : Bool, ∀ e f : Fin 4,
    (∀ z, f4 a b c d z=true → z=e ∨ z=f) → bits4 (f4 a b c d)≤2 := by decide

theorem coverTwo (F : Fin 4 → Bool) (e f : Fin 4)
    (h : ∀ z, F z=true → z=e ∨ z=f) : bits4 F≤2 := by
  have hh := coverTwoFinite (F 0) (F 1) (F 2) (F 3) e f
  rw [f4_repr] at hh
  exact hh h

theorem sum3x4x4 (F : Fin 4 → Fin 3 → Fin 4 → Bool) :
    s4 (fun a => total3 (F a)) = s3 (fun b => s4 (fun z => bits4 (fun a => F a b z))) := by
  unfold total3 bits4 s3 s4
  dsimp only
  ac_rfl

theorem sum4x4x4 (F : Fin 4 → Fin 4 → Fin 4 → Bool) :
    s4 (fun a => total4 (F a)) = s4 (fun b => s4 (fun z => bits4 (fun a => F a b z))) := by
  unfold total4 bits4 s4
  dsimp only
  ac_rfl

theorem swapRowSum {k : Nat} (F : Fin 4 → Fin k → Fin 4 → Bool) (b : Fin k) :
    s4 (fun a => bits4 (F a b)) = s4 (fun z => bits4 (fun a => F a b z)) := by
  unfold bits4 s4
  dsimp only
  ac_rfl

theorem transposeTotal (F : Fin 4 → Fin 4 → Bool) :
    total4 (fun z b => F b z) = total4 F := by
  unfold total4 bits4 s4
  dsimp only
  ac_rfl

theorem saturated3 (F : Fin 4 → Fin 3 → Fin 4 → Bool)
    (hLower : ∀ a, 6≤total3 (F a)) (hCap : ∀ b z, bits4 (fun a => F a b z)≤2) :
    (∀ a, total3 (F a)=6) ∧ (∀ b z, bits4 (fun a => F a b z)=2) := by
  have h1 := s4_le hLower
  change 24≤s4 (fun a => total3 (F a)) at h1
  have hRow : ∀ b, s4 (fun z => bits4 (fun a => F a b z)) ≤ 8 := by
    intro b
    exact s4_le (hCap b)
  have h2 := s3_le hRow
  change s3 (fun b => s4 (fun z => bits4 (fun a => F a b z))) ≤ 24 at h2
  rw [←sum3x4x4] at h2
  have he : s4 (fun a => total3 (F a))=24 := by omega
  have h3 := sum3x4x4 F
  rw [he] at h3
  refine ⟨fun a => (s4_eq_of_le hLower (by exact he.symm) a).symm,?_⟩
  intro b z
  have hb := s3_eq_of_le hRow (by exact h3.symm) b
  exact s4_eq_of_le (hCap b) hb z

theorem saturated4 (F : Fin 4 → Fin 4 → Fin 4 → Bool)
    (hLower : ∀ a, 8≤total4 (F a)) (hCap : ∀ b z, bits4 (fun a => F a b z)≤2) :
    (∀ a, total4 (F a)=8) ∧ (∀ b z, bits4 (fun a => F a b z)=2) := by
  have h1 := s4_le hLower
  change 32≤s4 (fun a => total4 (F a)) at h1
  have hRow : ∀ b, s4 (fun z => bits4 (fun a => F a b z)) ≤ 8 := by
    intro b
    exact s4_le (hCap b)
  have h2 := s4_le hRow
  change s4 (fun b => s4 (fun z => bits4 (fun a => F a b z))) ≤ 32 at h2
  rw [←sum4x4x4] at h2
  have he : s4 (fun a => total4 (F a))=32 := by omega
  have h3 := sum4x4x4 F
  rw [he] at h3
  refine ⟨fun a => (s4_eq_of_le hLower (by exact he.symm) a).symm,?_⟩
  intro b z
  have hb := s4_eq_of_le hRow (by exact h3.symm) b
  exact s4_eq_of_le (hCap b) hb z

-- Literal cycle game: a nonempty list of interior hats, with all non-A
-- players failing, forces one of A's two guesses to equal the central hat.
-- FailPath includes all palette memberships and local failures.
def CycleWins {k : Nat} (rs : List Slot) (L R : Fin 4 → Nat → Nat)
    (G : Fin k → Fin 4 → Fin 4 × Fin 4) : Prop :=
    ∀ (a : Fin 4) (b : Fin k) (z : Fin 4) (cs : List Nat),
      cs≠[] → FailPath rs b.val cs z.val → L a (firstColor z.val cs)≠b.val →
      R a (lastColor b.val cs)≠z.val → a=(G b z).1 ∨ a=(G b z).2

theorem cycleWins_iff {k : Nat} (rs : List Slot) (L R : Fin 4 → Nat → Nat)
    (G : Fin k → Fin 4 → Fin 4 × Fin 4) : CycleWins rs L R G ↔
    ∀ (a : Fin 4) (b : Fin k) (z : Fin 4),
      FullFail rs b.val z.val (L a) (R a) → a=(G b z).1 ∨ a=(G b z).2 := by
  constructor
  · intro h a b z hf
    obtain ⟨cs,hn,hp,hL,hR⟩ := hf
    exact h a b z cs hn hp hL hR
  · intro h a b z cs hn hp hL hR
    exact h a b z ⟨cs,hn,hp,hL,hR⟩

noncomputable def failureFlags {k : Nat} (rs : List Slot) (L R : Fin 4 → Nat → Nat) : Fin 4 → Fin k → Fin 4 → Bool :=
  fun a b z => @decide (FullFail rs b.val z.val (L a) (R a)) (Classical.propDecidable _)

theorem failureFlags_iff {k : Nat} (rs : List Slot) (L R : Fin 4 → Nat → Nat)
    (a : Fin 4) (b : Fin k) (z : Fin 4) : failureFlags rs L R a b z=true ↔
    FullFail rs b.val z.val (L a) (R a) := by
  unfold failureFlags
  exact @decide_eq_true_iff _ (Classical.propDecidable _)

theorem winningCapacity {k : Nat} (rs : List Slot) (L R : Fin 4 → Nat → Nat)
    (G : Fin k → Fin 4 → Fin 4 × Fin 4) (h : CycleWins rs L R G) :
    ∀ (b : Fin k) (z : Fin 4), bits4 (fun a => failureFlags rs L R a b z)≤2 := by
  intro b z
  apply coverTwo _ (G b z).1 (G b z).2
  intro a ha
  exact (cycleWins_iff rs L R G).mp h a b z ((failureFlags_iff rs L R a b z).mp ha)

-- Complete arbitrary-length asymmetric negative branch. The right inner
-- palette may be ANY rich set, and every intervening palette may have more
-- than four colors. No restriction to a bounded cycle length or to 3/4 is used.
theorem asymmetricNoWin (r : Slot) (rs : List Slot) (u : Fin 4 → Fin 4 → Fin 3)
    (R : Fin 4 → Nat → Nat) (G : Fin 3 → Fin 4 → Fin 4 × Fin 4)
    (hR : ∀ c, r.allowed c ↔ c<4) (hAll : ∀ t ∈ r::rs, Rich t.allowed) :
    ¬ CycleWins (r::rs) (fun a => asMap (u a)) R G := by
  intro hwin
  let F : Fin 4 → Fin 3 → Fin 4 → Bool := failureFlags (r::rs) (fun a => asMap (u a)) R
  have hF : ∀ a, 6≤total3 (F a) ∧ (total3 (F a)=6 → ∀ b, bits4 (F a b)=0 ∨ bits4 (F a b)=3) := by
    intro a
    apply profile43 r rs (u a) (R a) (F a) hR hAll
    intro b z
    exact failureFlags_iff _ _ _ a b z
  obtain ⟨he,hc⟩ := saturated3 F (fun a => (hF a).1) (winningCapacity _ _ _ G hwin)
  have hrow : ∀ a, bits4 (F a 0)=0 ∨ bits4 (F a 0)=3 := fun a => (hF a).2 (he a) 0
  have hsum : s4 (fun a => bits4 (F a 0))=8 := by
    rw [swapRowSum]
    simp only [s4]
    rw [hc 0 0,hc 0 1,hc 0 2,hc 0 3]
  simp only [s4] at hsum
  rcases hrow 0 with h0|h0 <;> rcases hrow 1 with h1|h1 <;>
    rcases hrow 2 with h2|h2 <;> rcases hrow 3 with h3|h3 <;> omega

-- Symmetric endpoint rigidity: if the first inner palette is four, at least
-- 9 failures per central color exceed the total capacity 32.
theorem symmetricFirstFourNoWin (r : Slot) (rs : List Slot) (u : Fin 4 → Fin 4 → Fin 4)
    (R : Fin 4 → Nat → Nat) (G : Fin 4 → Fin 4 → Fin 4 × Fin 4)
    (hR : ∀ c, r.allowed c ↔ c<4) (hAll : ∀ t ∈ r::rs, Rich t.allowed) :
    ¬ CycleWins (r::rs) (fun a => asMap (u a)) R G := by
  intro hwin
  let F : Fin 4 → Fin 4 → Fin 4 → Bool := failureFlags (r::rs) (fun a => asMap (u a)) R
  have hF : ∀ a, 9≤total4 (F a) := by
    intro a
    apply profile44 r rs (u a) (R a) (F a) hR hAll
    intro b z
    exact failureFlags_iff _ _ _ a b z
  obtain ⟨he,_⟩ := saturated4 F (fun a => Nat.le_trans (by decide : 8≤9) (hF a)) (winningCapacity _ _ _ G hwin)
  have h := hF 0
  rw [he 0] at h
  omega

theorem allow3AllFinite : ∀ a b c d : Fin 4,
    allow3 (f3 a b c) d=3 → ∀ i : Fin 3, f3 a b c i≠d := by decide

theorem allow3All (u : Fin 3 → Fin 4) (b : Fin 4) (h : allow3 u b=3) :
    ∀ c, u c≠b := by
  have hh := allow3AllFinite (u 0) (u 1) (u 2) b
  rw [f3_repr] at hh
  exact hh h

theorem asMap_neq_of_all (u : Fin 3 → Fin 4) (b : Fin 4)
    (h : ∀ c, u c≠b) (c : Nat) (hc : c<3) : asMap u c≠b.val := by
  intro e
  exact h ⟨c,hc⟩ (Fin.eq_of_val_eq (by simpa [asMap,hc] using e))

-- Strong-good rectangles at every length, including one shared ternary slot.
theorem rectangleCoverage (r : Slot) (rs : List Slot) (s : Slot)
    (u v : Fin 3 → Fin 4) (b z : Fin 4)
    (hLast : (r::rs).getLast?=some s)
    (hR : ∀ c, r.allowed c ↔ c<3) (hS : ∀ c, s.allowed c ↔ c<3)
    (hAll : ∀ t ∈ r::rs, Rich t.allowed)
    (h : (allow3 u b=3 ∧ 2≤allow3 v z) ∨ (2≤allow3 u b ∧ allow3 v z=3)) :
    FullFail (r::rs) b.val z.val (asMap u) (asMap v) := by
  cases rs with
  | nil =>
    have he : r=s := Option.some.inj hLast
    subst s
    apply sharedGood
    rcases h with ⟨h3,h2⟩|⟨h2,h3⟩
    · obtain ⟨x,y,hxy,hx,hy⟩ := (allow3Witness v z).1 h2
      exact ⟨x,y,hxy,⟨(hR x).mpr hx.1,asMap_neq_of_all u b (allow3All u b h3) x hx.1,hx.2⟩,
        ⟨(hR y).mpr hy.1,asMap_neq_of_all u b (allow3All u b h3) y hy.1,hy.2⟩⟩
    · obtain ⟨x,y,hxy,hx,hy⟩ := (allow3Witness u b).1 h2
      exact ⟨x,y,hxy,⟨(hR x).mpr hx.1,hx.2,asMap_neq_of_all v z (allow3All v z h3) x hx.1⟩,
        ⟨(hR y).mpr hy.1,hy.2,asMap_neq_of_all v z (allow3All v z h3) y hy.1⟩⟩
  | cons t ts =>
    rcases h with ⟨h3,h2⟩|⟨h2,h3⟩
    · apply strongGoodList (r::t::ts) r s b.val z.val (asMap u) (asMap v) (by simp) rfl hLast hAll
      · simpa only [hR] using (allow3Witness u b).2 (by omega)
      · simpa only [hS] using (allow3Witness v z).1 h2
    · apply goodStrongList (r::t::ts) r s b.val z.val (asMap u) (asMap v) (by simp) rfl hLast hAll
      · simpa only [hR] using (allow3Witness u b).1 h2
      · simpa only [hS] using (allow3Witness v z).2 (by omega)

def rectangle (l m l' m' : Fin 4) (b z : Fin 4) : Bool :=
    decide (b≠l ∧ z≠l' ∧ ¬(b=m ∧ z=m'))

theorem rectangleCount : ∀ l m l' m' : Fin 4, l≠m → l'≠m' → total4 (rectangle l m l' m')=8 := by decide

theorem matrixEqOfSubset (F E : Fin 4 → Fin 4 → Bool)
    (h : ∀ b z, E b z=true → F b z=true) (he : total4 F = total4 E) : F=E := by
  have hpoint : ∀ b z, (E b z).toNat ≤ (F b z).toNat := by
    intro b z
    cases e : E b z with
    | false => simp
    | true => rw [h b z e]; simp
  have hrow : ∀ b, bits4 (E b) ≤ bits4 (F b) := fun b => s4_le (hpoint b)
  have heRow := s4_eq_of_le hrow he.symm
  funext b z
  have hz := s4_eq_of_le (hpoint b) (heRow b) z
  cases h1 : F b z <;> cases h2 : E b z <;> simp_all

theorem typeIIFormFinite : ∀ a b c l m : Fin 4,
    let u := f3 a b c
    l≠m → allow3 u l=1 → allow3 u m=2 →
    ∃ special : Fin 3, ∀ x, u x = if x=special then m else l := by decide

theorem typeIIForm (u : Fin 3 → Fin 4) (l m : Fin 4) (hne : l≠m)
    (hl : allow3 u l=1) (hm : allow3 u m=2) :
    ∃ special : Fin 3, ∀ x, u x = if x=special then m else l := by
  have h := typeIIFormFinite (u 0) (u 1) (u 2) l m
  dsimp only at h
  rw [f3_repr] at h
  exact h hne hl hm

-- A saturated profile fixes the endpoint guess maps as well as every cell.
def ExactProfile (u v : Fin 3 → Fin 4) (F : Fin 4 → Fin 4 → Bool) : Prop :=
    ∃ l m l' m' : Fin 4, ∃ c y : Fin 3,
      l≠m ∧ l'≠m' ∧
      (∀ x, u x = if x=c then m else l) ∧
      (∀ x, v x = if x=y then m' else l') ∧
      ∀ b z, F b z = rectangle l m l' m' b z

theorem exactProfile (r : Slot) (rs : List Slot) (s : Slot)
    (u v : Fin 3 → Fin 4) (F : Fin 4 → Fin 4 → Bool)
    (hLast : (r::rs).getLast?=some s)
    (hR : ∀ c, r.allowed c ↔ c<3) (hS : ∀ c, s.allowed c ↔ c<3)
    (hAll : ∀ t ∈ r::rs, Rich t.allowed)
    (hF : ∀ b z : Fin 4, F b z=true ↔ FullFail (r::rs) b.val z.val (asMap u) (asMap v))
    (he : total4 F=8) : ExactProfile u v F := by
  have hU := (profile33 r rs u (asMap v) F hR hAll hF).2 he
  have hh : ((r::rs).reverse.map flipSlot).head?=some (flipSlot s) := by rw [List.head?_map,List.head?_reverse,hLast]; rfl
  obtain ⟨ts,hts⟩ := List.head?_eq_some_iff.mp hh
  have hAll' : ∀ t ∈ flipSlot s::ts, Rich t.allowed := by
    intro t ht
    rw [←hts] at ht
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ht
    exact hAll x (List.mem_reverse.mp hx)
  have hF' : ∀ z b : Fin 4, F b z=true ↔ FullFail (flipSlot s::ts) z.val b.val (asMap v) (asMap u) := by
    intro z b
    rw [←hts,hF]
    exact (fullFail_reflect _ _ _ _ _).symm
  have he' : total4 (fun z b => F b z)=8 := by rw [transposeTotal,he]
  have hV := (profile33 (flipSlot s) ts v (asMap u) (fun z b => F b z) hS hAll' hF').2 he'
  obtain ⟨l,m,hn,hl,hm,hh⟩ := hU.1
  obtain ⟨l',m',hn',hl',hm',hh'⟩ := hV.1
  obtain ⟨c,hc⟩ := typeIIForm u l m hn hl hm
  obtain ⟨y,hy⟩ := typeIIForm v l' m' hn' hl' hm'
  have hsub : ∀ b z, rectangle l m l' m' b z=true → F b z=true := by
    intro b z h
    have hbz : b≠l ∧ z≠l' ∧ ¬(b=m ∧ z=m') := of_decide_eq_true h
    apply (hF b z).mpr
    apply rectangleCoverage r rs s u v b z hLast hR hS hAll
    by_cases hbm : b=m
    · right
      have hzm : z≠m' := fun e => hbz.2.2 ⟨hbm,e⟩
      exact ⟨by rw [hbm,hm]; decide,hh' z hbz.2.1 hzm⟩
    · left
      refine ⟨hh b hbz.1 hbm,?_⟩
      by_cases hzm : z=m'
      · rw [hzm,hm']; decide
      · rw [hh' z hbz.2.1 hzm]; decide
  have hmat : F=rectangle l m l' m' := matrixEqOfSubset F _ hsub (by rw [he,rectangleCount l m l' m' hn hn'])
  exact ⟨l,m,l',m',c,y,hn,hn',hc,hy,fun b z => congrFun (congrFun hmat b) z⟩

-- This is the exact bridge needed by the synchronized-derangement and
-- short-length arguments: every actual winning game forces these profiles.
theorem symmetricProfiles (r : Slot) (rs : List Slot) (s : Slot)
    (u v : Fin 4 → Fin 3 → Fin 4) (G : Fin 4 → Fin 4 → Fin 4 × Fin 4)
    (hLast : (r::rs).getLast?=some s)
    (hR : ∀ c, r.allowed c ↔ c<3) (hS : ∀ c, s.allowed c ↔ c<3)
    (hAll : ∀ t ∈ r::rs, Rich t.allowed)
    (hw : CycleWins (r::rs) (fun a => asMap (u a)) (fun a => asMap (v a)) G) :
    let F : Fin 4 → Fin 4 → Fin 4 → Bool := failureFlags (r::rs) (fun a => asMap (u a)) (fun a => asMap (v a))
    (∀ a, ExactProfile (u a) (v a) (F a)) ∧ (∀ b z, bits4 (fun a => F a b z)=2) := by
  dsimp only
  let F : Fin 4 → Fin 4 → Fin 4 → Bool := failureFlags (r::rs) (fun a => asMap (u a)) (fun a => asMap (v a))
  have hF : ∀ a b z, F a b z=true ↔ FullFail (r::rs) b.val z.val (asMap (u a)) (asMap (v a)) := fun a b z => failureFlags_iff _ _ _ a b z
  have hl : ∀ a, 8≤total4 (F a) := fun a => (profile33 r rs (u a) (asMap (v a)) (F a) hR hAll (hF a)).1
  obtain ⟨he,hc⟩ := saturated4 F hl (winningCapacity _ _ _ G hw)
  exact ⟨fun a => exactProfile r rs s (u a) (v a) (F a) hLast hR hS hAll (hF a) (he a),hc⟩

#print axioms profileLowerRow
#print axioms profile33
#print axioms profile44
#print axioms profile43
#print axioms saturated3
#print axioms saturated4
#print axioms cycleWins_iff
#print axioms asymmetricNoWin
#print axioms symmetricFirstFourNoWin
#print axioms rectangleCoverage
#print axioms exactProfile
#print axioms symmetricProfiles
end CzechCount78
