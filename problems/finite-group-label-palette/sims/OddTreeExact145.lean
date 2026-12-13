import Std

set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

namespace OddTreeExact145

abbrev Z4 := Fin 4
abbrev Code := Fin 8
abbrev Msg := Bool → Z4 → Bool

def bit (b : Bool) : Z4 := if b then 1 else 0

def pair (u v : Z4) : Msg := fun b z => z == (if b then v else u)

def value (c : Code) (b : Bool) : Z4 := Fin.ofNat 4 (c.val / 2 + if b then 2 * (c.val % 2) else 0)
def codeMsg (c : Code) : Msg := pair (value c false) (value c true)

def allows (m : Msg) (p b : Bool) (r : Z4) : Bool :=
  (List.finRange 4).any (fun w => m b w && (r + bit p != w + bit b))

def counts (p : Bool) (r : Z4) : List Msg → List Nat
  | [] => [0]
  | m :: ms => (if allows m p false r then counts p r ms else []) ++
      (if allows m p true r then (counts p r ms).map (· + 1) else [])

def output (ms : List Msg) : Msg := fun p r => (counts p r ms).any (fun s => s % 4 == r.val)

def HasCommon (m : Msg) : Prop := ∃ u v : Z4, u.val % 2 = v.val % 2 ∧ m false u = true ∧ m true v = true

def Sub (m n : Msg) : Prop := ∀ b z, m b z = true → n b z = true

inductive Subs : List Msg → List Msg → Prop
  | nil : Subs [] []
  | cons {m n : Msg} {ms ns : List Msg} : Sub m n → Subs ms ns → Subs (m :: ms) (n :: ns)

theorem Sub.refl (m : Msg) : Sub m m := fun _ _ h => h

theorem Subs.refl (ms : List Msg) : Subs ms ms := by
  induction ms with
  | nil => exact .nil
  | cons m ms ih => exact .cons (Sub.refl m) ih

theorem Subs.length {ms ns : List Msg} (h : Subs ms ns) : ms.length = ns.length := by
  induction h <;> simp_all

theorem allows_mono {m n : Msg} (h : Sub m n) {p b : Bool} {r : Z4}
    (ha : allows m p b r = true) : allows n p b r = true := by
  unfold allows at *
  obtain ⟨w, hw, hgood⟩ := List.any_eq_true.mp ha
  simp only [Bool.and_eq_true] at hgood
  exact List.any_eq_true.mpr ⟨w, hw, by simp [h _ _ hgood.1, hgood.2]⟩

theorem counts_mono {ms ns : List Msg} (h : Subs ms ns) (p : Bool) (r : Z4) {s : Nat}
    (hs : s ∈ counts p r ms) : s ∈ counts p r ns := by
  induction h generalizing s with
  | nil => exact hs
  | @cons m n ms ns hm ht ih =>
    simp only [counts, List.mem_append] at hs ⊢
    rcases hs with h0 | h1
    · by_cases h : allows m p false r = true
      · left
        simpa [allows_mono hm h] using ih (by simpa [h] using h0)
      · simp [h] at h0
    · by_cases h : allows m p true r = true
      · have hh : s ∈ (counts p r ms).map (· + 1) := by simpa [h] using h1
        obtain ⟨x, hx, he⟩ := List.mem_map.mp hh
        right
        simp [allows_mono hm h]
        exact ⟨x, ih hx, he⟩
      · simp [h] at h1

theorem output_mono {ms ns : List Msg} (h : Subs ms ns) : Sub (output ms) (output ns) := by
  intro p r hr
  unfold output at *
  obtain ⟨s, hs, he⟩ := List.any_eq_true.mp hr
  exact List.any_eq_true.mpr ⟨s, counts_mono h p r hs, he⟩

theorem common_mono {m n : Msg} (h : Sub m n) (hm : HasCommon m) : HasCommon n := by
  obtain ⟨u,v,hp,hu,hv⟩ := hm
  exact ⟨u,v,hp,h _ _ hu,h _ _ hv⟩

theorem code_coverage : ∀ u v : Z4, u.val % 2 = v.val % 2 → ∃ c : Code, value c false = u ∧ value c true = v := by decide

theorem common_code {m : Msg} (h : HasCommon m) : ∃ c : Code, Sub (codeMsg c) m := by
  obtain ⟨u,v,hp,hu,hv⟩ := h
  obtain ⟨c,hc0,hc1⟩ := code_coverage u v hp
  refine ⟨c, ?_⟩
  intro b z hz
  cases b
  · simp [codeMsg,pair,hc0] at hz
    simpa [hz] using hu
  · simp [codeMsg,pair,hc1] at hz
    simpa [hz] using hv

theorem choose_codes (ms : List Msg) (h : ∀ m ∈ ms, HasCommon m) :
    ∃ cs : List Code, Subs (cs.map codeMsg) ms := by
  induction ms with
  | nil => exact ⟨[], .nil⟩
  | cons m ms ih =>
    obtain ⟨c,hc⟩ := common_code (h m (by simp))
    obtain ⟨cs,hcs⟩ := ih (fun n hn => h n (by simp [hn]))
    exact ⟨c::cs, .cons hc hcs⟩

def a0 (c : Code) (p : Bool) (r : Z4) := allows (codeMsg c) p false r
def a1 (c : Code) (p : Bool) (r : Z4) := allows (codeMsg c) p true r

def low (p : Bool) (r : Z4) (cs : List Code) : Nat := cs.foldr (fun c n => (if a0 c p r then 0 else 1) + n) 0

def free (p : Bool) (r : Z4) (cs : List Code) : Nat := cs.foldr (fun c n => (if a0 c p r && a1 c p r then 1 else 0) + n) 0

theorem one_allowed : ∀ (c : Code) (p : Bool) (r : Z4), a0 c p r = true ∨ a1 c p r = true := by decide

theorem complementary_free : ∀ (c : Code) (p : Bool) (r : Z4),
    (if a0 c p r && a1 c p r then 1 else 0) +
      (if a0 c p (r+2) && a1 c p (r+2) then 1 else 0) = (1 : Nat) := by decide

theorem free_sum (p : Bool) (r : Z4) (cs : List Code) : free p r cs + free p (r+2) cs = cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [free, List.foldr_cons, List.length_cons] at ih ⊢
    have hc := complementary_free c p r
    omega

theorem interval_counts (p : Bool) (r : Z4) (cs : List Code) (s : Nat)
    (hl : low p r cs ≤ s) (hh : s ≤ low p r cs + free p r cs) :
    s ∈ counts p r (cs.map codeMsg) := by
  induction cs generalizing s with
  | nil => simp [low,free] at hl hh; simp [counts, hh]
  | cons c cs ih =>
    change (if a0 c p r then 0 else 1) + low p r cs ≤ s at hl
    change s ≤ ((if a0 c p r then 0 else 1) + low p r cs) + ((if a0 c p r && a1 c p r then 1 else 0) + free p r cs) at hh
    change s ∈ (if a0 c p r then counts p r (cs.map codeMsg) else []) ++
      (if a1 c p r then (counts p r (cs.map codeMsg)).map (· + 1) else [])
    cases h0 : a0 c p r <;> cases h1 : a1 c p r
    · exact False.elim (by simpa [h0,h1] using one_allowed c p r)
    · simp [h0,h1] at hl hh ⊢
      exact ⟨s-1, ih (s-1) (by omega) (by omega), by omega⟩
    · simp [h0,h1] at hl hh ⊢
      exact ih s hl hh
    · simp [h0,h1] at hl hh ⊢
      by_cases hs : s ≤ low p r cs + free p r cs
      · exact Or.inl (ih s hl hs)
      · exact Or.inr ⟨s-1, ih (s-1) (by omega) (by omega), by omega⟩

theorem interval_hit (l f : Nat) (r : Z4) (hf : 3 ≤ f) :
    ∃ s : Nat, l ≤ s ∧ s ≤ l+f ∧ s%4 = r.val := by
  have hr := r.isLt
  refine ⟨l + (r.val+4-l%4)%4, by omega, by omega, ?_⟩
  omega

