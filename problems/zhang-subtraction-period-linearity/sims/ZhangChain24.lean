import Std

namespace ZhangChain24

def PeriodicFrom (f : Nat → Nat) (l p : Nat) : Prop := ∀ n ≥ l, f (n+p) = f n

def BadEnd (f : Nat → Nat) (z : Nat) : Prop := f (z-14) ≠ f z

def EarlyBad (f : Nat → Nat) (c K : Nat) : Prop :=
  ∀ z, 14 ≤ z → z < (K+1)*c → BadEnd f z →
    let r := z/c
    let x := z%c
    if r < 17 then x < 630
    else let t := (r-17)/5
         x < 814+179*t ∧ (x < 14 ∨ 250+95*t ≤ x)

def K (T : Nat) : Nat := 5*T-9

def L (T : Nat) : Nat := 7*T+8

def D (T : Nat) : Nat := 12*L T

theorem periodMul {f : Nat → Nat} {l p : Nat} (h : PeriodicFrom f l p)
    (u : Nat) (hu : l ≤ u) (q : Nat) : f (u+q*p) = f u := by
  induction q with
  | zero => simp
  | succ q ih => rw [Nat.succ_mul, ←Nat.add_assoc, h _ (by omega), ih]

theorem step12 (c z : Nat) (hc : 12 < c) (h : z%c+12 < c) :
    (z+12)/c = z/c ∧ (z+12)%c = z%c+12 := by
  constructor
  · rw [Nat.add_div (by omega), Nat.div_eq_of_lt hc, Nat.mod_eq_of_lt hc]
    simp [show ¬c ≤ z%c+12 by omega]
  · rw [Nat.add_mod z 12 c, Nat.mod_eq_of_lt hc, Nat.mod_eq_of_lt h]

theorem constant_row (c z N : Nat) (hc : 12 < c)
    (h : ∀ i < N, (z+12*i)%c+12 < c) :
    ∀ i ≤ N, (z+12*i)/c = z/c ∧ (z+12*i)%c = z%c+12*i := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    intro hi
    have hb := ih (by omega)
    have hs := step12 c (z+12*i) hc (h i (by omega))
    rw [show z+12*(i+1)=z+12*i+12 by omega]
    constructor
    · exact hs.1.trans hb.1
    · rw [hs.2,hb.2]; omega

theorem early_bad_no_cross (f : Nat → Nat) (c T z : Nat)
    (hT : 7 ≤ T) (hc : 809+179*T ≤ c) (he : EarlyBad f c (K T))
    (hz14 : 14 ≤ z) (hz : z < (K T+1)*c) (hb : BadEnd f z) : z%c+12 < c := by
  have hr : z/c ≤ K T := by
    have hh := (Nat.div_lt_iff_lt_mul (show 0<c by omega)).mpr hz
    omega
  have h := he z hz14 hz hb
  dsimp at h
  split at h
  · omega
  · unfold K at hr
    omega

theorem no_early_chain (f : Nat → Nat) (c T z : Nat)
    (hT : 7 ≤ T) (hc : 809+179*T ≤ c) (he : EarlyBad f c (K T))
    (hz14 : 14 ≤ z) (hz : z + D T < (K T+1)*c)
    (hb : ∀ i ≤ L T, BadEnd f (z+12*i)) : False := by
  have hsmall (i : Nat) (hi : i ≤ L T) : z+12*i < (K T+1)*c := by
    unfold D at hz
    omega
  have same := constant_row c z (L T) (by omega) (fun i hi =>
    early_bad_no_cross f c T _ hT hc he (by omega) (hsmall i (by omega)) (hb i (by omega)))
  let r := z/c
  let x := z%c
  have hrow (i : Nat) (hi : i ≤ L T) : (z+12*i)/c = r := (same i hi).1
  have hres (i : Nat) (hi : i ≤ L T) : (z+12*i)%c = x+12*i := (same i hi).2
  have hr : r ≤ K T := by
    dsimp [r]
    have hh := (Nat.div_lt_iff_lt_mul (show 0<c by omega)).mpr (hsmall 0 (by omega))
    simpa using Nat.lt_succ_iff.mp hh
  have support (i : Nat) (hi : i ≤ L T) :
      if r < 17 then x+12*i < 630
      else let t := (r-17)/5
           x+12*i < 814+179*t ∧ (x+12*i < 14 ∨ 250+95*t ≤ x+12*i) := by
    have h := he (z+12*i) (by omega) (hsmall i hi) (hb i hi)
    dsimp at h
    rw [hrow i hi, hres i hi] at h
    exact h
  by_cases hs : r<17
  · have hlast := support (L T) (by omega)
    rw [ite_eq_left hs] at hlast
    unfold L at hlast
    omega
  · have hlast := support (L T) (by omega)
    have hfirst := support 0 (by omega)
    have htwo := support 2 (by unfold L; omega)
    rw [ite_eq_right hs] at hlast hfirst htwo
    dsimp at hlast hfirst htwo
    have hx : 250+95*((r-17)/5) ≤ x := by
      rcases hfirst.2 with h|h
      · rcases htwo.2 with h2|h2 <;> omega
      · omega
    unfold K at hr
    unfold L at hlast
    omega

