import Std
namespace JenkinsPrimeGap11

def rise (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rise a n * (a+n)

def PrimeDiv (p : Nat) : Prop := 1 < p ∧ ∀ u v : Nat, p ∣ u*v → p ∣ u ∨ p ∣ v

theorem dvd_rise (a n i : Nat) (hi : i < n) : a+i ∣ rise a n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i=n
    · subst i
      exact Nat.dvd_mul_left _ _
    · have hlt : i<n := by omega
      exact Nat.dvd_trans (ih hlt) (Nat.dvd_mul_right _ _)

theorem no_small_prime (p a n : Nat) (hp : PrimeDiv p) (ha : 0<a)
    (hsmall : a+n ≤ p) : ¬ p ∣ rise a n := by
  induction n with
  | zero =>
    have hp1 := hp.1
    simp [rise, Nat.dvd_one]
    omega
  | succ n ih =>
    intro h
    have hor := hp.2 (rise a n) (a+n) h
    rcases hor with h1 | h2
    · exact ih (by omega) h1
    · have hle := Nat.le_of_dvd (show 0<a+n by omega) h2
      omega

theorem unmatched_prime (a x t s b p : Nat) (hx : 0<x) (ha : s<a)
    (hb : b+s=a+x+t) (hp : PrimeDiv p) (htop : p < b+t)
    (hbottom : b+t ≤ p+min t (a-s)) :
    rise a t * rise b t ≠ rise x (2*t) := by
  have hmt := Nat.min_le_left t (a-s)
  have hma := Nat.min_le_right t (a-s)
  have hbp : b≤p := by omega
  have hxp : x+2*t≤p := by omega
  have hi : p-b<t := by omega
  have hdiv : p ∣ rise b t := by
    have h := dvd_rise b t (p-b) hi
    have he : b+(p-b)=p := by omega
    rwa [he] at h
  intro heq
  have hl := Nat.dvd_trans hdiv (Nat.dvd_mul_left (rise b t) (rise a t))
  rw [heq] at hl
  exact no_small_prime p x (2*t) hp hx hxp hl

theorem gap_forces_small_a (a x t s b g p : Nat) (hx : 0<x) (hs : s≤1)
    (ha : s<a) (hb : b+s=a+x+t) (hp : PrimeDiv p) (htop : p<b+t)
    (hgap : b+t≤p+g) (hg : g≤t) (heq : rise a t * rise b t = rise x (2*t)) : a≤g := by
  apply Nat.le_of_not_gt
  intro h
  have hag : g≤a-s := by omega
  have hgm : g≤min t (a-s) := Nat.le_min.mpr ⟨hg,hag⟩
  exact unmatched_prime a x t s b p hx ha hb hp htop (by omega) heq

theorem top_bound (a x t s b : Nat) (ha : a≤x) (hx : x≤4*(t*t))
    (hb : b+s=a+x+t) : b+t≤8*(t*t)+2*t := by omega

theorem local_top_bound (a x t s b : Nat) (ha : a≤1476) (hx : x≤2*a)
    (hb : b+s=a+x+t) (ht : t≤707106781) : b+t<1453168141 := by omega

theorem finite_guards :
    8*130*130+2*130 < (155921:Nat) ∧
    8*200*200+2*200 < (360653:Nat) ∧
    8*1475*1475+2*1475 < (20831323:Nat) ∧
    8*707106781*707106781+2*707106781 < (3999999999999999887:Nat) ∧
    3999999999999999887 < (4000000000000000000:Nat) := by decide

#print axioms dvd_rise
#print axioms no_small_prime
#print axioms unmatched_prime
#print axioms gap_forces_small_a
#print axioms top_bound
#print axioms local_top_bound
#print axioms finite_guards
end JenkinsPrimeGap11
