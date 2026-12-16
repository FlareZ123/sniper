import Std
set_option autoImplicit false

namespace CantorvalDirector

def Digit (q d : Int) : Prop :=
  (0 ≤ d ∧ d < q ∧ d ≠ 1 ∧ d ≠ 2 ∧ d ≠ 5) ∨
    d = q+1 ∨ d = q+2 ∨ d = q+5

def B (d : Int) : Prop := d=0 ∨ d=1 ∨ d=3 ∨ d=5 ∨ d=6

def f (b out : Int) : Int :=
  if out=0 then (if b=1 ∨ b=2 ∨ b=5 then 1 else 0)
  else (if b=0 ∨ b=2 ∨ b=3 ∨ b=6 then 1 else 0)

theorem base_digits (d : Int) :
    Digit 8 d ↔ d=0 ∨ d=3 ∨ d=4 ∨ d=6 ∨ d=7 ∨ d=9 ∨ d=10 ∨ d=13 := by
  unfold Digit
  omega

theorem doubling_digits (q d : Int) (hq : 8 ≤ q) :
    Digit (2*q) d ↔ Digit q d ∨ Digit q (d-q) := by
  unfold Digit
  omega

def blockDigit : Nat → Int → Prop
  | 0,d => d=0 ∨ d=3 ∨ d=4 ∨ d=6 ∨ d=7 ∨ d=9 ∨ d=10 ∨ d=13
  | k+1,d => blockDigit k d ∨ blockDigit k (d - 8*(2:Int)^k)

theorem base_ge (k : Nat) : 8 ≤ 8*(2:Int)^k := by
  have hp : 0 < (2:Int)^k := Int.pow_pos (by decide : (0:Int) < 2)
  omega

theorem block_exact (k : Nat) (d : Int) :
    blockDigit k d ↔ Digit (8*(2:Int)^k) d := by
  induction k generalizing d with
  | zero =>
    simpa [blockDigit] using (base_digits d).symm
  | succ k ih =>
    rw [blockDigit, ih d, ih (d - 8*(2:Int)^k)]
    have he : 8*(2:Int)^(k+1) = 2*(8*(2:Int)^k) := by
      rw [Int.pow_succ]
      omega
    rw [he, doubling_digits _ _ (base_ge k)]

theorem carry_relation (q b d i o : Int)
    (hq : 8 ≤ q) (hb : 0 ≤ b ∧ b < q)
    (hi : i=0 ∨ i=1) (ho : o=0 ∨ o=1) :
    (Digit q d ∧ q*i+b=d+o) ↔ (i=f b o ∧ d=q*i+b-o) := by
  rcases hi with rfl|rfl <;> rcases ho with rfl|rfl <;>
    simp [Digit, f] <;> omega

theorem carry_state (b o : Int) : f b o = 0 ∨ f b o = 1 := by
  unfold f
  split <;> split <;> omega

theorem carry_permutation (b : Int) (hb : 0 ≤ b) :
    (f b 0 ≠ f b 1) ↔ B b := by
  simp [f,B]
  split <;> split <;> omega

theorem carry_constants (b : Int) :
    (b=2 → f b 0=1 ∧ f b 1=1) ∧
    (0 ≤ b → ¬ B b → b≠2 → f b 0=0 ∧ f b 1=0) := by
  simp [f,B]
  omega

def Center (X : Int → Prop) (t : Int) : Prop :=
  0 ≤ t ∧ ∀ x, X x → X (x-t) ∨ X (x+t)

theorem digit_center (t : Int) : Center B t ↔ t=0 := by
  constructor
  · intro h
    obtain ⟨ht,h⟩ := h
    have h0 := h 0 (by simp [B])
    have hc : t=0 ∨ t=1 ∨ t=3 ∨ t=5 ∨ t=6 := by
      simp [B] at h0
      omega
    rcases hc with h0|h1|h3|h5|h6
    · exact h0
    · have h' := h 3 (by simp [B])
      simp [B,h1] at h'
    · have h' := h 1 (by simp [B])
      simp [B,h3] at h'
    · have h' := h 3 (by simp [B])
      simp [B,h5] at h'
    · have h' := h 1 (by simp [B])
      simp [B,h6] at h'
  · rintro rfl
    simp [Center]

def Front (a : Int) : Prop := a=0 ∨ a=1

theorem front_center (t : Int) : Center Front t ↔ Front t := by
  constructor
  · rintro ⟨ht,h⟩
    have h0 := h 0 (by simp [Front])
    simp [Front] at h0 ⊢
    omega
  · intro h
    rcases h with rfl|rfl
    · simp [Center]
    · refine ⟨by decide, ?_⟩
      intro x hx
      rcases hx with rfl|rfl <;> simp [Front]

