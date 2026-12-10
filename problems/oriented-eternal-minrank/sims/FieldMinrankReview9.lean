import Std

/-! Independent all-field proof of the fitting-matrix upper bound for
one-guard eternal domination. No finite computation, imported matroid theorem,
or representation restriction is used. -/
namespace FieldMinrankReview9
open Lean.Grind
set_option linter.unusedSectionVars false

variable {F V : Type} [Field F] [DecidableEq V]
abbrev Vec (V F : Type) := V → F

-- A finite linear combination with one coefficient per column index.
def comb (col : V → Vec V F) (lam : V → F) : List V → Vec V F
  | [] => fun _ => 0
  | v::I => fun a => lam v * col v a + comb col lam I a

def Span (col : V → Vec V F) (C : List V) (x : Vec V F) : Prop :=
  ∃ lam : V → F, comb col lam C = x

theorem comb_zero (col : V → Vec V F) (C : List V) :
    comb col (fun _ => 0) C = fun _ => 0 := by
  induction C with
  | nil => rfl
  | cons v C ih =>
    funext a
    simp only [comb,Semiring.zero_mul,ih]
    grind

theorem comb_add (col : V → Vec V F) (l m : V → F) (C : List V) :
    comb col (fun v => l v + m v) C = fun a => comb col l C a + comb col m C a := by
  induction C with
  | nil => funext a; simp [comb,Semiring.add_zero]
  | cons v C ih =>
    funext a
    simp only [comb,ih]
    grind

theorem comb_scale (col : V → Vec V F) (l : V → F) (k : F) (C : List V) :
    comb col (fun v => k * l v) C = fun a => k * comb col l C a := by
  induction C with
  | nil => funext a; simp [comb,Semiring.mul_zero]
  | cons v C ih =>
    funext a
    simp only [comb,ih]
    grind

def delta (v : V) : V → F := fun w => if w = v then 1 else 0

theorem delta_absent (col : V → Vec V F) (v : V) (C : List V) (hv : v ∉ C) :
    comb col (delta v) C = fun _ => 0 := by
  induction C with
  | nil => rfl
  | cons w C ih =>
    have hne : w ≠ v := fun h => hv (by simp [h])
    have hn : v ∉ C := fun h => hv (List.mem_cons_of_mem _ h)
    funext a
    simp only [comb,delta,hne,ite_false,Semiring.zero_mul,ih hn]
    grind

theorem delta_present (col : V → Vec V F) (v : V) (C : List V)
    (hn : C.Nodup) (hv : v ∈ C) : comb col (delta v) C = col v := by
  induction C with
  | nil => simp at hv
  | cons w C ih =>
    obtain ⟨hwn,hcn⟩ := List.nodup_cons.mp hn
    by_cases h : w = v
    · subst w
      funext a
      simp [comb,delta,Semiring.one_mul,delta_absent col v C hwn,Semiring.add_zero]
    · have hvc : v ∈ C := by
        rcases List.mem_cons.mp hv with he | he
        · exact False.elim (h he.symm)
        · exact he
      funext a
      simp only [comb,delta,h,ite_false,Semiring.zero_mul]
      -- restore the coefficient function for the tail induction hypothesis
      change 0 + comb col (delta v) C a = col v a
      rw [ih hcn hvc]
      grind

theorem span_zero (col : V → Vec V F) (C : List V) : Span col C (fun _ => 0) :=
  ⟨fun _ => 0,comb_zero col C⟩

theorem span_gen {col : V → Vec V F} {C : List V} (hn : C.Nodup) {v : V} (hv : v ∈ C) :
    Span col C (col v) := ⟨delta v,delta_present col v C hn hv⟩

theorem span_add {col : V → Vec V F} {C : List V} {x y : Vec V F}
    (hx : Span col C x) (hy : Span col C y) : Span col C (fun a => x a + y a) := by
  obtain ⟨l,hl⟩ := hx
  obtain ⟨m,hm⟩ := hy
  exact ⟨fun v => l v + m v,by rw [comb_add,hl,hm]⟩

theorem span_scale {col : V → Vec V F} {C : List V} {x : Vec V F}
    (k : F) (hx : Span col C x) : Span col C (fun a => k * x a) := by
  obtain ⟨l,hl⟩ := hx
  exact ⟨fun v => k * l v,by rw [comb_scale,hl]⟩

theorem span_sub {col : V → Vec V F} {C : List V} {x y : Vec V F}
    (hx : Span col C x) (hy : Span col C y) : Span col C (fun a => x a - y a) := by
  have h := span_add hx (span_scale (-1 : F) hy)
  have he : (fun a => x a + (-1 : F) * y a) = (fun a => x a - y a) := by
    funext a
    grind
  rwa [he] at h

