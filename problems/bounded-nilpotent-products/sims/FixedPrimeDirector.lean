import Std

namespace FixedPrimeDirector

/-- Available integral slots of width w across the bins. -/
def slots (w : Nat) (cs : List Nat) : Nat := (cs.map (· / w)).sum

/-- One step consumes width t from a single bin, with no negative capacity. -/
inductive Place (t : Nat) : List Nat → List Nat → Prop where
  | here (c : Nat) (cs : List Nat) (h : t ≤ c) : Place t (c :: cs) ((c-t) :: cs)
  | there (c : Nat) {cs ds : List Nat} : Place t cs ds → Place t (c :: cs) (c :: ds)

/-- All pieces are placed individually; order may be chosen in advance. -/
inductive Pack : List Nat → List Nat → List Nat → Prop where
  | nil (cs : List Nat) : Pack [] cs cs
  | cons {t : Nat} {ts cs ds es : List Nat} : Place t cs ds → Pack ts ds es → Pack (t::ts) cs es

@[simp] theorem slots_nil (w : Nat) : slots w [] = 0 := rfl
@[simp] theorem slots_cons (w c : Nat) (cs : List Nat) : slots w (c::cs) = c/w + slots w cs := rfl

theorem place_exists {t : Nat} (_ht : 0<t) (cs : List Nat) (h : 0 < slots t cs) : ∃ ds, Place t cs ds := by
  induction cs with
  | nil => simp at h
  | cons c cs ih =>
    by_cases hc : t ≤ c
    · exact ⟨(c-t)::cs, .here c cs hc⟩
    · have h0 : c/t=0 := Nat.div_eq_of_lt (by omega)
      simp [h0] at h
      obtain ⟨ds,hd⟩ := ih h
      exact ⟨c::ds, .there c hd⟩

theorem add_div_exact {a t w : Nat} (hw : 0<w) (hwt : w ∣ t) : (a+t)/w = a/w + t/w := by
  obtain ⟨k,hk⟩ := hwt
  have hz : t % w = 0 := Nat.mod_eq_zero_of_dvd ⟨k,hk⟩
  rw [Nat.add_div hw, hz]
  have hm := Nat.mod_lt a hw
  simp [Nat.not_le_of_lt hm]

theorem place_slots {t w : Nat} {cs ds : List Nat} (h : Place t cs ds) (hw : 0<w) (hwt : w ∣ t) : slots w cs = slots w ds + t/w := by
  induction h with
  | here c cs hc =>
    have he : c-t+t=c := by omega
    have hd := add_div_exact (a:=c-t) hw hwt
    rw [he] at hd
    simp only [slots_cons, hd]
    omega
  | there c h ih =>
    simp only [slots_cons]
    omega

/-- Descending divisibility (large pieces first) rather than numerical sorting alone. -/
def Desc : List Nat → Prop
  | [] => True
  | t::ts => (∀ w ∈ ts, w ∣ t) ∧ Desc ts

/-- Exact finite capacity test suffices whenever later widths divide earlier widths.
    For base-p digits listed in decreasing powers, the floor sums are the prefix demands. -/
