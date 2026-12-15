import Std

namespace Agent74

def strip (w l : Int) (x : Int) : Prop :=
  0 ≤ x ∧ x ≤ w ∧ (x % 2 = 0 ∨ (l ≤ x ∧ x ≤ w - l))

def parityGap (a b c d : Int) : Int := a % 2 + d % 2 - b % 2 - c % 2

def carry (p x y : Int) : Prop := x = y ∨ x = y+p ∨ x = y-p

theorem alternating_carry (p w a b c d : Int)
    (hp : 0 < p) (hw : 3*w < 2*p)
    (ha0 : 0 ≤ a) (ha1 : a ≤ w)
    (hb0 : 0 ≤ b) (hb1 : b ≤ w)
    (hc0 : 0 ≤ c) (hc1 : c ≤ w)
    (hd0 : 0 ≤ d) (hd1 : d ≤ w)
    (h1 : carry p (b-a) (c-b)) (h2 : carry p (c-b) (d-c)) :
    (b-a = c-b ∧ c-b = d-c) ∨
    (b-a = d-c ∧ c-b = b-a-p ∧ 0 < b-a) ∨
    (b-a = d-c ∧ c-b = b-a+p ∧ b-a < 0) := by
  rcases h1 with h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2 <;> omega

theorem forward_gap (p w l a b c d : Int)
    (hp : p % 2 = 1) (_hw : 3*w < 2*p) (hl : 2*w - p < 3*l)
    (_hl0 : 0 ≤ l) (ha : strip w l a) (hb : strip w l b)
    (hc : strip w l c) (hd : strip w l d)
    (h1 : b-a = d-c) (h2 : c-b = b-a-p) (_hr : 0 < b-a) :
    parityGap a b c d = 2 := by
  rcases ha with ⟨ha0,ha1,ha⟩
  rcases hb with ⟨hb0,hb1,hb⟩
  rcases hc with ⟨hc0,hc1,hc⟩
  rcases hd with ⟨hd0,hd1,hd⟩
  unfold parityGap
  rcases ha with ha|ha <;> rcases hb with hb|hb <;>
    rcases hc with hc|hc <;> rcases hd with hd|hd <;> omega

theorem strip_gap (p w l a b c d : Int)
    (hp0 : 0 < p) (hp : p % 2 = 1) (hw : 3*w < 2*p)
    (hl : 2*w-p < 3*l) (hl0 : 0 ≤ l)
    (ha : strip w l a) (hb : strip w l b) (hc : strip w l c) (hd : strip w l d)
    (h1 : carry p (b-a) (c-b)) (h2 : carry p (c-b) (d-c)) :
    (b-a = c-b ∧ c-b = d-c) ∨ parityGap a b c d = 2 := by
  rcases alternating_carry p w a b c d hp0 hw ha.1 ha.2.1 hb.1 hb.2.1 hc.1 hc.2.1 hd.1 hd.2.1 h1 h2 with h|h|h
  · exact Or.inl h
  · exact Or.inr (forward_gap p w l a b c d hp hw hl hl0 ha hb hc hd h.1 h.2.1 h.2.2)
  · have hh : parityGap d c b a = 2 := forward_gap p w l d c b a hp hw hl hl0 hd hc hb ha (by omega) (by omega) (by omega)
    unfold parityGap at hh ⊢
    exact Or.inr (by omega)

theorem ordinary_parity (a b c d : Int) (h1 : b-a=c-b) (h2 : c-b=d-c) : parityGap a b c d = 0 := by
  unfold parityGap
  omega