theorem span_comb {col : V → Vec V F} {C : List V} (I : List V) (lam : V → F)
    (h : ∀ v ∈ I, Span col C (col v)) : Span col C (comb col lam I) := by
  induction I with
  | nil => exact span_zero col C
  | cons v I ih =>
    exact span_add (span_scale (lam v) (h v (by simp)))
      (ih (fun w hw => h w (List.mem_cons_of_mem v hw)))

theorem span_trans {col : V → Vec V F} {C D : List V} {x : Vec V F}
    (hx : Span col C x) (h : ∀ v ∈ C, Span col D (col v)) : Span col D x := by
  obtain ⟨l,hl⟩ := hx
  rw [← hl]
  exact span_comb C l h

-- A nonzero row of the combination has a nonzero summand.
theorem nonzero_row {col : V → Vec V F} {lam : V → F} {C : List V} {a : V}
    (h : comb col lam C a ≠ 0) : ∃ v, v ∈ C ∧ lam v ≠ 0 ∧ col v a ≠ 0 := by
  induction C with
  | nil => exact False.elim (h rfl)
  | cons v C ih =>
    by_cases hz : lam v * col v a = 0
    · have htail : comb col lam C a ≠ 0 := by
        intro he
        apply h
        simp [comb,hz,he,Semiring.add_zero]
      obtain ⟨w,hw,hwl,hwa⟩ := ih htail
      exact ⟨w,List.mem_cons_of_mem v hw,hwl,hwa⟩
    · exact ⟨v,by simp,fun he => hz (by simp [he,Semiring.zero_mul]),
        fun he => hz (by simp [he,Semiring.mul_zero])⟩

-- Isolate the chosen term; the erase operation is literal list erase.
theorem comb_erase (col : V → Vec V F) (lam : V → F) (C : List V) (v : V)
    (hv : v ∈ C) : comb col lam C = fun a => lam v * col v a + comb col lam (C.erase v) a := by
  induction C with
  | nil => simp at hv
  | cons w C ih =>
    by_cases h : w = v
    · subst w; simp [comb]
    · have hvc : v ∈ C := by
        rcases List.mem_cons.mp hv with he | he
        · exact False.elim (h he.symm)
        · exact he
      funext a
      simp only [comb,List.erase_cons,beq_iff_eq,h,ite_false,ih hvc]
      grind

-- All old columns remain spanned after a genuine one-guard exchange.
theorem exchange_span {col : V → Vec V F} {C : List V} {u v : V} {lam : V → F}
    (hn : C.Nodup) (hu : u ∉ C) (hv : v ∈ C)
    (hl : comb col lam C = col u) (hlv : lam v ≠ 0) :
    ∀ x ∈ C, Span col (u :: C.erase v) (col x) := by
  have hnnew : (u :: C.erase v).Nodup :=
    List.nodup_cons.mpr ⟨fun h => hu (List.mem_of_mem_erase h),hn.erase v⟩
  have hrest : Span col (u :: C.erase v) (comb col lam (C.erase v)) :=
    span_comb _ _ (fun x hx => span_gen hnnew (List.mem_cons_of_mem u hx))
  have huSpan : Span col (u :: C.erase v) (col u) := span_gen hnnew (by simp)
  have hsolve : (fun a => (lam v)⁻¹ * (col u a - comb col lam (C.erase v) a)) = col v := by
    funext a
    have he := congrFun (hl.symm.trans (comb_erase col lam C v hv)) a
    have hi := Field.inv_mul_cancel hlv
    -- The inverse solves the isolated nonzero coefficient over any field.
    grind
  have hvSpan := span_scale (lam v)⁻¹ (span_sub huSpan hrest)
  rw [hsolve] at hvSpan
  intro x hx
  by_cases he : x = v
  · simpa [he] using hvSpan
  · exact span_gen hnnew (List.mem_cons_of_mem u ((List.mem_erase_of_ne he).mpr hx))

-- Game model: a nonempty family of distinct placements of exactly g
-- guards, each closed under a legal response to every unoccupied attack.
def LegalFamily (arc : V → V → Prop) (g : Nat) (W : List V → Prop) : Prop :=
  (∃ C, W C) ∧ ∀ C, W C → C.length = g ∧ C.Nodup ∧
    ∀ u, u ∉ C → ∃ v, v ∈ C ∧ arc v u ∧ W (u :: C.erase v)

def SpanningPlacement (col : V → Vec V F) (g : Nat) (C : List V) : Prop :=
  C.length = g ∧ C.Nodup ∧ ∀ u, Span col C (col u)

/-- A fitting matrix over an arbitrary field gives a winning family of
    size equal to any distinct spanning list, in particular column rank. -/
