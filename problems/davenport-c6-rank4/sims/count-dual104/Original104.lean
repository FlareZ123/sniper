import Std

namespace Original104

-- All positions i<n are actual positions, not support elements; values outside n are irrelevant.
abbrev Point := Fin 4 → Fin 10
abbrev Sequence := Nat → Point
abbrev Mask := Nat → Bool

def sumN : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => sumN n f + f n

def selected (n : Nat) (s : Sequence) (m : Mask) (k : Fin 4) : Nat :=
  sumN n (fun i => if m i then (s i k).val else 0)

def Zero (n : Nat) (s : Sequence) (m : Mask) : Prop :=
  ∀ k, selected n s m k % 10 = 0

def Nonempty (n : Nat) (m : Mask) : Prop := ∃ i, i < n ∧ m i = true

def Proper (n : Nat) (m : Mask) : Prop := ∃ i, i < n ∧ m i = false

def Upper (n : Nat) : Prop := ∀ s : Sequence, ∃ m : Mask, Nonempty n m ∧ Zero n s m

def Atom (n : Nat) (s : Sequence) : Prop :=
  Zero n s (fun _ => true) ∧ ∀ m : Mask, Nonempty n m → Proper n m → ¬ Zero n s m

def DavenportTenFour : Prop := Upper 37 ∧ ¬ Upper 36

theorem sumN_congr (n : Nat) (f g : Nat → Nat) (h : ∀ i, i<n → f i = g i) :
    sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN]; rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Nat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mono (n : Nat) (f g : Nat → Nat) (h : ∀ i, i<n → f i ≤ g i) :
    sumN n f ≤ sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN]; have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega); omega

theorem sumN_at_le (n : Nat) (f : Nat → Nat) (i : Nat) (hi : i<n) :
    f i ≤ sumN n f := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sumN]
    by_cases h : i=n
    · subst i; omega
    · have h1 := ih (by omega : i<n); omega

theorem selected_complement (n : Nat) (s : Sequence) (m : Mask) (k : Fin 4) :
    selected n s m k + selected n s (fun i => !(m i)) k = selected n s (fun _ => true) k := by
  unfold selected
  rw [← sumN_add]
  apply sumN_congr
  intro i hi
  cases h : m i <;> simp [h]

theorem zero_complement {n : Nat} {s : Sequence} {m : Mask}
    (ht : Zero n s (fun _ => true)) (hm : Zero n s m) : Zero n s (fun i => !(m i)) := by
  intro k
  have h := selected_complement n s m k
  have h1 := ht k
  have h2 := hm k
  omega

def appendInverse (n : Nat) (s : Sequence) : Sequence := fun i k =>
  if i < n then s i k else ⟨(10 - selected n s (fun _ => true) k % 10) % 10, by omega⟩

theorem append_prefix (n : Nat) (s : Sequence) (m : Mask) (k : Fin 4) :
    selected n (appendInverse n s) m k = selected n s m k := by
  unfold selected
  apply sumN_congr
  intro i hi
  simp [appendInverse, hi]

theorem append_total (n : Nat) (s : Sequence) : Zero (n+1) (appendInverse n s) (fun _ => true) := by
  intro k
  change (selected n (appendInverse n s) (fun _ => true) k +
    (appendInverse n s n k).val) % 10 = 0
  rw [append_prefix]
  simp only [appendInverse, Nat.lt_irrefl, ↓reduceIte]
  omega

theorem selected_last_false (n : Nat) (s : Sequence) (m : Mask) (h : m n = false) (k : Fin 4) :
    selected (n+1) s m k = selected n s m k := by
  simp [selected, sumN, h]