theorem pack_of_slots (ts cs : List Nat) (hp : ∀ w ∈ ts, 0<w)
    (hd : Desc ts) (hc : ∀ w ∈ ts, slots w ts ≤ slots w cs) : ∃ ds, Pack ts cs ds := by
  induction ts generalizing cs with
  | nil => exact ⟨cs, .nil cs⟩
  | cons t ts ih =>
    have ht := hp t (by simp)
    have hs := hc t (by simp)
    have hself : t/t = 1 := Nat.div_self ht
    rw [slots_cons, hself] at hs
    obtain ⟨ds,hplace⟩ := place_exists ht cs (by omega)
    have hp' : ∀ w ∈ ts, 0<w := fun w hw => hp w (by simp [hw])
    have hd' : Desc ts := hd.2
    have hc' : ∀ w ∈ ts, slots w ts ≤ slots w ds := by
      intro w hw
      have hcap := hc w (by simp [hw])
      have hdec := place_slots hplace (hp' w hw) (hd.1 w hw)
      rw [slots_cons,hdec] at hcap
      omega
    obtain ⟨es,hpack⟩ := ih ds hp' hd' hc'
    exact ⟨es,.cons hplace hpack⟩

/-- Pigeonhole exponent bound for m generators. -/
theorem exponent_bound (xs : List Nat) (d : Nat) (hd : 0 < d)
    (h : ∀ x ∈ xs, x < d) : xs.sum ≤ xs.length * (d-1) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hrest : ∀ y ∈ xs, y < d := fun y hy => h y (by simp [hy])
    have hs := ih hrest
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

/-- Integer quotient bound when the denominator does not divide the numerator. -/
theorem nondiv_floor (d h : Nat) (_hd : 0<d) (hn : ¬ d ∣ h) : d*(h/d) ≤ h-1 := by
  have hm := Nat.div_add_mod h d
  have hp : 0 < h%d := by
    by_cases hz : h%d=0
    · exact False.elim (hn (Nat.dvd_of_mod_eq_zero hz))
    · omega
  omega

/-- The nondivisibility slack makes the high-digit demand fit. -/
theorem high_digit (d ell h : Nat) (hd : 0<d) (hn : ¬ d ∣ h) :
    (d*ell-1)*(h/d) ≤ ell*(h-1) := by
  have hb := nondiv_floor d h hd hn
  calc
    (d*ell-1)*(h/d) ≤ (d*ell)*(h/d) := Nat.mul_le_mul_right _ (Nat.sub_le ..)
    _ = ell*(d*(h/d)) := by ac_rfl
    _ ≤ ell*(h-1) := Nat.mul_le_mul_left _ hb

/-- At sufficiently large E the rounding loss in B=ceil(E/d) is harmless.
    C is the entire bounded coefficient valuation. -/
theorem valuation_margin (E d B C : Nat) (hd : 0<d)
    (hB : d*B ≤ E+d-1) (hE : d*(C+d) ≤ E) :
    (d-1)*B+C < E := by
  have hB' : d*B ≤ E+(d-1) := by omega
  have hdiff (x : Nat) : d*x = (d-1)*x+x := by
    have he : d-1+1=d := by omega
    calc
      d*x = (d-1+1)*x := by rw [he]
      _ = (d-1)*x+x := by rw [Nat.add_mul, Nat.one_mul]
  have he := hdiff B
  have hf := hdiff (C+d)
  by_cases hb : B ≤ C+d
  · have hm := Nat.mul_le_mul_left (d-1) hb
    omega
  · omega

/-- Sparse list with multiplicities interpreted modulo two, and monomials
    outside the 32 by 32 exponent box discarded in multiplication. -/
abbrev P := List (Nat × Nat)
def coeff (v : Nat × Nat) (f : P) : Nat := f.count v % 2
def toggle (v : Nat × Nat) (f : P) : P := if v ∈ f then f.erase v else v::f
def normalize : P → P
  | [] => []
  | v::f => toggle v (normalize f)

theorem coeff_toggle (v u : Nat × Nat) (f : P) :
    coeff v (toggle u f) = (coeff v f + (if u=v then 1 else 0)) % 2 := by
  by_cases he : u=v
  · subst u
    by_cases hm : v ∈ f
    · have hp : 0 < f.count v := List.count_pos_iff.mpr hm
      simp only [toggle,ite_eq_left hm,coeff,List.count_erase_self,ite_true]
      omega
    · simp [toggle,hm,coeff]
  · have he' : v≠u := Ne.symm he
    by_cases hm : u ∈ f
    · simp [toggle,hm,coeff,List.count_erase_of_ne he',he]
    · simp [toggle,hm,coeff,he]

theorem coeff_normalize (v : Nat × Nat) (f : P) : coeff v (normalize f) = coeff v f := by
  induction f with
  | nil => rfl
  | cons u f ih =>
    rw [normalize,coeff_toggle,ih]
    simp only [coeff,List.count_cons]
    by_cases h : u=v <;> simp [h] <;> omega

def mul (f g : P) : P := normalize <|
  (f.flatMap fun a => g.map fun b => (a.1+b.1,a.2+b.2)).filter
    (fun v => v.1 < 32 && v.2 < 32)
def pow (f : P) : Nat → P
  | 0 => [(0,0)]
  | n+1 => mul f (pow f n)
def isZero (f : P) : Bool := f.all (fun v => coeff v f == 0)
theorem zero_sound (f : P) (h : isZero f = true) : ∀ v, coeff v f = 0 := by
  intro v
  by_cases hv : v ∈ f
  · have hh := List.all_eq_true.mp h v hv
    simpa using hh
  · simp [coeff,List.count_eq_zero_of_not_mem hv]

/-- x^11, x^11(1+x), y^11, y^11(1+y), (x+y)^11.
    The last list is the literal binary expansion of the binomial. -/
def w1 : P := [(11,0)]
def w2 : P := [(11,0),(12,0)]
def w3 : P := [(0,11)]
def w4 : P := [(0,11),(0,12)]
def w5 : P := [(0,11),(1,10),(2,9),(3,8),(8,3),(9,2),(10,1),(11,0)]
def wprod : P := mul (mul (mul (mul w1 w2) w3) w4) w5

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_cubes : ∀ f ∈ [w1,w2,w3,w4,w5], ∀ v, coeff v (pow f 3) = 0 := by
  intro f hf
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hf
  rcases hf with h|h|h|h|h
  all_goals subst f; apply zero_sound; decide

theorem literal_product : coeff (24,31) wprod = 1 := by decide

theorem literal_distinct :
    ∀ f ∈ [w1,w2,w3,w4,w5], ∀ g ∈ [w1,w2,w3,w4,w5],
      f ≠ g → ∃ v, coeff v f ≠ coeff v g := by
  intro f hf g hg hn
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hf hg
  rcases hf with h|h|h|h|h <;> rcases hg with k|k|k|k|k <;> subst f <;> subst g
  all_goals first | exact False.elim (hn rfl) | exact ⟨(11,0),by decide⟩ | exact ⟨(12,0),by decide⟩ | exact ⟨(0,11),by decide⟩ | exact ⟨(0,12),by decide⟩ | exact ⟨(1,10),by decide⟩

#print axioms coeff_normalize
#print axioms literal_cubes
#print axioms literal_product
#print axioms literal_distinct

#print axioms pack_of_slots
#print axioms exponent_bound
#print axioms nondiv_floor
#print axioms high_digit
#print axioms valuation_margin

end FixedPrimeDirector
