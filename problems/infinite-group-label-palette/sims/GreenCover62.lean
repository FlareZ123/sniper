import Std

namespace GreenCover62

/-- Integer incidence difference has gcd one, expressed without choosing a sign. -/
def Primitive (a r g : Int) : Prop := ∀ z : Int, z ∣ a → z ∣ r → z ∣ g → z ∣ 1

theorem unit_green (a r : Int) : Primitive a r 1 := by
  intro z _ _ h; exact h

theorem minus_unit_green (a r : Int) : Primitive a r (-1) := by
  intro z _ _ h
  have h' := Int.dvd_neg.mpr h
  simpa using h'

theorem unit_red (a g : Int) : Primitive a 1 g := by
  intro z _ h _; exact h

theorem unit_bg (r g : Int) : Primitive 1 r g := by
  intro z h _ _; exact h

theorem two_and_odd (z t : Int) (h2 : z ∣ 2) (ho : z ∣ 2*t+1) : z ∣ 1 := by
  have hm : z ∣ 2*t := Int.dvd_mul_of_dvd_left h2
  have hs : z ∣ (2*t+1)-(2*t) := Int.dvd_sub ho hm
  have he : (2*t+1)-(2*t) = 1 := by omega
  simpa only [he] using hs

theorem primitive_symm (a r g : Int) (h : Primitive a r g) : Primitive (-a) (-r) (-g) := by
  intro z ha hr hg
  exact h z (Int.dvd_neg.mp ha) (Int.dvd_neg.mp hr) (Int.dvd_neg.mp hg)

/-- C has even red, X has odd red; C has two green, X zero. -/
theorem mixed_core (a rc rx : Int) (hc : rc % 2 = 0) (hx : rx % 2 = 1) :
    Primitive a (rc-rx) 2 := by
  intro z _ hr hg
  have he : rc-rx = 2*((rc-rx)/2)+1 := by omega
  exact two_and_odd z ((rc-rx)/2) hg (by simpa only [← he] using hr)

inductive Kind where | x | y | b | c deriving DecidableEq

def Good (k : Kind) (r g : Int) : Prop := match k with
  | .x => r % 2 = 1 ∧ g = 0
  | .y => r = 1 ∧ g = 1
  | .b => g = 1
  | .c => g = 2

/-- Only orient edges X-B, X-C, Y-C and B-C in this specified coloring. -/
def CoreEdge (u v : Kind) : Prop :=
  (u = .b ∧ v = .x) ∨ (u = .c ∧ v = .x) ∨
  (u = .c ∧ v = .y) ∨ (u = .c ∧ v = .b)

theorem all_core_edges (u v : Kind) (a ru rv gu gv : Int)
    (hu : Good u ru gu) (hv : Good v rv gv)
    (h : CoreEdge u v) (hc : u = .c → v = .x → ru % 2 = 0) :
    Primitive a (ru-rv) (gu-gv) := by
  rcases h with h | h | h | h
  · obtain ⟨rfl,rfl⟩ := h
    simp [Good] at hu hv
    rw [hu,hv.2]
    simpa using unit_green a (ru-rv)
  · obtain ⟨rfl,rfl⟩ := h
    simp [Good] at hu hv
    rw [hu,hv.2]
    simpa using mixed_core a ru rv (hc rfl rfl) hv.1
  · obtain ⟨rfl,rfl⟩ := h
    simp [Good] at hu hv
    rw [hu,hv.2]
    simpa using unit_green a (ru-rv)
  · obtain ⟨rfl,rfl⟩ := h
    simp [Good] at hu hv
    rw [hu,hv]
    simpa using unit_green a (ru-rv)

/-- For a direct arm, the shared first incidence cancels. -/
theorem cancel_shared (a r g pa pr pg qa qr qg : Int) :
    Primitive (a+pa-(qa+pa)) (r+pr-(qr+pr)) (g+pg-(qg+pg)) ↔
    Primitive (a-qa) (r-qr) (g-qg) := by
  have ha : a+pa-(qa+pa) = a-qa := by omega
  have hr : r+pr-(qr+pr) = r-qr := by omega
  have hg : g+pg-(qg+pg) = g-qg := by omega
  rw [ha,hr,hg]

