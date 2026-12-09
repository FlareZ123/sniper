import Std
namespace GreenFactor3

def Primitive (r b g : Int) : Prop :=
  ∀ c : Int, c ∣ r → c ∣ b → c ∣ g → c ∣ 1

def Hub (d b g : Int) : Int × Int × Int := (d-b-g,b,g)
def Robust (p q : Int × Int × Int) : Prop :=
  Primitive (p.1-q.1) (p.2.1-q.2.1) (p.2.2-q.2.2)

theorem two_odd (c k : Int) (h₂ : c ∣ 2) (hodd : c ∣ 2*k+1) : c ∣ 1 := by
  have hmul : c ∣ 2*k := Int.dvd_mul_of_dvd_left h₂
  have h := Int.dvd_sub hodd hmul
  have he : 2*k+1-2*k=1 := by omega
  rwa [he] at h

theorem C_one_blue_mid (d k t : Int) :
    Robust (Hub d 2 (2*k)) (Hub 2 1 t) := by
  unfold Robust Hub Primitive
  intro c _ hb _
  exact hb

theorem C_one_green_mid (d k : Int) :
    Robust (Hub d 2 (2*k)) (Hub 2 0 1) := by
  unfold Robust Hub Primitive
  intro c _ hb hg
  change c ∣ 2 at hb
  change c ∣ 2*k-1 at hg
  have he : 2*k-1=2*(k-1)+1 := by omega
  rw [he] at hg
  exact two_odd c (k-1) hb hg

theorem C_no_blue_mid_odd_degree (m k q : Int) :
    Robust (Hub (2*m+1) 2 (2*k)) (Hub 2 0 q) := by
  unfold Robust Hub Primitive
  intro c hr hb hg
  change c ∣ 2 at hb
  have h := Int.dvd_add (Int.dvd_add hr hb) hg
  have he : (2*m+1-2-2*k-(2-0-q))+2+(2*k-q)=2*(m-1)+1 := by omega
  rw [he] at h
  exact two_odd c (m-1) hb h

theorem C_even_degree_even_green_mid_obstruct (m k t : Int) :
    ¬ Robust (Hub (2*m) 2 (2*k)) (Hub 2 0 (2*t)) := by
  unfold Robust Hub Primitive
  intro h
  have hr : (2:Int) ∣ 2*m-2-2*k-(2-0-2*t) := by
    refine ⟨m-2-k+t, ?_⟩
    omega
  have hg : (2:Int) ∣ 2*k-2*t := by
    refine ⟨k-t, ?_⟩
    omega
  have hb : (2:Int) ∣ 2 := by decide
  have hbad : (2:Int) ∣ 1 := h 2 hr hb hg
  exact (by decide : ¬ (2:Int) ∣ 1) hbad

theorem C_even_degree_no_blue_mid_iff (m k q : Int) (hq : 0 ≤ q ∧ q ≤ 2) :
    Robust (Hub (2*m) 2 (2*k)) (Hub 2 0 q) ↔ q=1 := by
  constructor
  · intro h
    have hq012 : q=0 ∨ q=1 ∨ q=2 := by omega
    rcases hq012 with he|he|he
    · rw [he] at h
      exact False.elim (C_even_degree_even_green_mid_obstruct m k 0 h)
    · exact he
    · rw [he] at h
      exact False.elim (C_even_degree_even_green_mid_obstruct m k 1 h)
  · intro he;rw [he];exact C_one_green_mid _ _

theorem E_zero_or_two_blue_mid (d g b q : Int) (hb : b=0 ∨ b=2) :
    Robust (Hub d 1 g) (Hub 2 b q) := by
  unfold Robust Hub Primitive
  intro c _ h _
  rcases hb with rfl|rfl
  · exact h
  · have h' : c ∣ -1 := h
    exact Int.dvd_neg.mp h'

theorem cross_blue (d e k g : Int) :
    Robust (Hub d 2 (2*k)) (Hub e 1 g) := by
  unfold Robust Hub Primitive
  intro c _ hb _;exact hb

-- Local dummy-slot arithmetic: k selected incidences leave exactly k-l
-- unused dummies, so their even pairing forces the intended parity.
theorem leftover_count (l h k : Nat) (hl : l ≤ k) (hk : k ≤ h) :
    (h-l)-(h-k) = k-l := by omega

theorem leftover_even_iff (l h k : Nat) (hl : l ≤ k) (hk : k ≤ h) :
    ((h-l)-(h-k)) % 2 = 0 ↔ k%2=l%2 := by omega

theorem enough_slots (l h k : Nat) (hl : l ≤ h) (hk : k ≤ h) :
    h-k ≤ h-l ↔ l ≤ k := by omega

#print axioms C_one_blue_mid
#print axioms C_one_green_mid
#print axioms C_no_blue_mid_odd_degree
#print axioms C_even_degree_even_green_mid_obstruct
#print axioms C_even_degree_no_blue_mid_iff
#print axioms E_zero_or_two_blue_mid
#print axioms cross_blue
#print axioms leftover_count
#print axioms leftover_even_iff
#print axioms enough_slots
end GreenFactor3