theorem strong_bound (f : Nat → Nat) (c T n l p : Nat)
    (hT : 7 ≤ T) (hc : 809+179*T ≤ c)
    (he : EarlyBad f c (K T)) (hn : K T*c ≤ n)
    (hbad : ∀ i ≤ L T, f (n+12*i) ≠ f (n+12*i+14))
    (hp : 0 < p) (hper : PeriodicFrom f l p) : K T*c < l+p := by
  by_cases h : K T*c < l+p
  · exact h
  exfalso
  have hnl : l≤n := by omega
  let u := l+(n-l)%p
  let q := (n-l)/p
  have hu : l≤u := by dsimp [u]; omega
  have hul : u<l+p := by
    have hh := Nat.mod_lt (n-l) hp
    dsimp [u]; omega
  have huq : n=u+q*p := by
    have hh := Nat.mod_add_div (n-l) p
    rw [Nat.mul_comm p] at hh
    dsimp [u,q]; omega
  have htrans (a : Nat) : f (n+a) = f (u+a) := by
    have hh := periodMul hper (u+a) (by omega) q
    have eq : n+a = (u+a)+q*p := by omega
    rw [eq]; exact hh
  have hb (i : Nat) (hi : i ≤ L T) : BadEnd f (u+14+12*i) := by
    have hh := hbad i hi
    rw [htrans (12*i), show n+12*i+14=n+(12*i+14) by omega, htrans (12*i+14)] at hh
    unfold BadEnd
    rw [show u+14+12*i-14=u+12*i by omega, show u+14+12*i=u+(12*i+14) by omega]
    exact hh
  have hz : u+14+D T < (K T+1)*c := by
    rw [Nat.add_mul]
    unfold D L
    omega
  exact no_early_chain f c T (u+14) hT hc he (by omega) hz hb

theorem early_bad_of_rows (g pi : Nat → Nat) (row : Nat → Nat → Nat)
    (c k : Nat) (hc : 0<c)
    (hrow : ∀ r ≤ k, ∀ x < c, g (r*c+x) = row r x)
    (hstart : ∀ r < 17, ∀ x ≥ 616, row r x = row r (x+14))
    (hleft : ∀ r ≥ 17, ∀ x, x+14 < 250+95*((r-17)/5) → row r x = row r (x+14))
    (hright : ∀ r ≥ 17, ∀ x ≥ 800+179*((r-17)/5), row r x = row r (x+14)) :
    EarlyBad (fun n => pi (g n)) c k := by
  intro z hz14 hz hb
  let r := z/c
  let x := z%c
  have hr : r ≤ k := by
    have hh := (Nat.div_lt_iff_lt_mul hc).mpr hz
    dsimp [r]; omega
  have hx : x < c := Nat.mod_lt _ hc
  have he : r*c+x = z := by
    dsimp [r,x]; rw [Nat.mul_comm]; exact Nat.div_add_mod z c
  have bad_same (h : 14 ≤ x) : row r (x-14) ≠ row r x := by
    have h1 := hrow r hr (x-14) (by omega)
    have h2 := hrow r hr x hx
    rw [show r*c+(x-14)=z-14 by omega] at h1
    rw [he] at h2
    intro eq
    exact hb (congrArg pi (h1.trans (eq.trans h2.symm)))
  change if r < 17 then x < 630 else
    x < 814+179*((r-17)/5) ∧ (x < 14 ∨ 250+95*((r-17)/5) ≤ x)
  by_cases hs : r<17
  · rw [ite_eq_left hs]
    by_cases h : x<630
    · exact h
    exfalso
    apply bad_same (by omega)
    rw [←show x-14+14=x by omega]
    exact hstart r hs (x-14) (by omega)
  · rw [ite_eq_right hs]
    constructor
    · by_cases h : x<814+179*((r-17)/5)
      · exact h
      exfalso
      apply bad_same (by omega)
      have eq := hright r (by omega) (x-14) (by omega)
      rw [show x-14+14=x by omega] at eq
      exact eq
    · by_cases h : x<14
      · exact Or.inl h
      apply Or.inr
      by_cases hh : 250+95*((r-17)/5) ≤ x
      · exact hh
      exfalso
      apply bad_same (by omega)
      have eq := hleft r (by omega) (x-14) (by omega)
      rw [show x-14+14=x by omega] at eq
      exact eq

