import Std

/-! Universal constant-sum spectrum, assuming the published integer zero-sum
5-flow and a doubled 2-factorization. All graph-to-flow hypotheses are explicit.
No finite-order bound on the graph or modulus is assumed. -/
namespace OddRegularSpectrum58
set_option maxHeartbeats 2000000

-- The integer edge labels are checked on actual incidence lists.
def vertexSum {E : Type} (L : List E) (f : E → Int) : Int := (L.map f).sum

def modFlow {E V : Type} (inc : V → List E) (k x : Int) (f : E → Int) : Prop :=
  (∀ e, f e % k ≠ 0) ∧ (∀ v, vertexSum (inc v) f % k = x % k)

theorem sum_linear {E : Type} (L : List E) (f g : E → Int) (a b : Int) :
    vertexSum L (fun e => a * f e + b * g e) = a * vertexSum L f + b * vertexSum L g := by
  induction L with
  | nil => simp [vertexSum]
  | cons e L ih =>
    simp only [vertexSum, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem sum_constant {E : Type} (L : List E) (c : Int) :
    vertexSum L (fun _ => c) = (L.length : Int) * c := by
  induction L with
  | nil => simp [vertexSum]
  | cons e L ih =>
    simp only [vertexSum,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,Int.natCast_one] at ih ⊢
    grind

theorem sum_scale {E : Type} (L : List E) (f : E → Int) (a : Int) :
    vertexSum L (fun e => a * f e) = a * vertexSum L f := by
  simpa using sum_linear L f f a 0

theorem sum_shift {E : Type} (L : List E) (f : E → Int) (a c : Int) :
    vertexSum L (fun e => c + a * f e) = (L.length : Int) * c + a * vertexSum L f := by
  simpa [sum_constant] using sum_linear L (fun _ => c) f 1 a

theorem small_nonzero (y m : Int) (hm : 5 ≤ m) (hy : -4 ≤ y ∧ y ≤ 4 ∧ y ≠ 0) :
    y % m ≠ 0 := by
  intro h
  have hd := Int.dvd_of_emod_eq_zero h
  by_cases hp : 0 < y
  · have := Int.le_of_dvd hp hd
    omega
  · have hd' : m ∣ -y := Int.dvd_neg.mpr hd
    have hpos : 0 < -y := by omega
    have := Int.le_of_dvd hpos hd'
    omega

theorem nonzero_multiple (y k m : Int) (hd : m ∣ k) (hy : y % m ≠ 0) : y % k ≠ 0 := by
  intro h
  apply hy
  exact Int.emod_eq_zero_of_dvd (Int.dvd_trans hd (Int.dvd_of_emod_eq_zero h))

theorem mod_shift_nonzero (f h x q m k : Int) (hd : m ∣ k) (hc : x % m = q % m)
    (hf : f % m ≠ 0) : (f + (x-q)*h) % k ≠ 0 := by
  have hd' : m ∣ x-q := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hc)
  obtain ⟨z,hz⟩ := hd'
  apply nonzero_multiple _ _ m hd
  rw [hz, Int.mul_assoc, Int.add_mul_emod_self_left]
  exact hf

theorem lift_exact {E V : Type} (inc : V → List E) (f h : E → Int) (q x m k : Int)
    (hd : m ∣ k) (hc : x % m = q % m)
    (hnz : ∀ e, f e % m ≠ 0) (hs : ∀ v, vertexSum (inc v) f = q)
    (hh : ∀ v, vertexSum (inc v) h = 1) :
    modFlow inc k x (fun e => f e + (x-q)*h e) := by
  constructor
  · intro e
    exact mod_shift_nonzero _ _ _ _ _ _ hd hc (hnz e)
  · intro v
    have he := sum_linear (inc v) f h 1 (x-q)
    simp only [Int.one_mul] at he
    rw [hs v,hh v,Int.mul_one] at he
    rw [he]
    congr 1
    omega

theorem scaled_good (a x k : Int) (ha : a = -3 ∨ a = -1 ∨ a = 1 ∨ a = 3)
    (h1 : x % k ≠ 0) (h3 : (3*x) % k ≠ 0) : (x*a) % k ≠ 0 := by
  rcases ha with h | h | h | h
  · rw [h]; intro hz
    have hh := Int.dvd_of_emod_eq_zero hz
    have he : x * -3 = -(3*x) := by grind
    rw [he,Int.dvd_neg] at hh
    exact h3 (Int.emod_eq_zero_of_dvd hh)
  · rw [h]; intro hz
    have hh := Int.dvd_of_emod_eq_zero hz
    have he : x * -1 = -x := by grind
    rw [he,Int.dvd_neg] at hh
    exact h1 (Int.emod_eq_zero_of_dvd hh)
  · simpa [h] using h1
  · rw [h,Int.mul_comm]; exact h3

theorem exceptional (x k : Int) (hx : 0 < x ∧ x < k) (hm : (3*x)%k=0) :
    3*x=k ∨ 3*x=2*k := by
  by_cases h : 3*x < k
  · rw [Int.emod_eq_of_lt (by omega) h] at hm
    omega
  by_cases h' : 3*x < 2*k
  · have hz : (3*x-k)%k = 3*x%k := by
      calc
        (3*x-k)%k = (3*x-k+k*1)%k := (Int.add_mul_emod_self_left _ _ _).symm
        _ = 3*x%k := by congr 1; omega
    rw [hm,Int.emod_eq_of_lt (by omega) (by omega)] at hz
    omega
  · have hz : (3*x-2*k)%k = 3*x%k := by
      calc
        (3*x-2*k)%k = (3*x-2*k+k*2)%k := (Int.add_mul_emod_self_left _ _ _).symm
        _ = 3*x%k := by congr 1; omega
    rw [hm,Int.emod_eq_of_lt (by omega) (by omega)] at hz
    omega

-- The two small-modulus folded-count choices are arithmetic, not searches over graphs.
theorem fold_six (r x : Int) (hr : 3 ≤ r) (hx : x % 2 = 0) :
    ∃ t : Nat, (t : Int) ≤ r ∧ (2*r+2*(t : Int))%6=x%6 := by
  by_cases h0 : (2*r)%6=x%6
  · exact ⟨0, by omega, by simpa using h0⟩
  by_cases h1 : (2*r+2)%6=x%6
  · exact ⟨1,by omega,by simpa using h1⟩
  refine ⟨2,by omega,?_⟩
  omega

theorem fold_nine (r : Int) (hr : 3 ≤ r) (ho : r%2=1) :
    ∃ t : Nat, (t : Int) ≤ r ∧ ((2*r+2*(t : Int))%9=3 ∨ (2*r+2*(t : Int))%9=6) := by
  by_cases hsmall : r=3
  · exact ⟨0, by omega, by omega⟩
  have hlarge : 5≤r := by omega
  let u := (2*r)%9
  have hu : 0≤u ∧ u<9 := ⟨Int.emod_nonneg _ (by decide),Int.emod_lt_of_pos _ (by decide)⟩
  have hit : ∃ t : Nat, t≤5 ∧ ((u+2*(t:Int))%9=3 ∨ (u+2*(t:Int))%9=6) := by
    have hu' : u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 ∨ u=5 ∨ u=6 ∨ u=7 ∨ u=8 := by omega
    rcases hu' with h|h|h|h|h|h|h|h|h
    · exact ⟨3,by decide,by omega⟩
    · exact ⟨1,by decide,by omega⟩
    · exact ⟨2,by decide,by omega⟩
    · exact ⟨0,by decide,by omega⟩
    · exact ⟨1,by decide,by omega⟩
    · exact ⟨5,by decide,by omega⟩
    · exact ⟨0,by decide,by omega⟩
    · exact ⟨4,by decide,by omega⟩
    · exact ⟨2,by decide,by omega⟩
  obtain ⟨t,ht,ht'⟩ := hit
  have he : (u+2*(t:Int))%9=(2*r+2*(t:Int))%9 := Int.emod_add_emod _ _ _
  rw [he] at ht'
  exact ⟨t,by omega,ht'⟩

-- If the doubled edge set is partitioned into r two-factors, count t chosen
-- factors' copies of each edge. Every edge count is 0,1,2 and every incidence sum is 2t.
theorem folded_label {E V : Type} (inc : V → List E) (r : Nat) (c : Nat → E → Int)
    (hlen : ∀ v, (inc v).length=r) (hc : ∀ t e, 0≤c t e ∧ c t e≤2)
    (hs : ∀ t, t≤r → ∀ v, vertexSum (inc v) (c t)=2*(t:Int))
    (t : Nat) (ht : t≤r) :
    (∀ e, 2≤2+c t e ∧ 2+c t e≤4) ∧
    (∀ v, vertexSum (inc v) (fun e => 2+c t e)=2*(r:Int)+2*(t:Int)) := by
  constructor
  · intro e
    have := hc t e
    omega
  · intro v
    have he := sum_shift (inc v) (c t) 1 2
    simp only [Int.one_mul] at he
    rw [hlen v,hs t ht v] at he
    rw [he]
    omega

theorem one_sum_from_double {E V : Type} (inc : V → List E) (r : Nat) (c : Nat → E → Int)
    (ho : r%2=1) (hlen : ∀ v, (inc v).length=r)
    (hc : ∀ t e, 0≤c t e ∧ c t e≤2)
    (hs : ∀ t, t≤r → ∀ v, vertexSum (inc v) (c t)=2*(t:Int)) :
    ∃ h : E → Int, (∀ e, h e = -3 ∨ h e = -1 ∨ h e = 1 ∨ h e = 3) ∧
      ∀ v, vertexSum (inc v) h=1 := by
  by_cases hr : r%4=1
  · let t := r/4
    have ht : t≤r := by dsimp [t]; omega
    refine ⟨fun e => 1 + (-2)*c t e, ?_, ?_⟩
    · intro e
      have := hc t e
      dsimp
      omega
    · intro v
      rw [sum_shift,hlen v,hs t ht v]
      dsimp [t]
      omega
  · let t := (r+1)/4
    have ht : t≤r := by dsimp [t]; omega
    refine ⟨fun e => -1+2*c t e,?_,?_⟩
    · intro e
      have := hc t e
      dsimp
      omega
    · intro v
      rw [sum_shift,hlen v,hs t ht v]
      dsimp [t]
      omega

-- Core theorem, stated over arbitrary finite-incidence lists (and arbitrary edge/vertex types).
-- z is the published nowhere-zero integer 0-sum 5-flow, h is the odd 1-sum flow,
-- and F_t is the folded count label supplied by Petersen's factorization.
theorem all_large_moduli {E V : Type} (inc : V → List E) (r : Int) (k x : Int)
    (hr : 3≤r) (ho : r%2=1) (hk : 5≤k) (hx : 0≤x ∧ x<k)
    (z h : E → Int) (hz : ∀ e, -4≤z e ∧ z e≤4 ∧ z e≠0)
    (hzs : ∀ v, vertexSum (inc v) z=0)
    (hh : ∀ e, h e = -3 ∨ h e = -1 ∨ h e = 1 ∨ h e = 3)
    (hhs : ∀ v, vertexSum (inc v) h=1)
    (F : Nat → E → Int) (hF : ∀ t e, 2≤F t e ∧ F t e≤4)
    (hFs : ∀ t : Nat, (t:Int)≤r → ∀ v, vertexSum (inc v) (F t)=2*r+2*(t:Int)) :
    ∃ f : E → Int, modFlow inc k x f := by
  by_cases hx0 : x=0
  · refine ⟨z,?_,?_⟩
    · intro e; exact small_nonzero _ _ hk (hz e)
    · intro v; rw [hzs v,hx0]
  by_cases h3 : (3*x)%k≠0
  · refine ⟨fun e => x*h e,?_,?_⟩
    · intro e
      exact scaled_good _ _ _ (hh e) (by rw [Int.emod_eq_of_lt hx.1 hx.2]; exact hx0) h3
    · intro v; rw [sum_scale,hhs v,Int.mul_one]
  have h3' : (3*x)%k=0 := by omega
  have he := exceptional x k (by omega) h3'
  have hk3 : k%3=0 := by omega
  by_cases hlarge : 15≤k
  · let m := k/3
    have hm : 5≤m := by dsimp [m]; omega
    have hkm : k=3*m := by dsimp [m]; omega
    have hxm : x=m ∨ x=2*m := by dsimp [m]; omega
    have hd : m ∣ k := ⟨3,by omega⟩
    have hdx : m ∣ x := by
      rcases hxm with hxm | hxm
      · exact ⟨1,by omega⟩
      · exact ⟨2,by omega⟩
    refine ⟨fun e => z e+(x-0)*h e, lift_exact inc z h 0 x m k hd ?_ ?_ hzs hhs⟩
    · rw [Int.emod_eq_zero_of_dvd hdx]; simp
    · intro e; exact small_nonzero _ _ hm (hz e)
  have hs : k=6 ∨ k=9 ∨ k=12 := by omega
  by_cases h9 : k=9
  · have hx36 : x=3 ∨ x=6 := by omega
    obtain ⟨t,ht,ht9⟩ := fold_nine r hr ho
    let q := 2*r+2*(t:Int)
    have hsF : ∀ v, vertexSum (inc v) (F t)=q := hFs t ht
    have hn : ∀ e, F t e % 9 ≠ 0 := by
      intro e; have := hF t e; omega
    have hnn : ∀ e, (-F t e) % 9 ≠ 0 := by
      intro e; have := hF t e; omega
    have hsN : ∀ v, vertexSum (inc v) (fun e => -F t e)=-q := by
      intro v
      have hi := sum_scale (inc v) (F t) (-1)
      simp only [Int.neg_mul, Int.one_mul] at hi
      rw [hsF v] at hi
      exact hi
    have hd9 : (9:Int) ∣ k := ⟨1,by omega⟩
    by_cases hq : x%9=q%9
    · exact ⟨_,lift_exact inc (F t) h q x 9 k hd9 hq hn hsF hhs⟩
    · have hq' : x%9=(-q)%9 := by dsimp [q] at *; omega
      exact ⟨_,lift_exact inc (fun e => -F t e) h (-q) x 9 k hd9 hq' hnn hsN hhs⟩
  · have hk6 : k=6 ∨ k=12 := by omega
    have hx2 : x%2=0 := by omega
    obtain ⟨t,ht,ht6⟩ := fold_six r x hr hx2
    let q := 2*r+2*(t:Int)
    have hd6 : (6:Int) ∣ k := by
      rcases hk6 with h6 | h12
      · exact ⟨1,by omega⟩
      · exact ⟨2,by omega⟩
    have hn : ∀ e, F t e%6 ≠ 0 := by
      intro e; have := hF t e; omega
    exact ⟨_,lift_exact inc (F t) h q x 6 k hd6 ht6.symm hn (hFs t ht) hhs⟩

theorem odd_regular_from_zero_and_double {E V : Type} (inc : V → List E) (r : Nat)
    (hr : 3≤r) (ho : r%2=1) (hlen : ∀ v, (inc v).length=r)
    (c : Nat → E → Int) (hc : ∀ t e, 0≤c t e ∧ c t e≤2)
    (hs : ∀ t, t≤r → ∀ v, vertexSum (inc v) (c t)=2*(t:Int))
    (z : E → Int) (hz : ∀ e, -4≤z e ∧ z e≤4 ∧ z e≠0)
    (hzs : ∀ v, vertexSum (inc v) z=0) (k x : Int) (hk : 5≤k) :
    ∃ f : E → Int, modFlow inc k x f := by
  obtain ⟨h,hh,hhs⟩ := one_sum_from_double inc r c ho hlen hc hs
  have hf : ∀ t e, 2≤2+c t e ∧ 2+c t e≤4 := by
    intro t e; have := hc t e; omega
  have hfs : ∀ t : Nat, (t:Int)≤(r:Int) → ∀ v,
    vertexSum (inc v) (fun e => 2+c t e)=2*(r:Int)+2*(t:Int) := by
      intro t ht
      exact (folded_label inc r c hlen hc hs t (by omega)).2
  have hpos : 0<k := by omega
  have hx : 0≤x%k ∧ x%k<k := ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hpos⟩
  obtain ⟨f,hf'⟩ := all_large_moduli inc (r:Int) k (x%k) (by omega) (by omega) hk hx z h hz hzs hh hhs (fun t e => 2+c t e) hf hfs
  exact ⟨f, hf'.1, fun v => by simpa [Int.emod_emod] using hf'.2 v⟩

#print axioms sum_linear
#print axioms small_nonzero
#print axioms lift_exact
#print axioms scaled_good
#print axioms exceptional
#print axioms fold_six
#print axioms fold_nine
#print axioms folded_label
#print axioms one_sum_from_double
#print axioms all_large_moduli
#print axioms odd_regular_from_zero_and_double
end OddRegularSpectrum58
