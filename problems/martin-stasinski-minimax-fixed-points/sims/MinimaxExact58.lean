import Std

/-! Rational, all-degree algebraic core of a construction of finite-support
pgfs with prescribed exact minimax fixed points. The real ordered-field
proof and the log-periodic analytic argument are in the manuscript. -/
namespace MinimaxExact58
set_option maxHeartbeats 1000000
set_option maxRecDepth 8192

def esym : List Rat → Nat → Rat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | a::rs, j+1 => esym rs (j+1) + a * esym rs j

theorem esym_zero (rs : List Rat) : esym rs 0 = 1 := by
  cases rs <;> rfl

theorem sum_nonneg (rs : List Rat) (h : ∀ a ∈ rs, 0 ≤ a) : 0 ≤ rs.sum := by
  induction rs with
  | nil => simp
  | cons a rs ih =>
    have ha := h a (by simp)
    have hr := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons]
    exact Rat.add_nonneg ha hr

theorem esym_nonneg (rs : List Rat) (h : ∀ a ∈ rs, 0 ≤ a) (j : Nat) : 0 ≤ esym rs j := by
  induction rs generalizing j with
  | nil =>
    cases j with
    | zero => decide
    | succ j => change 0 ≤ (0 : Rat); exact Rat.le_refl
  | cons a rs ih =>
    cases j with
    | zero => change 0 ≤ (1 : Rat); decide
    | succ j =>
      have ha := h a (by simp)
      have hr : ∀ b ∈ rs, 0 ≤ b := fun b hb => h b (by simp [hb])
      exact Rat.add_nonneg (ih hr (j+1)) (Rat.mul_nonneg ha (ih hr j))

theorem pow_mono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) : a^n ≤ b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih ha
    have hb : 0 ≤ b := Rat.le_trans ha hab
    have h2 := Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg (n := n) hb)
    exact Rat.le_trans h1 h2

theorem esym_le_sum_pow (rs : List Rat) (h : ∀ a ∈ rs, 0 ≤ a) (j : Nat) :
    esym rs j ≤ rs.sum ^ j := by
  induction rs generalizing j with
  | nil =>
    cases j with
    | zero => decide
    | succ j =>
      change 0 ≤ (0 : Rat) ^ (j+1)
      exact Rat.pow_nonneg (by decide)
  | cons a rs ih =>
    cases j with
    | zero => simp [esym]
    | succ j =>
      have ha := h a (by simp)
      have hr : ∀ b ∈ rs, 0 ≤ b := fun b hb => h b (by simp [hb])
      have hs := sum_nonneg rs hr
      have hs' : 0 ≤ a + rs.sum := Rat.add_nonneg ha hs
      have hle : rs.sum ≤ a + rs.sum := by grind
      have h1 := ih hr (j+1)
      have h2 := Rat.mul_le_mul_of_nonneg_left (ih hr j) ha
      have h3 := pow_mono rs.sum (a+rs.sum) hs hle j
      have h4 := Rat.mul_le_mul_of_nonneg_right h3 hs'
      simp only [esym, List.sum_cons]
      rw [Rat.pow_succ] at h1 ⊢
      grind

theorem esym_outside (rs : List Rat) (j : Nat) (h : rs.length < j) : esym rs j = 0 := by
  induction rs generalizing j with
  | nil => cases j with
    | zero => simp at h
    | succ j => rfl
  | cons a rs ih =>
    cases j with
    | zero => simp at h
    | succ j =>
      have h0 : rs.length < j := by simp at h; omega
      have h1 : rs.length < j+1 := by omega
      simp [esym, ih j h0, ih (j+1) h1, Rat.zero_add]

def signed (rs : List Rat) (j : Nat) : Rat := if j%2=0 then esym rs j else -esym rs j

theorem signed_zero (rs : List Rat) : signed rs 0 = 1 := by
  simp [signed, esym_zero]

theorem signed_outside (rs : List Rat) (j : Nat) (h : rs.length < j) : signed rs j = 0 := by
  simp [signed, esym_outside rs j h]

theorem signed_cons (a : Rat) (rs : List Rat) (j : Nat) :
    signed (a::rs) (j+1) = signed rs (j+1) - a * signed rs j := by
  by_cases hj : j%2=0
  · have hs : (j+1)%2 ≠ 0 := by omega
    simp [signed, hj, hs, esym]
    grind
  · have hs : (j+1)%2 = 0 := by omega
    simp [signed, hj, hs, esym]
    grind

def partSum (rs : List Rat) : Nat → Rat
  | 0 => 0
  | n+1 => partSum rs n + signed rs n

theorem partial_lower (rs : List Rat) (h : ∀ a ∈ rs, 0 ≤ a) (hs : rs.sum ≤ 1/3) (n : Nat) :
    (1+(1/3 : Rat)^n)/2 ≤ partSum rs (n+1) := by
  have hsum := sum_nonneg rs h
  induction n with
  | zero => simp [partSum, signed_zero]; grind
  | succ n ih =>
    have he := esym_nonneg rs h (n+1)
    have hb := Rat.le_trans (esym_le_sum_pow rs h (n+1)) (pow_mono rs.sum (1/3) hsum hs (n+1))
    have hterm : -(1/3 : Rat)^(n+1) ≤ signed rs (n+1) := by
      unfold signed
      split <;> grind
    change (1+(1/3 : Rat)^(n+1))/2 ≤ partSum rs (n+1) + signed rs (n+1)
    rw [Rat.pow_succ] at hterm ⊢
    grind

theorem partial_pos (rs : List Rat) (h : ∀ a ∈ rs, 0 ≤ a) (hs : rs.sum ≤ 1/3) (n : Nat) :
    0 < partSum rs (n+1) := by
  have hh := partial_lower rs h hs n
  have hp : 0 ≤ (1/3 : Rat)^n := Rat.pow_nonneg (by grind)
  grind

def coeffList (rs : List Rat) (start : Nat) : Nat → List Rat
  | 0 => []
  | n+1 => signed rs start :: coeffList rs (start+1) n

theorem coeffList_length (rs : List Rat) (start n : Nat) : (coeffList rs start n).length = n := by
  induction n generalizing start with
  | zero => rfl
  | succ n ih => simp [coeffList, ih]

def evalDesc : List Rat → Rat → Rat
  | [], _ => 0
  | c::cs, z => c*z^cs.length + evalDesc cs z

theorem one_pow (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Rat.pow_succ, ih, Rat.one_mul]

theorem eval_one (cs : List Rat) : evalDesc cs 1 = cs.sum := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp [evalDesc, ih, one_pow]

theorem eval_shift (rs : List Rat) (start n : Nat) (z : Rat) :
    evalDesc (coeffList rs start (n+1)) z = z*evalDesc (coeffList rs start n) z + signed rs (start+n) := by
  induction n generalizing start with
  | zero => simp [coeffList, evalDesc, Rat.add_zero, Rat.zero_add]
  | succ n ih =>
    rw [show coeffList rs start ((n+1)+1) = signed rs start :: coeffList rs (start+1) (n+1) from rfl]
    rw [evalDesc, coeffList_length]
    rw [show coeffList rs start (n+1) = signed rs start :: coeffList rs (start+1) n from rfl]
    rw [evalDesc, coeffList_length, ih (start+1), Rat.pow_succ]
    have hj : start+1+n = start+(n+1) := by omega
    rw [hj]
    grind

