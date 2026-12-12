import Std

/- Rational algebra and exact root-budget combinatorics for the eventual
   Bell-transform gap theorem. The analytic passage over R/C (Rouche,
   continuity and IVT) is supplied in the manuscript. -/
namespace BellGap112
set_option maxHeartbeats 0

def delta (t : Rat) (k : Nat) : Rat := ((k : Rat)+1)*t-(k : Rat)
def mode (t : Rat) (k : Nat) : Rat := (k : Rat)*t^k

theorem delta_strict (t : Rat) (ht : t < 1) (k l : Nat) (hkl : k < l) :
    delta t l < delta t k := by
  have hk : (k : Rat) < (l : Rat) := by exact_mod_cast hkl
  have hp := Rat.mul_pos (show 0 < (l : Rat)-(k : Rat) by grind) (show 0 < 1-t by grind)
  unfold delta
  grind

theorem mode_step (t : Rat) (k : Nat) :
    mode t (k+1)-mode t k=t^k*delta t k := by
  simp only [mode, delta, Rat.natCast_add, Rat.natCast_ofNat, Rat.pow_succ]
  grind

theorem mode_up (t : Rat) (ht : 0 < t) (k : Nat) (h : 0 < delta t k) :
    mode t k < mode t (k+1) := by
  have hp := Rat.mul_pos (Rat.pow_pos (n := k) ht) h
  have he := mode_step t k
  grind

theorem mode_down (t : Rat) (ht : 0 < t) (k : Nat) (h : delta t k < 0) :
    mode t (k+1) < mode t k := by
  have hp := Rat.mul_pos (Rat.pow_pos ht (n := k)) (show 0 < -delta t k by grind)
  have he := mode_step t k
  grind

theorem inc_segment (f : Nat → Rat) (a b : Nat) (hab : a < b)
    (hs : ∀ k, a ≤ k → k < b → f k < f (k+1)) : f a < f b := by
  induction b generalizing a with
  | zero => omega
  | succ b ih =>
    by_cases h : a = b
    · subst a
      exact hs b (by omega) (by omega)
    · have h1 : a < b := by omega
      have h2 := ih a h1 (fun k hk1 hk2 => hs k hk1 (by omega))
      have h3 := hs b (by omega) (by omega)
      grind

theorem dec_segment (f : Nat → Rat) (a b : Nat) (hab : a < b)
    (hs : ∀ k, a ≤ k → k < b → f (k+1) < f k) : f b < f a := by
  induction b generalizing a with
  | zero => omega
  | succ b ih =>
    by_cases h : a = b
    · subst a
      exact hs b (by omega) (by omega)
    · have h1 : a < b := by omega
      have h2 := ih a h1 (fun k hk1 hk2 => hs k hk1 (by omega))
      have h3 := hs b (by omega) (by omega)
      grind

-- Equal endpoints of k*t^k bound the increasing/decreasing steps.
theorem plateau_start (t : Rat) (h0 : 0<t) (h1 : t<1) (a b : Nat)
    (hab : a < b) (he : mode t a=mode t b) : 0 ≤ delta t a := by
  by_cases hn : 0 ≤ delta t a
  · exact hn
  have hna : delta t a < 0 := by grind
  have hlt : mode t b < mode t a := dec_segment (mode t) a b hab (fun k hka _ => by
    apply mode_down t h0 k
    by_cases h : k=a
    · simpa [h] using hna
    · have hlt := delta_strict t h1 a k (by omega)
      grind)
  grind

theorem plateau_end (t : Rat) (h0 : 0<t) (h1 : t<1) (a b : Nat)
    (hab : a < b) (he : mode t a=mode t b) : delta t (b-1) ≤ 0 := by
  by_cases hn : delta t (b-1) ≤ 0
  · exact hn
  have hnb : 0 < delta t (b-1) := by grind
  have hlt : mode t a < mode t b := inc_segment (mode t) a b hab (fun k _ hkb => by
    apply mode_up t h0 k
    by_cases h : k=b-1
    · simpa [h] using hnb
    · have hlt := delta_strict t h1 k (b-1) (by omega)
      grind)
  grind