theorem out_hit (p : Bool) (r : Z4) (cs : List Code) (h : 3 ≤ free p r cs) :
    output (cs.map codeMsg) p r = true := by
  obtain ⟨s,hl,hh,hr⟩ := interval_hit (low p r cs) (free p r cs) r h
  exact List.any_eq_true.mpr ⟨s, interval_counts p r cs s hl hh, by simp [hr]⟩

theorem add_two_parity : ∀ r : Z4, (r+2).val%2 = r.val%2 := by decide

theorem large_output (cs : List Code) (h : 5 ≤ cs.length) (p : Bool) (r : Z4) :
    ∃ t : Z4, t.val%2 = r.val%2 ∧ output (cs.map codeMsg) p t = true := by
  have hs := free_sum p r cs
  by_cases hr : 3 ≤ free p r cs
  · exact ⟨r,rfl,out_hit p r cs hr⟩
  · exact ⟨r+2,add_two_parity r,out_hit p (r+2) cs (by omega)⟩

-- Finite ordered lists: no quotient/permutation or missing-order assumption.
def commonCheck (m : Msg) : Bool := (List.finRange 4).any (fun u =>
  (List.finRange 4).any (fun v => (u.val%2 == v.val%2) && m false u && m true v))

theorem commonCheck_iff (m : Msg) : commonCheck m = true ↔ HasCommon m := by
  unfold commonCheck HasCommon
  simp only [List.any_eq_true, List.mem_finRange, true_and, Bool.and_eq_true, beq_iff_eq]
  constructor
  · rintro ⟨u,v,⟨hp,hu⟩,hv⟩
    exact ⟨u,v,hp,hu,hv⟩
  · rintro ⟨u,v,hp,hu,hv⟩
    exact ⟨u,v,⟨hp,hu⟩,hv⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem two_common : ∀ a b : Code, commonCheck (output [codeMsg a,codeMsg b]) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_common : ∀ a b c d : Code, commonCheck (output [codeMsg a,codeMsg b,codeMsg c,codeMsg d]) = true := by decide

theorem even_codes_common (cs : List Code) (h : cs.length%2=0) : HasCommon (output (cs.map codeMsg)) := by
  by_cases hh : 5 ≤ cs.length
  · obtain ⟨u,hu,h0⟩ := large_output cs hh false 0
    obtain ⟨v,hv,h1⟩ := large_output cs hh true 0
    exact ⟨u,v,hu.trans hv.symm,h0,h1⟩
  · cases cs with
    | nil => exact ⟨0,0,rfl,rfl,rfl⟩
    | cons a cs =>
      cases cs with
      | nil => simp at h
      | cons b cs =>
        cases cs with
        | nil => exact (commonCheck_iff _).mp (two_common a b)
        | cons c cs =>
          cases cs with
          | nil => simp at h
          | cons d cs =>
            cases cs with
            | nil => exact (commonCheck_iff _).mp (four_common a b c d)
            | cons e cs => simp at hh

theorem even_messages_common (ms : List Msg) (h : ms.length%2=0)
    (hm : ∀ m ∈ ms, HasCommon m) : HasCommon (output ms) := by
  obtain ⟨cs,hcs⟩ := choose_codes ms hm
  have hl := hcs.length
  simp at hl
  exact common_mono (output_mono hcs) (even_codes_common cs (by omega))


-- Singleton outputs can only arise from the following two-child pairs.
-- All finite checks are for ordered lists, and are connected to the general
-- recursion through Subs monotonicity and the high-degree interval lemma.
def pairBound (ms : List Msg) (u v : Z4) : Bool :=
  [false,true].all fun p => (List.finRange 4).all fun z =>
    !(output ms p z) || pair u v p z

theorem pairBound_iff (ms : List Msg) (u v : Z4) :
    pairBound ms u v = true ↔ Sub (output ms) (pair u v) := by
  unfold pairBound Sub
  simp only [List.all_eq_true, List.mem_cons, List.not_mem_nil, or_false,
    List.mem_finRange, true_implies, Bool.or_eq_true, Bool.not_eq_true]
  constructor
  · intro h p z hz
    have hp : p = false ∨ p = true := by cases p <;> simp
    rcases h p hp z with he | he
    · simp [hz] at he
    · exact he
  · intro h p hp z
    cases hz : output ms p z
    · exact Or.inl rfl
    · exact Or.inr (h p z hz)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem two_bound : ∀ (a b : Code) (u v : Z4),
    pairBound [codeMsg a,codeMsg b] u v = true →
    (a = 2 ∧ b = 2 ∧ u = 0 ∧ v = 2) ∨
    ((a = 1 ∧ b = 2 ∨ a = 2 ∧ b = 1) ∧ u = 1 ∧ v = 1) := by decide

-- To avoid a 4096*16 check, simply assert that one of the outputs has
-- at least two residues; this is exactly enough to exclude singleton pairs.
def multiCheck (ms : List Msg) : Bool := [false,true].any fun p =>
    (List.finRange 4).any fun x => (List.finRange 4).any fun y =>
      (x != y) && output ms p x && output ms p y

theorem multiCheck_sound (ms : List Msg) (h : multiCheck ms = true) :
    ∀ u v : Z4, ¬ Sub (output ms) (pair u v) := by
  unfold multiCheck at h
  simp only [List.any_eq_true, List.mem_finRange, true_and, Bool.and_eq_true,
    bne_iff_ne] at h
  obtain ⟨p,_,x,y,⟨hne,hx⟩,hy⟩ := h
  intro u v hsub
  have h1 := hsub p x hx
  have h2 := hsub p y hy
  simp [pair] at h1 h2
  exact hne (h1.trans h2.symm)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_multi : ∀ a b c d : Code, multiCheck [codeMsg a,codeMsg b,codeMsg c,codeMsg d] = true := by decide

-- One added cavity value is enough to force expansion in both bad
-- two-child patterns, and to repair every bad three-child root pattern.
def augment (m : Msg) (p : Bool) (z : Z4) : Msg := fun q w => m q w || ((p == q) && (z == w))

theorem augment_sub {m n : Msg} (h : Sub m n) {p : Bool} {z : Z4} (hz : n p z = true) :
    Sub (augment m p z) n := by
  intro q w hq
  simp only [augment, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at hq
  rcases hq with hq | ⟨rfl,rfl⟩
  · exact h q w hq
  · exact hz

theorem sub_eq_or_extra {m n : Msg} (h : Sub m n) :
    m = n ∨ ∃ p z, m p z = false ∧ n p z = true := by
  classical
  by_cases he : m = n
  · exact Or.inl he
  · right
    by_cases hex : ∃ p z, m p z = false ∧ n p z = true
    · exact hex
    · exfalso
      apply he
      funext p z
      cases hm : m p z <;> cases hn : n p z
      · rfl
      · exact False.elim (hex ⟨p,z,hm,hn⟩)
      · simpa [hn] using h p z hm
      · rfl

-- Explicit tests on augmented patterns, with the original singleton still
-- available.  They cover every possible extra value, not just a chosen one.
def outNonempty (ms : List Msg) : Bool := (List.finRange 4).any (output ms false)

theorem outNonempty_iff (ms : List Msg) : outNonempty ms = true ↔ ∃ z, output ms false z = true := by
  simp [outNonempty, List.any_eq_true, List.mem_finRange]

def badPair (a b : Code) : Prop := a = 2 ∧ b = 2 ∨ a = 1 ∧ b = 2 ∨ a = 2 ∧ b = 1

def badTriple (a b c : Code) : Prop :=
  a = 1 ∧ b = 2 ∧ c = 2 ∨ a = 2 ∧ b = 1 ∧ c = 2 ∨ a = 2 ∧ b = 2 ∧ c = 1

instance (a b : Code) : Decidable (badPair a b) := inferInstanceAs (Decidable (_ ∧ _ ∨ _ ∧ _ ∨ _ ∧ _))
instance (a b c : Code) : Decidable (badTriple a b c) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∨ _ ∧ _ ∧ _ ∨ _ ∧ _ ∧ _))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_extra_left : ∀ (a b : Code) (p : Bool) (z : Z4), badPair a b →
    codeMsg a p z = false → multiCheck [augment (codeMsg a) p z,codeMsg b] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_extra_right : ∀ (a b : Code) (p : Bool) (z : Z4), badPair a b →
    codeMsg b p z = false → multiCheck [codeMsg a,augment (codeMsg b) p z] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_bad : ∀ a b c : Code, outNonempty [codeMsg a,codeMsg b,codeMsg c] = false ↔ badTriple a b c := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_extra_first : ∀ (a b c : Code) (p : Bool) (z : Z4), badTriple a b c →
    codeMsg a p z = false → outNonempty [augment (codeMsg a) p z,codeMsg b,codeMsg c] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_extra_second : ∀ (a b c : Code) (p : Bool) (z : Z4), badTriple a b c →
    codeMsg b p z = false → outNonempty [codeMsg a,augment (codeMsg b) p z,codeMsg c] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_extra_third : ∀ (a b c : Code) (p : Bool) (z : Z4), badTriple a b c →
    codeMsg c p z = false → outNonempty [codeMsg a,codeMsg b,augment (codeMsg c) p z] = true := by decide