theorem eval_cons_segment (a : Rat) (rs : List Rat) (start n : Nat) (z : Rat) :
    evalDesc (coeffList (a::rs) (start+1) n) z =
      evalDesc (coeffList rs (start+1) n) z - a*evalDesc (coeffList rs start n) z := by
  induction n generalizing start with
  | zero => simp [coeffList, evalDesc]; grind
  | succ n ih =>
    simp only [coeffList, evalDesc, coeffList_length]
    rw [signed_cons, ih (start+1)]
    grind

def prodRoots : List Rat → Rat → Rat
  | [], _ => 1
  | a::rs, z => (z-a)*prodRoots rs z

def rootCoeffs (rs : List Rat) : List Rat := coeffList rs 0 (rs.length+1)

theorem eval_rootCoeffs (rs : List Rat) (z : Rat) :
    evalDesc (rootCoeffs rs) z = prodRoots rs z := by
  induction rs with
  | nil => simp [rootCoeffs, coeffList, evalDesc, signed_zero, prodRoots, Rat.add_zero]
  | cons a rs ih =>
    have hzero := signed_outside rs (rs.length+1) (by omega)
    have hshift := eval_shift rs 0 (rs.length+1) z
    simp only [Nat.zero_add, hzero, Rat.add_zero] at hshift
    have hsplit : evalDesc (coeffList rs 0 ((rs.length+1)+1)) z =
        z^(rs.length+1) + evalDesc (coeffList rs 1 (rs.length+1)) z := by
      rw [show coeffList rs 0 ((rs.length+1)+1) = signed rs 0 :: coeffList rs 1 (rs.length+1) from rfl]
      rw [evalDesc, coeffList_length, signed_zero, Rat.one_mul]
    change evalDesc (coeffList (a::rs) 0 ((rs.length+1)+1)) z = _
    rw [show coeffList (a::rs) 0 ((rs.length+1)+1) = signed (a::rs) 0 :: coeffList (a::rs) 1 (rs.length+1) from rfl]
    rw [evalDesc, coeffList_length, signed_zero, Rat.one_mul]
    rw [eval_cons_segment a rs 0 (rs.length+1) z]
    have hi : evalDesc (coeffList rs 0 (rs.length+1)) z = prodRoots rs z := ih
    simp only [prodRoots]
    grind

def prefixQuot (s : Rat) : List Rat → List Rat
  | [] => []
  | [_] => []
  | c::d::cs => (s+c)::prefixQuot (s+c) (d::cs)

theorem prefixQuot_length (s : Rat) (cs : List Rat) :
    (prefixQuot s cs).length = cs.length-1 := by
  induction cs generalizing s with
  | nil => rfl
  | cons c cs ih =>
    cases cs with
    | nil => rfl
    | cons d cs => simp [prefixQuot, ih]

theorem quotient_aux (cs : List Rat) (s z : Rat) (h : cs ≠ []) :
    (1-z)*evalDesc (prefixQuot s cs) z =
      s*(1-z^(cs.length-1)) + cs.sum - evalDesc cs z := by
  induction cs generalizing s with
  | nil => contradiction
  | cons c cs ih =>
    cases cs with
    | nil => simp [prefixQuot, evalDesc]; grind
    | cons d cs =>
      have hh := ih (s+c) (by simp)
      have hlen := prefixQuot_length (s+c) (d::cs)
      simp only [List.length_cons, Nat.add_sub_cancel] at hlen
      simp only [prefixQuot, evalDesc, hlen, List.sum_cons, List.length_cons, Nat.add_sub_cancel]
      -- Keep the recursive polynomial terms folded for the induction hypothesis.
      change (1-z)*((s+c)*z^cs.length + evalDesc (prefixQuot (s+c) (d::cs)) z) =
        s*(1-z^(cs.length+1)) + (c+(d+cs.sum)) - (c*z^(cs.length+1)+(d*z^cs.length+evalDesc cs z))
      simp only [List.length_cons, Nat.add_sub_cancel, List.sum_cons, evalDesc] at hh
      rw [Rat.pow_succ z cs.length]
      grind

def quotCoeffs (rs : List Rat) : List Rat := prefixQuot 0 (rootCoeffs rs)

theorem quot_identity (rs : List Rat) (z : Rat) :
    (1-z)*evalDesc (quotCoeffs rs) z = prodRoots rs 1 - prodRoots rs z := by
  have hn : rootCoeffs rs ≠ [] := by
    intro h
    have hl := coeffList_length rs 0 (rs.length+1)
    change (rootCoeffs rs).length = rs.length+1 at hl
    rw [h] at hl
    simp at hl
  have h := quotient_aux (rootCoeffs rs) 0 z hn
  simp only [Rat.zero_mul, Rat.zero_add] at h
  rw [← eval_one, eval_rootCoeffs, eval_rootCoeffs] at h
  exact h

theorem prefix_pos (rs : List Rat) (hr : ∀ a ∈ rs, 0 ≤ a) (hs : rs.sum ≤ 1/3)
    (start n : Nat) : ∀ p ∈ prefixQuot (partSum rs start) (coeffList rs start n), 0 < p := by
  induction n generalizing start with
  | zero => simp [coeffList, prefixQuot]
  | succ n ih =>
    cases n with
    | zero => simp [coeffList, prefixQuot]
    | succ n =>
      intro p hp
      change p ∈ (partSum rs start + signed rs start)::prefixQuot (partSum rs start+signed rs start)
        (coeffList rs (start+1) (n+1)) at hp
      change p ∈ partSum rs (start+1)::prefixQuot (partSum rs (start+1))
        (coeffList rs (start+1) (n+1)) at hp
      rcases List.mem_cons.mp hp with he | he
      · rw [he]; exact partial_pos rs hr hs start
      · exact ih (start+1) p he

theorem quot_positive (rs : List Rat) (hr : ∀ a ∈ rs, 0 ≤ a) (hs : rs.sum ≤ 1/3) :
    ∀ p ∈ quotCoeffs rs, 0 < p :=
  prefix_pos rs hr hs 0 (rs.length+1)

theorem quot_length (rs : List Rat) : (quotCoeffs rs).length = rs.length := by
  unfold quotCoeffs rootCoeffs
  rw [prefixQuot_length, coeffList_length]
  omega


def In01 (x : Rat) : Prop := 0 ≤ x ∧ x ≤ 1

theorem eval_nonneg (cs : List Rat) (z : Rat) (hz : 0 ≤ z) (hc : ∀ c ∈ cs, 0 ≤ c) :
    0 ≤ evalDesc cs z := by
  induction cs with
  | nil => change 0 ≤ (0 : Rat); exact Rat.le_refl
  | cons c cs ih =>
    have hp := Rat.mul_nonneg (hc c (by simp)) (Rat.pow_nonneg (n := cs.length) hz)
    exact Rat.add_nonneg hp (ih (fun a ha => hc a (by simp [ha])))