-- For any gap length, all integer modes outside the two equal endpoints
-- are strictly smaller. Interior indices may be larger, but their samples vanish.
theorem outside_plateau (t : Rat) (h0 : 0<t) (h1 : t<1) (a b k : Nat)
    (hab : a < b) (he : mode t a=mode t b) (hk : k<a ∨ b<k) :
    mode t k < mode t a := by
  rcases hk with hka | hbk
  · have hs := plateau_start t h0 h1 a b hab he
    apply inc_segment (mode t) k a hka
    intro j _ hja
    apply mode_up t h0 j
    have hd := delta_strict t h1 j a hja
    grind
  · have hs := plateau_end t h0 h1 a b hab he
    rw [he]
    apply dec_segment (mode t) b k hbk
    intro j hbj _
    apply mode_down t h0 j
    have hd := delta_strict t h1 (b-1) j (by omega)
    grind

-- Two consecutive equal-mode scales are strictly ordered, even for
-- arbitrary lengths of deleted integer-sample runs.
theorem scale_separation (s t : Rat) (hs0 : 0<s) (hs1 : s<1)
    (ht0 : 0<t) (ht1 : t<1) (a b c : Nat) (hab : a<b) (hbc : b<c)
    (he1 : mode s a=mode s b) (he2 : mode t b=mode t c) : s<t := by
  have hleft := plateau_end s hs0 hs1 a b hab he1
  have hright := plateau_start t ht0 ht1 b c hbc he2
  have hb : 0 < b := by omega
  have hcast : ((b-1 : Nat) : Rat)+1=(b : Rat) := by
    exact_mod_cast (show b-1+1=b by omega)
  unfold delta at hleft hright
  rw [hcast] at hleft
  have hp : (0 : Rat) < (b : Rat) := by exact_mod_cast hb
  by_cases h : s<t
  · exact h
  have hle : t≤s := by grind
  have hprod := Rat.mul_nonneg (show 0≤(b : Rat) by grind) (show 0≤s-t by grind)
  have hsum : (b : Rat)*t≤((b-1 : Nat) : Rat) := by grind
  grind

-- Gap d contributes one positive root iff the two nonzero samples have
-- opposite signs, and one negative iff the binomial's parity permits it.
def pos (opp : Bool) : Nat := if opp then 1 else 0
def neg (d : Nat) (opp : Bool) : Nat :=
  if d%2=0 then (if opp then 1 else 0) else (if opp then 0 else 1)
def bad (d : Nat) (opp : Bool) : Nat := d-pos opp-neg d opp

theorem gap_budget (d : Nat) (h : 0<d) (opp : Bool) :
    pos opp + neg d opp + bad d opp=d := by
  cases opp <;> by_cases hd : d%2=0 <;> simp [pos, neg, bad, hd] <;> omega

theorem gap_even (d : Nat) (h : 0<d) (opp : Bool) : bad d opp%2=0 := by
  cases opp <;> by_cases hd : d%2=0 <;> simp [pos, neg, bad, hd] <;> omega

theorem gap_real_iff (d : Nat) (h : 0<d) (opp : Bool) :
    bad d opp=0 ↔ d=1 ∨ (d=2 ∧ opp=true) := by
  cases opp <;> by_cases hd : d%2=0 <;> simp [pos, neg, bad, hd] <;> omega

theorem gap_upper (d : Nat) (h : 0<d) (opp : Bool) :
    bad d opp≤2*(d-1) := by
  cases opp <;> by_cases hd : d%2=0 <;> simp [pos, neg, bad, hd] <;> omega

-- Finite telescope of all surviving sample indices.
structure Sample where
  idx : Nat
  positive : Bool
  deriving DecidableEq

def orderedFrom (a : Sample) : List Sample → Prop
  | [] => True
  | b::bs => a.idx < b.idx ∧ orderedFrom b bs