#print axioms base_digits
#print axioms doubling_digits
#print axioms block_exact
#print axioms carry_relation
#print axioms carry_state
#print axioms carry_permutation
#print axioms carry_constants
#print axioms digit_center
#print axioms front_center


def SumGrid (L : Int) (A Y : Int → Prop) (x : Int) : Prop :=
  ∃ a y, A a ∧ Y y ∧ x = L*a+y

theorem grid_step (L a b : Int) (hL : 0 < L) (h : a < b) :
    L*a+L ≤ L*b := by
  have hh : a+1 ≤ b := by omega
  have h' := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 ≤ L)
  simpa [Int.mul_add] using h'

theorem grid_unique (L a b y z : Int) (hL : 0 < L)
    (hy : 0 ≤ y ∧ y < L) (hz : 0 ≤ z ∧ z < L)
    (h : L*a+y = L*b+z) : a=b ∧ y=z := by
  have hab : a=b := by
    by_cases hn : a=b
    · exact hn
    · have hlt : a<b ∨ b<a := by omega
      rcases hlt with hl|hg
      · have h' := grid_step L a b hL hl
        omega
      · have h' := grid_step L b a hL hg
        omega
  subst b
  omega

theorem center_sum_grid (A Y : Int → Prop) (L M t : Int)
    (hM : 0 ≤ M) (hL : 2*M < L)
    (hA0 : A 0) (hY0 : Y 0) (hYM : Y M)
    (hA : ∀ a, A a → 0 ≤ a)
    (hY : ∀ y, Y y → 0 ≤ y ∧ y ≤ M) :
    Center (SumGrid L A Y) t ↔ Center Y t ∨ ∃ a, Center A a ∧ t=L*a := by
  have hLp : 0 < L := by omega
  have nonneg : ∀ x, SumGrid L A Y x → 0 ≤ x := by
    rintro x ⟨a,y,ha,hy,rfl⟩
    exact Int.add_nonneg (Int.mul_nonneg (by omega) (hA a ha)) (hY y hy).1
  constructor
  · rintro ⟨ht,hc⟩
    have hzero : SumGrid L A Y 0 := ⟨0,0,hA0,hY0,by simp⟩
    have htX : SumGrid L A Y t := by
      rcases hc 0 hzero with hn|hp
      · have hh := nonneg _ hn
        have htz : t=0 := by omega
        rwa [htz]
      · simpa using hp
    obtain ⟨a,y,ha,hy,hte⟩ := htX
    have haN := hA a ha
    have hyN := hY y hy
    by_cases haz : a=0
    · have hty : t=y := by simpa [haz] using hte
      have hsmall : ∀ x, SumGrid L A Y x → x < L → Y x := by
        rintro x ⟨b,z,hb,hz,hxe⟩ hx
        have hbN := hA b hb
        have hzN := hY z hz
        by_cases hb0 : b=0
        · have hEq : x=z := by simpa [hb0] using hxe
          simpa [hEq] using hz
        · have hstep := grid_step L 0 b hLp (by omega)
          simp at hstep
          omega
      left
      refine ⟨ht, ?_⟩
      intro z hz
      have hzX : SumGrid L A Y z := ⟨0,z,hA0,hz,by simp⟩
      have hzN := hY z hz
      rcases hc z hzX with hn|hp
      · exact Or.inl (hsmall _ hn (by omega))
      · exact Or.inr (hsmall _ hp (by omega))
    · have hstep := grid_step L 0 a hLp (by omega)
      simp at hstep
      have hMX : SumGrid L A Y M := ⟨0,M,hA0,hYM,by simp⟩
      have hplus : SumGrid L A Y (M+t) := by
        rcases hc M hMX with hn|hp
        · have hh := nonneg _ hn
          omega
        · exact hp
      obtain ⟨b,z,hb,hz,hze⟩ := hplus
      have hzN := hY z hz
      have eqgrid : L*a+(y+M)=L*b+z := by omega
      have hEq := grid_unique L a b (y+M) z hLp (by omega) (by omega) eqgrid
      have hy0 : y=0 := by omega
      have htA : t=L*a := by omega
      right
      refine ⟨a, ⟨haN, ?_⟩, htA⟩
      intro v hv
      have hvX : SumGrid L A Y (L*v) := ⟨v,0,hv,hY0,by simp⟩
      rcases hc (L*v) hvX with hn|hp
      · obtain ⟨w,z,hw,hz,hwe⟩ := hn
        have hzN := hY z hz
        have eqg : L*(v-a)+0 = L*w+z := by
          rw [Int.mul_sub]
          omega
        have hh := grid_unique L (v-a) w 0 z hLp (by omega) (by omega) eqg
        exact Or.inl (hh.1 ▸ hw)
      · obtain ⟨w,z,hw,hz,hwe⟩ := hp
        have hzN := hY z hz
        have eqg : L*(v+a)+0 = L*w+z := by
          rw [Int.mul_add]
          omega
        have hh := grid_unique L (v+a) w 0 z hLp (by omega) (by omega) eqg
        exact Or.inr (hh.1 ▸ hw)
  · intro hc
    rcases hc with ⟨ht,hc⟩|⟨a,⟨ha,hc⟩,hte⟩
    · refine ⟨ht, ?_⟩
      rintro x ⟨b,y,hb,hy,rfl⟩
      rcases hc y hy with hn|hp
      · exact Or.inl ⟨b,y-t,hb,hn,by omega⟩
      · exact Or.inr ⟨b,y+t,hb,hp,by omega⟩
    · refine ⟨?_, ?_⟩
      · rw [hte]
        exact Int.mul_nonneg (by omega) ha
      · rintro x ⟨b,y,hb,hy,rfl⟩
        rcases hc b hb with hn|hp
        · refine Or.inl ⟨b-a,y,hn,hy,?_⟩
          rw [Int.mul_sub]
          omega
        · refine Or.inr ⟨b+a,y,hp,hy,?_⟩
          rw [Int.mul_add]
          omega