theorem Sub.trans {a b c : Msg} (h : Sub a b) (g : Sub b c) : Sub a c :=
  fun p z hz => g p z (h p z hz)

theorem large_not_single (cs : List Code) (hl : 5 ≤ cs.length) (u v : Z4) :
    ¬ Sub (output (cs.map codeMsg)) (pair u v) := by
  intro h
  obtain ⟨z,hpar,hz⟩ := large_output cs hl false (u+1)
  have he := h false z hz
  simp [pair] at he
  have hdiff : ∀ u : Z4, (u+1).val % 2 ≠ u.val % 2 := by decide
  exact hdiff u (by rw [he] at hpar; exact hpar.symm)

theorem two_exact {m n : Msg} {a b : Code} {u v : Z4}
    (ha : Sub (codeMsg a) m) (hb : Sub (codeMsg b) n)
    (h : Sub (output [m,n]) (pair u v)) :
    m = codeMsg a ∧ n = codeMsg b ∧
      ((a = 2 ∧ b = 2 ∧ u = 0 ∧ v = 2) ∨
       ((a = 1 ∧ b = 2 ∨ a = 2 ∧ b = 1) ∧ u = 1 ∧ v = 1)) := by
  have hs : Subs [codeMsg a,codeMsg b] [m,n] := .cons ha (.cons hb .nil)
  have hform := two_bound a b u v ((pairBound_iff _ _ _).mpr ((output_mono hs).trans h))
  have hbad : badPair a b := by
    rcases hform with ⟨ha',hb',_,_⟩ | ⟨hab,_,_⟩
    · exact Or.inl ⟨ha',hb'⟩
    · exact Or.inr hab
  refine ⟨?_,?_,hform⟩
  · rcases sub_eq_or_extra ha with he | ⟨p,z,ho,hn⟩
    · exact he.symm
    · exfalso
      have hm := pair_extra_left a b p z hbad ho
      have hsub : Subs [augment (codeMsg a) p z,codeMsg b] [m,n] := .cons (augment_sub ha hn) (.cons hb .nil)
      exact multiCheck_sound _ hm u v ((output_mono hsub).trans h)
  · rcases sub_eq_or_extra hb with he | ⟨p,z,ho,hn⟩
    · exact he.symm
    · exfalso
      have hm := pair_extra_right a b p z hbad ho
      have hsub : Subs [codeMsg a,augment (codeMsg b) p z] [m,n] := .cons ha (.cons (augment_sub hb hn) .nil)
      exact multiCheck_sound _ hm u v ((output_mono hsub).trans h)

theorem output_nil : output [] = pair 0 0 := by
  funext p z
  have h : ∀ (p : Bool) (z : Z4), output [] p z = pair 0 0 p z := by decide
  exact h p z

theorem output_CC : output [codeMsg 2,codeMsg 2] = pair 0 2 := by
  funext p z
  have h : ∀ (p : Bool) (z : Z4), output [codeMsg 2,codeMsg 2] p z = pair 0 2 p z := by decide
  exact h p z

theorem output_OC : output [codeMsg 1,codeMsg 2] = pair 1 1 := by
  funext p z
  have h : ∀ (p : Bool) (z : Z4), output [codeMsg 1,codeMsg 2] p z = pair 1 1 p z := by decide
  exact h p z

theorem output_CO : output [codeMsg 2,codeMsg 1] = pair 1 1 := by
  funext p z
  have h : ∀ (p : Bool) (z : Z4), output [codeMsg 2,codeMsg 1] p z = pair 1 1 p z := by decide
  exact h p z

theorem pair_sub_iff (a b u v : Z4) : Sub (pair a b) (pair u v) ↔ a=u ∧ b=v := by
  constructor
  · intro h
    have h0 := h false a (by simp [pair])
    have h1 := h true b (by simp [pair])
    simpa [pair] using And.intro h0 h1
  · rintro ⟨rfl,rfl⟩
    exact Sub.refl _

theorem even_single_classify (ms : List Msg) (h : ms.length%2=0)
    (hm : ∀ m ∈ ms, HasCommon m) (u v : Z4) (hsub : Sub (output ms) (pair u v)) :
    (ms = [] ∧ u = 0 ∧ v = 0) ∨
    (ms = [codeMsg 2,codeMsg 2] ∧ u = 0 ∧ v = 2) ∨
    ((ms = [codeMsg 1,codeMsg 2] ∨ ms = [codeMsg 2,codeMsg 1]) ∧ u = 1 ∧ v = 1) := by
  obtain ⟨cs,hcs⟩ := choose_codes ms hm
  have hl := hcs.length
  simp at hl
  have hlen : cs.length%2=0 := by omega
  by_cases hh : 5 ≤ cs.length
  · exact False.elim (large_not_single cs hh u v ((output_mono hcs).trans hsub))
  · cases cs with
    | nil =>
      cases hcs
      rw [output_nil, pair_sub_iff] at hsub
      exact Or.inl ⟨rfl,hsub.1.symm,hsub.2.symm⟩
    | cons a cs =>
      cases cs with
      | nil => simp at hlen
      | cons b cs =>
        cases cs with
        | nil =>
          cases hcs with
          | cons ha hs =>
            cases hs with
            | cons hb hs =>
              cases hs
              obtain ⟨h0,h1,hcase⟩ := two_exact ha hb hsub
              subst_vars
              rcases hcase with ⟨rfl,rfl,rfl,rfl⟩ | ⟨hab,rfl,rfl⟩
              · exact Or.inr (Or.inl ⟨rfl,rfl,rfl⟩)
              · rcases hab with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
                · exact Or.inr (Or.inr ⟨Or.inl rfl,rfl,rfl⟩)
                · exact Or.inr (Or.inr ⟨Or.inr rfl,rfl,rfl⟩)
        | cons c cs =>
          cases cs with
          | nil => simp at hlen
          | cons d cs =>
            cases cs with
            | nil => exact False.elim (multiCheck_sound _ (four_multi a b c d) u v ((output_mono hcs).trans hsub))
            | cons e cs => simp at hh

theorem noOutput_mono {ms ns : List Msg} (h : Subs ms ns)
    (hn : ¬ ∃ z, output ns false z = true) : ¬ ∃ z, output ms false z = true := by
  rintro ⟨z,hz⟩
  exact hn ⟨z,output_mono h false z hz⟩

theorem noOutput_iff (ms : List Msg) : (¬ ∃ z, output ms false z = true) ↔ outNonempty ms = false := by
  rw [← outNonempty_iff]
  cases outNonempty ms <;> simp

