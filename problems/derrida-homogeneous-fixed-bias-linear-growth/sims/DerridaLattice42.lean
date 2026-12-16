import Std

namespace DerridaLattice42

-- Exact scalar CDF for the rounded comparison model.
def step (p a h w j : Rat) : Rat :=
  p*h*h + (1-p)*(2*j-j*j) - a*(h-w)*(h-w)

-- All premises concern genuine CDF values. No probabilistic axiom is used.
theorem scalar_barrier (p a h w j t eta r : Rat)
    (hh0 : 0 ≤ h) (hh1 : h ≤ 1) (hjh : h ≤ j) (_hj1 : j ≤ 1)
    (hp : 0 ≤ 1-p) (_ht : 0 ≤ t) (hadv : j-h ≤ t*h)
    (hmajor : eta ≤ 2*p-1-2*(1-p)*t)
    (hgood : eta*h*h ≤ a*(h-w)*(h-w))
    (hr : 1-eta ≤ r) : step p a h w j ≤ r*h := by
  have h1 : 0 ≤ j-h := by grind
  have h2 : 0 ≤ 1-h := by grind
  have h3 : 0 ≤ 2*(1-h) := by grind
  have h4 : 2-j-h ≤ 2*(1-h) := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 h1
  have h6 := Rat.mul_le_mul_of_nonneg_right hadv h3
  have h7 : (j-h)*(2-j-h) ≤ t*h*(2*(1-h)) := Rat.le_trans h5 h6
  have h8 := Rat.mul_le_mul_of_nonneg_left h7 hp
  have h9 : 0 ≤ h*(1-h) := Rat.mul_nonneg hh0 h2
  have h10 := Rat.mul_le_mul_of_nonneg_right hmajor h9
  have h11 := Rat.mul_le_mul_of_nonneg_right hr hh0
  unfold step
  grind

-- The exact CDF is bounded by one on the ordered domain.
theorem step_le_one (p a h w j : Rat)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (ha : 0 ≤ a)
    (hh0 : 0 ≤ h) (hh1 : h ≤ 1) : step p a h w j ≤ 1 := by
  have h1 : h*h ≤ 1*h := Rat.mul_le_mul_of_nonneg_right hh1 hh0
  have h2 : h*h ≤ 1 := by grind
  have h3 : 0 ≤ (1-j)*(1-j) := by
    by_cases hj : 0 ≤ 1-j
    · exact Rat.mul_nonneg hj hj
    · have hnj : 0 ≤ j-1 := by grind
      have := Rat.mul_nonneg hnj hnj
      grind
  have h4 : 2*j-j*j ≤ 1 := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 hp0
  have hp : 0 ≤ 1-p := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_left h4 hp
  have h7 : 0 ≤ (h-w)*(h-w) := by
    by_cases hw : 0 ≤ h-w
    · exact Rat.mul_nonneg hw hw
    · have hwn : 0 ≤ w-h := by grind
      have := Rat.mul_nonneg hwn hwn
      grind
  have h8 := Rat.mul_nonneg ha h7
  unfold step
  grind

-- Monotonicity follows on the ordered domain, not for arbitrary triples.
theorem step_mono (p a h w j H W J : Rat)
    (ha : 0 ≤ a) (hap : a ≤ p) (hp : p ≤ 1)
    (hw0 : 0 ≤ w) (hwh : w ≤ h) (hwW : w ≤ W)
    (hhH : h ≤ H) (hWH : W ≤ H)
    (hjj : j ≤ J) (hJ1 : J ≤ 1) : step p a h w j ≤ step p a H W J := by
  have hh0 : 0 ≤ h := by grind
  have hH0 : 0 ≤ H := by grind
  have h1 : 0 ≤ H-h := by grind
  have h2 : 0 ≤ H+h := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 : 0 ≤ p-a := by grind
  have h5 := Rat.mul_nonneg h4 h3
  have h6 := Rat.mul_nonneg h1 hw0
  have h7 := Rat.mul_nonneg ha h6
  have h8 : 0 ≤ W-w := by grind
  have h9 : 0 ≤ 2*H-W-w := by grind
  have h10 := Rat.mul_nonneg h8 h9
  have h11 := Rat.mul_nonneg ha h10
  have h12 : 0 ≤ J-j := by grind
  have h13 : 0 ≤ 2-J-j := by grind
  have h14 := Rat.mul_nonneg h12 h13
  have h15 : 0 ≤ 1-p := by grind
  have h16 := Rat.mul_nonneg h15 h14
  unfold step
  grind