theorem eval_pos (cs : List Rat) (z : Rat) (hz : 0 ≤ z) (hc : ∀ c ∈ cs, 0 < c) (hne : cs ≠ []) :
    0 < evalDesc cs z := by
  induction cs with
  | nil => contradiction
  | cons c cs ih =>
    have hp := hc c (by simp)
    cases cs with
    | nil => simp [evalDesc, Rat.add_zero, Rat.mul_one]; exact hp
    | cons d cs =>
      have hn := Rat.mul_nonneg (Rat.le_of_lt hp) (Rat.pow_nonneg (n := (d::cs).length) hz)
      have ht := ih (fun a ha => hc a (by simp [ha])) (by simp)
      change 0 < c*z^(d::cs).length + evalDesc (d::cs) z
      grind

theorem eval_mono (cs : List Rat) (z w : Rat) (hz : 0 ≤ z) (hzw : z ≤ w)
    (hc : ∀ c ∈ cs, 0 ≤ c) : evalDesc cs z ≤ evalDesc cs w := by
  induction cs with
  | nil => exact Rat.le_refl
  | cons c cs ih =>
    have hp := Rat.mul_le_mul_of_nonneg_left (pow_mono z w hz hzw cs.length) (hc c (by simp))
    have ht := ih (fun a ha => hc a (by simp [ha]))
    change c*z^cs.length+evalDesc cs z ≤ c*w^cs.length+evalDesc cs w
    grind

theorem mem_le_sum (rs : List Rat) (hr : ∀ r ∈ rs, 0 ≤ r) (a : Rat) (ha : a ∈ rs) : a ≤ rs.sum := by
  induction rs with
  | nil => simp at ha
  | cons r rs ih =>
    have h0 := hr r (by simp)
    have ht : ∀ b ∈ rs, 0 ≤ b := fun b hb => hr b (by simp [hb])
    simp only [List.sum_cons]
    rcases List.mem_cons.mp ha with h | h
    · have hsum := sum_nonneg rs ht
      grind
    · have hsum := ih ht h
      grind

theorem prod_one_pos (rs : List Rat) (hr : ∀ r ∈ rs, 0 ≤ r) (hs : rs.sum ≤ 1/3) :
    0 < prodRoots rs 1 := by
  induction rs with
  | nil => decide
  | cons r rs ih =>
    have h0 := hr r (by simp)
    have ht : ∀ b ∈ rs, 0 ≤ b := fun b hb => hr b (by simp [hb])
    have hsum := sum_nonneg rs ht
    simp only [List.sum_cons] at hs
    have hs' : rs.sum ≤ 1/3 := by grind
    have hr' : 0 < 1-r := by grind
    exact Rat.mul_pos hr' (ih ht hs')

theorem prod_zero_iff (rs : List Rat) (z : Rat) : prodRoots rs z = 0 ↔ z ∈ rs := by
  induction rs with
  | nil => simp [prodRoots]
  | cons a rs ih =>
    rw [prodRoots, Rat.mul_eq_zero, ih, List.mem_cons]
    constructor
    · intro h; rcases h with he | hm
      · left; grind
      · exact Or.inr hm
    · intro h; rcases h with he | hm
      · left; grind
      · exact Or.inr hm

def scaled (q : Rat) (rs : List Rat) : List Rat := rs.map (fun r => q*r)

theorem prod_scale (q : Rat) (rs : List Rat) (x : Rat) :
    prodRoots (scaled q rs) (q*x) = q^rs.length * prodRoots rs x := by
  induction rs with
  | nil => simp [scaled, prodRoots]
  | cons r rs ih =>
    change (q*x-q*r)*prodRoots (scaled q rs) (q*x) = q^(rs.length+1)*((x-r)*prodRoots rs x)
    rw [ih, Rat.pow_succ]
    grind

theorem scaled_nonneg (q : Rat) (rs : List Rat) (hq : 0 ≤ q) (hr : ∀ r ∈ rs, In01 r) :
    ∀ a ∈ scaled q rs, 0 ≤ a := by
  intro a ha
  obtain ⟨r, hrm, he⟩ := List.mem_map.mp ha
  rw [← he]
  exact Rat.mul_nonneg hq (hr r hrm).1

theorem scaled_sum_le (q : Rat) (rs : List Rat) (hq : 0 ≤ q) (hr : ∀ r ∈ rs, In01 r) :
    (scaled q rs).sum ≤ q * (rs.length : Rat) := by
  induction rs with
  | nil => simp [scaled]
  | cons r rs ih =>
    have h0 := (hr r (by simp)).2
    have h1 := Rat.mul_le_mul_of_nonneg_left h0 hq
    have ht := ih (fun b hb => hr b (by simp [hb]))
    change q*r + (scaled q rs).sum ≤ q * ((rs.length+1 : Nat) : Rat)
    rw [Rat.natCast_add]
    grind

def pgf (q : Rat) (rs : List Rat) (x : Rat) : Rat :=
    (1-q)*x*evalDesc (quotCoeffs (scaled q rs)) (q*x) / prodRoots (scaled q rs) 1

def R (q : Rat) (rs : List Rat) (x : Rat) : Rat := 1-pgf q rs x

def R0 (q x : Rat) : Rat := (1-x)/(1-q*x)

theorem pgf_zero (q : Rat) (rs : List Rat) : pgf q rs 0 = 0 := by
  unfold pgf
  rw [Rat.div_def]
  grind

theorem pgf_one (q : Rat) (rs : List Rat) (hq : 0 ≤ q) (hr : ∀ r ∈ rs, In01 r)
    (hs : (scaled q rs).sum ≤ 1/3) (h1 : (1 : Rat) ∈ rs) : pgf q rs 1 = 1 := by
  have hw := prod_one_pos (scaled q rs) (scaled_nonneg q rs hq hr) hs
  have hm : q ∈ scaled q rs := by
    apply List.mem_map.mpr
    exact ⟨1, h1, by grind⟩
  have hz := (prod_zero_iff (scaled q rs) q).2 hm
  have hi := quot_identity (scaled q rs) q
  rw [hz] at hi
  have hp : (1-q)*1*evalDesc (quotCoeffs (scaled q rs)) (q*1) = prodRoots (scaled q rs) 1 := by
    rw [Rat.mul_one, Rat.mul_one]
    grind
  unfold pgf
  rw [hp, Rat.div_def, Rat.mul_inv_cancel _ (Rat.ne_of_gt hw)]

theorem pgf_strict (q : Rat) (rs : List Rat) (hq : 0 < q) (hq1 : q < 1)
    (hr : ∀ r ∈ rs, In01 r) (hs : (scaled q rs).sum ≤ 1/3) (hne : rs ≠ [])
    (x y : Rat) (hx : 0 ≤ x) (hxy : x < y) : pgf q rs x < pgf q rs y := by
  have hsc := scaled_nonneg q rs (Rat.le_of_lt hq) hr
  have hw := prod_one_pos (scaled q rs) hsc hs
  have hc := quot_positive (scaled q rs) hsc hs
  have hqn : quotCoeffs (scaled q rs) ≠ [] := by
    intro h
    have hl := quot_length (scaled q rs)
    rw [h] at hl
    have hlen : (scaled q rs).length = rs.length := by simp [scaled]
    simp only [List.length_nil, hlen] at hl
    exact hne (List.length_eq_zero_iff.mp hl.symm)
  have hqx := Rat.mul_nonneg (Rat.le_of_lt hq) hx
  have hxyq := Rat.mul_lt_mul_of_pos_left hxy hq
  have he := eval_pos (quotCoeffs (scaled q rs)) (q*x) hqx hc hqn
  have hem := eval_mono (quotCoeffs (scaled q rs)) (q*x) (q*y) hqx (Rat.le_of_lt hxyq) (fun c hm => Rat.le_of_lt (hc c hm))
  have hy : 0 ≤ y := Rat.le_trans hx (Rat.le_of_lt hxy)
  have ha := Rat.mul_lt_mul_of_pos_right hxy he
  have hb := Rat.mul_le_mul_of_nonneg_left hem hy
  have hh : x*evalDesc (quotCoeffs (scaled q rs)) (q*x) < y*evalDesc (quotCoeffs (scaled q rs)) (q*y) := by grind
  have hp : 0 < 1-q := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hh hp
  have hinv := (Rat.inv_pos).2 hw
  have hdiv := Rat.mul_lt_mul_of_pos_right hmul hinv
  unfold pgf
  rw [Rat.div_def, Rat.div_def]
  grind

