import Std

namespace AffineCactus19

def primitive (x y z : Int) : Prop :=
  Nat.gcd x.natAbs (Nat.gcd y.natAbs z.natAbs) = 1

def certified (s : Nat) (x y z : Int) : Prop :=
  s = 1 ∨ ((s = 2 ∨ s = 4 ∨ s = 8) ∧
    (x % 2 = 1 ∨ y % 2 = 1 ∨ z % 2 = 1))

theorem profile_shift (a b c a' b' c' : Int)
    (ha : a = a') (hz : b-c = b'-c') (hp : b%2=b'%2) :
    ∃ k : Int, a = a' ∧ b = b'+2*k ∧ c = c'+2*k := by
  refine ⟨(b-b')/2, ha, ?_, ?_⟩ <;> omega

theorem profile_degree (a b c : Int) :
    (a+b+c)%4 = (a+2*(b%2)-(b-c))%4 := by omega

theorem gcd_one_of_common_unit (x y z : Int)
    (h : ∀ d : Nat, (d : Int) ∣ x → (d : Int) ∣ y → (d : Int) ∣ z → d = 1) :
    primitive x y z := by
  let d := Nat.gcd x.natAbs (Nat.gcd y.natAbs z.natAbs)
  have h1 : d ∣ x.natAbs := Nat.gcd_dvd_left _ _
  have h2 : d ∣ Nat.gcd y.natAbs z.natAbs := Nat.gcd_dvd_right _ _
  have h3 : d ∣ y.natAbs := Nat.dvd_trans h2 (Nat.gcd_dvd_left _ _)
  have h4 : d ∣ z.natAbs := Nat.dvd_trans h2 (Nat.gcd_dvd_right _ _)
  apply h d
  · apply Int.natAbs_dvd_natAbs.mp
    simpa using h1
  · apply Int.natAbs_dvd_natAbs.mp
    simpa using h3
  · apply Int.natAbs_dvd_natAbs.mp
    simpa using h4

theorem small_divisor {d s : Nat} {x y z : Int}
    (hs : certified s x y z) (hd : d ∣ s)
    (hx : (d : Int) ∣ x) (hy : (d : Int) ∣ y) (hz : (d : Int) ∣ z) : d = 1 := by
  rcases hs with h | ⟨h,odd⟩
  · subst s; exact Nat.dvd_one.mp hd
  have spos : 0 < s := by omega
  have dle : d ≤ s := Nat.le_of_dvd spos hd
  have dnz : d ≠ 0 := by intro H; subst d; simp at hd; omega
  have cases : d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 := by omega
  rcases cases with H|H|H|H|H|H|H|H
  · exact H
  all_goals subst d
  all_goals first
    | (rcases h with H|H|H <;> subst s <;> decide +revert)
    | (rw [Int.dvd_iff_emod_eq_zero] at hx hy hz; omega)

theorem certified_shift (s : Nat) (x y z a b c : Int)
    (h : certified s x y z) : certified s (x+2*a) (y+2*b) (z+2*c) := by
  rcases h with h | ⟨h,k⟩
  · exact Or.inl h
  · exact Or.inr ⟨h, by omega⟩

theorem dvd_abs {d : Nat} {x : Int} (h : (d : Int) ∣ x) : d ∣ x.natAbs := by
  simpa using Int.natAbs_dvd_natAbs.mpr h

theorem same_marker (x y z k : Int)
    (h : certified (Nat.gcd x.natAbs (y-z).natAbs) x y z) :
    primitive x (y+2*k) (z+2*k) := by
  apply gcd_one_of_common_unit
  intro d hx hy hz
  have hd : (d : Int) ∣ y-z := by
    have H := Int.dvd_sub hy hz
    have eq : y+2*k-(z+2*k)=y-z := by omega
    rwa [eq] at H
  have hg := Nat.dvd_gcd (dvd_abs hx) (dvd_abs hd)
  have hc := certified_shift _ x y z 0 k k h
  simp at hc
  exact small_divisor hc hg hx hy hz

theorem different_markers (x y z a b : Int)
    (h : certified (x+y-z).natAbs x y z) :
    primitive (x+2*b) (y+2*a) (z+2*a+2*b) := by
  apply gcd_one_of_common_unit
  intro d hx hy hz
  have H := Int.dvd_sub (Int.dvd_add hx hy) hz
  have eq : x+2*b+(y+2*a)-(z+2*a+2*b)=x+y-z := by omega
  rw [eq] at H
  have hc := certified_shift _ x y z b a (a+b) h
  have eq' : z+2*(a+b)=z+2*a+2*b := by omega
  rw [eq'] at hc
  exact small_divisor hc (dvd_abs H) hx hy hz

end AffineCactus19
#print axioms AffineCactus19.profile_shift
#print axioms AffineCactus19.profile_degree
#print axioms AffineCactus19.gcd_one_of_common_unit
#print axioms AffineCactus19.small_divisor
#print axioms AffineCactus19.certified_shift
#print axioms AffineCactus19.same_marker
#print axioms AffineCactus19.different_markers