theorem bounded_carry (p w x y : Int) (hp : 0 < p) (hw : w < p)
    (hx : -w ≤ x ∧ x ≤ w) (hy : -w ≤ y ∧ y ≤ w)
    (he : x % p = y % p) : carry p x y := by
  have hz : (x-y) % p = 0 := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he
  have hq : p*((x-y)/p) = x-y := Int.mul_ediv_cancel_of_emod_eq_zero hz
  have hlo : -1 ≤ (x-y)/p := by
    by_cases h : -1 ≤ (x-y)/p
    · exact h
    · have hm := Int.mul_le_mul_of_nonneg_left (show (x-y)/p ≤ -2 by omega) (show 0 ≤ p by omega)
      omega
  have hhi : (x-y)/p ≤ 1 := by
    apply (Int.ediv_le_iff_le_mul hp).2
    omega
  have ht : (x-y)/p = -1 ∨ (x-y)/p = 0 ∨ (x-y)/p = 1 := by omega
  unfold carry
  rcases ht with ht|ht|ht <;> rw [ht] at hq <;> simp at hq <;> omega

def energy (w x : Int) : Int := x*x + (2*w*w+1)*(x%2)

theorem strip_energy (p w l a b c d : Int)
    (hp0 : 0 < p) (hp : p % 2 = 1) (hw : 3*w < 2*p)
    (hl : 2*w-p < 3*l) (hl0 : 0 ≤ l)
    (ha : strip w l a) (hb : strip w l b) (hc : strip w l c) (hd : strip w l d)
    (h1 : (b-a)%p = (c-b)%p) (h2 : (c-b)%p = (d-c)%p) (hn : a ≠ b) :
    energy w a + energy w d > energy w b + energy w c := by
  have hw0 : 0 ≤ w := by have := ha.1; have := ha.2.1; omega
  have hwp : w < p := by omega
  have hba := bounded_carry p w (b-a) (c-b) hp0 hwp
    (by have := ha.1; have := ha.2.1; have := hb.1; have := hb.2.1; omega)
    (by have := hb.1; have := hb.2.1; have := hc.1; have := hc.2.1; omega) h1
  have hcb := bounded_carry p w (c-b) (d-c) hp0 hwp
    (by have := hb.1; have := hb.2.1; have := hc.1; have := hc.2.1; omega)
    (by have := hc.1; have := hc.2.1; have := hd.1; have := hd.2.1; omega) h2
  have hg := strip_gap p w l a b c d hp0 hp hw hl hl0 ha hb hc hd hba hcb
  have hE : energy w a + energy w d - energy w b - energy w c =
      a*a+d*d-b*b-c*c + (2*w*w+1)*parityGap a b c d := by
    unfold energy parityGap
    grind
  rcases hg with h | h
  · have hpg := ordinary_parity a b c d h.1 h.2
    have hs : a*a+d*d-b*b-c*c=4*(b-a)*(b-a) := by grind
    rw [hpg,hs] at hE
    have hspos : 0 < (b-a)*(b-a) := by
      by_cases hp : 0 < b-a
      · have := Int.mul_lt_mul_of_pos_left hp hp
        simpa using this
      · have hn' : 0 < -(b-a) := by omega
        have hh := Int.mul_lt_mul_of_pos_left hn' hn'
        grind
    have hm : 4*(b-a)*(b-a)=4*((b-a)*(b-a)) := by grind
    rw [hm] at hE
    omega
  · rw [h] at hE
    have ha0 := Int.mul_nonneg ha.1 ha.1
    have hd0 := Int.mul_nonneg hd.1 hd.1
    have hb2 : b*b ≤ w*w := calc
      b*b ≤ w*b := Int.mul_le_mul_of_nonneg_right hb.2.1 hb.1
      _ ≤ w*w := Int.mul_le_mul_of_nonneg_left hb.2.1 hw0
    have hc2 : c*c ≤ w*w := calc
      c*c ≤ w*c := Int.mul_le_mul_of_nonneg_right hc.2.1 hc.1
      _ ≤ w*w := Int.mul_le_mul_of_nonneg_left hc.2.1 hw0
    have hw2 := Int.mul_nonneg hw0 hw0
    grind

end Agent74
#print axioms Agent74.strip_energy