theorem pgf_range (q : Rat) (rs : List Rat) (hq : 0 < q) (hq1 : q < 1)
    (hr : ∀ r ∈ rs, In01 r) (hs : (scaled q rs).sum ≤ 1/3) (h1 : (1 : Rat) ∈ rs)
    (x : Rat) (hx : In01 x) : In01 (pgf q rs x) := by
  have hne : rs ≠ [] := by intro he; simp [he] at h1
  have hz := pgf_zero q rs
  have ho := pgf_one q rs (Rat.le_of_lt hq) hr hs h1
  constructor
  · by_cases he : x=0
    · rw [he, hz]; exact Rat.le_refl
    · have hxp : 0 < x := by unfold In01 at hx; grind
      have hh := pgf_strict q rs hq hq1 hr hs hne 0 x (by decide) hxp
      grind
  · by_cases he : x=1
    · rw [he, ho]; exact Rat.le_refl
    · have hxp : x < 1 := by unfold In01 at hx; grind
      have hh := pgf_strict q rs hq hq1 hr hs hne x 1 hx.1 hxp
      grind

theorem denom_pos (q x : Rat) (hq : 0 ≤ q) (hq1 : q < 1) (hx : In01 x) : 0 < 1-q*x := by
  have hh := Rat.mul_le_mul_of_nonneg_left hx.2 hq
  grind

theorem R0_range (q x : Rat) (hq : 0 ≤ q) (hq1 : q < 1) (hx : In01 x) : In01 (R0 q x) := by
  have hd := denom_pos q x hq hq1 hx
  have hm := Rat.div_mul_cancel (a := 1-x) (Rat.ne_of_gt hd)
  have hx0 : 0 ≤ 1-x := by unfold In01 at hx; grind
  have hi := (Rat.inv_pos).2 hd
  constructor
  · unfold R0
    rw [Rat.div_def]
    exact Rat.mul_nonneg hx0 (Rat.le_of_lt hi)
  · have hh : 0 ≤ x*(1-q) := Rat.mul_nonneg hx.1 (by grind)
    have hle : (1-x)/(1-q*x)*(1-q*x) ≤ 1*(1-q*x) := by grind
    exact Rat.le_of_mul_le_mul_right hle hd

theorem R0_strict (q x y : Rat) (hq : 0 ≤ q) (hq1 : q < 1) (hx : In01 x) (hy : In01 y) (hxy : x < y) :
    R0 q y < R0 q x := by
  have hd := denom_pos q x hq hq1 hx
  have he := denom_pos q y hq hq1 hy
  have h1 := Rat.div_mul_cancel (a := 1-x) (Rat.ne_of_gt hd)
  have h2 := Rat.div_mul_cancel (a := 1-y) (Rat.ne_of_gt he)
  have hp : 0 < (y-x)*(1-q) := Rat.mul_pos (by grind) (by grind)
  have hcross : ((1-y)/(1-q*y))*(1-q*y)*(1-q*x) < ((1-x)/(1-q*x))*(1-q*x)*(1-q*y) := by
    rw [h1,h2]
    grind
  have hcross' : ((1-y)/(1-q*y))*((1-q*x)*(1-q*y)) < ((1-x)/(1-q*x))*((1-q*x)*(1-q*y)) := by grind
  exact Rat.lt_of_mul_lt_mul_right hcross' (Rat.le_of_lt (Rat.mul_pos hd he))

theorem R0_involutive (q x : Rat) (hq : 0 ≤ q) (hq1 : q < 1) (hx : In01 x) :
    R0 q (R0 q x) = x := by
  have hd := denom_pos q x hq hq1 hx
  have hr := R0_range q x hq hq1 hx
  have he := denom_pos q (R0 q x) hq hq1 hr
  have h1 : (R0 q x)*(1-q*x) = 1-x := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have h2 : (R0 q (R0 q x))*(1-q*(R0 q x)) = 1-R0 q x := Rat.div_mul_cancel (Rat.ne_of_gt he)
  have hh : (R0 q (R0 q x)-x)*(1-q*(R0 q x))=0 := by grind
  rcases Rat.mul_eq_zero.mp hh with h | h
  · grind
  · exact False.elim ((Rat.ne_of_gt he) h)

theorem diff_cross (q : Rat) (rs : List Rat) (hq : 0 < q) (hq1 : q < 1)
    (hr : ∀ r ∈ rs, In01 r) (hs : (scaled q rs).sum ≤ 1/3) (x : Rat) (hx : In01 x) :
    (R q rs x - R0 q x)*((1-q*x)*prodRoots (scaled q rs) 1) =
      ((1-q)*q^rs.length)*prodRoots (0::rs) x := by
  have hw := prod_one_pos (scaled q rs) (scaled_nonneg q rs (Rat.le_of_lt hq) hr) hs
  have hd := denom_pos q x (Rat.le_of_lt hq) hq1 hx
  have hG : pgf q rs x * prodRoots (scaled q rs) 1 = (1-q)*x*evalDesc (quotCoeffs (scaled q rs)) (q*x) := Rat.div_mul_cancel (Rat.ne_of_gt hw)
  have hR : R0 q x*(1-q*x) = 1-x := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hQ := quot_identity (scaled q rs) (q*x)
  calc
    _ = ((1-q*x)-R0 q x*(1-q*x))*prodRoots (scaled q rs) 1 - (1-q*x)*(pgf q rs x*prodRoots (scaled q rs) 1) := by unfold R; grind
    _ = (1-q)*x*(prodRoots (scaled q rs) 1 - (1-q*x)*evalDesc (quotCoeffs (scaled q rs)) (q*x)) := by rw [hG,hR]; grind
    _ = (1-q)*x*prodRoots (scaled q rs) (q*x) := by grind
    _ = _ := by rw [prod_scale, prodRoots]; grind