-- The clipped, left-tailed geometric CDF on the integer lattice.
def profile (r : Rat) (i : Int) : Rat := r ^ (-i).toNat

theorem power_add (r : Rat) (n m : Nat) : r^(n+m) = r^n*r^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

theorem power_antitone (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (n m : Nat) (hnm : n ≤ m) : r^m ≤ r^n := by
  have hs : ∀ k : Nat, r^(k+1) ≤ r^k := by
    intro k
    rw [Rat.pow_succ]
    have := Rat.mul_le_mul_of_nonneg_left hr1 (Rat.pow_nonneg (n := k) hr0)
    simpa using this
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hnm
  subst m
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.add_succ]
    exact Rat.le_trans (hs (n+k)) (ih (by omega))

theorem profile_mono (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (i j : Int) (hij : i ≤ j) : profile r i ≤ profile r j := by
  unfold profile
  apply power_antitone r hr0 hr1
  omega

theorem profile_bounds (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (i : Int) :
    0 ≤ profile r i ∧ profile r i ≤ 1 := by
  constructor
  · exact Rat.pow_nonneg hr0
  · have h := power_antitone r hr0 hr1 0 (-i).toNat (Nat.zero_le _)
    simpa [profile] using h

theorem profile_left (r : Rat) (i : Int) (L : Nat) (hi : i ≤ 0) :
    profile r (i-(L : Int)) = profile r i * r^L := by
  unfold profile
  have h : (-(i-(L : Int))).toNat = (-i).toNat+L := by omega
  rw [h, power_add]

theorem profile_right_bound (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (i : Int) (M : Nat) : r^M * profile r (i+(M : Int)) ≤ profile r i := by
  unfold profile
  rw [← power_add]
  apply power_antitone r hr0 hr1
  omega

theorem profile_clip (r : Rat) (i : Int) (hi : 0 ≤ i) : profile r i = 1 := by
  unfold profile
  have : (-i).toNat = 0 := by omega
  simp [this]

-- A parameter certificate is sufficient for a one-lattice-step translation.
theorem geometric_barrier (p a r t eta : Rat) (L M : Nat)
    (hr0 : 0 < r) (hr1 : r ≤ 1) (ha : 0 ≤ a) (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (ht : 0 ≤ t) (hmajor : eta ≤ 2*p-1-2*(1-p)*t)
    (hgood : eta ≤ a*(1-r^L)*(1-r^L)) (hshift : 1-eta ≤ r)
    (hratio : 1 ≤ (1+t)*r^M) (i : Int) :
    step p a (profile r i) (profile r (i-(L:Int))) (profile r (i+(M:Int))) ≤
      profile r (i-1) := by
  have rnonneg : 0 ≤ r := by grind
  let h := profile r i
  let w := profile r (i-(L:Int))
  let j := profile r (i+(M:Int))
  have ⟨hh0, hh1⟩ := profile_bounds r rnonneg hr1 i
  have ⟨hj0, hj1⟩ := profile_bounds r rnonneg hr1 (i+(M:Int))
  by_cases hi : i ≤ 0
  · have hjh : h ≤ j := profile_mono r rnonneg hr1 _ _ (by omega)
    have hright : r^M*j ≤ h := profile_right_bound r rnonneg hr1 i M
    have hpos : 0 < r^M := Rat.pow_pos hr0
    have hrh := Rat.mul_le_mul_of_nonneg_right hratio hh0
    have hmul := Rat.mul_le_mul_of_nonneg_left hright (show 0 ≤ 1+t by grind)
    have hcancel : r^M*j ≤ r^M*((1+t)*h) := by grind
    have hratio' := Rat.le_of_mul_le_mul_left hcancel hpos
    have hadv : j-h ≤ t*h := by grind
    have hw : w = h*r^L := profile_left r i L hi
    have hhh := Rat.mul_nonneg hh0 hh0
    have hg := Rat.mul_le_mul_of_nonneg_right hgood hhh
    have hg' : eta*h*h ≤ a*(h-w)*(h-w) := by grind
    have hs := scalar_barrier p a h w j t eta r hh0 hh1 hjh hj1 (by grind) ht hadv hmajor hg' hshift
    have hleft := profile_left r i 1 hi
    simp only [Rat.pow_one] at hleft
    have hleft' : profile r (i-1) = profile r i * r := by simpa using hleft
    rw [hleft']
    simpa [h,w,j, Rat.mul_comm] using hs
  · rw [profile_clip r (i-1) (by omega)]
    exact step_le_one p a h w j hp0 hp1 ha hh0 hh1

-- Discrete Bernoulli bound and complementary lower bound on 1-r^L.
theorem bernoulli (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (n : Nat) :
    1-(n : Rat)*(1-r) ≤ r^n := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih hr0
    have hn : 0 ≤ (n : Rat) := Rat.natCast_nonneg
    have hnr := Rat.mul_nonneg hn (show 0 ≤ 1-r by grind)
    have hnr' := Rat.mul_nonneg hnr (show 0 ≤ 1-r by grind)
    have hcast : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by simp
    rw [hcast]
    grind

theorem power_deficit (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (n : Nat) :
    (n : Rat)*(1-r)*r^n ≤ 1-r^n := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [Rat.pow_succ]
    have hr' : 0 ≤ 1-r := by grind
    have hp : 0 ≤ r^n := Rat.pow_nonneg hr0
    have hp' := Rat.mul_le_mul_of_nonneg_left hr1 hp
    have hterm := Rat.mul_le_mul_of_nonneg_left hp' hr'
    have hn : 0 ≤ (n : Rat) := Rat.natCast_nonneg
    have hterm' := Rat.mul_le_mul_of_nonneg_left hp' (Rat.mul_nonneg hn hr')
    have hcast : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by simp
    rw [hcast]
    grind

theorem parameter_certificate (p a r t eta gamma : Rat) (L m : Nat)
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (hg0 : 0 ≤ gamma) (hg1 : gamma ≤ 1/2)
    (hgamma : (L : Rat)*(1-r) = gamma)
    (ha : 0 ≤ a) (_hp1 : p ≤ 1)
    (ht : 0 ≤ t) (hsmall : (m : Rat)*gamma*(1+t) ≤ t)
    (_hmajor : eta ≤ 2*p-1-2*(1-p)*t)
    (hgood : eta ≤ a*(gamma/2)*(gamma/2)) :
    1 ≤ (1+t)*r^(m*L) ∧ eta ≤ a*(1-r^L)*(1-r^L) := by
  constructor
  · have hb := bernoulli r hr0 hr1 (m*L)
    have hcast : ((m*L : Nat) : Rat) = (m : Rat)*(L : Rat) := by simp
    rw [hcast] at hb
    have hb' : 1-(m : Rat)*gamma ≤ r^(m*L) := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left hb' (show 0 ≤ 1+t by grind)
    grind
  · have hb := bernoulli r hr0 hr1 L
    have hp := power_deficit r hr0 hr1 L
    have hp' : gamma*r^L ≤ 1-r^L := by grind
    have hb' : 1/2 ≤ r^L := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left hb' hg0
    have hlower : gamma/2 ≤ 1-r^L := by grind
    have hnonneg : 0 ≤ gamma/2 := by grind
    have hnonneg' : 0 ≤ 1-r^L := by grind
    have hs1 := Rat.mul_le_mul_of_nonneg_left hlower hnonneg
    have hs2 := Rat.mul_le_mul_of_nonneg_right hlower hnonneg'
    have hs3 := Rat.le_trans hs1 hs2
    have hs4 := Rat.mul_le_mul_of_nonneg_left hs3 ha
    grind

-- Recurrence on arbitrary ordered rational-valued profiles, with parameters
-- allowed to vary at every time step. Real probabilities are handled in prose.
def update (p a : Rat) (L M : Nat) (f : Int → Rat) (i : Int) : Rat :=
  step p a (f i) (f (i-(L:Int))) (f (i+(M:Int)))

theorem update_mono (p a : Rat) (L M : Nat) (f g : Int → Rat)
    (ha : 0 ≤ a) (hap : a ≤ p) (hp : p ≤ 1)
    (hf0 : ∀ i, 0 ≤ f i) (hg1 : ∀ i, g i ≤ 1)
    (hf : ∀ i j, i ≤ j → f i ≤ f j) (hg : ∀ i j, i ≤ j → g i ≤ g j)
    (hfg : ∀ i, f i ≤ g i) (i : Int) : update p a L M f i ≤ update p a L M g i := by
  unfold update
  exact step_mono p a _ _ _ _ _ _ ha hap hp (hf0 _) (hf _ _ (by omega))
    (hfg _) (hfg _) (hg _ _ (by omega)) (hfg _) (hg1 _)

theorem translated_update (p a r : Rat) (L M : Nat) (c i : Int) :
    update p a L M (fun j => profile r (j+c)) i =
      update p a L M (profile r) (i+c) := by
  unfold update
  have h1 : i-(L:Int)+c = i+c-(L:Int) := by omega
  have h2 : i+(M:Int)+c = i+c+(M:Int) := by omega
  simp only [h1,h2]

theorem evolving_barrier (p a : Nat → Rat) (r t eta : Rat) (L M : Nat) (B : Int)
    (f : Nat → Int → Rat)
    (hr0 : 0 < r) (hr1 : r ≤ 1) (ht : 0 ≤ t) (hshift : 1-eta ≤ r)
    (hratio : 1 ≤ (1+t)*r^M)
    (ha : ∀ n, 0 ≤ a n) (hap : ∀ n, a n ≤ p n) (hp : ∀ n, p n ≤ 1)
    (hmajor : ∀ n, eta ≤ 2*p n-1-2*(1-p n)*t)
    (hgood : ∀ n, eta ≤ a n*(1-r^L)*(1-r^L))
    (hf0 : ∀ n i, 0 ≤ f n i) (hfmono : ∀ n i j, i ≤ j → f n i ≤ f n j)
    (hinit : ∀ i, f 0 i ≤ profile r (i+B))
    (hrec : ∀ n i, f (n+1) i ≤ update (p n) (a n) L M (f n) i) :
    ∀ n i, f n i ≤ profile r (i+B-(n:Int)) := by
  have hr0' : 0 ≤ r := by grind
  intro n
  induction n with
  | zero => simpa using hinit
  | succ n ih =>
    intro i
    let c : Int := B-(n:Int)
    have hg : ∀ i j : Int, i ≤ j → profile r (i+c) ≤ profile r (j+c) := by
      intro i j hij
      exact profile_mono r hr0' hr1 _ _ (by omega)
    have hfg : ∀ i, f n i ≤ profile r (i+c) := by
      intro i
      have he : i+c = i+B-(n:Int) := by dsimp [c]; omega
      rw [he]
      exact ih i
    have hu := update_mono (p n) (a n) L M (f n) (fun j => profile r (j+c))
      (ha n) (hap n) (hp n) (hf0 n) (fun j => (profile_bounds r hr0' hr1 _).2)
      (hfmono n) hg hfg i
    rw [translated_update] at hu
    have hp0 : 0 ≤ p n := Rat.le_trans (ha n) (hap n)
    have hb := geometric_barrier (p n) (a n) r t eta L M hr0 hr1 (ha n) hp0 (hp n)
      ht (hmajor n) (hgood n) hshift hratio (i+c)
    have hs := Rat.le_trans (hrec n i) (Rat.le_trans hu hb)
    have he : i+c-1 = i+B-((n+1 : Nat):Int) := by dsimp [c]; omega
    rw [he] at hs
    exact hs

end DerridaLattice42
#print axioms DerridaLattice42.scalar_barrier
#print axioms DerridaLattice42.step_le_one
#print axioms DerridaLattice42.step_mono
#print axioms DerridaLattice42.power_add
#print axioms DerridaLattice42.power_antitone
#print axioms DerridaLattice42.profile_mono
#print axioms DerridaLattice42.profile_bounds
#print axioms DerridaLattice42.profile_left
#print axioms DerridaLattice42.profile_right_bound
#print axioms DerridaLattice42.profile_clip
#print axioms DerridaLattice42.geometric_barrier
#print axioms DerridaLattice42.bernoulli
#print axioms DerridaLattice42.power_deficit
#print axioms DerridaLattice42.parameter_certificate
#print axioms DerridaLattice42.update_mono
#print axioms DerridaLattice42.translated_update
#print axioms DerridaLattice42.evolving_barrier