theorem bound_from_rows (g pi : Nat → Nat) (row : Nat → Nat → Nat)
    (c T l p : Nat) (hT : 7≤T) (hc : 809+179*T≤c) (hp : 0<p)
    (hper : PeriodicFrom (fun n => pi (g n)) l p) (hpi : pi 0 ≠ pi 2)
    (hrow : ∀ r ≤ 17+5*T, ∀ x < c, g (r*c+x) = row r x)
    (hstart : ∀ r < 17, ∀ x ≥ 616, row r x = row r (x+14))
    (hleft : ∀ r ≥ 17, ∀ x, x+14 < 250+95*((r-17)/5) → row r x = row r (x+14))
    (hright : ∀ r ≥ 17, ∀ x ≥ 800+179*((r-17)/5), row r x = row r (x+14))
    (hmid : ∀ i ≤ L T,
      row (17+5*T) (430+95*T+12*i) = 0 ∧
      row (17+5*T) (430+95*T+12*i+14) = 2) : K T*c < l+p := by
  let r := 17+5*T
  let x := 430+95*T
  let n := r*c+x
  have hr : K T ≤ r := by dsimp [r,K]; omega
  have hn : K T*c ≤ n := by
    have hh := Nat.mul_le_mul_right c hr
    dsimp [n]; omega
  apply strong_bound (fun n => pi (g n)) c T n l p hT hc _ hn _ hp hper
  · exact early_bad_of_rows g pi row c (K T) (by omega) (fun r hr x hx =>
      hrow r (by unfold K at hr; omega) x hx) hstart hleft hright
  · intro i hi
    have hhi : x+12*i+14<c := by dsimp [x,L] at *; omega
    have h0 := hrow r (by omega) (x+12*i) (by omega)
    have h14 := hrow r (by omega) (x+12*i+14) hhi
    have hm := hmid i hi
    change row r (x+12*i)=0 ∧ row r (x+12*i+14)=2 at hm
    rw [hm.1] at h0
    rw [hm.2] at h14
    dsimp [n]
    rw [show r*c+x+12*i=r*c+(x+12*i) by omega, h0]
    rw [show r*c+(x+12*i)+14=r*c+(x+12*i+14) by omega, h14]
    exact hpi

theorem asymptotic_coefficient (c l p : Nat) (hc : 2062≤c)
    (h : K ((c-809)/179)*c < l+p) : (5*c-6546)*c < 179*(l+p) := by
  let T := (c-809)/179
  have hT : 7≤T := by dsimp [T]; omega
  have hb : 5*c-6546 ≤ 179*K T := by dsimp [K,T]; omega
  have hh := Nat.mul_le_mul_right c hb
  have hh2 := Nat.mul_lt_mul_of_pos_left h (show 0<179 by decide)
  rw [Nat.mul_assoc] at hh
  exact Nat.lt_of_le_of_lt hh hh2

#print axioms strong_bound
#print axioms no_early_chain
#print axioms early_bad_of_rows
#print axioms bound_from_rows
#print axioms asymptotic_coefficient
end ZhangChain24
