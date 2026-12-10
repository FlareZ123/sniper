import Std

set_option warningAsError true
set_option maxHeartbeats 800000

namespace TightFamilyIntegrality52

attribute [local simp] Rat.zero_add Rat.add_zero Rat.floor_intCast

abbrev Vec (ι : Type) := ι → Rat

structure Form (ι : Type) where
  ev : Vec ι → Rat
  add : ∀ x y, ev (fun i => x i + y i) = ev x + ev y
  smul : ∀ c x, ev (fun i => c * x i) = c * ev x

def coord (i : ι) : Form ι := ⟨fun x => x i, fun _ _ => rfl, fun _ _ => rfl⟩

def diffForm (f g : Form ι) (c : Rat) : Form ι where
  ev := fun x => f.ev x - c * g.ev x
  add := by
    intro x y
    rw [f.add, g.add, Rat.mul_add]
    grind
  smul := by
    intro a x
    rw [f.smul, g.smul]
    grind

def combo : List (Form ι) → List Rat → Vec ι → Rat
  | f :: fs, c :: cs, x => c * f.ev x + combo fs cs x
  | _, _, _ => 0

/-- A functional vanishing on the joint kernel of finitely many functionals
    belongs to their span. Proof by eliminating one functional at a time;
    no rank, determinant, or choice of a matrix inverse is assumed. -/
theorem span_of_kernel (fs : List (Form ι)) (t : Form ι)
    (h : ∀ x, (∀ f ∈ fs, f.ev x = 0) → t.ev x = 0) :
    ∃ cs : List Rat, cs.length = fs.length ∧ ∀ x, t.ev x = combo fs cs x := by
  induction fs generalizing t with
  | nil =>
    refine ⟨[], rfl, ?_⟩
    intro x
    exact h x (by simp)
  | cons f fs ih =>
    classical
    by_cases hz : ∀ x, (∀ g ∈ fs, g.ev x = 0) → f.ev x = 0
    · have ht : ∀ x, (∀ g ∈ fs, g.ev x = 0) → t.ev x = 0 := by
        intro x hx
        apply h x
        intro g hg
        rcases List.mem_cons.mp hg with rfl | hg
        · exact hz x hx
        · exact hx g hg
      obtain ⟨cs, hc, he⟩ := ih t ht
      refine ⟨0 :: cs, by simp [hc], ?_⟩
      intro x
      simp [combo, he]
    · have hx : ∃ x, (∀ g ∈ fs, g.ev x = 0) ∧ f.ev x ≠ 0 := by
        by_cases hex : ∃ x, (∀ g ∈ fs, g.ev x = 0) ∧ f.ev x ≠ 0
        · exact hex
        · exfalso
          apply hz
          intro x hx
          by_cases he : f.ev x = 0
          · exact he
          · exact False.elim (hex ⟨x, hx, he⟩)
      obtain ⟨x0, hx0, hf0⟩ := hx
      let c := t.ev x0 / f.ev x0
      have hc0 : c * f.ev x0 = t.ev x0 := Rat.div_mul_cancel hf0
      have hd : ∀ x, (∀ g ∈ fs, g.ev x = 0) → (diffForm t f c).ev x = 0 := by
        intro x hx
        let d := f.ev x / f.ev x0
        have hd0 : d * f.ev x0 = f.ev x := Rat.div_mul_cancel hf0
        let y : Vec ι := fun i => x i + (-d) * x0 i
        have hfy : f.ev y = 0 := by
          change f.ev (fun i => x i + (-d) * x0 i) = 0
          rw [f.add, f.smul, Rat.neg_mul, hd0]
          grind
        have hgy : ∀ g ∈ fs, g.ev y = 0 := by
          intro g hg
          change g.ev (fun i => x i + (-d) * x0 i) = 0
          rw [g.add, g.smul, hx g hg, hx0 g hg]
          simp
        have hty := h y (fun g hg => by
          rcases List.mem_cons.mp hg with rfl | hg
          · exact hfy
          · exact hgy g hg)
        change t.ev (fun i => x i + (-d) * x0 i) = 0 at hty
        rw [t.add, t.smul, Rat.neg_mul] at hty
        have htd : t.ev x = d * t.ev x0 := by grind
        change t.ev x - c * f.ev x = 0
        calc
          t.ev x - c * f.ev x = d * t.ev x0 - c * f.ev x := by rw [htd]
          _ = d * (c * f.ev x0) - c * (d * f.ev x0) := by rw [hc0, hd0]
          _ = 0 := by grind
      obtain ⟨cs, hcs, he⟩ := ih (diffForm t f c) hd
      refine ⟨c :: cs, by simp [hcs], ?_⟩
      intro x
      have h := he x
      change t.ev x - c * f.ev x = combo fs cs x at h
      change t.ev x = c * f.ev x + combo fs cs x
      grind