#print axioms grid_unique
#print axioms center_sum_grid


def DenseDigit (q a d : Int) : Prop :=
  (0 ≤ d ∧ d ≤ q-2 ∧ d%2=0) ∨
    (a ≤ d ∧ d ≤ a+q-2 ∧ (d-a)%2=0)

def fDense (a b out : Int) : Int :=
  if out=0 then (if b%2=1 ∧ b<a then 1 else 0)
  else (if b=0 ∨ (b%2=0 ∧ b≤a-1) then 1 else 0)

def evenBlock : Nat → Int → Prop
  | 0,d => d=0
  | k+1,d => evenBlock k d ∨ evenBlock k (d-2*(2:Int)^k)

theorem even_block_exact (k : Nat) (d : Int) :
    evenBlock k d ↔ 0 ≤ d ∧ d ≤ 2*(2:Int)^k-2 ∧ d%2=0 := by
  induction k generalizing d with
  | zero =>
    simp [evenBlock]
    omega
  | succ k ih =>
    rw [evenBlock, ih d, ih (d-2*(2:Int)^k), Int.pow_succ]
    have hp : 0 < (2:Int)^k := Int.pow_pos (by decide : (0:Int)<2)
    omega

theorem dense_block_exact (k : Nat) (a d : Int) :
    (evenBlock k d ∨ evenBlock k (d-a)) ↔ DenseDigit (2*(2:Int)^k) a d := by
  rw [even_block_exact k d, even_block_exact k (d-a)]
  unfold DenseDigit
  omega

theorem dense_carry_relation (q a b d i o : Int)
    (hq : q%2=0) (ha : a%2=1 ∧ 3 ≤ a ∧ a < q)
    (hb : 0 ≤ b ∧ b < q) (hi : i=0 ∨ i=1) (ho : o=0 ∨ o=1) :
    (DenseDigit q a d ∧ q*i+b=d+o) ↔
      (i=fDense a b o ∧ d=q*i+b-o) := by
  rcases hi with rfl|rfl <;> rcases ho with rfl|rfl <;>
    simp [DenseDigit,fDense] <;> omega

theorem dense_carry_permutation (a b : Int) (ha : a%2=1 ∧ 3≤a)
    (hb : 0≤b) : (fDense a b 0 ≠ fDense a b 1) ↔ b<a := by
  simp [fDense]
  split <;> split <;> omega

theorem dense_carry_control (a b : Int) (ha : 3≤a) (hb : a≤b) :
    (fDense a 1 0=1 ∧ fDense a 1 1=0) ∧
    (fDense a b 0=0 ∧ fDense a b 1=0) := by
  simp [fDense]
  omega

#print axioms even_block_exact
#print axioms dense_block_exact
#print axioms dense_carry_relation
#print axioms dense_carry_permutation
#print axioms dense_carry_control

end CantorvalDirector
