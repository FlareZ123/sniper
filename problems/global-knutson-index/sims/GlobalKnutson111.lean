import Std

namespace GlobalKnutson111

abbrev Vec := Nat → Int
abbrev Term := Nat × Nat

def basis (j : Nat) (a : Int) : Vec := fun i => if i = j then a else 0

def column (t : Term) : Vec := basis t.1 t.2

def plus (v w : Vec) : Vec := fun i => v i + w i

def scale (c : Int) (v : Vec) : Vec := fun i => c * v i

inductive Span (ts : List Term) : Vec → Prop
  | zero : Span ts (fun _ => 0)
  | gen (t : Term) : t ∈ ts → Span ts (column t)
  | add {v w : Vec} : Span ts v → Span ts w → Span ts (plus v w)
  | smul (c : Int) {v : Vec} : Span ts v → Span ts (scale c v)

def free (t : Term) : Nat := if t.1 = 0 then t.2 else 0

def gcds : List Nat → Nat
  | [] => 0
  | a :: as => Nat.gcd a (gcds as)

def freeGcd (ts : List Term) := gcds (ts.map free)

theorem gcds_dvd_of_mem (ns : List Nat) (a : Nat) (h : a ∈ ns) : gcds ns ∣ a := by
  induction ns with
  | nil => simp at h
  | cons n ns ih =>
    rcases List.mem_cons.mp h with heq | hm
    · subst a
      exact Nat.gcd_dvd_left _ _
    · exact Nat.dvd_trans (Nat.gcd_dvd_right _ _) (ih hm)

theorem cast_dvd {a b : Nat} (h : a ∣ b) : (a : Int) ∣ (b : Int) := by
  exact Int.ofNat_dvd.mpr h

theorem span_lower {ts : List Term} {v : Vec} (hv : Span ts v) : (freeGcd ts : Int) ∣ v 0 := by
  induction hv with
  | zero => simp
  | gen t ht =>
    have h : free t ∈ ts.map free := List.mem_map.mpr ⟨t, ht, rfl⟩
    have hd := cast_dvd (gcds_dvd_of_mem (ts.map free) (free t) h)
    by_cases hz : t.1 = 0
    · simpa [freeGcd, column, basis, free, hz, eq_comm] using hd
    · simp [freeGcd, column, basis, hz, eq_comm]
  | add _ _ h1 h2 => exact Int.dvd_add h1 h2
  | smul c _ ih =>
    exact Int.dvd_trans ih (Int.dvd_mul_left _ _)

theorem span_mono {ts us : List Term} {v : Vec} (h : ∀ t, t ∈ ts → t ∈ us) (hv : Span ts v) : Span us v := by
  induction hv with
  | zero => exact Span.zero
  | gen t ht => exact Span.gen t (h t ht)
  | add _ _ h1 h2 => exact Span.add h1 h2
  | smul c _ ih => exact Span.smul c ih

theorem span_free_gen {ts : List Term} {t : Term} (ht : t ∈ ts) : Span ts (basis 0 (free t)) := by
  by_cases h : t.1 = 0
  · simpa [column, free, h] using Span.gen t ht
  · have hz : basis 0 0 = (fun _ => 0) := by
      funext i; simp [basis]
    rw [free, ite_eq_right h, Int.natCast_zero, hz]
    exact Span.zero