theorem triple_exact (m n k : Msg) (hm : HasCommon m) (hn : HasCommon n) (hk : HasCommon k) :
    (¬ ∃ z, output [m,n,k] false z = true) ↔
    (m = codeMsg 1 ∧ n = codeMsg 2 ∧ k = codeMsg 2 ∨
     m = codeMsg 2 ∧ n = codeMsg 1 ∧ k = codeMsg 2 ∨
     m = codeMsg 2 ∧ n = codeMsg 2 ∧ k = codeMsg 1) := by
  constructor
  · intro h
    obtain ⟨a,ha⟩ := common_code hm
    obtain ⟨b,hb⟩ := common_code hn
    obtain ⟨c,hc⟩ := common_code hk
    have hbad := (triple_bad a b c).mp ((noOutput_iff _).mp (noOutput_mono (.cons ha (.cons hb (.cons hc .nil))) h))
    have h0 : m = codeMsg a := by
      rcases sub_eq_or_extra ha with he | ⟨p,z,ho,hz⟩
      · exact he.symm
      · exact False.elim (h (let hs : Subs [augment (codeMsg a) p z,codeMsg b,codeMsg c] [m,n,k] := .cons (augment_sub ha hz) (.cons hb (.cons hc .nil));
          let ⟨x,hx⟩ := (outNonempty_iff _).mp (triple_extra_first a b c p z hbad ho); ⟨x,output_mono hs false x hx⟩))
    have h1 : n = codeMsg b := by
      rcases sub_eq_or_extra hb with he | ⟨p,z,ho,hz⟩
      · exact he.symm
      · exact False.elim (h (let hs : Subs [codeMsg a,augment (codeMsg b) p z,codeMsg c] [m,n,k] := .cons ha (.cons (augment_sub hb hz) (.cons hc .nil));
          let ⟨x,hx⟩ := (outNonempty_iff _).mp (triple_extra_second a b c p z hbad ho); ⟨x,output_mono hs false x hx⟩))
    have h2 : k = codeMsg c := by
      rcases sub_eq_or_extra hc with he | ⟨p,z,ho,hz⟩
      · exact he.symm
      · exact False.elim (h (let hs : Subs [codeMsg a,codeMsg b,augment (codeMsg c) p z] [m,n,k] := .cons ha (.cons hb (.cons (augment_sub hc hz) .nil));
          let ⟨x,hx⟩ := (outNonempty_iff _).mp (triple_extra_third a b c p z hbad ho); ⟨x,output_mono hs false x hx⟩))
    rcases hbad with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
    · exact Or.inl ⟨h0,h1,h2⟩
    · exact Or.inr (Or.inl ⟨h0,h1,h2⟩)
    · exact Or.inr (Or.inr ⟨h0,h1,h2⟩)
  · rintro (⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩)
    all_goals apply (noOutput_iff _).mpr; decide


-- Translation between actual cavity residues and normalized residues.
def norm (a : Z4) (m : Msg) : Msg := fun b z => m b (a+z)
def unnorm (a : Z4) (m : Msg) : Msg := fun b z => m b (z-a)

theorem add_sub_cancel4 : ∀ a z : Z4, a+(z-a)=z := by decide
theorem sub_add_cancel4 : ∀ a z : Z4, a+z-a=z := by decide
theorem shift_parity4 : ∀ a u v : Z4, u.val%2=v.val%2 → (a+u).val%2=(a+v).val%2 := by decide
theorem unshift_parity4 : ∀ a u v : Z4, u.val%2=v.val%2 → (u-a).val%2=(v-a).val%2 := by decide

theorem norm_unnorm (a : Z4) (m : Msg) : norm a (unnorm a m)=m := by
  funext b z
  simp [norm,unnorm,sub_add_cancel4]
theorem unnorm_norm (a : Z4) (m : Msg) : unnorm a (norm a m)=m := by
  funext b z
  simp [norm,unnorm,add_sub_cancel4]
theorem norm_pair (a u v : Z4) : norm a (pair u v)=pair (u-a) (v-a) := by
  funext b z
  have h : ∀ a u v z : Z4, ∀ b : Bool, norm a (pair u v) b z=pair (u-a) (v-a) b z := by decide
  exact h a u v z b

theorem unnorm_pair (a u v : Z4) : unnorm a (pair u v)=pair (a+u) (a+v) := by
  funext b z
  have h : ∀ a u v z : Z4, ∀ b : Bool, unnorm a (pair u v) b z=pair (a+u) (a+v) b z := by decide
  exact h a u v z b

theorem norm_common (a : Z4) {m : Msg} (h : HasCommon m) : HasCommon (norm a m) := by
  obtain ⟨u,v,hpar,h0,h1⟩ := h
  exact ⟨u-a,v-a,unshift_parity4 a u v hpar,by simpa [norm,add_sub_cancel4] using h0,by simpa [norm,add_sub_cancel4] using h1⟩

theorem unnorm_common (a : Z4) {m : Msg} (h : HasCommon m) : HasCommon (unnorm a m) := by
  obtain ⟨u,v,hpar,h0,h1⟩ := h
  exact ⟨a+u,a+v,shift_parity4 a u v hpar,by simpa [unnorm,sub_add_cancel4] using h0,by simpa [unnorm,sub_add_cancel4] using h1⟩

-- Finite rooted trees, with no bound on size or arity.  A nonroot vertex
-- has one additional parent edge; hence even child count is odd full degree.
mutual
inductive Tree where
  | node (offset : Z4) (kids : Forest) : Tree
inductive Forest where
  | nil : Forest
  | cons (t : Tree) (rest : Forest) : Forest
end

def leaf (a : Z4) := Tree.node a .nil

def fork (a : Z4) (l r : Tree) := Tree.node a (.cons l (.cons r .nil))

def three (a : Z4) (l m r : Tree) := Tree.node a (.cons l (.cons m (.cons r .nil)))

def Forest.len : Forest → Nat
  | .nil => 0
  | .cons _ f => 1 + f.len

mutual
def msg : Tree → Msg
  | .node a f => unnorm a (output (fmsgs f a))
def fmsgs : Forest → Z4 → List Msg
  | .nil, _ => []
  | .cons t f, a => norm a (msg t) :: fmsgs f a
end

mutual
def OddBranch : Tree → Prop
  | .node _ f => f.len%2=0 ∧ OddForest f
def OddForest : Forest → Prop
  | .nil => True
  | .cons t f => OddBranch t ∧ OddForest f
end

theorem fmsgs_len (f : Forest) (a : Z4) : (fmsgs f a).length=f.len := by
  induction f using Forest.rec (motive_1:=fun _ => True) with
  | node => trivial
  | nil => rfl
  | cons t f iht ihf => simp [fmsgs,Forest.len,ihf,Nat.add_comm]

mutual
theorem branch_common (t : Tree) (h : OddBranch t) : HasCommon (msg t) := by
  cases t with
  | node a f =>
    change f.len%2=0 ∧ OddForest f at h
    apply unnorm_common
    exact even_messages_common (fmsgs f a) (by rw [fmsgs_len]; exact h.1) (forest_common f a h.2)
theorem forest_common (f : Forest) (a : Z4) (h : OddForest f) : ∀ m ∈ fmsgs f a, HasCommon m := by
  cases f with
  | nil => simp [fmsgs]
  | cons t f =>
    change OddBranch t ∧ OddForest f at h
    intro m hm
    simp only [fmsgs,List.mem_cons] at hm
    rcases hm with rfl | hm
    · exact norm_common a (branch_common t h.1)
    · exact forest_common f a h.2 m hm
end

-- This inductive witness is the literal incident-sum semantics: z is the
-- residue at the node before adding its parent bit, and every child edge
-- uses one shared bit in the two endpoint sums.
mutual
inductive Realizes : Tree → Bool → Z4 → Prop where
  | node {a : Z4} {f : Forest} {p : Bool} {z : Z4} {s : Nat} :
      RealizesChildren f (z+bit p) s → z=a+Fin.ofNat 4 s → Realizes (.node a f) p z