theorem cross_sign (a b c d : Rat) (hc : 0 < c) (hd : 0 < d) (h : a*c=b*d) :
    (0 < a ↔ 0 < b) ∧ (a = 0 ↔ b = 0) ∧ (a < 0 ↔ b < 0) := by
  have hcp : 0 ≤ c := Rat.le_of_lt hc
  have hdp : 0 ≤ d := Rat.le_of_lt hd
  constructor
  · calc
      0 < a ↔ 0 < a*c := (Rat.mul_pos_iff_of_pos_right hc).symm
      _ ↔ 0 < b*d := by rw [h]
      _ ↔ 0 < b := Rat.mul_pos_iff_of_pos_right hd
  constructor
  · constructor
    · intro ha
      rw [ha, Rat.zero_mul] at h
      rcases Rat.mul_eq_zero.mp h.symm with hb | hb
      · exact hb
      · exact False.elim ((Rat.ne_of_gt hd) hb)
    · intro hb
      rw [hb, Rat.zero_mul] at h
      rcases Rat.mul_eq_zero.mp h with ha | ha
      · exact ha
      · exact False.elim ((Rat.ne_of_gt hc) ha)
  · constructor
    · intro ha
      have hh := Rat.mul_lt_mul_of_pos_right ha hc
      rw [Rat.zero_mul, h] at hh
      exact Rat.lt_of_mul_lt_mul_right (by simpa [Rat.zero_mul] using hh : b*d < 0*d) hdp
    · intro hb
      have hh := Rat.mul_lt_mul_of_pos_right hb hd
      rw [Rat.zero_mul, ← h] at hh
      exact Rat.lt_of_mul_lt_mul_right (by simpa [Rat.zero_mul] using hh : a*c < 0*c) hcp

theorem diff_sign (q : Rat) (rs : List Rat) (hq : 0 < q) (hq1 : q < 1)
    (hr : ∀ r ∈ rs, In01 r) (hs : (scaled q rs).sum ≤ 1/3) (x : Rat) (hx : In01 x) :
    (R0 q x < R q rs x ↔ 0 < prodRoots (0::rs) x) ∧
    (R q rs x = R0 q x ↔ prodRoots (0::rs) x = 0) ∧
    (R q rs x < R0 q x ↔ prodRoots (0::rs) x < 0) := by
  have hw := prod_one_pos (scaled q rs) (scaled_nonneg q rs (Rat.le_of_lt hq) hr) hs
  have hd := denom_pos q x (Rat.le_of_lt hq) hq1 hx
  have hc := Rat.mul_pos hd hw
  have hp := Rat.mul_pos (show 0 < 1-q from by grind) (Rat.pow_pos (n := rs.length) hq)
  have hh0 := diff_cross q rs hq hq1 hr hs x hx
  have heq : (R q rs x - R0 q x)*((1-q*x)*prodRoots (scaled q rs) 1) = prodRoots (0::rs) x*((1-q)*q^rs.length) := by grind
  have hh := cross_sign (R q rs x-R0 q x) (prodRoots (0::rs) x) _ _ hc hp heq
  grind


theorem pow_mul (a b : Rat) (n : Nat) : (a*b)^n=a^n*b^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ, ih, Rat.pow_succ, Rat.pow_succ]; grind

def rescaleDesc (q : Rat) : List Rat → List Rat
  | [] => []
  | c::cs => c*q^cs.length :: rescaleDesc q cs

theorem rescale_length (q : Rat) (cs : List Rat) : (rescaleDesc q cs).length = cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [rescaleDesc, ih]

theorem eval_rescale (q : Rat) (cs : List Rat) (x : Rat) :
    evalDesc (rescaleDesc q cs) x = evalDesc cs (q*x) := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [rescaleDesc, evalDesc, rescale_length, ih, pow_mul]
    grind

theorem rescale_pos (q : Rat) (cs : List Rat) (hq : 0 < q) (hc : ∀ c ∈ cs, 0 < c) :
    ∀ c ∈ rescaleDesc q cs, 0 < c := by
  induction cs with
  | nil => simp [rescaleDesc]
  | cons c cs ih =>
    intro b hb
    simp only [rescaleDesc, List.mem_cons] at hb
    rcases hb with h | h
    · rw [h]; exact Rat.mul_pos (hc c (by simp)) (Rat.pow_pos hq)
    · exact ih (fun a ha => hc a (by simp [ha])) b h

theorem eval_map_scale (a : Rat) (cs : List Rat) (x : Rat) :
    evalDesc (cs.map (fun c => a*c)) x = a*evalDesc cs x := by
  induction cs with
  | nil => simp [evalDesc]
  | cons c cs ih =>
    simp only [List.map_cons, evalDesc, List.length_map, ih]
    grind

theorem eval_append_zero (cs : List Rat) (x : Rat) :
    evalDesc (cs++[0]) x = x*evalDesc cs x := by
  induction cs with
  | nil => simp [evalDesc, Rat.add_zero]
  | cons c cs ih =>
    simp only [List.cons_append, evalDesc, List.length_append, List.length_cons, List.length_nil, Nat.zero_add, ih]
    rw [Rat.pow_succ]
    grind

def pgfCoeffs (q : Rat) (rs : List Rat) : List Rat :=
    (rescaleDesc q (quotCoeffs (scaled q rs))).map (fun c => ((1-q)/prodRoots (scaled q rs) 1)*c)

theorem pgf_coefficient_certificate (q : Rat) (rs : List Rat) (hq : 0 < q) (hq1 : q < 1)
    (hr : ∀ r ∈ rs, In01 r) (hs : (scaled q rs).sum ≤ 1/3) (h1 : (1 : Rat) ∈ rs) :
    (pgfCoeffs q rs).length = rs.length ∧
    (∀ c ∈ pgfCoeffs q rs, 0 < c) ∧
    evalDesc (pgfCoeffs q rs ++ [0]) 1 = 1 ∧
    (∀ x, evalDesc (pgfCoeffs q rs ++ [0]) x = pgf q rs x) := by
  have hsc := scaled_nonneg q rs (Rat.le_of_lt hq) hr
  have hw := prod_one_pos (scaled q rs) hsc hs
  have hqpos := quot_positive (scaled q rs) hsc hs
  have hscale := rescale_pos q (quotCoeffs (scaled q rs)) hq hqpos
  have hfactor : 0 < (1-q)/prodRoots (scaled q rs) 1 := by
    rw [Rat.div_def]
    exact Rat.mul_pos (by grind) ((Rat.inv_pos).2 hw)
  have heval : ∀ x, evalDesc (pgfCoeffs q rs ++ [0]) x = pgf q rs x := by
    intro x
    rw [eval_append_zero]
    unfold pgfCoeffs pgf
    rw [eval_map_scale, eval_rescale, Rat.div_def, Rat.div_def]
    grind
  refine ⟨?_, ?_, ?_, heval⟩
  · simp [pgfCoeffs, rescale_length, quot_length, scaled]
  · intro c hc
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hc
    rw [← he]
    exact Rat.mul_pos hfactor (hscale b hb)
  · rw [heval, pgf_one q rs (Rat.le_of_lt hq) hr hs h1]

def Anti01 (R : Rat → Rat) : Prop := ∀ x y, In01 x → In01 y → x < y → R y < R x

def Maps01 (R : Rat → Rat) : Prop := ∀ x, In01 x → In01 (R x)

theorem prod_perm {rs ss : List Rat} (h : rs.Perm ss) (x : Rat) : prodRoots rs x=prodRoots ss x := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [prodRoots, ih]
  | swap a b rs => simp only [prodRoots]; grind
  | trans h1 h2 ih1 ih2 => exact Eq.trans ih1 ih2