theorem span_gcd_pair (ts : List Term) (a b : Nat)
    (ha : Span ts (basis 0 a)) (hb : Span ts (basis 0 b)) : Span ts (basis 0 (Nat.gcd a b)) := by
  by_cases h : a = 0
  · subst a
    simpa using hb
  · have hm : b % a < a := Nat.mod_lt _ (Nat.pos_of_ne_zero h)
    have he : basis 0 (Int.ofNat (b % a)) = plus (basis 0 b) (scale (-Int.ofNat (b / a)) (basis 0 a)) := by
      funext i
      by_cases hi : i = 0
      · have hx : (b % a : Nat) + a * (b / a) = b := Nat.mod_add_div b a
        have hx' := congrArg (fun n : Nat => (n : Int)) hx
        simp only [Int.natCast_add, Int.natCast_mul] at hx'
        simp only [basis, plus, scale, hi, ite_true, Int.neg_mul]
        change (↑(b % a) : Int) = (↑b : Int) + -(↑(b / a) * ↑a)
        rw [Int.mul_comm (↑(b / a) : Int) (↑a : Int)]
        omega
      · simp [basis, plus, scale, hi]
    have hmod : Span ts (basis 0 (Int.ofNat (b % a))) := he ▸ Span.add hb (Span.smul (-Int.ofNat (b / a)) ha)
    rw [Nat.gcd_rec]
    exact span_gcd_pair ts (b % a) a hmod ha
termination_by a

theorem span_gcds_aux (ts : List Term) (ns : List Nat)
    (h : ∀ a, a ∈ ns → Span ts (basis 0 a)) : Span ts (basis 0 (gcds ns)) := by
  induction ns with
  | nil =>
    have hz : basis 0 0 = (fun _ => 0) := by
      funext i; simp [basis]
    rw [gcds, Int.natCast_zero, hz]
    exact Span.zero
  | cons a as ih =>
    apply span_gcd_pair
    · exact h a (by simp)
    · exact ih (fun n hn => h n (by simp [hn]))

theorem span_gcd (ts : List Term) : Span ts (basis 0 (freeGcd ts)) := by
  apply span_gcds_aux
  intro a ha
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp ha
  exact span_free_gen ht

/-- Exact ordinary multiplier lattice for a multiplication row with one orbit
    type per input orbit, as occurs for a normal subgroup. No restriction to
    single-row witnesses is made. -/
theorem exact_normal_row (ts : List Term) (n : Int) :
    Span ts (basis 0 n) ↔ (freeGcd ts : Int) ∣ n := by
  constructor
  · intro h
    simpa [basis] using span_lower h
  · rintro ⟨k, rfl⟩
    have h := Span.smul k (span_gcd ts)
    have he : basis 0 ((freeGcd ts : Int) * k) = scale k (basis 0 (freeGcd ts)) := by
      funext i
      by_cases hi : i = 0 <;> simp [basis, scale, hi, Int.mul_comm]
    rw [he]
    exact h

/-- Sum of dimension-profile constraints over an arbitrary flag. -/
theorem sum_profile_bound (v w k : List Nat) (hw : v.length = w.length) (hk : v.length = k.length)
    (h : ∀ i : Fin v.length, w[i.val]'(by omega) + k[i.val]'(by omega) ≤ v[i.val]) :
    w.sum + k.sum ≤ v.sum := by
  induction v generalizing w k with
  | nil =>
    simp at hw hk
    simp [List.eq_nil_of_length_eq_zero hw.symm, List.eq_nil_of_length_eq_zero hk.symm]
  | cons a as ih =>
    cases w with
    | nil => simp at hw
    | cons b bs =>
      cases k with
      | nil => simp at hk
      | cons c cs =>
        have h0 := h ⟨0, by simp⟩
        simp at h0
        have hrest := ih bs cs (by simpa using hw) (by simpa using hk) (by
          intro i
          have hh := h ⟨i.val + 1, by simp⟩
          simpa using hh)
        simp
        omega

/-- The upper profile bound is attained by a flag-compatible complement. -/
theorem sum_profile_exact (v w k : List Nat) (hw : v.length = w.length) (hk : v.length = k.length)
    (h : ∀ i : Fin v.length, w[i.val]'(by omega) + k[i.val]'(by omega) = v[i.val]) :
    w.sum + k.sum = v.sum := by
  induction v generalizing w k with
  | nil =>
    simp at hw hk
    simp [List.eq_nil_of_length_eq_zero hw.symm, List.eq_nil_of_length_eq_zero hk.symm]
  | cons a as ih =>
    cases w with
    | nil => simp at hw
    | cons b bs =>
      cases k with
      | nil => simp at hk
      | cons c cs =>
        have h0 := h ⟨0, by simp⟩
        simp at h0
        have hrest := ih bs cs (by simpa using hw) (by simpa using hk) (by
          intro i
          have hh := h ⟨i.val + 1, by simp⟩
          simpa using hh)
        simp
        omega

