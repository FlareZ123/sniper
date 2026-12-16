import Std

namespace Bottleneck3

abbrev Vec (I : Type) := I → Bool

def zero {I : Type} : Vec I := fun _ => false
def add {I : Type} (x y : Vec I) : Vec I := fun i => xor (x i) (y i)
def vsum {I : Type} : List (Vec I) → Vec I
  | [] => zero
  | x :: xs => add x (vsum xs)

def Generated {I : Type} (B : List (Vec I)) (w : Vec I) : Prop :=
  ∃ L : List (Vec I), (∀ x ∈ L, x ∈ B) ∧ vsum L = w

def BottleneckAt {I : Type} (C : Vec I → Prop) (weight : Vec I → Nat) (t : Nat) : Prop :=
  ∃ B : List (Vec I), (∀ b ∈ B, C b ∧ weight b ≤ t) ∧
    ∀ w, C w → Generated B w

theorem add_assoc {I : Type} (x y z : Vec I) : add (add x y) z = add x (add y z) := by
  funext i
  unfold add
  cases x i <;> cases y i <;> cases z i <;> rfl

theorem add_zero {I : Type} (x : Vec I) : add x zero = x := by
  funext i
  unfold add zero
  cases x i <;> rfl

theorem zero_add {I : Type} (x : Vec I) : add zero x = x := by
  funext i
  unfold add zero
  cases x i <;> rfl

theorem add_cancel {I : Type} (x y : Vec I) : add x (add x y) = y := by
  funext i
  unfold add
  cases x i <;> cases y i <;> rfl