-- Finite sums over a given index list; no finite-type infrastructure required.
def sumOn (es : List ι) (x : Vec ι) : Rat := (es.map x).sum

theorem sumOn_zero (es : List ι) : sumOn es (fun _ => 0) = 0 := by
  induction es with
  | nil => rfl
  | cons i es ih => simp [sumOn] at ih ⊢; exact ih

theorem sumOn_add (es : List ι) (x y : Vec ι) :
    sumOn es (fun i => x i + y i) = sumOn es x + sumOn es y := by
  induction es with
  | nil => simp [sumOn]
  | cons i es ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    grind

theorem sumOn_smul (es : List ι) (c : Rat) (x : Vec ι) :
    sumOn es (fun i => c * x i) = c * sumOn es x := by
  induction es with
  | nil => simp [sumOn]
  | cons i es ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, Rat.mul_add]

theorem sumOn_congr (es : List ι) (x y : Vec ι) (h : ∀ i ∈ es, x i = y i) :
    sumOn es x = sumOn es y := by
  induction es with
  | nil => rfl
  | cons i es ih =>
    simp only [sumOn, List.map_cons, List.sum_cons]
    rw [h i (by simp)]
    have he := ih (fun j hj => h j (by simp [hj]))
    exact congrArg (fun z => y i + z) he

abbrev SetB (ι : Type) := ι → Bool

def meet (a b : SetB ι) : SetB ι := fun i => a i && b i

def restrict (a : SetB ι) (x : Vec ι) : Vec ι := fun i => if a i then x i else 0

def mass (es : List ι) (x : Vec ι) (a : SetB ι) : Rat := sumOn es (restrict a x)

def Integral (x : Rat) : Prop := ∃ z : Int, x = (z : Rat)

theorem integral_zero : Integral 0 := ⟨0, rfl⟩