/-- If a subgroup has log-order h, its socle profile w has first term at
    most h. Together with containment of all deeper socle terms this bounds
    every abelian p-group row exponent by log(|G|/|G[p]|). -/
theorem table_exponent_bound (_v0 w0 h : Nat) (vs ws : List Nat)
    (hlen : vs.length = ws.length) (hh : w0 ≤ h)
    (hle : ∀ i : Fin vs.length, ws[i.val]'(by omega) ≤ vs[i.val]) :
    (w0 :: ws).sum - h ≤ vs.sum := by
  have hsum : ws.sum ≤ vs.sum := by
    induction vs generalizing ws with
    | nil =>
      simp at hlen
      simp [List.eq_nil_of_length_eq_zero hlen.symm]
    | cons a as ih =>
      cases ws with
      | nil => simp at hlen
      | cons b bs =>
        have h0 := hle ⟨0, by simp⟩
        simp at h0
        have hrest := ih bs (by simpa using hlen) (by
          intro i
          have hx := hle ⟨i.val + 1, by simp⟩
          simpa using hx)
        simp
        omega
  simp
  omega

/-- A nonempty set of p-power multipliers has gcd equal to its smallest
    exponent power; primality is not needed for this elementary identity. -/
theorem gcd_power_of_min (p e : Nat) (es : List Nat) (hm : e ∈ es)
    (hmin : ∀ d ∈ es, e ≤ d) : gcds (es.map (fun d => p ^ d)) = p ^ e := by
  have h1 : gcds (es.map (fun d => p ^ d)) ∣ p ^ e :=
    gcds_dvd_of_mem _ _ (List.mem_map.mpr ⟨e, hm, rfl⟩)
  have h2 : p ^ e ∣ gcds (es.map (fun d => p ^ d)) := by
    clear hm h1
    induction es with
    | nil => simp [gcds]
    | cons a as ih =>
      simp only [List.map_cons, gcds]
      apply Nat.dvd_gcd
      · exact Nat.pow_dvd_pow p (hmin a (by simp))
      · exact ih (fun d hd => hmin d (by simp [hd]))
  exact Nat.dvd_antisymm h1 h2

section SignedClasses

variable {A : Type} [DecidableEq A]

def Good (neg : A → A) (ys : List A) : Prop :=
  ys.Nodup ∧ ∀ a ∈ ys, ∀ b ∈ ys, a = neg b → a = b

def expanded (neg : A → A) (z : A) (ys : List A) : List A :=
  ys ++ (ys.erase z).map neg

theorem expanded_nodup (neg : A → A) (z : A)
    (inv : ∀ a, neg (neg a) = a) (fixed : ∀ a, neg a = a ↔ a = z)
    (ys : List A) (hg : Good neg ys) : (expanded neg z ys).Nodup := by
  have hinj : ∀ a b, neg a = neg b → a = b := by
    intro a b h
    have hh := congrArg neg h
    simpa [inv] using hh
  apply List.nodup_append.mpr
  refine ⟨hg.1, ?_, ?_⟩
  · rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    exact (List.Nodup.erase z hg.1).imp (fun hn he => hn (hinj _ _ he))
  · intro a ha b hb he
    obtain ⟨c, hc, hc'⟩ := List.mem_map.mp hb
    have hcne := hg.1.mem_erase_iff.mp hc
    have heq : a = neg c := he.trans hc'.symm
    have hsame := hg.2 a ha c hcne.2 heq
    have hfix : neg c = c := heq.symm.trans hsame
    exact hcne.1 ((fixed c).mp hfix)

theorem signed_capacity_bound (neg : A → A) (z : A)
    (inv : ∀ a, neg (neg a) = a) (fixed : ∀ a, neg a = a ↔ a = z)
    (xs ys : List A) (complete : ∀ a, a ∈ xs) (hg : Good neg ys) :
    2 * ys.length ≤ xs.length + 1 := by
  have hh := expanded_nodup neg z inv fixed ys hg
  have hlen := hh.length_le_of_subset (fun {a} _ => complete a)
  simp only [expanded, List.length_append, List.length_map] at hlen
  by_cases hz : z ∈ ys
  · rw [List.length_erase_of_mem hz] at hlen
    omega
  · rw [List.erase_of_not_mem hz] at hlen
    omega

def selectReps (neg : A → A) (rank : A → Nat) (xs : List A) : List A :=
  xs.filter (fun a => decide (rank a ≤ rank (neg a)))

omit [DecidableEq A] in
theorem selectReps_good (neg : A → A) (rank : A → Nat)
    (inv : ∀ a, neg (neg a) = a) (inj : ∀ a b, rank a = rank b → a = b)
    (xs : List A) (hn : xs.Nodup) : Good neg (selectReps neg rank xs) := by
  refine ⟨List.Pairwise.filter _ hn, ?_⟩
  intro a ha b hb he
  have h1 : rank a ≤ rank (neg a) := of_decide_eq_true (List.mem_filter.mp ha).2
  have h2 : rank b ≤ rank (neg b) := of_decide_eq_true (List.mem_filter.mp hb).2
  subst a
  rw [inv] at h1
  exact inj _ _ (Nat.le_antisymm h1 h2)

theorem selectReps_exact (neg : A → A) (z : A) (rank : A → Nat)
    (inv : ∀ a, neg (neg a) = a) (fixed : ∀ a, neg a = a ↔ a = z)
    (inj : ∀ a b, rank a = rank b → a = b)
    (xs : List A) (hn : xs.Nodup) (complete : ∀ a, a ∈ xs) :
    2 * (selectReps neg rank xs).length = xs.length + 1 := by
  let rs := selectReps neg rank xs
  have hgood : Good neg rs := selectReps_good neg rank inv inj xs hn
  have hex : (expanded neg z rs).Nodup := expanded_nodup neg z inv fixed rs hgood
  have hsub : xs ⊆ expanded neg z rs := by
    intro a _
    by_cases h : rank a ≤ rank (neg a)
    · have ha : a ∈ rs := List.mem_filter.mpr ⟨complete a, decide_eq_true h⟩
      exact List.mem_append_left _ ha
    · have ha : neg a ∈ rs := List.mem_filter.mpr ⟨complete (neg a), decide_eq_true (by rw [inv]; omega)⟩
      have hnz : neg a ≠ z := by
        intro hh
        have hf : neg z = z := (fixed z).mpr rfl
        have hz : a = z := by
          calc
            a = neg (neg a) := (inv a).symm
            _ = neg z := congrArg neg hh
            _ = z := hf
        subst a
        exact h (by rw [hf]; exact Nat.le_refl _)
      have hb : neg a ∈ rs.erase z := (hgood.1.mem_erase_iff).mpr ⟨hnz, ha⟩
      exact List.mem_append_right _ (List.mem_map.mpr ⟨neg a, hb, inv a⟩)
  have hz : z ∈ rs := List.mem_filter.mpr ⟨complete z, decide_eq_true (by rw [(fixed z).mpr rfl]; exact Nat.le_refl _)⟩
  have heq : (expanded neg z rs).length = xs.length :=
    Nat.le_antisymm (hex.length_le_of_subset (fun {a} _ => complete a)) (hn.length_le_of_subset hsub)
  simp only [expanded, List.length_append, List.length_map] at heq
  rw [List.length_erase_of_mem hz] at heq
  have hpos : 0 < rs.length := List.length_pos_of_mem hz
  change 2 * rs.length = xs.length + 1
  omega

/-- Exact number of available classes modulo a fixed-point-free involution
    except for zero. Applied to v ↦ -v on an odd-characteristic vector
    space, this gives the precise signed-pair avoidance capacity. -/
theorem signed_capacity_exact (neg : A → A) (z : A) (rank : A → Nat)
    (inv : ∀ a, neg (neg a) = a) (fixed : ∀ a, neg a = a ↔ a = z)
    (inj : ∀ a b, rank a = rank b → a = b)
    (xs : List A) (hn : xs.Nodup) (complete : ∀ a, a ∈ xs) :
    (∃ ys : List A, Good neg ys ∧ 2 * ys.length = xs.length + 1) ∧
      (∀ ys : List A, Good neg ys → 2 * ys.length ≤ xs.length + 1) := by
  exact ⟨⟨selectReps neg rank xs, selectReps_good neg rank inv inj xs hn,
    selectReps_exact neg z rank inv fixed inj xs hn complete⟩,
    fun ys hg => signed_capacity_bound neg z inv fixed xs ys complete hg⟩

end SignedClasses

/-- Extended Euclid in integer coordinates, with arbitrary natural inputs. -/
theorem bezout_nat (a b : Nat) : ∃ c d : Int, c * (a : Int) + d * (b : Int) = (Nat.gcd a b : Int) := by
  by_cases h : a = 0
  · subst a
    exact ⟨0, 1, by simp⟩
  · obtain ⟨c, d, he⟩ := bezout_nat (b % a) a
    refine ⟨d - c * (b / a : Nat), c, ?_⟩
    rw [Nat.gcd_rec, ← he]
    have hx := congrArg (fun n : Nat => (n : Int)) (Nat.mod_add_div b a)
    simp only [Int.natCast_add, Int.natCast_mul] at hx
    have heq : ((b % a : Nat) : Int) = (b : Int) - (a : Int) * ((b / a : Nat) : Int) := by omega
    rw [heq, Int.sub_mul, Int.mul_sub]
    rw [Int.mul_assoc, Int.mul_comm ((b / a : Nat) : Int) (a : Int)]
    omega
termination_by a
decreasing_by exact Nat.mod_lt _ (Nat.pos_of_ne_zero h)

/-- A mixed free/fixed column, the unit column, and one pure p-power
    column give an exact ordinary inverse when the mixed free count is
    prime to p. The three coefficients may be arbitrary signed integers. -/
theorem ordinary_gap_witness (p e a b : Nat) (hc : Nat.Coprime p a) :
    ∃ u v w : Int,
      u * (a : Int) + w * ((p^e : Nat) : Int) = 1 ∧
      u * (b : Int) + v = 0 := by
  obtain ⟨u, w, h⟩ := bezout_nat a (p^e)
  have hcop := hc.symm.pow_right e
  refine ⟨u, -(u * (b : Int)), w, ?_, by omega⟩
  simpa [Nat.Coprime] using h.trans (congrArg (fun n : Nat => (n : Int)) hcop)

/-- The two pure witnesses of the signed-pair semidirect construction have
    gcd precisely p^e if their exponents are e ≤ f and the other factor is
    coprime to p. -/
theorem subindex_gap_exact (p e f a : Nat) (hef : e ≤ f) (hc : Nat.Coprime p a) :
    Nat.gcd (p^f) (p^e * a) = p^e := by
  have hp : p^f = p^e * p^(f-e) := by
    rw [← Nat.pow_add, Nat.add_sub_of_le hef]
  rw [hp, Nat.gcd_mul_left]
  have hcop := hc.pow_left (f-e)
  change Nat.gcd (p^(f-e)) a = 1 at hcop
  rw [hcop, Nat.mul_one]

#print axioms bezout_nat
#print axioms ordinary_gap_witness
#print axioms subindex_gap_exact
#print axioms signed_capacity_exact
#print axioms exact_normal_row
#print axioms sum_profile_bound
#print axioms sum_profile_exact
#print axioms table_exponent_bound
#print axioms gcd_power_of_min

end GlobalKnutson111