inductive RealizesChildren : Forest → Z4 → Nat → Prop where
  | nil (q : Z4) : RealizesChildren .nil q 0
  | cons {t : Tree} {f : Forest} {q z : Z4} {b : Bool} {s : Nat} :
      Realizes t b z → q ≠ z+bit b → RealizesChildren f q s →
        RealizesChildren (.cons t f) q (s+b.toNat)
end

theorem allows_iff (m : Msg) (p b : Bool) (r : Z4) :
    allows m p b r=true ↔ ∃ z, m b z=true ∧ r+bit p ≠ z+bit b := by
  unfold allows
  simp [List.any_eq_true,List.mem_finRange,Bool.and_eq_true]

theorem translation_comparison : ∀ a r z : Z4, ∀ p b : Bool,
    r+bit p ≠ z+bit b ↔ (a+r)+bit p ≠ (a+z)+bit b := by decide

theorem fin_sum_iff : ∀ a z r : Z4, z=a+r ↔ r=z-a := by decide

mutual
theorem message_semantics (t : Tree) (p : Bool) (z : Z4) : msg t p z=true ↔ Realizes t p z := by
  cases t with
  | node a f =>
    change output (fmsgs f a) p (z-a)=true ↔ Realizes (.node a f) p z
    constructor
    · intro h
      obtain ⟨s,hs,hr⟩ := List.any_eq_true.mp h
      have he : Fin.ofNat 4 s=z-a := by apply Fin.eq_of_val_eq; simpa using hr
      have hchild := (counts_semantics f a p (z-a) s).mp hs
      rw [add_sub_cancel4] at hchild
      exact .node hchild ((fin_sum_iff a z (Fin.ofNat 4 s)).mpr he)
    · intro h
      cases h with
      | @node _ _ _ _ s hc he =>
        have hr := (fin_sum_iff a z (Fin.ofNat 4 s)).mp he
        apply List.any_eq_true.mpr
        refine ⟨s, (counts_semantics f a p (z-a) s).mpr (by simpa [add_sub_cancel4] using hc), ?_⟩
        simp [← hr]