theorem pair_neg (R S : Rat → Rat) (hanti : Anti01 R) (x a : Rat) (hx : In01 x) (ha : In01 a)
    (hne : x ≠ a) (he : R a = S a) : (x-a)*(R x-S a) < 0 := by
  by_cases h : x < a
  · have hh := hanti x a hx ha h
    have hp : 0 < -(x-a) := by grind
    have hq : 0 < R x-S a := by grind
    have hh := Rat.mul_pos hp hq
    grind
  · have hh : a < x := by grind
    have ht := hanti a x ha hx hh
    have hp : 0 < x-a := by grind
    have hq : 0 < -(R x-S a) := by grind
    have hm := Rat.mul_pos hp hq
    grind

theorem prod_pair_sign (rs : List Rat) (R S : Rat → Rat) (x : Rat) (hx : In01 x)
    (hanti : Anti01 R) (hroot : ∀ a ∈ rs, In01 a) (hag : ∀ a ∈ rs, R a=S a) (hne : x ∉ rs) :
    if rs.length%2=0 then 0 < prodRoots rs x*prodRoots (rs.map S) (R x)
    else prodRoots rs x*prodRoots (rs.map S) (R x) < 0 := by
  induction rs with
  | nil => simp [prodRoots]; decide
  | cons a rs ih =>
    have ha := hroot a (by simp)
    have he := hag a (by simp)
    have hxa : x≠a := by intro hh; apply hne; simp [hh]
    have hp := pair_neg R S hanti x a hx ha hxa he
    have ht := ih (fun b hb => hroot b (by simp [hb])) (fun b hb => hag b (by simp [hb])) (fun hb => hne (by simp [hb]))
    have heq : prodRoots (a::rs) x*prodRoots ((a::rs).map S) (R x) =
        ((x-a)*(R x-S a))*(prodRoots rs x*prodRoots (rs.map S) (R x)) := by
      simp only [prodRoots, List.map_cons]; grind
    rw [heq]
    simp only [List.length_cons]
    by_cases h : rs.length%2=0
    · have h' : (rs.length+1)%2≠0 := by omega
      rw [ite_eq_left h] at ht
      rw [ite_eq_right h']
      have hn : 0 < -((x-a)*(R x-S a)) := by grind
      have hm := Rat.mul_pos hn ht
      grind
    · have h' : (rs.length+1)%2=0 := by omega
      rw [ite_eq_right h] at ht
      rw [ite_eq_left h']
      have hn : 0 < -((x-a)*(R x-S a)) := by grind
      have hm : 0 < -(prodRoots rs x*prodRoots (rs.map S) (R x)) := by grind
      have hh := Rat.mul_pos hn hm
      grind

theorem fixed_set_of_sign (rs : List Rat) (R S : Rat → Rat)
    (hRmap : Maps01 R) (hSmap : Maps01 S) (hRanti : Anti01 R) (hSanti : Anti01 S)
    (hSinv : ∀ x, In01 x → S (S x)=x)
    (hroot : ∀ a ∈ rs, In01 a) (hperm : (rs.map S).Perm rs) (hodd : rs.length%2=1)
    (hsign : ∀ x, In01 x → (S x < R x ↔ 0 < prodRoots rs x) ∧
        (R x = S x ↔ prodRoots rs x=0) ∧ (R x < S x ↔ prodRoots rs x<0))
    (x : Rat) (hx : In01 x) : R (R x)=x ↔ x ∈ rs := by
  have hag : ∀ a ∈ rs, R a=S a := by
    intro a ha
    exact (hsign a (hroot a ha)).2.1.mpr ((prod_zero_iff rs a).2 ha)
  constructor
  · intro he
    apply Classical.byContradiction
    intro hn
    have hprod := prod_pair_sign rs R S x hx hRanti hroot hag hn
    rw [ite_eq_right (by omega : rs.length%2≠0), prod_perm hperm (R x)] at hprod
    have hz : prodRoots rs x ≠ 0 := fun h => hn ((prod_zero_iff rs x).1 h)
    have hsignx := hsign x hx
    have hsigny := hsign (R x) (hRmap x hx)
    by_cases hp : 0 < prodRoots rs x
    · have hny : prodRoots rs (R x) < 0 := (Rat.mul_neg_iff_of_pos_left hp).1 hprod
      have hx' := hsignx.1.mpr hp
      have hy' := hsigny.2.2.mpr hny
      have hh := hSanti (S x) (R x) (hSmap x hx) (hRmap x hx) hx'
      rw [hSinv x hx] at hh
      grind
    · have hnx : prodRoots rs x < 0 := by grind
      have hpy : 0 < prodRoots rs (R x) := by
        apply Classical.byContradiction
        intro hn0
        have h1 : 0 ≤ -prodRoots rs x := by grind
        have h2 : 0 ≤ -prodRoots rs (R x) := by grind
        have hm := Rat.mul_nonneg h1 h2
        grind
      have hx' := hsignx.2.2.mpr hnx
      have hy' := hsigny.1.mpr hpy
      have hh := hSanti (R x) (S x) (hRmap x hx) (hSmap x hx) hx'
      rw [hSinv x hx] at hh
      grind
  · intro hm
    have hsx : S x ∈ rs := hperm.mem_iff.mp (List.mem_map.mpr ⟨x,hm,rfl⟩)
    rw [hag x hm, hag (S x) hsx, hSinv x hx]

theorem exact_pgf_fixed_set (q : Rat) (rs : List Rat) (hq : 0 < q) (hq1 : q < 1)
    (hr : ∀ r ∈ rs, In01 r) (hs : (scaled q rs).sum ≤ 1/3) (h1 : (1 : Rat) ∈ rs)
    (hperm : ((0::rs).map (R0 q)).Perm (0::rs)) (hodd : (0::rs).length%2=1)
    (x : Rat) (hx : In01 x) : R q rs (R q rs x)=x ↔ x ∈ 0::rs := by
  have hne : rs ≠ [] := by intro he; simp [he] at h1
  have hroot : ∀ a ∈ 0::rs, In01 a := by
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · rw [h]; exact ⟨by decide,by decide⟩
    · exact hr a h
  have hm : Maps01 (R q rs) := by
    intro y hy
    have hp := pgf_range q rs hq hq1 hr hs h1 y hy
    unfold R In01 at *
    grind
  have ha : Anti01 (R q rs) := by
    intro a b ha hb hab
    have hh := pgf_strict q rs hq hq1 hr hs hne a b ha.1 hab
    unfold R
    grind
  exact fixed_set_of_sign (0::rs) (R q rs) (R0 q) hm
    (fun y hy => R0_range q y (Rat.le_of_lt hq) hq1 hy) ha
    (fun a b ha hb hab => R0_strict q a b (Rat.le_of_lt hq) hq1 ha hb hab)
    (fun y hy => R0_involutive q y (Rat.le_of_lt hq) hq1 hy)
    hroot hperm hodd (fun y hy => diff_sign q rs hq hq1 hr hs y hy) x hx


def supportN (L : Nat) : Nat := 2*L+2

def tiny (L : Nat) : Rat := 1/(6*(supportN L : Rat))
def smallS (L : Nat) : Rat := 1-tiny L
def smallQ (L : Nat) : Rat := 1-(smallS L)^2
def center (L : Nat) : Rat := 1/(1+smallS L)

theorem parameter_bounds (L : Nat) :
    0 < smallQ L ∧ smallQ L < 1 ∧ smallQ L*(supportN L : Rat) ≤ 1/3 ∧
      1/2 < center L ∧ center L < 1 := by
  have hn : (0 : Rat) < (supportN L : Rat) := Rat.natCast_pos.mpr (by unfold supportN; omega)
  have hn2 : (2 : Rat) ≤ (supportN L : Rat) := Rat.natCast_le_natCast.mpr (show 2 ≤ supportN L from by unfold supportN; omega)
  have hd : 0 < 6*(supportN L : Rat) := Rat.mul_pos (by decide) hn
  have ht : 0 < tiny L := by
    unfold tiny
    exact (Rat.lt_div_iff hd).2 (by grind)
  have ht1 : tiny L < 1 := by
    unfold tiny
    exact (Rat.div_lt_iff hd).2 (by grind)
  have htEq : tiny L*(6*(supportN L : Rat))=1 := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hs : 0 < smallS L := by unfold smallS; grind
  have hs1 : smallS L < 1 := by unfold smallS; grind
  have hsq : 0 < (smallS L)^2 := Rat.pow_pos hs
  have hsq1 : (smallS L)^2 < 1 := by
    have hh := Rat.mul_lt_mul_of_pos_right hs1 hs
    grind
  have hq : 0 < smallQ L := by unfold smallQ; grind
  have hq1 : smallQ L < 1 := by unfold smallQ; grind
  have hqeq : smallQ L=2*tiny L-(tiny L)^2 := by unfold smallQ smallS; grind
  have hnon := Rat.mul_nonneg (Rat.pow_nonneg (n := 2) (Rat.le_of_lt ht)) (Rat.le_of_lt hn)
  have hthird : 3*(2*tiny L*(supportN L : Rat))=1 := by grind
  have hthird' : 3*(1/3 : Rat)=1 := by grind
  have htProd : 2*tiny L*(supportN L : Rat)=1/3 := by grind
  have heq : smallQ L*(supportN L : Rat) = 1/3-(tiny L)^2*(supportN L : Rat) := by rw [hqeq]; grind
  have hqprod : smallQ L*(supportN L : Rat) ≤ 1/3 := by grind
  have hdc : 0 < 1+smallS L := by grind
  have hc : 1/2 < center L := by
    unfold center
    exact (Rat.lt_div_iff hdc).2 (by grind)
  have hc1 : center L < 1 := by
    unfold center
    exact (Rat.div_lt_iff hdc).2 (by grind)
  exact ⟨hq,hq1,hqprod,hc,hc1⟩

theorem baseline_zero (q : Rat) : R0 q 0=1 := by
  unfold R0
  simp [Rat.div_def]
  grind

theorem baseline_one (q : Rat) : R0 q 1=0 := by
  unfold R0
  rw [Rat.div_def]
  grind

theorem central_fixed (L : Nat) : R0 (smallQ L) (center L)=center L := by
  have hh := parameter_bounds L
  have hc : In01 (center L) := ⟨by grind, Rat.le_of_lt hh.2.2.2.2⟩
  have hs : 0 < smallS L := by
    have hn : (2 : Rat) ≤ (supportN L : Rat) := Rat.natCast_le_natCast.mpr (show 2 ≤ supportN L from by unfold supportN; omega)
    have hd : 0 < 6*(supportN L : Rat) := by grind
    have ht : tiny L < 1 := (Rat.div_lt_iff hd).2 (by grind)
    unfold smallS; grind
  have hd : 0 < 1+smallS L := by grind
  have hce : center L*(1+smallS L)=1 := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have he : 1-center L = center L*(1-smallQ L*center L) := by
    unfold smallQ
    have hh0 : center L*(1-smallS L)=2*center L-1 := by grind
    have hh1 : (center L*(1-smallS L))*(center L*(1+smallS L)) = 2*center L-1 := by rw [hce]; grind
    grind
  have hden := denom_pos (smallQ L) (center L) (Rat.le_of_lt hh.1) hh.2.1 hc
  have hrr : R0 (smallQ L) (center L)*(1-smallQ L*center L)=1-center L := Rat.div_mul_cancel (Rat.ne_of_gt hden)
  have hmul : (R0 (smallQ L) (center L)-center L)*(1-smallQ L*center L)=0 := by grind
  rcases Rat.mul_eq_zero.mp hmul with h | h
  · grind
  · exact False.elim ((Rat.ne_of_gt hden) h)

def leftPoint (L i : Nat) : Rat := ((i+1 : Nat) : Rat)/(2*((L+1 : Nat) : Rat))
def leftPoints (L : Nat) : List Rat := (List.range L).map (leftPoint L)
def rightPoints (L : Nat) : List Rat := (leftPoints L).map (R0 (smallQ L))
def explicitRoots (L : Nat) : List Rat := 1 :: center L :: (leftPoints L ++ rightPoints L)

theorem left_den_pos (L : Nat) : 0 < 2*((L+1 : Nat) : Rat) := by
  have h : (0 : Rat) < ((L+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
  grind

theorem left_bounds (L : Nat) (r : Rat) (hr : r ∈ leftPoints L) : 0 < r ∧ r < 1/2 := by
  obtain ⟨i,hi,he⟩ := List.mem_map.mp hr
  have hil : i<L := List.mem_range.mp hi
  have hp : (0 : Rat) < ((i+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
  have hlt : ((i+1 : Nat) : Rat) < ((L+1 : Nat) : Rat) := Rat.natCast_lt_natCast.mpr (by omega)
  rw [← he]
  unfold leftPoint
  constructor
  · exact (Rat.lt_div_iff (left_den_pos L)).2 (by grind)
  · exact (Rat.div_lt_iff (left_den_pos L)).2 (by grind)

theorem left_injective (L i j : Nat) (h : leftPoint L i = leftPoint L j) : i=j := by
  have h1 : leftPoint L i*(2*((L+1 : Nat) : Rat))=((i+1 : Nat) : Rat) := Rat.div_mul_cancel (Rat.ne_of_gt (left_den_pos L))
  have h2 : leftPoint L j*(2*((L+1 : Nat) : Rat))=((j+1 : Nat) : Rat) := Rat.div_mul_cancel (Rat.ne_of_gt (left_den_pos L))
  have he : ((i+1 : Nat) : Rat)=((j+1 : Nat) : Rat) := by grind
  have hn := Rat.natCast_inj.mp he
  omega

theorem right_bounds (L : Nat) (r : Rat) (hr : r ∈ rightPoints L) : center L < r ∧ r < 1 := by
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hr
  have hb := parameter_bounds L
  have hl := left_bounds L a ha
  have hc : In01 (center L) := ⟨by grind, Rat.le_of_lt hb.2.2.2.2⟩
  have hra : In01 a := ⟨Rat.le_of_lt hl.1,by grind⟩
  have hh := R0_strict (smallQ L) a (center L) (Rat.le_of_lt hb.1) hb.2.1 hra hc (by grind)
  have h1 := R0_strict (smallQ L) 0 a (Rat.le_of_lt hb.1) hb.2.1 ⟨by decide,by decide⟩ hra hl.1
  rw [central_fixed L] at hh
  rw [baseline_zero] at h1
  rw [← he]
  exact ⟨hh,h1⟩

theorem explicit_length (L : Nat) : (explicitRoots L).length=supportN L := by
  simp [explicitRoots, leftPoints, rightPoints, supportN]
  omega

theorem explicit_range (L : Nat) : ∀ a ∈ explicitRoots L, In01 a := by
  intro a ha
  have hb := parameter_bounds L
  simp only [explicitRoots, List.mem_cons, List.mem_append] at ha
  rcases ha with h | h | h | h
  · rw [h]; exact ⟨by decide,by decide⟩
  · rw [h]; exact ⟨by grind, Rat.le_of_lt hb.2.2.2.2⟩
  · have hh := left_bounds L a h; exact ⟨Rat.le_of_lt hh.1,by grind⟩
  · have hh := right_bounds L a h; exact ⟨by grind, Rat.le_of_lt hh.2⟩

theorem explicit_sum (L : Nat) : (scaled (smallQ L) (explicitRoots L)).sum ≤ 1/3 := by
  have h := parameter_bounds L
  have hh := scaled_sum_le (smallQ L) (explicitRoots L) (Rat.le_of_lt h.1) (explicit_range L)
  rw [explicit_length] at hh
  exact Rat.le_trans hh h.2.2.1

theorem nodup_map_on {α β : Type} (f : α → β) (rs : List α) (h : rs.Nodup)
    (hinj : ∀ a ∈ rs, ∀ b ∈ rs, f a=f b → a=b) : (rs.map f).Nodup := by
  induction rs with
  | nil => simp
  | cons a rs ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have heq := hinj b (by simp [hb]) a (by simp) he
      exact h.1 (by rwa [← heq])
    · exact ih h.2 (fun a ha b hb he => hinj a (by simp [ha]) b (by simp [hb]) he)

theorem explicit_nodup (L : Nat) : (0::explicitRoots L).Nodup := by
  have hb := parameter_bounds L
  have hl : (leftPoints L).Nodup := nodup_map_on (leftPoint L) (List.range L) List.nodup_range
      (fun a _ b _ he => left_injective L a b he)
  have hr : (rightPoints L).Nodup := by
    apply nodup_map_on (R0 (smallQ L)) (leftPoints L) hl
    intro a ha b hb0 he
    have h1 := left_bounds L a ha
    have h2 := left_bounds L b hb0
    have ha0 : In01 a := ⟨Rat.le_of_lt h1.1,by grind⟩
    have hb1 : In01 b := ⟨Rat.le_of_lt h2.1,by grind⟩
    have ha' := R0_involutive (smallQ L) a (Rat.le_of_lt hb.1) hb.2.1 ha0
    have hb' := R0_involutive (smallQ L) b (Rat.le_of_lt hb.1) hb.2.1 hb1
    grind
  have hboth : (leftPoints L ++ rightPoints L).Nodup := by
    rw [List.nodup_append]
    refine ⟨hl,hr,?_⟩
    intro a ha b hb0 he
    have h1 := left_bounds L a ha
    have h2 := right_bounds L b hb0
    grind
  have hc : (center L :: (leftPoints L ++ rightPoints L)).Nodup := by
    rw [List.nodup_cons]
    refine ⟨?_,hboth⟩
    intro hm
    rcases List.mem_append.mp hm with hm | hm
    · have h := left_bounds L (center L) hm; grind
    · have h := right_bounds L (center L) hm; grind
  have hone : (explicitRoots L).Nodup := by
    unfold explicitRoots
    rw [List.nodup_cons]
    refine ⟨?_,hc⟩
    intro hm
    simp only [List.mem_cons, List.mem_append] at hm
    rcases hm with he | hm | hm
    · grind
    · have h := left_bounds L 1 hm; grind
    · have h := right_bounds L 1 hm; grind
  rw [List.nodup_cons]
  refine ⟨?_,hone⟩
  intro hm
  simp only [explicitRoots, List.mem_cons, List.mem_append] at hm
  rcases hm with he | he | hm | hm
  · grind
  · grind
  · have h := left_bounds L 0 hm; grind
  · have h := right_bounds L 0 hm; grind

theorem explicit_perm (L : Nat) : ((0::explicitRoots L).map (R0 (smallQ L))).Perm (0::explicitRoots L) := by
  have hb := parameter_bounds L
  have hmap : (rightPoints L).map (R0 (smallQ L))=leftPoints L := by
    unfold rightPoints
    rw [List.map_map]
    calc
      _ = (leftPoints L).map id := by
        apply List.map_congr_left
        intro a ha
        have hh := left_bounds L a ha
        exact R0_involutive (smallQ L) a (Rat.le_of_lt hb.1) hb.2.1 ⟨Rat.le_of_lt hh.1,by grind⟩
      _ = _ := List.map_id _
  simp only [explicitRoots, List.map_cons, List.map_append, baseline_zero, baseline_one, central_fixed L]
  change (1::0::center L::(rightPoints L++(rightPoints L).map (R0 (smallQ L)))).Perm
      (0::1::center L::(leftPoints L++rightPoints L))
  rw [hmap]
  exact (List.Perm.swap 0 1 (center L::(rightPoints L++leftPoints L))).trans
    (List.Perm.cons 0 (List.Perm.cons 1 (List.Perm.cons (center L) List.perm_append_comm)))

theorem every_odd_count (L : Nat) :
    ∃ (cs roots : List Rat), cs.length=2*L+2 ∧ (∀ c ∈ cs, 0<c) ∧
      evalDesc (cs++[0]) 1=1 ∧ roots.length=2*L+3 ∧ roots.Nodup ∧
      (∀ a ∈ roots, In01 a) ∧
      (∀ x, In01 x → (1-evalDesc (cs++[0]) (1-evalDesc (cs++[0]) x)=x ↔ x∈roots)) := by
  have hb := parameter_bounds L
  have h1 : (1 : Rat)∈explicitRoots L := by simp [explicitRoots]
  have hh := pgf_coefficient_certificate (smallQ L) (explicitRoots L) hb.1 hb.2.1
      (explicit_range L) (explicit_sum L) h1
  have hodd : (0::explicitRoots L).length%2=1 := by
    simp only [List.length_cons, explicit_length, supportN]
    omega
  have hroot : ∀ a∈0::explicitRoots L, In01 a := by
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · rw [h]; exact ⟨by decide,by decide⟩
    · exact explicit_range L a h
  refine ⟨pgfCoeffs (smallQ L) (explicitRoots L),0::explicitRoots L,?_,hh.2.1,hh.2.2.1,?_,explicit_nodup L,hroot,?_⟩
  · rw [hh.1,explicit_length]; rfl
  · simp [explicit_length,supportN]
  · intro x hx
    rw [hh.2.2.2,hh.2.2.2]
    exact exact_pgf_fixed_set (smallQ L) (explicitRoots L) hb.1 hb.2.1
      (explicit_range L) (explicit_sum L) h1 (explicit_perm L) hodd x hx

#print axioms esym_le_sum_pow
#print axioms partial_lower
#print axioms eval_rootCoeffs
#print axioms quot_identity
#print axioms quot_positive
#print axioms quot_length
#print axioms pgf_one
#print axioms pgf_strict
#print axioms pgf_range
#print axioms R0_strict
#print axioms R0_involutive
#print axioms diff_sign
#print axioms pgf_coefficient_certificate
#print axioms prod_pair_sign
#print axioms fixed_set_of_sign
#print axioms exact_pgf_fixed_set
#print axioms parameter_bounds
#print axioms explicit_nodup
#print axioms explicit_perm
#print axioms every_odd_count
end MinimaxExact58