/-- A direct two-green center works with odd total core degree OR odd red. -/
theorem two_green_direct (a r : Int) (h : (a+r+2)%2=1 ∨ r%2=1) :
    Primitive a r 2 := by
  intro z ha hr hg
  rcases h with h | h
  · have hs : z ∣ a+r+2 := Int.dvd_add (Int.dvd_add ha hr) hg
    have he : a+r+2 = 2*((a+r+2)/2)+1 := by omega
    exact two_and_odd z ((a+r+2)/2) hg (by simpa only [← he] using hs)
  · have he : r = 2*(r/2)+1 := by omega
    exact two_and_odd z (r/2) hg (by simpa only [← he] using hr)

/-- A direct uncovered B with core degree one always works. -/
theorem degree_one_direct (a r g : Int) (h : a+r+g=1) : Primitive a r g := by
  intro z ha hr hg
  have hs := Int.dvd_add (Int.dvd_add ha hr) hg
  simpa only [h] using hs

/-- X direct arms use the local coprime quota, independently of first color. -/
theorem mixed_direct (a r d : Int) (h : a+r=d)
    (cop : ∀ z : Int, z ∣ r → z ∣ d → z ∣ 1) : Primitive a r 0 := by
  intro z ha hr _
  exact cop z hr (by simpa only [h] using Int.dvd_add ha hr)

/-- Long arms with zero or two green core incidences choose second edge green. -/
theorem green_long (a r g : Int) (h : g=0 ∨ g=2) : Primitive a r (g-1) := by
  rcases h with rfl | rfl
  · simpa using minus_unit_green a r
  · simpa using unit_green a r

/-- Choose one red first incidence iff the current count is even/odd. -/
theorem odd_final (r : Nat) : (r + (if r%2=0 then 1 else 0))%2=1 := by
  split <;> omega

theorem even_final (r : Nat) : (r + (if r%2=1 then 1 else 0))%2=0 := by
  split <;> omega

theorem switched_even (r : Nat) (h : r%2=1) : (r-1)%2=0 := by omega

/-- Each ordinary-ordinary token pair contributes two; a clone pair one. -/
theorem dummy_matching_parity (y eps pairs clones : Nat)
    (he : eps≤1) (h : y+eps=2*pairs+clones) :
    (y%2≠eps) ↔ clones%2=1 := by omega

/-- Baseline red edges may be inserted or deleted; either toggles parity. -/
theorem shifted_toggle (n base target : Int) (ht : target=0 ∨ target=1) :
    let t := if (n+base)%2=target then 0 else 1
    (n+base+t)%2=target ∧ (n+base-t)%2=target := by
  dsimp
  split <;> omega

/-- Every permitted insertion/deletion lies in the quota radius. -/
theorem toggle_budget (t0 add rem q c : Nat)
    (hr : rem≤t0) (ha : add+rem≤q) (hc : t0-rem+add≤c) :
    t0-q≤t0-rem+add ∧ t0-rem+add≤min c (t0+q) := by omega

/-- The gap between two feasible quotas is not silently interpolated. -/
theorem radius_feasible (P : Nat → Prop) (t0 add rem q c : Nat)
    (hr : rem≤t0) (ha : add+rem≤q) (hc : t0-rem+add≤c)
    (h : ∀ t, t0-q≤t → t≤min c (t0+q) → P t) : P (t0-rem+add) := by
  obtain ⟨hl,hu⟩ := toggle_budget t0 add rem q c hr ha hc
  exact h _ hl hu

#print axioms all_core_edges
#print axioms cancel_shared
#print axioms two_green_direct
#print axioms degree_one_direct
#print axioms mixed_direct
#print axioms green_long
#print axioms odd_final
#print axioms even_final
#print axioms switched_even
#print axioms dummy_matching_parity
#print axioms shifted_toggle
#print axioms toggle_budget
#print axioms radius_feasible
end GreenCover62