def lastFrom (a : Sample) : List Sample → Nat
  | [] => a.idx
  | b::bs => lastFrom b bs

def spanFrom (a : Sample) : List Sample → Nat
  | [] => 0
  | b::bs => b.idx-a.idx+spanFrom b bs

def realFrom (a : Sample) : List Sample → Nat
  | [] => 0
  | b::bs => pos (a.positive != b.positive)+neg (b.idx-a.idx) (a.positive != b.positive)+realFrom b bs

def badFrom (a : Sample) : List Sample → Nat
  | [] => 0
  | b::bs => bad (b.idx-a.idx) (a.positive != b.positive)+badFrom b bs

def allowedFrom (a : Sample) : List Sample → Prop
  | [] => True
  | b::bs => (b.idx-a.idx=1 ∨ (b.idx-a.idx=2 ∧ (a.positive != b.positive) = true)) ∧ allowedFrom b bs

theorem telescope (a : Sample) (xs : List Sample) (h : orderedFrom a xs) :
    a.idx+spanFrom a xs=lastFrom a xs := by
  induction xs generalizing a with
  | nil => simp [spanFrom,lastFrom]
  | cons b bs ih =>
    simp only [orderedFrom] at h
    simp only [spanFrom,lastFrom]
    have he := ih b h.2
    omega

theorem all_gap_budget (a : Sample) (xs : List Sample) (h : orderedFrom a xs) :
    realFrom a xs+badFrom a xs=spanFrom a xs := by
  induction xs generalizing a with
  | nil => simp [realFrom,badFrom,spanFrom]
  | cons b bs ih =>
    simp only [orderedFrom] at h
    simp only [realFrom,badFrom,spanFrom]
    have he := ih b h.2
    have hg := gap_budget (b.idx-a.idx) (by omega) (a.positive != b.positive)
    omega

theorem all_real_iff (a : Sample) (xs : List Sample) (h : orderedFrom a xs) :
    badFrom a xs=0 ↔ allowedFrom a xs := by
  induction xs generalizing a with
  | nil => simp [badFrom,allowedFrom]
  | cons b bs ih =>
    simp only [orderedFrom] at h
    simp only [badFrom,allowedFrom, Nat.add_eq_zero_iff]
    rw [gap_real_iff (b.idx-a.idx) (by omega), ih b h.2]

theorem complete_budget (a : Sample) (xs : List Sample) (h : orderedFrom a xs)
    (n : Nat) (hn : lastFrom a xs≤n) :
    a.idx+realFrom a xs+badFrom a xs+(n-lastFrom a xs)=n := by
  have h1 := all_gap_budget a xs h
  have h2 := telescope a xs h
  omega

-- At a simple negative root Q(r)=0, adjoining a real factor (t-a)
-- gives the recurrence value r*Q'(r), with the opposite derivative sign.
theorem outside_root_sign (r a Q Qp : Rat) (hr : r<0) (hz : Q=0)
    (h : Qp≠0) :
    (r*Qp+(r-a)*Q)*Qp<0 := by
  have hp : 0<Qp^2 := by
    by_cases hq : 0<Qp
    · exact Rat.pow_pos hq
    · have hn : 0 < -Qp := by grind
      have he := Rat.pow_pos (n := 2) hn
      grind
  have hm := Rat.mul_pos (show 0 < -r by grind) hp
  have he : (r*Qp+(r-a)*Q)*Qp = -((-r)*Qp^2) := by
    rw [hz]
    grind
  rw [he]
  grind

#print axioms mode_step
#print axioms plateau_start
#print axioms plateau_end
#print axioms outside_plateau
#print axioms scale_separation
#print axioms gap_budget
#print axioms gap_even
#print axioms gap_real_iff
#print axioms gap_upper
#print axioms telescope
#print axioms all_gap_budget
#print axioms all_real_iff
#print axioms complete_budget
#print axioms outside_root_sign
end BellGap112