theorem append_atom (n : Nat) (s : Sequence) (hf : ∀ m, Nonempty n m → ¬ Zero n s m) :
    Atom (n+1) (appendInverse n s) := by
  refine ⟨append_total n s, ?_⟩
  intro m hn hp hz
  cases h : m n with
  | false =>
    apply hf m
    · obtain ⟨i,hi,hm⟩ := hn
      refine ⟨i, ?_, hm⟩
      by_cases hlt : i<n
      · exact hlt
      · have he : i=n := by omega
        subst i; simp [h] at hm
    · intro k
      have hk := hz k
      rw [selected_last_false n _ _ h, append_prefix] at hk
      exact hk
  | true =>
    let c : Mask := fun i => !(m i)
    have hc : c n = false := by simp [c,h]
    have hcz : Zero (n+1) (appendInverse n s) c := zero_complement (append_total n s) hz
    apply hf c
    · obtain ⟨i,hi,hm⟩ := hp
      refine ⟨i, ?_, by simp [c,hm]⟩
      by_cases hlt : i<n
      · exact hlt
      · have he : i=n := by omega
        subst i; simp [h] at hm
    · intro k
      have hk := hcz k
      rw [selected_last_false n _ _ hc, append_prefix] at hk
      exact hk

theorem upper_iff_no_atom (n : Nat) : Upper n ↔ ¬ ∃ s : Sequence, Atom (n+1) s := by
  classical
  constructor
  · intro hu ⟨s,hs⟩
    obtain ⟨m,hn,hz⟩ := hu s
    let m' : Mask := fun i => if i<n then m i else false
    have he (k : Fin 4) : selected n s m' k = selected n s m k := by
      unfold selected; apply sumN_congr; intro i hi; simp [m',hi]
    apply hs.2 m'
    · obtain ⟨i,hi,hm⟩ := hn; exact ⟨i, by omega, by simp [m',hi,hm]⟩
    · exact ⟨n, by omega, by simp [m']⟩
    · intro k
      rw [selected_last_false n s m' (by simp [m']),he]
      exact hz k
  · intro h s
    by_cases hzero : ∃ m : Mask, Nonempty n m ∧ Zero n s m
    · exact hzero
    · exfalso
      apply h
      refine ⟨appendInverse n s,append_atom n s ?_⟩
      intro m hn hz
      exact hzero ⟨m,hn,hz⟩

def basisSequence (i : Nat) (k : Fin 4) : Fin 10 := if i/9=k.val then 1 else 0

theorem basis_total : ∀ k : Fin 4, selected 36 basisSequence (fun _ => true) k = 9 := by decide

theorem lower36 : ¬ Upper 36 := by
  intro h
  obtain ⟨m,⟨i,hi,hm⟩,hz⟩ := h basisSequence
  let k : Fin 4 := ⟨i/9, by omega⟩
  have h1 : 1 ≤ selected 36 basisSequence m k := by
    have hle := sumN_at_le 36 (fun j => if m j then (basisSequence j k).val else 0) i hi
    simpa [selected,basisSequence,k,hm] using hle
  have h2 : selected 36 basisSequence m k ≤ 9 := by
    rw [← basis_total k]
    unfold selected
    apply sumN_mono
    intro j hj
    cases m j <;> simp
  have h3 := hz k
  omega

theorem exact_iff_no_38_atom : DavenportTenFour ↔ ¬ ∃ s : Sequence, Atom 38 s := by
  unfold DavenportTenFour
  rw [upper_iff_no_atom 37]
  exact ⟨fun h => h.1,fun h => ⟨h,lower36⟩⟩

-- Monotonicity identifies the displayed statement with the least Davenport length.
theorem upper_mono {n l : Nat} (h : n≤l) (hu : Upper n) : Upper l := by
  intro s
  obtain ⟨m,⟨i,hi,hm⟩,hz⟩ := hu s
  let mm : Mask := fun j => if j<n then m j else false
  have hprefix (k : Fin 4) : selected n s mm k = selected n s m k := by
    unfold selected; apply sumN_congr; intro j hj; simp [mm,hj]
  have he (k : Fin 4) : selected l s mm k = selected n s mm k := by
    induction l with
    | zero =>
      have hn : n=0 := by omega
      rw [hn]
    | succ l ih =>
      by_cases hl : l<n
      · have hn : n=l+1 := by omega
        rw [hn]
      · have hlast : mm l=false := by simp [mm,hl]
        rw [selected_last_false (h:=hlast)]
        exact ih (by omega)
  refine ⟨mm,⟨i,by omega,by simp [mm,hi,hm]⟩,?_⟩
  intro k
  rw [he,hprefix]
  exact hz k

-- CRT is pointwise, and zero sums count occurrences, not distinct values.
def project (x : Fin 10) : Fin 2 × Fin 5 :=
  (⟨x.val%2,by omega⟩,⟨x.val%5,by omega⟩)

def lift (x : Fin 2 × Fin 5) : Fin 10 := ⟨(5*x.1.val+6*x.2.val)%10,by omega⟩

theorem crt_left : ∀ x : Fin 10, lift (project x)=x := by decide

theorem crt_right_curried : ∀ a : Fin 2, ∀ b : Fin 5, project (lift (a,b))=(a,b) := by decide

theorem crt_right (x : Fin 2 × Fin 5) : project (lift x)=x := by
  cases x with
  | mk a b => exact crt_right_curried a b

theorem crt_zero (x : Nat) : x%10=0 ↔ x%2=0 ∧ x%5=0 := by omega

theorem sumN_mod_congr (p n : Nat) (f g : Nat → Nat)
    (h : ∀ i, i<n → f i%p=g i%p) : sumN n f%p=sumN n g%p := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [Nat.add_mod, Nat.add_mod (sumN n g)]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

def selectedTwo (n : Nat) (s : Sequence) (m : Mask) (k : Fin 4) : Nat :=
  sumN n (fun i => if m i then (project (s i k)).1.val else 0)
def selectedFive (n : Nat) (s : Sequence) (m : Mask) (k : Fin 4) : Nat :=
  sumN n (fun i => if m i then (project (s i k)).2.val else 0)

theorem crt_selected (n : Nat) (s : Sequence) (m : Mask) :
    Zero n s m ↔ ∀ k, selectedTwo n s m k % 2=0 ∧ selectedFive n s m k % 5=0 := by
  have ht (k : Fin 4) : selected n s m k%2=selectedTwo n s m k%2 := by
    unfold selected selectedTwo; apply sumN_mod_congr; intro i hi; cases m i <;> simp [project]
  have hf (k : Fin 4) : selected n s m k%5=selectedFive n s m k%5 := by
    unfold selected selectedFive; apply sumN_mod_congr; intro i hi; cases m i <;> simp [project]
  constructor
  · intro h k
    rw [← ht,← hf]; exact (crt_zero _).mp (h k)
  · intro h k
    apply (crt_zero _).mpr
    rw [ht,hf]; exact h k

-- Canonical pool redistribution: any interior selected cardinality admits consecutive counts.
theorem pool_consecutive (a b k : Nat) (ha : 0<a) (hb : 0<b) (hk : 0<k) (ht : k<a+b) :
    ∃ i, i+1≤a ∧ i+1≤k ∧ k-i≤b := by
  refine ⟨k-b, ?_, ?_, ?_⟩ <;> omega

theorem pool_parities (a b k p : Nat) (ha : 0<a) (hb : 0<b) (hk : 0<k)
    (ht : k<a+b) (hp : p<2) : ∃ i, i≤a ∧ i≤k ∧ k-i≤b ∧ i%2=p := by
  obtain ⟨i,h1,h2,h3⟩ := pool_consecutive a b k ha hb hk ht
  by_cases h : i%2=p
  · exact ⟨i,by omega,by omega,h3,h⟩
  · exact ⟨i+1,h1,h2,by omega,by omega⟩

#print axioms exact_iff_no_38_atom
#print axioms lower36
#print axioms crt_left
#print axioms crt_right
#print axioms pool_parities
#print axioms upper_mono
#print axioms crt_selected

end Original104
