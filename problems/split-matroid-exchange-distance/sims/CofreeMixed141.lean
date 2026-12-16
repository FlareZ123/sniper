import Std

namespace CofreeMixed141

universe u v
structure Geometry (P : Type u) (L : Type v) where
  on : L → P → Prop
  pair : P → P → L
  left : ∀ a b, a ≠ b → on (pair a b) a
  right : ∀ a b, a ≠ b → on (pair a b) b
  unique : ∀ l a b, a ≠ b → on l a → on l b → l = pair a b

variable {P : Type u} {L : Type v} (G : Geometry P L)

def B (a b c : P) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ ¬ ∃ l, G.on l a ∧ G.on l b ∧ G.on l c

theorem basis_of_off {a b c : P} {l : L} (hab : a ≠ b)
    (ha : G.on l a) (hb : G.on l b) (hc : ¬ G.on l c) : B G a b c := by
  refine ⟨hab, ?_, ?_, ?_⟩
  · intro h; exact hc (h ▸ ha)
  · intro h; exact hc (h ▸ hb)
  · rintro ⟨k, hka, hkb, hkc⟩
    have he : k = l := (G.unique k a b hab hka hkb).trans
      (G.unique l a b hab ha hb).symm
    exact hc (he ▸ hkc)

theorem basis_off {a b c : P} {l : L} (h : B G a b c)
    (ha : G.on l a) (hb : G.on l b) : ¬ G.on l c := by
  intro hc; exact h.2.2.2 ⟨l, ha, hb, hc⟩

theorem basis_perm {a b c : P} (h : B G a b c) : B G b c a := by
  refine ⟨h.2.2.1, Ne.symm h.1, Ne.symm h.2.1, ?_⟩
  rintro ⟨l, hb, hc, ha⟩; exact h.2.2.2 ⟨l, ha, hb, hc⟩

theorem line_ne_intersection {k l : L} {a b : P} (hab : a ≠ b)
    (hka : G.on k a) (hkb : G.on k b) (hla : G.on l a) (hlb : G.on l b) : k = l :=
  (G.unique k a b hab hka hkb).trans (G.unique l a b hab hla hlb).symm

-- The two possibilities for the tail's retained demand cannot both be blocked.
theorem one_retained_demand {a d e s : P} (has : a ≠ s) (h : B G d e s) :
    B G s d a ∨ B G s e a := by
  classical
  by_cases hd : G.on (G.pair s d) a
  · have hs : G.on (G.pair s d) s := G.left s d (Ne.symm h.2.1)
    have hdd : G.on (G.pair s d) d := G.right s d (Ne.symm h.2.1)
    have he : ¬ G.on (G.pair s e) a := by
      intro hea
      have heq : G.pair s d = G.pair s e := line_ne_intersection G (Ne.symm has)
        hs hd (G.left s e (Ne.symm h.2.2.1)) hea
      have hpe : G.on (G.pair s d) e := heq.symm ▸ G.right s e (Ne.symm h.2.2.1)
      exact h.2.2.2 ⟨G.pair s d, hdd, hpe, hs⟩
    exact Or.inr (basis_of_off G (Ne.symm h.2.2.1)
      (G.left s e (Ne.symm h.2.2.1)) (G.right s e (Ne.symm h.2.2.1)) he)
  · exact Or.inl (basis_of_off G (Ne.symm h.2.1)
      (G.left s d (Ne.symm h.2.1)) (G.right s d (Ne.symm h.2.1)) hd)

-- If the owner's reverse witness demands both cofree labels, its line K
-- contains both tail demands and f, and excludes t. Thus neither demand
-- lies on the opposite pair-line through f,t of the head's demanded a.
theorem owner_pair_avoids {d e f t : P} {K : L}
    (hdf : d ≠ f) (hef : e ≠ f) (hft : f ≠ t)
    (hd : G.on K d) (he : G.on K e) (hf : G.on K f) (ht : ¬ G.on K t) :
    B G f t d ∧ B G f t e := by
  have hlf := G.left f t hft
  have hlt := G.right f t hft
  have hdo : ¬ G.on (G.pair f t) d := by
    intro hld
    have heq := line_ne_intersection G hdf hd hf hld hlf
    exact ht (heq.symm ▸ hlt)
  have heo : ¬ G.on (G.pair f t) e := by
    intro hle
    have heq := line_ne_intersection G hef he hf hle hlf
    exact ht (heq.symm ▸ hlt)
  exact ⟨basis_of_off G hft hlf hlt hdo, basis_of_off G hft hlf hlt heo⟩

-- Source swap c <-> u; source swap b <-> s; target swap v <-> a.
-- This theorem certifies all resulting triples, not merely the meeting row.
theorem splice_three {a b c u v s t z f p q : P} {H : L}
    (hab : a ≠ b) (hpq : p ≠ q) (htz : t ≠ z)
    (ha : G.on H a) (hb : G.on H b) (hp : G.on H p) (hq : G.on H q)
    (hc : ¬ G.on H c) (hu : ¬ G.on H u)
    (good : ¬ G.on (G.pair t z) b)
    (meet : B G s u a) (head : B G f t v) :
    B G a b u ∧ B G p q c ∧ B G a s u ∧ B G t z b ∧
      B G a s u ∧ B G v f t := by
  exact ⟨basis_of_off G hab ha hb hu, basis_of_off G hpq hp hq hc,
    basis_perm G (basis_perm G meet),
    basis_of_off G htz (G.left t z htz) (G.right t z htz) good,
    basis_perm G (basis_perm G meet), basis_perm G (basis_perm G head)⟩

-- Analytic exclusion core: at least one of the two literal mixed splices
-- is available when the owner reverse witness demands both cofree labels.
theorem owner_pair_splice_choice {a d e s f t : P} {K : L}
    (has : a ≠ s) (hdf : d ≠ f) (hef : e ≠ f) (hft : f ≠ t)
    (hY : B G d e s)
    (hd : G.on K d) (he : G.on K e) (hf : G.on K f) (ht : ¬ G.on K t) :
    (B G s d a ∧ B G f t e) ∨ (B G s e a ∧ B G f t d) := by
  have H := owner_pair_avoids G hdf hef hft hd he hf ht
  cases one_retained_demand G has hY with
  | inl hd' => exact Or.inl ⟨hd', H.2⟩
  | inr he' => exact Or.inr ⟨he', H.1⟩

#print axioms basis_of_off
#print axioms one_retained_demand
#print axioms owner_pair_avoids
#print axioms splice_three
#print axioms owner_pair_splice_choice
end CofreeMixed141