theorem field_strategy (col : V → Vec V F) (arc : V → V → Prop) (g : Nat)
    (diag : ∀ u, col u u ≠ 0)
    (fits : ∀ u v, u ≠ v → col v u ≠ 0 → arc v u)
    (basis : ∃ C, SpanningPlacement col g C) :
    LegalFamily arc g (SpanningPlacement col g) := by
  refine ⟨basis,?_⟩
  intro C hC
  obtain ⟨hl,hn,hspan⟩ := hC
  refine ⟨hl,hn,?_⟩
  intro u hu
  obtain ⟨lam,he⟩ := hspan u
  have hnon : comb col lam C u ≠ 0 := by rw [he]; exact diag u
  obtain ⟨v,hv,hlv,hcv⟩ := nonzero_row hnon
  have hne : u ≠ v := fun h => hu (h ▸ hv)
  refine ⟨v,hv,fits u v hne hcv,?_,?_,?_⟩
  · have hlen := List.length_erase_of_mem hv
    have hp : C.length > 0 := by cases C with
      | nil => simp at hv
      | cons x xs => simp
    simp only [List.length_cons]; omega
  · exact List.nodup_cons.mpr ⟨fun h => hu (List.mem_of_mem_erase h),hn.erase v⟩
  · intro x
    exact span_trans (hspan x) (exchange_span hn hu hv he hlv)

-- Define column rank as the minimum size of a distinct spanning set.
def ColumnRank (col : V → Vec V F) (g : Nat) : Prop :=
  (∃ C, SpanningPlacement col g C) ∧
  ∀ h, (∃ C, SpanningPlacement col h C) → g ≤ h

def Fits (col : V → Vec V F) (arc : V → V → Prop) : Prop :=
  (∀ u, col u u ≠ 0) ∧ (∀ u v, u ≠ v → col v u ≠ 0 → arc v u)

def Minrank (arc : V → V → Prop) (g : Nat) : Prop :=
  (∃ col : V → Vec V F, Fits col arc ∧ ColumnRank col g) ∧
  ∀ (col : V → Vec V F) h, Fits col arc → ColumnRank col h → g ≤ h

theorem nat_least (p : Nat → Prop) (hex : ∃ n, p n) :
    ∃ n, p n ∧ ∀ m, p m → n ≤ m := by
  classical
  obtain ⟨n,hn⟩ := hex
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ m, m < n ∧ p m
    · obtain ⟨m,hm,hpm⟩ := h
      exact ih m hm hpm
    · refine ⟨n,hn,?_⟩
      intro m hpm
      have he : ¬ m < n := fun hmn => h ⟨m,hmn,hpm⟩
      omega

theorem rank_exists (n : Nat) (col : Fin n → Vec (Fin n) F) :
    ∃ g, ColumnRank col g := by
  apply nat_least (fun g => ∃ C, SpanningPlacement col g C)
  refine ⟨(List.finRange n).length,List.finRange n,rfl,List.nodup_finRange n,?_⟩
  intro u
  exact span_gen (List.nodup_finRange n) (List.mem_finRange u)

theorem minrank_exists (n : Nat) (arc : Fin n → Fin n → Prop) :
    ∃ g, Minrank (F:=F) arc g := by
  classical
  have h : ∃ g, ∃ col : Fin n → Vec (Fin n) F, Fits col arc ∧ ColumnRank col g := by
    let col : Fin n → Vec (Fin n) F := fun v a => if v = a then 1 else 0
    obtain ⟨g,hg⟩ := rank_exists n col
    refine ⟨g,col,?_,hg⟩
    constructor
    · intro u; simpa [col] using (Ne.symm (Field.zero_ne_one (α:=F)))
    · intro u v huv hv
      exact False.elim (hv (by simp [col,Ne.symm huv]))
  obtain ⟨g,hg,hmin⟩ := nat_least _ h
  exact ⟨g,hg,fun col r hf hr => hmin r ⟨col,hf,hr⟩⟩

/-- Literal minrank upper bound, including the existence of the rank
    minimum for every finite digraph. -/
theorem minrank_winning (arc : V → V → Prop) (g : Nat)
    (hr : Minrank (F:=F) arc g) : ∃ W, LegalFamily arc g W := by
  obtain ⟨⟨col,hfit,hcol⟩,_⟩ := hr
  exact ⟨SpanningPlacement col g,field_strategy col arc g hfit.1 hfit.2 hcol.1⟩

theorem finite_minrank_bound (n : Nat) (arc : Fin n → Fin n → Prop) :
    ∃ g, Minrank (F:=F) arc g ∧ ∃ W, LegalFamily arc g W := by
  obtain ⟨g,hg⟩ := minrank_exists (F:=F) n arc
  exact ⟨g,hg,minrank_winning arc g hg⟩

#print axioms exchange_span
#print axioms field_strategy
#print axioms rank_exists
#print axioms minrank_exists
#print axioms finite_minrank_bound
end FieldMinrankReview9