theorem generated_mono {I : Type} {B B' : List (Vec I)} {w : Vec I}
    (h : Generated B w) (hm : ∀ x ∈ B, x ∈ B') : Generated B' w := by
  obtain ⟨L, hL, hw⟩ := h
  exact ⟨L, fun x hx => hm x (hL x hx), hw⟩

theorem generated_add_left {I : Type} {B : List (Vec I)} {x y : Vec I}
    (hx : x ∈ B) (hy : Generated B y) : Generated B (add x y) := by
  obtain ⟨L, hL, rfl⟩ := hy
  refine ⟨x :: L, ?_, rfl⟩
  intro z hz
  rcases List.mem_cons.mp hz with he | hz
  · simpa [he] using hx
  · exact hL z hz

theorem sum_marker_false {I : Type} (i : I) (L : List (Vec I))
    (h : ∀ x ∈ L, x i = false) : vsum L i = false := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    have hx := h x (List.mem_cons_self)
    have hL : ∀ y ∈ L, y i = false := fun y hy => h y (List.mem_cons_of_mem _ hy)
    simp [vsum, add, hx, ih hL]

theorem sum_marker_witness {I : Type} (i : I) (L : List (Vec I))
    (h : vsum L i = true) : ∃ x ∈ L, x i = true := by
  induction L with
  | nil => simp [vsum, zero] at h
  | cons x L ih =>
    cases hx : x i with
    | true => exact ⟨x, List.mem_cons_self, hx⟩
    | false =>
      have ht : vsum L i = true := by simpa [vsum, add, hx] using h
      obtain ⟨y, hy, hyi⟩ := ih ht
      exact ⟨y, List.mem_cons_of_mem _ hy, hyi⟩

-- Exact threshold characterization: a cheap spanning set of the marker-zero
-- kernel exists, so the sole remaining obstruction is a cheap marker-one word.
theorem bottleneck_iff_marked {I : Type} (C : Vec I → Prop)
    (weight : Vec I → Nat) (i : I) (t : Nat) (B0 : List (Vec I))
    (closed : ∀ x y, C x → C y → C (add x y))
    (cheap : ∀ b ∈ B0, C b ∧ b i = false ∧ weight b ≤ t)
    (kernel : ∀ w, C w → w i = false → Generated B0 w)
    (nonzero : ∃ w, C w ∧ w i = true) :
    BottleneckAt C weight t ↔ ∃ w, C w ∧ w i = true ∧ weight w ≤ t := by
  constructor
  · rintro ⟨B, hB, hspan⟩
    obtain ⟨w, hw, hwi⟩ := nonzero
    obtain ⟨L, hL, hsum⟩ := hspan w hw
    have ht : vsum L i = true := by rw [hsum]; exact hwi
    obtain ⟨b, hb, hbi⟩ := sum_marker_witness i L ht
    obtain ⟨hbc, hbw⟩ := hB b (hL b hb)
    exact ⟨b, hbc, hbi, hbw⟩
  · rintro ⟨b, hbc, hbi, hbw⟩
    refine ⟨b :: B0, ?_, ?_⟩
    · intro z hz
      rcases List.mem_cons.mp hz with h | h
      · subst z; exact ⟨hbc, hbw⟩
      · exact ⟨(cheap z h).1, (cheap z h).2.2⟩
    · intro w hw
      have hm : ∀ x ∈ B0, x ∈ b :: B0 := fun x hx => List.mem_cons_of_mem b hx
      cases hwi : w i with
      | false => exact generated_mono (kernel w hw hwi) hm
      | true =>
        have hzero : add b w i = false := by simp [add, hbi, hwi]
        have hg := generated_mono (kernel (add b w) (closed b w hbc hw) hzero) hm
        have hs := generated_add_left (List.mem_cons_self : b ∈ b :: B0) hg
        rwa [add_cancel] at hs

abbrev Edge := Nat × Nat

def parity (x : Nat → Bool) (e : Edge) : Bool := xor (x e.1) (x e.2)
def bitWeight (a : Bool) : Nat := if a then 1 else 0
def pairedWeight (a : Bool) (x : Nat → Bool) : List Edge → Nat
  | [] => 0
  | e :: E => bitWeight (parity x e) + bitWeight (xor (parity x e) a) + pairedWeight a x E

def negativeWeight (a : Bool) (x : Nat → Bool) : List Edge → Nat
  | [] => 0
  | e :: E => bitWeight (xor (parity x e) a) + negativeWeight a x E

def cutSize (x : Nat → Bool) : List Edge → Nat
  | [] => 0
  | e :: E => bitWeight (parity x e) + cutSize x E

def weightEncoding (a : Bool) (x : Nat → Bool) (H G : List Edge) : Nat :=
  bitWeight a + pairedWeight a x H + negativeWeight a x G

theorem cut_le_length (x : Nat → Bool) (G : List Edge) : cutSize x G ≤ G.length := by
  induction G with
  | nil => simp [cutSize]
  | cons e G ih =>
    cases h : parity x e <;> simp [cutSize, bitWeight, h] <;> omega

theorem paired_marked (x : Nat → Bool) (H : List Edge) : pairedWeight true x H = H.length := by
  induction H with
  | nil => rfl
  | cons e H ih =>
    cases h : parity x e <;> simp [pairedWeight, bitWeight, h, ih] <;> omega

theorem paired_unmarked (x : Nat → Bool) (H : List Edge) : pairedWeight false x H = 2 * cutSize x H := by
  induction H with
  | nil => rfl
  | cons e H ih =>
    cases h : parity x e <;> simp [pairedWeight, cutSize, bitWeight, h, ih] <;> omega

theorem negative_marked_add_cut (x : Nat → Bool) (G : List Edge) :
    negativeWeight true x G + cutSize x G = G.length := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    cases h : parity x e <;> simp [negativeWeight, cutSize, bitWeight, h] <;> omega

theorem negative_unmarked (x : Nat → Bool) (G : List Edge) :
    negativeWeight false x G = cutSize x G := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    cases h : parity x e <;> simp [negativeWeight, cutSize, bitWeight, h, ih]

theorem marked_weight_identity (x : Nat → Bool) (H G : List Edge) :
    weightEncoding true x H G + cutSize x G = 1 + H.length + G.length := by
  unfold weightEncoding
  rw [paired_marked]
  have h := negative_marked_add_cut x G
  simp [bitWeight]
  omega

theorem unmarked_weight_identity (x : Nat → Bool) (H G : List Edge) :
    weightEncoding false x H G = 2 * cutSize x H + cutSize x G := by
  simp [weightEncoding, bitWeight, paired_unmarked, negative_unmarked]

theorem threshold_equivalence (x : Nat → Bool) (H G : List Edge) (b : Nat)
    (hb : b ≤ G.length) :
    weightEncoding true x H G ≤ 1 + H.length + G.length - b ↔ b ≤ cutSize x G := by
  have h := marked_weight_identity x H G
  omega

#print axioms bottleneck_iff_marked
#print axioms paired_marked
#print axioms unmarked_weight_identity
#print axioms marked_weight_identity
#print axioms threshold_equivalence
end Bottleneck3