theorem integral_add {x y : Rat} (hx : Integral x) (hy : Integral y) : Integral (x+y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  exact ⟨a+b, (Rat.intCast_add a b).symm⟩

theorem integral_smul (c : Int) {x : Rat} (hx : Integral x) : Integral ((c : Rat)*x) := by
  obtain ⟨a, rfl⟩ := hx
  exact ⟨c*a, (Rat.intCast_mul c a).symm⟩

def setForm (es : List ι) (a : SetB ι) : Form ι where
  ev := fun x => mass es x a
  add := by
    intro x y
    unfold mass
    rw [← sumOn_add]
    apply sumOn_congr
    intro i _
    unfold restrict
    cases a i <;> simp
  smul := by
    intro c x
    unfold mass
    rw [← sumOn_smul]
    apply sumOn_congr
    intro i _
    unfold restrict
    cases a i <;> simp

-- Finitary intersection closure. None is the empty intersection (all indices).
def InterClosed (as : List (SetB ι)) : Prop := ∀ a ∈ as, ∀ b ∈ as, meet a b ∈ as

def profile (as : List (SetB ι)) (i : ι) : List Bool := as.map (fun a => a i)

def zeros (as : List (SetB ι)) : List Bool := as.map (fun _ => false)

def allInterMass (es : List ι) (x : Vec ι) (as : List (SetB ι)) : Prop :=
  ∀ sub : List (SetB ι), (∀ a ∈ sub, a ∈ as) → sub ≠ [] →
    Integral (mass es x (fun i => sub.all (fun a => a i)))

theorem interFold_mem (as : List (SetB ι)) (h : InterClosed as)
    (sub : List (SetB ι)) (hs : ∀ a ∈ sub, a ∈ as) (hne : sub ≠ []) :
    (fun i => sub.all (fun a => a i)) ∈ as := by
  induction sub with
  | nil => contradiction
  | cons a rest ih =>
    cases rest with
    | nil =>
      have he : (fun i => (a :: []).all (fun b => b i)) = a := by
        funext i
        simp
      rw [he]
      exact hs a (by simp)
    | cons b rest =>
      have hr := ih (fun c hc => hs c (by simp [hc])) (by simp)
      have hm := h a (hs a (by simp)) (fun i => (b :: rest).all (fun c => c i)) hr
      exact hm

theorem interMass_of_closed (es : List ι) (x : Vec ι) (as : List (SetB ι))
    (hc : InterClosed as) (hm : ∀ a ∈ as, Integral (mass es x a)) : allInterMass es x as := by
  intro sub hs hne
  exact hm _ (interFold_mem as hc sub hs hne)

/-- Any integer-valued function of a finite membership profile, vanishing on
    the all-false profile, has integer weighted sum if all nonempty
    intersections of the sets have integer mass. This is Boolean
    inclusion-exclusion in a form that does not enumerate 2^k atoms. -/
theorem profile_integral (es : List ι) (as : List (SetB ι)) (x : Vec ι)
    (h : allInterMass es x as) (F : List Bool → Int) (hF : F (zeros as) = 0) :
    Integral (sumOn es (fun i => (F (profile as i) : Rat) * x i)) := by
  induction as generalizing x F with
  | nil =>
    have he : F [] = 0 := hF
    simp only [profile, List.map_nil, he, Rat.intCast_zero, Rat.zero_mul]
    rw [sumOn_zero]
    exact integral_zero
  | cons a as ih =>
    let F0 : List Bool → Int := fun p => F (false :: p)
    let H : List Bool → Int := fun p => F (true :: p) - F (false :: p)
    let c := H (zeros as)
    let H0 : List Bool → Int := fun p => H p - c
    have htail : allInterMass es x as := by
      intro sub hs hne
      exact h sub (fun b hb => List.mem_cons_of_mem a (hs b hb)) hne
    have hrest : allInterMass es (restrict a x) as := by
      intro sub hs hne
      have hz := h (a :: sub) (fun b hb => by
        rcases List.mem_cons.mp hb with rfl | hb
        · simp
        · exact List.mem_cons_of_mem a (hs b hb)) (by simp)
      have he : mass es (restrict a x) (fun i => sub.all (fun b => b i)) =
          mass es x (fun i => (a :: sub).all (fun b => b i)) := by
        unfold mass
        apply sumOn_congr
        intro i _
        unfold restrict
        cases ha : a i <;> cases hb : sub.all (fun b => b i) <;> simp [ha, hb]
      rwa [he]
    have ha : Integral (sumOn es (restrict a x)) := by
      have hz := h [a] (by simp) (by simp)
      have he : mass es x (fun i => [a].all (fun b => b i)) = sumOn es (restrict a x) := by
        unfold mass
        apply sumOn_congr
        intro i _
        simp [restrict]
      rwa [he] at hz
    have h0 := ih x htail F0 (by exact hF)
    have h1 := ih (restrict a x) hrest H0 (by simp [H0, c])
    have h2 := integral_smul c ha
    have hsplit : sumOn es (fun i => (F (profile (a :: as) i) : Rat) * x i) =
        sumOn es (fun i => (F0 (profile as i) : Rat) * x i) +
        (sumOn es (fun i => (H0 (profile as i) : Rat) * restrict a x i) +
        (c : Rat) * sumOn es (restrict a x)) := by
      rw [← sumOn_smul, ← sumOn_add, ← sumOn_add]
      apply sumOn_congr
      intro i _
      cases ha : a i <;> simp [profile, F0, H0, H, c, restrict, ha, Rat.intCast_sub] <;> grind
    rw [hsplit]
    exact integral_add h0 (integral_add h1 h2)

-- A potential is a linear combination of membership bits.
def potential : List Rat → List Bool → Rat
  | c :: cs, b :: bs => (if b then c else 0) + potential cs bs
  | _, _ => 0

theorem pot_zero (as : List (SetB ι)) (cs : List Rat) : potential cs (zeros as) = 0 := by
  induction as generalizing cs with
  | nil => cases cs <;> rfl
  | cons a as ih =>
    cases cs with
    | nil => rfl
    | cons c cs =>
      change 0 + potential cs (zeros as) = 0
      rw [ih, Rat.zero_add]

theorem combo_as_potential (es : List ι) (as : List (SetB ι)) (cs : List Rat) (x : Vec ι) :
    combo (as.map (setForm es)) cs x = sumOn es (fun i => potential cs (profile as i) * x i) := by
  induction as generalizing cs with
  | nil =>
    cases cs <;> simp [combo, profile, potential, sumOn_zero]
  | cons a as ih =>
    cases cs with
    | nil => simp [combo, potential, sumOn_zero]
    | cons c cs =>
      simp only [List.map_cons, combo, setForm]
      rw [ih, mass, ← sumOn_smul, ← sumOn_add]
      apply sumOn_congr
      intro i _
      cases ha : a i <;> simp [profile, potential, restrict, ha, Rat.add_mul]

-- Split a combination on concatenated row lists.
theorem combo_append (fs gs : List (Form ι)) (cs ds : List Rat)
    (hlen : cs.length = fs.length) (x : Vec ι) :
    combo (fs ++ gs) (cs ++ ds) x = combo fs cs x + combo gs ds x := by
  induction fs generalizing cs with
  | nil =>
    have : cs = [] := List.length_eq_zero_iff.mp hlen
    subst cs
    simp [combo]
  | cons f fs ih =>
    cases cs with
    | nil => simp at hlen
    | cons c cs =>
      have hc : cs.length = fs.length := by simpa using hlen
      simp only [List.cons_append, combo]
      rw [ih cs hc]
      grind

-- Evaluation of a weighted sum on a unit vector.
def unit [DecidableEq ι] (j : ι) : Vec ι := fun i => if i = j then 1 else 0

theorem sum_unit_absent [DecidableEq ι] (es : List ι) (j : ι) (p : Vec ι) (h : j ∉ es) :
    sumOn es (fun i => p i * unit j i) = 0 := by
  apply Eq.trans _ (sumOn_zero es)
  apply sumOn_congr
  intro i hi
  have hn : i ≠ j := by intro he; subst i; contradiction
  simp [unit, hn]

theorem sum_unit_present [DecidableEq ι] (es : List ι) (hn : es.Nodup) (j : ι) (hj : j ∈ es) (p : Vec ι) :
    sumOn es (fun i => p i * unit j i) = p j := by
  induction es with
  | nil => contradiction
  | cons i es ih =>
    have hne := (List.nodup_cons.mp hn).1
    have hnt := (List.nodup_cons.mp hn).2
    by_cases he : i = j
    · subst i
      simp only [sumOn, List.map_cons, List.sum_cons, unit, ↓reduceIte, Rat.mul_one]
      have h := sum_unit_absent es j p hne
      change (es.map (fun i => p i * (if i = j then 1 else 0))).sum = 0 at h
      rw [h]
      simp
    · have hje : j ∈ es := by
        rcases List.mem_cons.mp hj with hh | hh
        · exact False.elim (he hh.symm)
        · exact hh
      simp [sumOn, unit, he]
      exact ih hnt hje

/-- Complementary rounding preserves an integral sum, even for negative values. -/
theorem paired_round (u v : Rat) (k : Int) (h : u+v = (k : Rat)) :
    u.floor - (-v).floor = k := by
  have he : u = -v + (k : Rat) := by grind
  rw [he, Rat.floor_add_intCast]
  omega

/-- Full finite two-family integrality at an isolated feasible point:
    arbitrary finite universe, any two intersection-closed families with
    integral active set sums, and zero joint kernel of their active forms.
    No determinant, finite dimension axiom, or total-unimodularity premise. -/
theorem two_family_integral [DecidableEq ι] (es : List ι) (hne : es.Nodup)
    (as bs : List (SetB ι)) (x : Vec ι)
    (hA : InterClosed as) (hB : InterClosed bs)
    (hxa : ∀ a ∈ as, Integral (mass es x a))
    (hxb : ∀ b ∈ bs, Integral (mass es x b))
    (huniq : ∀ d : Vec ι,
      (∀ a ∈ as, mass es d a = 0) → (∀ b ∈ bs, mass es d b = 0) →
      ∀ j ∈ es, d j = 0) :
    ∀ j ∈ es, Integral (x j) := by
  intro j hj
  let fs := as.map (setForm es)
  let gs := bs.map (setForm es)
  have hk : ∀ d, (∀ f ∈ fs ++ gs, f.ev d = 0) → (coord j).ev d = 0 := by
    intro d hd
    apply huniq d _ _ j hj
    · intro a ha
      exact hd (setForm es a) (List.mem_append_left _ (List.mem_map.mpr ⟨a,ha,rfl⟩))
    · intro b hb
      exact hd (setForm es b) (List.mem_append_right _ (List.mem_map.mpr ⟨b,hb,rfl⟩))
  obtain ⟨cs, hcs, he⟩ := span_of_kernel (fs ++ gs) (coord j) hk
  let ca := cs.take fs.length
  let cb := cs.drop fs.length
  have hca : ca.length = fs.length := by
    simp [ca, hcs]
  have hc : ca ++ cb = cs := List.take_append_drop _ _
  have hall (d : Vec ι) : d j =
      sumOn es (fun i => (potential ca (profile as i) + potential cb (profile bs i)) * d i) := by
    have h := he d
    change d j = combo (fs ++ gs) cs d at h
    rw [← hc, combo_append fs gs ca cb hca] at h
    change d j = combo (as.map (setForm es)) ca d + combo (bs.map (setForm es)) cb d at h
    rw [combo_as_potential, combo_as_potential, ← sumOn_add] at h
    rw [h]
    apply sumOn_congr
    intro i _
    exact (Rat.add_mul _ _ _).symm
  have hpoint : ∀ i ∈ es, potential ca (profile as i) + potential cb (profile bs i) =
      ((if i = j then (1 : Int) else 0) : Rat) := by
    intro i hi
    have h := hall (unit i)
    rw [sum_unit_present es hne i hi] at h
    rw [← h]
    unfold unit
    by_cases e : i = j
    · subst i; simp
    · have en : j ≠ i := Ne.symm e
      simp [e, en]
  let Fa : List Bool → Int := fun p => (potential ca p).floor
  let Fb : List Bool → Int := fun p => -(-potential cb p).floor
  have hfz : (0 : Rat).floor = 0 := by decide
  have ha0 : Fa (zeros as) = 0 := by simp [Fa, pot_zero, hfz]
  have hb0 : Fb (zeros bs) = 0 := by simp [Fb, pot_zero, hfz]
  have ha := profile_integral es as x (interMass_of_closed es x as hA hxa) Fa ha0
  have hb := profile_integral es bs x (interMass_of_closed es x bs hB hxb) Fb hb0
  have hsum : sumOn es (fun i => (Fa (profile as i) : Rat) * x i) +
      sumOn es (fun i => (Fb (profile bs i) : Rat) * x i) = x j := by
    rw [← sumOn_add]
    calc
      _ = sumOn es (fun i => x i * unit j i) := by
        apply sumOn_congr
        intro i hi
        let k : Int := if i = j then 1 else 0
        have hp : potential ca (profile as i) + potential cb (profile bs i) = (k : Rat) := by
          by_cases e : i = j <;> simpa [k, e] using hpoint i hi
        have hh := paired_round _ _ k hp
        have hr : Fa (profile as i) + Fb (profile bs i) = if i = j then (1 : Int) else 0 := by
          simpa [Fa, Fb, k, Int.sub_eq_add_neg] using hh
        rw [← Rat.add_mul, ← Rat.intCast_add, hr]
        unfold unit
        by_cases e : i = j <;> simp [e, Rat.mul_comm]
      _ = x j := sum_unit_present es hne j hj x
  rw [← hsum]
  exact integral_add ha hb

/-- A weighted form, with an arbitrary integer-valued objective. -/
def weightForm (es : List ι) (w : ι → Int) : Form ι where
  ev := fun x => sumOn es (fun i => (w i : Rat) * x i)
  add := by
    intro x y
    rw [← sumOn_add]
    apply sumOn_congr
    intro i _
    exact Rat.mul_add _ _ _
  smul := by
    intro c x
    rw [← sumOn_smul]
    apply sumOn_congr
    intro i _
    grind

/-- Integer linear functionals determined by two intersection-closed
    families of integral active set sums have integral value. This proves
    row-lattice saturation at the level of every integer objective,
    without requiring a uniquely determined whole vector. -/
theorem integer_functional [DecidableEq ι] (es : List ι) (hne : es.Nodup)
    (as bs : List (SetB ι)) (x : Vec ι) (w : ι → Int)
    (hA : InterClosed as) (hB : InterClosed bs)
    (hxa : ∀ a ∈ as, Integral (mass es x a))
    (hxb : ∀ b ∈ bs, Integral (mass es x b))
    (hker : ∀ d : Vec ι,
      (∀ a ∈ as, mass es d a = 0) → (∀ b ∈ bs, mass es d b = 0) →
      (weightForm es w).ev d = 0) :
    Integral ((weightForm es w).ev x) := by
  let fs := as.map (setForm es)
  let gs := bs.map (setForm es)
  have hk : ∀ d, (∀ f ∈ fs ++ gs, f.ev d = 0) → (weightForm es w).ev d = 0 := by
    intro d hd
    apply hker d _ _
    · intro a ha
      exact hd (setForm es a) (List.mem_append_left _ (List.mem_map.mpr ⟨a,ha,rfl⟩))
    · intro b hb
      exact hd (setForm es b) (List.mem_append_right _ (List.mem_map.mpr ⟨b,hb,rfl⟩))
  obtain ⟨cs, hcs, he⟩ := span_of_kernel (fs ++ gs) (weightForm es w) hk
  let ca := cs.take fs.length
  let cb := cs.drop fs.length
  have hca : ca.length = fs.length := by simp [ca, hcs]
  have hc : ca ++ cb = cs := List.take_append_drop _ _
  have hall (d : Vec ι) : (weightForm es w).ev d =
      sumOn es (fun i => (potential ca (profile as i) + potential cb (profile bs i)) * d i) := by
    have h := he d
    rw [← hc, combo_append fs gs ca cb hca] at h
    change (weightForm es w).ev d = combo (as.map (setForm es)) ca d + combo (bs.map (setForm es)) cb d at h
    rw [combo_as_potential, combo_as_potential, ← sumOn_add] at h
    rw [h]
    apply sumOn_congr
    intro i _
    exact (Rat.add_mul _ _ _).symm
  have hpoint : ∀ i ∈ es, potential ca (profile as i) + potential cb (profile bs i) = (w i : Rat) := by
    intro i hi
    have h := hall (unit i)
    change sumOn es (fun j => (w j : Rat) * unit i j) = _ at h
    rw [sum_unit_present es hne i hi, sum_unit_present es hne i hi] at h
    exact h.symm
  let Fa : List Bool → Int := fun p => (potential ca p).floor
  let Fb : List Bool → Int := fun p => -(-potential cb p).floor
  have hfz : (0 : Rat).floor = 0 := by decide
  have ha0 : Fa (zeros as) = 0 := by simp [Fa, pot_zero, hfz]
  have hb0 : Fb (zeros bs) = 0 := by simp [Fb, pot_zero, hfz]
  have ha := profile_integral es as x (interMass_of_closed es x as hA hxa) Fa ha0
  have hb := profile_integral es bs x (interMass_of_closed es x bs hB hxb) Fb hb0
  have hsum : sumOn es (fun i => (Fa (profile as i) : Rat) * x i) +
      sumOn es (fun i => (Fb (profile bs i) : Rat) * x i) = (weightForm es w).ev x := by
    rw [← sumOn_add]
    change sumOn es _ = sumOn es _
    apply sumOn_congr
    intro i hi
    have hh := paired_round _ _ (w i) (hpoint i hi)
    have hr : Fa (profile as i) + Fb (profile bs i) = w i := by
      simpa [Fa, Fb, Int.sub_eq_add_neg] using hh
    rw [← Rat.add_mul, ← Rat.intCast_add, hr]
  rw [← hsum]
  exact integral_add ha hb

/-- Joint rounding for the two upper-family dual potentials and a total
    multiplier. It preserves any integral lower target, and preserves equality
    when the unrounded constraint was equality. The shift t lies in [0,1). -/
def frac (a : Rat) : Rat := a - (a.floor : Rat)

theorem frac_bounds (a : Rat) : 0 ≤ frac a ∧ frac a < 1 := by
  have h := Rat.floor_le a
  have h' := Rat.lt_floor_add_one a
  rw [Rat.intCast_add] at h'
  unfold frac
  grind

def roundH (h t : Rat) : Int := (h+t).floor

def roundL (l t : Rat) : Int := (l+t).floor

def roundG (g l t : Rat) : Int := -(frac (l+t)-g).floor

theorem round_nonnegative (h g l t : Rat) (hh : 0 ≤ h) (hg : 0 ≤ g)
    (ht : 0 ≤ t) : 0 ≤ roundH h t ∧ 0 ≤ roundG g l t := by
  constructor
  · unfold roundH
    apply Rat.le_floor_iff.mpr
    grind
  · have hb := (frac_bounds (l+t)).2
    have hlt : frac (l+t)-g < (1 : Rat) := by grind
    have hfl : (frac (l+t)-g).floor < 1 := Rat.floor_lt_iff.mpr hlt
    unfold roundG
    omega

theorem roundL_nonnegative (l t : Rat) (hl : 0 ≤ l) (ht : 0 ≤ t) : 0 ≤ roundL l t := by
  unfold roundL
  apply Rat.le_floor_iff.mpr
  grind

theorem shifted_round_inequality (h g l t : Rat) (w : Int)
    (hw : (w : Rat) ≤ h+g-l) :
    w ≤ roundH h t + roundG g l t - roundL l t := by
  have he : h+t = h-l+frac (l+t)+(roundL l t : Rat) := by
    unfold frac roundL
    grind
  have hfl : roundH h t = (h-l+frac (l+t)).floor + roundL l t := by
    unfold roundH
    rw [he, Rat.floor_add_intCast]
  have hle : frac (l+t)-g+(w : Rat) ≤ h-l+frac (l+t) := by grind
  have hmono := Rat.floor_monotone hle
  rw [Rat.floor_add_intCast] at hmono
  unfold roundG
  omega

theorem shifted_round_equality (h g l t : Rat) (w : Int)
    (hw : (w : Rat) = h+g-l) :
    w = roundH h t + roundG g l t - roundL l t := by
  have he : h+t = frac (l+t)-g+(w : Rat)+(roundL l t : Rat) := by
    unfold frac roundL
    grind
  have hfl : roundH h t = (frac (l+t)-g).floor+w+roundL l t := by
    unfold roundH
    rw [he, Rat.floor_add_intCast, Rat.floor_add_intCast]
  unfold roundG
  omega

#print axioms span_of_kernel
#print axioms interFold_mem
#print axioms profile_integral
#print axioms combo_as_potential
#print axioms paired_round
#print axioms two_family_integral
#print axioms integer_functional
#print axioms frac_bounds
#print axioms round_nonnegative
#print axioms roundL_nonnegative
#print axioms shifted_round_inequality
#print axioms shifted_round_equality

end TightFamilyIntegrality52