theorem counts_semantics (f : Forest) (a : Z4) (p : Bool) (r : Z4) (s : Nat) :
    s ∈ counts p r (fmsgs f a) ↔ RealizesChildren f ((a+r)+bit p) s := by
  cases f with
  | nil =>
    simp [fmsgs,counts]
    constructor
    · rintro rfl; exact .nil _
    · intro h; cases h; rfl
  | cons t f =>
    constructor
    · intro h
      simp only [fmsgs,counts,List.mem_append] at h
      rcases h with h | h
      · by_cases ha : allows (norm a (msg t)) p false r=true
        · obtain ⟨z,hz,hneq⟩ := (allows_iff _ _ _ _).mp ha
          have ht := (message_semantics t false (a+z)).mp hz
          have htail := (counts_semantics f a p r s).mp (by simpa [ha] using h)
          simpa using RealizesChildren.cons ht ((translation_comparison a r z p false).mp hneq) htail
        · simp [ha] at h
      · by_cases ha : allows (norm a (msg t)) p true r=true
        · obtain ⟨z,hz,hneq⟩ := (allows_iff _ _ _ _).mp ha
          have ht := (message_semantics t true (a+z)).mp hz
          have hmem : s ∈ (counts p r (fmsgs f a)).map (·+1) := by simpa [ha] using h
          obtain ⟨s',hs',rfl⟩ := List.mem_map.mp hmem
          exact RealizesChildren.cons ht ((translation_comparison a r z p true).mp hneq) ((counts_semantics f a p r s').mp hs')
        · simp [ha] at h
    · intro h
      cases h with
      | @cons _ _ _ z b s ht hn htail =>
        have hm := (message_semantics t b z).mpr ht
        have ha : allows (norm a (msg t)) p b r=true := (allows_iff _ _ _ _).mpr
          ⟨z-a,by simpa [norm,add_sub_cancel4] using hm,(translation_comparison a r (z-a) p b).mpr (by simpa [add_sub_cancel4] using hn)⟩
        have hmem := (counts_semantics f a p r s).mpr htail
        simp only [fmsgs,counts,List.mem_append]
        cases b
        · exact Or.inl (by simpa [ha] using hmem)
        · exact Or.inr (by simpa [ha] using hmem)
end


-- OpenM: the internal node is matched to its (external) parent.
-- ClosedM: the parent edge is not selected. A leaf has offset a+1;
-- an internal node has offset a and exactly one matched child.
mutual
inductive OpenM : Tree → Z4 → Prop where
  | fork {a : Z4} {l r : Tree} : ClosedM l a → ClosedM r a → OpenM (fork a l r) a
inductive ClosedM : Tree → Z4 → Prop where
  | leaf (a : Z4) : ClosedM (leaf (a+1)) a
  | left {a : Z4} {l r : Tree} : OpenM l a → ClosedM r a → ClosedM (fork a l r) a
  | right {a : Z4} {l r : Tree} : ClosedM l a → OpenM r a → ClosedM (fork a l r) a
end

def SingleClass (t : Tree) (u v : Z4) : Prop :=
  (∃ a, OpenM t a ∧ u=a ∧ v=a+2) ∨ (∃ a, ClosedM t a ∧ u=a+1 ∧ v=a+1)

theorem plus_two_ne : ∀ a : Z4, a+2≠a := by decide
theorem plus_one_inj : ∀ a b : Z4, a+1=b+1 → a=b := by decide
theorem minus_one_plus_one : ∀ a : Z4, (a-1)+1=a := by decide

theorem open_of_class {t : Tree} {a : Z4} (h : SingleClass t a (a+2)) : OpenM t a := by
  rcases h with ⟨b,hb,rfl,_⟩ | ⟨b,_,h0,h1⟩
  · exact hb
  · exact False.elim (plus_two_ne a (h1.trans h0.symm))

theorem closed_of_class {t : Tree} {a : Z4} (h : SingleClass t (a+1) (a+1)) : ClosedM t a := by
  rcases h with ⟨b,_,h0,h1⟩ | ⟨b,hb,h0,h1⟩
  · exact False.elim (plus_two_ne b (h1.symm.trans h0))
  · have he := plus_one_inj a b h0
    simpa [he] using hb

theorem fmsgs_nil {f : Forest} {a : Z4} (h : fmsgs f a=[]) : f=.nil := by
  cases f <;> simp_all [fmsgs]

theorem fmsgs_two {f : Forest} {a : Z4} {m n : Msg} (h : fmsgs f a=[m,n]) :
    ∃ l r : Tree, f=.cons l (.cons r .nil) ∧ norm a (msg l)=m ∧ norm a (msg r)=n := by
  cases f with
  | nil => simp [fmsgs] at h
  | cons l f =>
    cases f with
    | nil => simp [fmsgs] at h
    | cons r f =>
      cases f with
      | nil => exact ⟨l,r,rfl,by simpa [fmsgs] using h⟩
      | cons t f => simp [fmsgs] at h

theorem codeO : codeMsg 1=pair 0 2 := rfl
theorem codeC : codeMsg 2=pair 1 1 := rfl

theorem exact_from_normal {a u v : Z4} {m : Msg} (h : norm a m=pair u v) : m=pair (a+u) (a+v) := by
  have he := congrArg (unnorm a) h
  simpa [unnorm_norm,unnorm_pair] using he

inductive ForestMem : Tree → Forest → Prop where
  | head (t : Tree) (f : Forest) : ForestMem t (.cons t f)
  | tail {t u : Tree} {f : Forest} : ForestMem t f → ForestMem t (.cons u f)

theorem branch_single (t : Tree) : ∀ (h : OddBranch t) (u v : Z4), msg t=pair u v → SingleClass t u v := by
  induction t using Tree.rec (motive_2 := fun f => ∀ t, ForestMem t f → ∀ (h : OddBranch t) (u v : Z4), msg t=pair u v → SingleClass t u v) with
  | node a f ih =>
    intro h u v hs
    change f.len%2=0 ∧ OddForest f at h
    have hnorm : output (fmsgs f a)=pair (u-a) (v-a) := by
      have he := congrArg (norm a) hs
      simpa [msg,norm_unnorm,norm_pair] using he
    have hcases := even_single_classify (fmsgs f a) (by rw [fmsgs_len]; exact h.1) (forest_common f a h.2) (u-a) (v-a) (by rw [hnorm]; exact Sub.refl _)
    rcases hcases with ⟨hf,hu,hv⟩ | ⟨hf,hu,hv⟩ | ⟨hf,hu,hv⟩
    · have he := fmsgs_nil hf
      subst f
      have h0 := (fin_sum_iff a u 0).mpr hu.symm
      have h1 := (fin_sum_iff a v 0).mpr hv.symm
      right
      refine ⟨a-1, ?_, ?_, ?_⟩
      · simpa [leaf,minus_one_plus_one] using ClosedM.leaf (a-1)
      · have ha : ∀ a : Z4, a+0=a := by decide
        rw [minus_one_plus_one,h0,ha]
      · have ha : ∀ a : Z4, a+0=a := by decide
        rw [minus_one_plus_one,h1,ha]
    · obtain ⟨l,r,hf,hl,hr⟩ := fmsgs_two hf
      subst f
      change (Forest.cons l (Forest.cons r Forest.nil)).len%2=0 ∧ OddBranch l ∧ OddBranch r ∧ True at h
      have h0 : msg l=pair (a+1) (a+1) := exact_from_normal (hl.trans codeC)
      have h1 : msg r=pair (a+1) (a+1) := exact_from_normal (hr.trans codeC)
      have hc0 := closed_of_class (ih l (.head _ _) h.2.1 (a+1) (a+1) h0)
      have hc1 := closed_of_class (ih r (.tail (.head _ _)) h.2.2.1 (a+1) (a+1) h1)
      left
      refine ⟨a,OpenM.fork hc0 hc1,?_,(fin_sum_iff a v 2).mpr hv.symm⟩
      have hz := (fin_sum_iff a u 0).mpr hu.symm
      have ha : ∀ a : Z4, a+0=a := by decide
      exact hz.trans (ha a)
    · rcases hf with hf | hf
      · obtain ⟨l,r,hf,hl,hr⟩ := fmsgs_two hf
        subst f
        change (Forest.cons l (Forest.cons r Forest.nil)).len%2=0 ∧ OddBranch l ∧ OddBranch r ∧ True at h
        have hl' : msg l=pair a (a+2) := by
          have he := exact_from_normal (hl.trans codeO)
          have ha : ∀ a : Z4, a+0=a := by decide
          simpa [ha] using he
        have hr' : msg r=pair (a+1) (a+1) := exact_from_normal (hr.trans codeC)
        right
        exact ⟨a,ClosedM.left (open_of_class (ih l (.head _ _) h.2.1 a (a+2) hl')) (closed_of_class (ih r (.tail (.head _ _)) h.2.2.1 (a+1) (a+1) hr')), (fin_sum_iff a u 1).mpr hu.symm,(fin_sum_iff a v 1).mpr hv.symm⟩
      · obtain ⟨l,r,hf,hl,hr⟩ := fmsgs_two hf
        subst f
        change (Forest.cons l (Forest.cons r Forest.nil)).len%2=0 ∧ OddBranch l ∧ OddBranch r ∧ True at h
        have hl' : msg l=pair (a+1) (a+1) := exact_from_normal (hl.trans codeC)
        have hr' : msg r=pair a (a+2) := by
          have he := exact_from_normal (hr.trans codeO)
          have ha : ∀ a : Z4, a+0=a := by decide
          simpa [ha] using he
        right
        exact ⟨a,ClosedM.right (closed_of_class (ih l (.head _ _) h.2.1 (a+1) (a+1) hl')) (open_of_class (ih r (.tail (.head _ _)) h.2.2.1 a (a+2) hr')), (fin_sum_iff a u 1).mpr hu.symm,(fin_sum_iff a v 1).mpr hv.symm⟩
  | nil =>
    rename_i t ht h u v hs
    cases ht
  | cons t f iht ihf =>
    rename_i u hu h z w hs
    cases hu with
    | head => exact iht h z w hs
    | tail hu => exact ihf u hu h z w hs

-- The reverse implications use the exact finite transitions, rather than
-- selecting minimal singleton values and assuming that they are the only ones.
theorem plus_zero4 : ∀ a : Z4, a+0=a := by decide
theorem normalizedO (a : Z4) : norm a (pair a (a+2))=codeMsg 1 := by
  rw [norm_pair,codeO]
  have h : ∀ a : Z4, a-a=0 ∧ a+2-a=2 := by decide
  rw [(h a).1,(h a).2]
theorem normalizedC (a : Z4) : norm a (pair (a+1) (a+1))=codeMsg 2 := by
  rw [norm_pair,codeC]
  have h : ∀ a : Z4, a+1-a=1 := by decide
  rw [h]

theorem leaf_msg (a : Z4) : msg (leaf a)=pair a a := by
  change unnorm a (output [])=pair a a
  rw [output_nil,unnorm_pair,plus_zero4]

theorem fork_CC_msg {a : Z4} {l r : Tree} (hl : msg l=pair (a+1) (a+1)) (hr : msg r=pair (a+1) (a+1)) : msg (fork a l r)=pair a (a+2) := by
  change unnorm a (output [norm a (msg l),norm a (msg r)])=pair a (a+2)
  rw [hl,hr,normalizedC,output_CC,unnorm_pair,plus_zero4]

theorem fork_OC_msg {a : Z4} {l r : Tree} (hl : msg l=pair a (a+2)) (hr : msg r=pair (a+1) (a+1)) : msg (fork a l r)=pair (a+1) (a+1) := by
  change unnorm a (output [norm a (msg l),norm a (msg r)])=pair (a+1) (a+1)
  rw [hl,hr,normalizedO,normalizedC,output_OC,unnorm_pair]

theorem fork_CO_msg {a : Z4} {l r : Tree} (hl : msg l=pair (a+1) (a+1)) (hr : msg r=pair a (a+2)) : msg (fork a l r)=pair (a+1) (a+1) := by
  change unnorm a (output [norm a (msg l),norm a (msg r)])=pair (a+1) (a+1)
  rw [hl,hr,normalizedC,normalizedO,output_CO,unnorm_pair]

theorem open_msg {t : Tree} {a : Z4} (h : OpenM t a) : msg t=pair a (a+2) := by
  induction h using OpenM.rec (motive_2:=fun t a _ => msg t=pair (a+1) (a+1)) with
  | fork hl hr ihl ihr => exact fork_CC_msg ihl ihr
  | leaf a => exact leaf_msg (a+1)
  | left hl hr ihl ihr => exact fork_OC_msg ihl ihr
  | right hl hr ihl ihr => exact fork_CO_msg ihl ihr

theorem closed_msg {t : Tree} {a : Z4} (h : ClosedM t a) : msg t=pair (a+1) (a+1) := by
  induction h using ClosedM.rec (motive_1:=fun t a _ => msg t=pair a (a+2)) with
  | fork hl hr ihl ihr => exact fork_CC_msg ihl ihr
  | leaf a => exact leaf_msg (a+1)
  | left hl hr ihl ihr => exact fork_OC_msg ihl ihr
  | right hl hr ihl ihr => exact fork_CO_msg ihl ihr


-- Root degree is positive and odd; all other vertices have even child count.
def OddTree : Tree → Prop
  | .node _ f => f.len%2=1 ∧ OddForest f

def Feasible (t : Tree) : Prop := ∃ z, Realizes t false z

inductive Obstruction : Tree → Prop where
  | leafRoot {a : Z4} {t : Tree} : ClosedM t a → Obstruction (.node (a+1) (.cons t .nil))
  | first {a : Z4} {l m r : Tree} : OpenM l a → ClosedM m a → ClosedM r a → Obstruction (three a l m r)
  | second {a : Z4} {l m r : Tree} : ClosedM l a → OpenM m a → ClosedM r a → Obstruction (three a l m r)
  | third {a : Z4} {l m r : Tree} : ClosedM l a → ClosedM m a → OpenM r a → Obstruction (three a l m r)

theorem feasible_iff_output (a : Z4) (f : Forest) :
    Feasible (.node a f) ↔ ∃ z, output (fmsgs f a) false z=true := by
  constructor
  · rintro ⟨z,hz⟩
    exact ⟨z-a,(message_semantics _ _ _).mpr hz⟩
  · rintro ⟨z,hz⟩
    exact ⟨a+z,(message_semantics _ _ _).mp (by simpa [msg,unnorm,sub_add_cancel4] using hz)⟩

theorem bit_fin : ∀ b : Bool, Fin.ofNat 4 b.toNat=bit b := by decide
theorem cancel_bit4 : ∀ a z : Z4, ∀ b : Bool, a+bit b ≠ z+bit b ↔ a≠z := by decide

theorem leafRoot_feasible_iff (a : Z4) (t : Tree) :
    Feasible (.node a (.cons t .nil)) ↔ ∃ b z, msg t b z=true ∧ z≠a := by
  constructor
  · rintro ⟨z,hz⟩
    cases hz with
    | @node _ _ _ _ s hc he =>
      cases hc with
      | @cons _ _ _ w b s ht hn htail =>
        cases htail
        have he' : z=a+bit b := by simpa [bit_fin] using he
        refine ⟨b,w,(message_semantics _ _ _).mpr ht,?_⟩
        rw [he'] at hn
        have hne := (cancel_bit4 a w b).mp (by simpa [bit,plus_zero4] using hn)
        exact Ne.symm hne
  · rintro ⟨b,z,hz,hneq⟩
    refine ⟨a+bit b, ?_⟩
    apply Realizes.node (s:=b.toNat)
    · have hne : a+bit b ≠ z+bit b := (cancel_bit4 a z b).mpr hneq.symm
      simpa [bit,plus_zero4] using RealizesChildren.cons ((message_semantics _ _ _).mp hz) hne (.nil _)
    · rw [bit_fin]

theorem common_sub_pair_eq {m : Msg} {u v : Z4} (h : HasCommon m) (hs : Sub m (pair u v)) : m=pair u v := by
  obtain ⟨x,y,hpar,hx,hy⟩ := h
  have hu := hs false x hx
  have hv := hs true y hy
  simp [pair] at hu hv
  subst x
  subst y
  funext b z
  cases b
  · by_cases he : z=u
    · subst z; simpa [pair] using hx
    · cases hz : m false z
      · simp [pair,he]
      · exact False.elim (he (by simpa [pair] using hs false z hz))
  · by_cases he : z=v
    · subst z; simpa [pair] using hy
    · cases hz : m true z
      · simp [pair,he]
      · exact False.elim (he (by simpa [pair] using hs true z hz))

theorem leafRoot_obstruction (a : Z4) (t : Tree) (h : OddBranch t)
    (hbad : ¬ Feasible (.node a (.cons t .nil))) : Obstruction (.node a (.cons t .nil)) := by
  have hs : Sub (msg t) (pair a a) := by
    intro b z hz
    by_cases he : z=a
    · simp [pair,he]
    · exact False.elim (hbad ((leafRoot_feasible_iff a t).mpr ⟨b,z,hz,he⟩))
  have he := common_sub_pair_eq (branch_common t h) hs
  have hc : ClosedM t (a-1) := closed_of_class (branch_single t h _ _ (by simpa [minus_one_plus_one] using he))
  simpa [minus_one_plus_one] using Obstruction.leafRoot hc

theorem forest_len_one {f : Forest} (h : f.len=1) : ∃ t, f=.cons t .nil := by
  cases f with
  | nil => simp [Forest.len] at h
  | cons t f =>
    cases f with
    | nil => exact ⟨t,rfl⟩
    | cons u f => simp [Forest.len] at h

theorem forest_len_three {f : Forest} (h : f.len=3) : ∃ l m r, f=.cons l (.cons m (.cons r .nil)) := by
  cases f with
  | nil => simp [Forest.len] at h
  | cons l f =>
    cases f with
    | nil => simp [Forest.len] at h
    | cons m f =>
      cases f with
      | nil => simp [Forest.len] at h
      | cons r f =>
        cases f with
        | nil => exact ⟨l,m,r,rfl⟩
        | cons t f => simp [Forest.len] at h; omega

theorem open_from_norm {a : Z4} {t : Tree} (h : OddBranch t) (hm : norm a (msg t)=codeMsg 1) : OpenM t a := by
  apply open_of_class (branch_single t h a (a+2) _)
  simpa [plus_zero4] using exact_from_normal (hm.trans codeO)

theorem closed_from_norm {a : Z4} {t : Tree} (h : OddBranch t) (hm : norm a (msg t)=codeMsg 2) : ClosedM t a :=
  closed_of_class (branch_single t h _ _ (exact_from_normal (hm.trans codeC)))

theorem odd_tree_failure (t : Tree) (h : OddTree t) (hbad : ¬ Feasible t) : Obstruction t := by
  cases t with
  | node a f =>
    change f.len%2=1 ∧ OddForest f at h
    by_cases hl : 5 ≤ f.len
    · exfalso
      obtain ⟨cs,hcs⟩ := choose_codes (fmsgs f a) (forest_common f a h.2)
      have hn := hcs.length
      simp [fmsgs_len] at hn
      obtain ⟨z,_,hz⟩ := large_output cs (by omega) false 0
      exact hbad ((feasible_iff_output a f).mpr ⟨z,output_mono hcs false z hz⟩)
    · have hlen : f.len=1 ∨ f.len=3 := by omega
      rcases hlen with h1 | h3
      · obtain ⟨t,rfl⟩ := forest_len_one h1
        exact leafRoot_obstruction a t h.2.1 hbad
      · obtain ⟨l,m,r,rfl⟩ := forest_len_three h3
        change _ ∧ OddBranch l ∧ OddBranch m ∧ OddBranch r ∧ True at h
        have hno : ¬ ∃ z, output [norm a (msg l),norm a (msg m),norm a (msg r)] false z=true :=
          fun he => hbad ((feasible_iff_output a _).mpr he)
        have htypes := (triple_exact _ _ _ (norm_common a (branch_common l h.2.1)) (norm_common a (branch_common m h.2.2.1)) (norm_common a (branch_common r h.2.2.2.1))).mp hno
        rcases htypes with ⟨hl,hm,hr⟩ | ⟨hl,hm,hr⟩ | ⟨hl,hm,hr⟩
        · exact Obstruction.first (open_from_norm h.2.1 hl) (closed_from_norm h.2.2.1 hm) (closed_from_norm h.2.2.2.1 hr)
        · exact Obstruction.second (closed_from_norm h.2.1 hl) (open_from_norm h.2.2.1 hm) (closed_from_norm h.2.2.2.1 hr)
        · exact Obstruction.third (closed_from_norm h.2.1 hl) (closed_from_norm h.2.2.1 hm) (open_from_norm h.2.2.2.1 hr)

theorem triple_no1 : ¬ ∃ z, output [codeMsg 1,codeMsg 2,codeMsg 2] false z=true := (noOutput_iff _).mpr (by decide)
theorem triple_no2 : ¬ ∃ z, output [codeMsg 2,codeMsg 1,codeMsg 2] false z=true := (noOutput_iff _).mpr (by decide)
theorem triple_no3 : ¬ ∃ z, output [codeMsg 2,codeMsg 2,codeMsg 1] false z=true := (noOutput_iff _).mpr (by decide)

theorem obstruction_failure {t : Tree} (h : Obstruction t) : ¬ Feasible t := by
  cases h with
  | leafRoot h =>
    intro hf
    obtain ⟨b,z,hz,hneq⟩ := (leafRoot_feasible_iff _ _).mp hf
    rw [closed_msg h] at hz
    cases b <;> simp [pair] at hz <;> exact hneq hz
  | first hl hm hr =>
    intro hf
    obtain ⟨z,hz⟩ := (feasible_iff_output _ _).mp hf
    simp only [fmsgs,open_msg hl,closed_msg hm,closed_msg hr,normalizedO,normalizedC] at hz
    exact triple_no1 ⟨z,hz⟩
  | second hl hm hr =>
    intro hf
    obtain ⟨z,hz⟩ := (feasible_iff_output _ _).mp hf
    simp only [fmsgs,closed_msg hl,open_msg hm,closed_msg hr,normalizedO,normalizedC] at hz
    exact triple_no2 ⟨z,hz⟩
  | third hl hm hr =>
    intro hf
    obtain ⟨z,hz⟩ := (feasible_iff_output _ _).mp hf
    simp only [fmsgs,closed_msg hl,closed_msg hm,open_msg hr,normalizedO,normalizedC] at hz
    exact triple_no3 ⟨z,hz⟩

theorem exact_odd_tree_obstruction (t : Tree) (h : OddTree t) : (¬ Feasible t) ↔ Obstruction t :=
  ⟨odd_tree_failure t h,obstruction_failure⟩


-- Independent matching formulation, with literal shared-edge membership.
-- An internal vertex has exactly one selected edge, a leaf none. Thus the
-- selected edges form a perfect matching of the induced internal subtree.
inductive BranchMatching : Tree → Bool → Prop where
  | leaf (a : Z4) : BranchMatching (leaf a) false
  | fork {a : Z4} {l r : Tree} {p b c : Bool} :
      BranchMatching l b → BranchMatching r c → p.toNat+b.toNat+c.toNat=1 →
      BranchMatching (fork a l r) p

inductive TreeMatching : Tree → Prop where
  | leafRoot {a : Z4} {t : Tree} : BranchMatching t false → TreeMatching (.node a (.cons t .nil))
  | threeRoot {a : Z4} {l m r : Tree} {b c d : Bool} :
      BranchMatching l b → BranchMatching m c → BranchMatching r d →
      b.toNat+c.toNat+d.toNat=1 → TreeMatching (three a l m r)

mutual
def UniformBranch (a : Z4) : Tree → Prop
  | .node off f => (off = if f.len=0 then a+1 else a) ∧ UniformForest a f
def UniformForest (a : Z4) : Forest → Prop
  | .nil => True
  | .cons t f => UniformBranch a t ∧ UniformForest a f
end

def UniformTree (a : Z4) : Tree → Prop
  | .node off f => (off = if f.len=1 then a+1 else a) ∧ UniformForest a f

theorem branch_matching_to_class {t : Tree} {p : Bool} (h : BranchMatching t p) (a : Z4) (hu : UniformBranch a t) :
    if p then OpenM t a else ClosedM t a := by
  induction h with
  | leaf off =>
    change off=a+1 ∧ True at hu
    rw [hu.1]
    exact ClosedM.leaf a
  | @fork off l r p b c hl hr hsum ihl ihr =>
    change off=a ∧ UniformBranch a l ∧ UniformBranch a r ∧ True at hu
    rw [hu.1]
    have hL := ihl hu.2.1
    have hR := ihr hu.2.2.1
    cases p <;> cases b <;> cases c <;> simp [Bool.toNat] at hsum hL hR ⊢
    · exact ClosedM.right hL hR
    · exact ClosedM.left hL hR
    · exact OpenM.fork hL hR

theorem open_to_matching {t : Tree} {a : Z4} (h : OpenM t a) : BranchMatching t true ∧ UniformBranch a t := by
  induction h using OpenM.rec (motive_2 := fun t a _ => BranchMatching t false ∧ UniformBranch a t) with
  | fork hl hr ihl ihr => exact ⟨.fork ihl.1 ihr.1 rfl, ⟨rfl,ihl.2,ihr.2,trivial⟩⟩
  | leaf a => exact ⟨.leaf _, ⟨rfl,trivial⟩⟩
  | left hl hr ihl ihr => exact ⟨.fork ihl.1 ihr.1 rfl, ⟨rfl,ihl.2,ihr.2,trivial⟩⟩
  | right hl hr ihl ihr => exact ⟨.fork ihl.1 ihr.1 rfl, ⟨rfl,ihl.2,ihr.2,trivial⟩⟩

theorem closed_to_matching {t : Tree} {a : Z4} (h : ClosedM t a) : BranchMatching t false ∧ UniformBranch a t := by
  induction h using ClosedM.rec (motive_1 := fun t a _ => BranchMatching t true ∧ UniformBranch a t) with
  | fork hl hr ihl ihr => exact ⟨.fork ihl.1 ihr.1 rfl, ⟨rfl,ihl.2,ihr.2,trivial⟩⟩
  | leaf a => exact ⟨.leaf _, ⟨rfl,trivial⟩⟩
  | left hl hr ihl ihr => exact ⟨.fork ihl.1 ihr.1 rfl, ⟨rfl,ihl.2,ihr.2,trivial⟩⟩
  | right hl hr ihl ihr => exact ⟨.fork ihl.1 ihr.1 rfl, ⟨rfl,ihl.2,ihr.2,trivial⟩⟩

theorem obstruction_to_matching {t : Tree} (h : Obstruction t) : TreeMatching t ∧ ∃ a, UniformTree a t := by
  cases h with
  | @leafRoot a t hc =>
    have h := closed_to_matching hc
    exact ⟨.leafRoot h.1, a,rfl,h.2,trivial⟩
  | @first a l m r hl hm hr =>
    have hL := open_to_matching hl
    have hM := closed_to_matching hm
    have hR := closed_to_matching hr
    exact ⟨.threeRoot hL.1 hM.1 hR.1 rfl, a,rfl,hL.2,hM.2,hR.2,trivial⟩
  | @second a l m r hl hm hr =>
    have hL := closed_to_matching hl
    have hM := open_to_matching hm
    have hR := closed_to_matching hr
    exact ⟨.threeRoot hL.1 hM.1 hR.1 rfl, a,rfl,hL.2,hM.2,hR.2,trivial⟩
  | @third a l m r hl hm hr =>
    have hL := closed_to_matching hl
    have hM := closed_to_matching hm
    have hR := open_to_matching hr
    exact ⟨.threeRoot hL.1 hM.1 hR.1 rfl, a,rfl,hL.2,hM.2,hR.2,trivial⟩

theorem matching_to_obstruction {t : Tree} (h : TreeMatching t) (a : Z4) (hu : UniformTree a t) : Obstruction t := by
  cases h with
  | @leafRoot off t ht =>
    change off=a+1 ∧ UniformBranch a t ∧ True at hu
    rw [hu.1]
    exact .leafRoot (branch_matching_to_class ht a hu.2.1)
  | @threeRoot off l m r b c d hl hm hr hsum =>
    change off=a ∧ UniformBranch a l ∧ UniformBranch a m ∧ UniformBranch a r ∧ True at hu
    rw [hu.1]
    have hL := branch_matching_to_class hl a hu.2.1
    have hM := branch_matching_to_class hm a hu.2.2.1
    have hR := branch_matching_to_class hr a hu.2.2.2.1
    cases b <;> cases c <;> cases d <;> simp [Bool.toNat] at hsum hL hM hR
    · exact .third hL hM hR
    · exact .second hL hM hR
    · exact .first hL hM hR

-- Final exact obstruction, including the two-vertex equal-offset case as
-- the empty internal perfect matching. The root may be any vertex.
theorem odd_tree_perfect_matching_iff (t : Tree) (h : OddTree t) :
    (¬ Feasible t) ↔ TreeMatching t ∧ ∃ a, UniformTree a t := by
  constructor
  · intro hn
    exact obstruction_to_matching (odd_tree_failure t h hn)
  · rintro ⟨hm,a,hu⟩
    exact obstruction_failure (matching_to_obstruction hm a hu)

-- Check the end-to-end semantics, the unbounded step, the strengthening to
-- exact singleton messages, and the final matching theorem.
#print axioms message_semantics
#print axioms large_output
#print axioms branch_single
#print axioms exact_odd_tree_obstruction
#print axioms odd_tree_perfect_matching_iff

end OddTreeExact145
