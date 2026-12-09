import Std
open Lean

/-! Finite root count for systems X_i^(D_i) = P_i(X), where every monomial
in P_i has total degree < D_i. The algebra is over an arbitrary field.
No measure theory or martingale duality is encoded here. -/
namespace DistinctPowerRootsAgent18

universe u v w
variable {F : Type u} [Grind.Field F] {I : Type v} {X : Type w}

-- Linear span of a family of functions, using only field operations.
inductive LSpan (P : (X → F) → Prop) : (X → F) → Prop where
  | gen {f} : P f → LSpan P f
  | zero : LSpan P (fun _ => 0)
  | add {f g} : LSpan P f → LSpan P g → LSpan P (fun x => f x + g x)
  | scale (a : F) {f} : LSpan P f → LSpan P (fun x => a * f x)

def mon (z : X → I → F) : List I → X → F
  | [], _ => 1
  | i::is, x => z x i * mon z is x

def poly (z : X → I → F) : List (F × List I) → X → F
  | [], _ => 0
  | t::ts, x => t.1 * mon z t.2 x + poly z ts x

theorem mon_append (z : X → I → F) (a b : List I) (x : X) :
    mon z (a++b) x = mon z a x * mon z b x := by
  induction a with
  | nil => simp [mon]; grind
  | cons i is ih => simp only [List.cons_append, mon, ih]; grind

theorem mon_replicate (z : X → I → F) (i : I) (n : Nat) (x : X) :
    mon z (List.replicate n i) x = z x i ^ n := by
  induction n with
  | zero => simp [List.replicate, mon, Grind.Semiring.pow_zero]
  | succ n ih => simp only [List.replicate_succ, mon, ih, Grind.Semiring.pow_succ]; grind

theorem pow_add' (a : F) (m n : Nat) : a^(m+n) = a^m*a^n := by
  induction n with
  | zero => simp [Grind.Semiring.pow_zero]; grind
  | succ n ih => simp only [Nat.add_succ, Grind.Semiring.pow_succ, ih]; grind

variable [DecidableEq I]

def without (i : I) (xs : List I) : List I := xs.filter (fun j => j != i)

theorem count_without_length (i : I) (xs : List I) :
    xs.count i + (without i xs).length = xs.length := by
  induction xs with
  | nil => simp [without]
  | cons j js ih =>
    by_cases h : j = i
    · subst j; simp [without, List.count_cons, ih] at *; omega
    · simp [without, List.count_cons, h, ih] at *; omega

theorem mon_count_without (z : X → I → F) (i : I) (xs : List I) (x : X) :
    mon z xs x = z x i ^ xs.count i * mon z (without i xs) x := by
  induction xs with
  | nil => simp [without, mon, Grind.Semiring.pow_zero]; grind
  | cons j js ih =>
    by_cases h : j=i
    · subst j
      simp [without, List.count_cons, mon, Grind.Semiring.pow_succ] at *
      grind
    · simp [without, List.count_cons, h, mon] at *
      grind

theorem count_without_le (i j : I) (xs : List I) :
    (without i xs).count j ≤ xs.count j := by
  induction xs with
  | nil => simp [without]
  | cons a as ih =>
    by_cases h : a=i
    · subst a; simp [without, List.count_cons] at *; split <;> omega
    · simp [without, List.count_cons, h] at *; omega

theorem mem_without {i j : I} {xs : List I} (h : j ∈ without i xs) :
    j ∈ xs ∧ j ≠ i := by
  simpa [without] using List.mem_filter.mp h

def admissible (D : I → Nat) (xs : List I) : Prop := ∀ i, xs.count i < D i

def basisWords (D : I → Nat) : List I → List (List I)
  | [] => [[]]
  | i::is => (List.range (D i)).flatMap (fun n =>
      (basisWords D is).map (fun w => List.replicate n i ++ w))

def basisBound (D : I → Nat) : List I → Nat
  | [] => 1
  | i::is => D i * basisBound D is

theorem flatMap_constant_length {A : Type u} {B : Type v} (ls : List A) (f : A → List B) (m : Nat)
    (h : ∀ a ∈ ls, (f a).length=m) : (ls.flatMap f).length=ls.length*m := by
  induction ls with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hr : ∀ b ∈ as, (f b).length=m := fun b hb => h b (by simp [hb])
    simp [List.flatMap_cons, ha, ih hr, Nat.add_mul, Nat.succ_mul, Nat.add_comm]

theorem basis_length (D : I → Nat) (vars : List I) :
    (basisWords D vars).length = basisBound D vars := by
  induction vars with
  | nil => simp [basisWords, basisBound]
  | cons i is ih =>
    simp only [basisWords, basisBound]
    rw [flatMap_constant_length _ _ (basisBound D is)]
    · simp
    · intro a ha; simp [ih]

theorem canonical_mon (z : X → I → F) (D : I → Nat) (vars xs : List I)
    (hc : ∀ i ∈ xs, i ∈ vars) (ha : admissible D xs) :
    ∃ ys ∈ basisWords D vars, mon z xs = mon z ys := by
  induction vars generalizing xs with
  | nil =>
    have he : xs=[] := by
      cases xs with
      | nil => rfl
      | cons a as => have h := hc a (by simp); simp at h
    subst xs; exact ⟨[], by simp [basisWords], rfl⟩
  | cons i is ih =>
    have hc' : ∀ j ∈ without i xs, j ∈ is := by
      intro j hj
      have hm := mem_without hj
      have hh := hc j hm.1
      simpa [hm.2] using hh
    have ha' : admissible D (without i xs) := fun j =>
      Nat.lt_of_le_of_lt (count_without_le i j xs) (ha j)
    obtain ⟨ys,hy,he⟩ := ih (without i xs) hc' ha'
    refine ⟨List.replicate (xs.count i) i ++ ys, ?_, ?_⟩
    · simp only [basisWords, List.mem_flatMap, List.mem_range, List.mem_map]
      exact ⟨xs.count i, ha i, ys, hy, rfl⟩
    · funext x
      rw [mon_count_without z i xs x, mon_append, mon_replicate, he]

def Gen (z : X → I → F) (D : I → Nat) (vars : List I) (f : X → F) : Prop :=
  f ∈ (basisWords D vars).map (mon z)

-- Once every smaller monomial lies in the span, multiply a lower-degree
-- polynomial by a fixed monomial and distribute term by term.
theorem span_poly_mul (P : (X→F)→Prop) (z : X → I → F) (rest : List I)
    (ts : List (F × List I))
    (h : ∀ t ∈ ts, LSpan P (mon z (rest++t.2))) :
    LSpan P (fun x => mon z rest x * poly z ts x) := by
  induction ts with
  | nil =>
    have e : (fun x => mon z rest x * poly z [] x) = (fun _ => (0:F)) := by
      funext x; simp [poly]; grind
    rw [e]; exact .zero
  | cons t ts ih =>
    have h1 := LSpan.scale t.1 (h t (by simp))
    have h2 := ih (fun q hq => h q (by simp [hq]))
    have h3 := LSpan.add h1 h2
    have e : (fun x => mon z rest x * poly z (t::ts) x) =
        (fun x => t.1 * mon z (rest++t.2) x + mon z rest x * poly z ts x) := by
      funext x; simp only [poly, mon_append]; grind
    rw [e]; exact h3

-- Main algebraic reduction: every monomial of any degree evaluates in the
-- finite span of canonical words of exponents strictly below their bounds.
theorem mon_reduction (z : X→I→F) (D : I→Nat) (vars : List I)
    (cover : ∀ i, i ∈ vars) (rhs : I→List (F×List I))
    (hD : ∀ i, 0<D i)
    (hdegree : ∀ i t, t ∈ rhs i → t.2.length<D i)
    (heq : ∀ i x, z x i ^ D i = poly z (rhs i) x) (xs : List I) :
    LSpan (Gen z D vars) (mon z xs) := by
  have aux : ∀ n : Nat, ∀ xs : List I, xs.length=n → LSpan (Gen z D vars) (mon z xs) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro xs hn
      by_cases ha : admissible D xs
      · obtain ⟨ys,hy,hxy⟩ := canonical_mon z D vars xs (fun i _ => cover i) ha
        rw [hxy]
        exact .gen (List.mem_map.mpr ⟨ys,hy,rfl⟩)
      · have hb : ∃ i, D i ≤ xs.count i := by
          apply Classical.byContradiction
          intro hn
          apply ha
          intro i
          exact Nat.lt_of_not_ge (fun hh => hn ⟨i,hh⟩)
        obtain ⟨i,hi⟩ := hb
        let rest := List.replicate (xs.count i-D i) i ++ without i xs
        have hl : rest.length+D i=xs.length := by
          have hh := count_without_length i xs
          simp [rest]; omega
        have hh : ∀ t ∈ rhs i, LSpan (Gen z D vars) (mon z (rest++t.2)) := by
          intro t ht
          apply ih (rest++t.2).length
          · have hd := hdegree i t ht; simp; omega
          · rfl
        have hs := span_poly_mul (Gen z D vars) z rest (rhs i) hh
        have e : mon z xs = (fun x => mon z rest x * poly z (rhs i) x) := by
          funext x
          rw [← heq i x, mon_count_without z i xs x, mon_append, mon_replicate]
          have hcount : xs.count i=(xs.count i-D i)+D i := by omega
          have hp : z x i ^ xs.count i = z x i ^ (xs.count i-D i) * z x i ^ D i := by
            calc
              _ = z x i ^ ((xs.count i-D i)+D i) := congrArg (fun k : Nat => z x i ^ k) hcount
              _ = _ := pow_add' _ _ _
          rw [hp]
          grind
        rw [e]; exact hs
  exact aux xs.length xs rfl


-- A finite family of generators that spans all F^n must have at least n
-- entries. Proved by coordinate pivot elimination, without matrix libraries.
theorem span_zero_coord (gs : List (X→F)) (x : X)
    (hz : ∀ g ∈ gs, g x=0) {f : X→F}
    (hf : LSpan (fun g => g ∈ gs) f) : f x=0 := by
  induction hf with
  | gen hm => exact hz _ hm
  | zero => rfl
  | add h1 h2 ih1 ih2 => simp [ih1,ih2]; grind
  | scale a h ih => simp [ih]; grind

theorem span_rank (n : Nat) (gs : List (Fin n→F))
    (h : ∀ f : Fin n→F, LSpan (fun g => g ∈ gs) f) : n≤gs.length := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hp : ∃ g ∈ gs, g 0 ≠ 0 := by
      apply Classical.byContradiction
      intro hn
      have hz : ∀ g ∈ gs, g 0=0 := by
        intro g hg
        by_cases he : g 0=0
        · exact he
        · exact False.elim (hn ⟨g,hg,he⟩)
      have hh := span_zero_coord gs 0 hz (h (fun _=>1))
      grind
    obtain ⟨g,hg,hg0⟩ := hp
    obtain ⟨pre,post,he⟩ := List.mem_iff_append.mp hg
    let rest := pre++post
    let proj : (Fin (n+1)→F)→(Fin n→F) := fun v i =>
      v i.succ - (v 0/g 0)*g i.succ
    let gs' := rest.map proj
    have project {f : Fin (n+1)→F} (hf : LSpan (fun v => v ∈ gs) f) :
        LSpan (fun w => w ∈ gs') (proj f) := by
      induction hf with
      | @gen v hv =>
        have hv' : v ∈ pre++g::post := he ▸ hv
        rw [List.mem_append, List.mem_cons] at hv'
        rcases hv' with hv' | hv' | hv'
        · exact .gen (List.mem_map.mpr ⟨_,List.mem_append_left _ hv',rfl⟩)
        · subst v
          have e : proj g = (fun _ => 0) := by
            funext i; dsimp [proj]; grind
          rw [e]; exact .zero
        · exact .gen (List.mem_map.mpr ⟨_,List.mem_append_right _ hv',rfl⟩)
      | zero =>
        have e : proj (fun _=>0)=(fun _=>0) := by
          funext i; dsimp [proj]; grind
        rw [e]; exact .zero
      | @add a b ha hb ia ib =>
        have e : proj (fun x=>a x+b x)=(fun i=>proj a i+proj b i) := by
          funext i; dsimp [proj]; grind
        rw [e]; exact .add ia ib
      | @scale c a ha ia =>
        have e : proj (fun x=>c*a x)=(fun i=>c*proj a i) := by
          funext i; dsimp [proj]; grind
        rw [e]; exact .scale c ia
    have hall : ∀ f : Fin n→F, LSpan (fun w => w ∈ gs') f := by
      intro f
      let lift : Fin (n+1)→F := Fin.cases 0 f
      have hh := project (h lift)
      have e : proj lift=f := by
        funext i
        simp [proj,lift]
        grind
      rw [e] at hh
      exact hh
    have hlen := ih gs' hall
    have hlen' : gs'.length+1=gs.length := by simp [gs',rest,he]; omega
    omega

-- Span of all monomials is an algebra; interpolation therefore needs no
-- preexisting polynomial or vector-space library.
def AllMon (z : X→I→F) (f : X→F) : Prop := ∃ w : List I, f=mon z w

theorem span_mono_mul (z : X→I→F) (w : List I) {f : X→F}
    (hf : LSpan (AllMon z) f) : LSpan (AllMon z) (fun x=>mon z w x*f x) := by
  induction hf with
  | @gen f h =>
    obtain ⟨v,he⟩ := h
    rw [he]
    have e : (fun x=>mon z w x*mon z v x)=mon z (w++v) := by
      funext x; exact (mon_append z w v x).symm
    rw [e]; exact .gen ⟨_,rfl⟩
  | zero =>
    have e : (fun x=>mon z w x*(0:F))=(fun _=>0) := by funext x; grind
    rw [e]; exact .zero
  | @add a b ha hb ia ib =>
    have e : (fun x=>mon z w x*(a x+b x))=(fun x=>mon z w x*a x+mon z w x*b x) := by
      funext x; grind
    rw [e]; exact .add ia ib
  | @scale c a ha ia =>
    have e : (fun x=>mon z w x*(c*a x))=(fun x=>c*(mon z w x*a x)) := by
      funext x; grind
    rw [e]; exact .scale c ia

theorem allMon_mul (z : X→I→F) {f g : X→F}
    (hf : LSpan (AllMon z) f) (hg : LSpan (AllMon z) g) :
    LSpan (AllMon z) (fun x=>f x*g x) := by
  induction hf with
  | @gen f h => obtain ⟨v,he⟩ := h; rw [he]; exact span_mono_mul z v hg
  | zero =>
    have e : (fun x=>(0:F)*g x)=(fun _=>0) := by funext x; grind
    rw [e]; exact .zero
  | @add a b ha hb ia ib =>
    have e : (fun x=>(a x+b x)*g x)=(fun x=>a x*g x+b x*g x) := by funext x; grind
    rw [e]; exact .add ia ib
  | @scale c a ha ia =>
    have e : (fun x=>(c*a x)*g x)=(fun x=>c*(a x*g x)) := by funext x; grind
    rw [e]; exact .scale c ia

theorem allMon_const (z : X→I→F) (c : F) : LSpan (AllMon z) (fun _=>c) := by
  have h := LSpan.scale c (LSpan.gen (P:=AllMon z) (f:=mon z []) ⟨[],rfl⟩)
  have e : (fun x=>c*mon z [] x)=(fun _=>c) := by funext x; simp [mon]; grind
  rw [e] at h; exact h

theorem allMon_coord (z : X→I→F) (i : I) : LSpan (AllMon z) (fun x=>z x i) := by
  have e : (fun x=>z x i)=mon z [i] := by funext x; simp [mon]; grind
  rw [e]; exact .gen ⟨_,rfl⟩

def prodFun (ls : List (X→F)) : X→F
  | x => match ls with
    | [] => 1
    | f::fs => f x * prodFun fs x

def sumFun (ls : List (X→F)) : X→F
  | x => match ls with
    | [] => 0
    | f::fs => f x + sumFun fs x

theorem span_sum (P : (X→F)→Prop) (ls : List (X→F))
    (h : ∀ f ∈ ls, LSpan P f) : LSpan P (sumFun ls) := by
  induction ls with
  | nil => exact .zero
  | cons f fs ih => exact .add (h f (by simp)) (ih (fun g hg=>h g (by simp [hg])))

theorem allMon_prod (z : X→I→F) (ls : List (X→F))
    (h : ∀ f ∈ ls, LSpan (AllMon z) f) : LSpan (AllMon z) (prodFun ls) := by
  induction ls with
  | nil => exact allMon_const z 1
  | cons f fs ih => exact allMon_mul z (h f (by simp)) (ih (fun g hg=>h g (by simp [hg])))

theorem prod_all_one (ls : List (X→F)) (x : X) (h : ∀ f ∈ ls, f x=1) :
    prodFun ls x=1 := by
  induction ls with
  | nil => rfl
  | cons f fs ih =>
    have h1 := h f (by simp)
    have h2 := ih (fun g hg=>h g (by simp [hg]))
    simp [prodFun,h1,h2]; grind

theorem prod_has_zero (ls : List (X→F)) (x : X) (h : ∃ f ∈ ls, f x=0) :
    prodFun ls x=0 := by
  induction ls with
  | nil => simp at h
  | cons f fs ih =>
    obtain ⟨g,hg,hg0⟩ := h
    rw [List.mem_cons] at hg
    rcases hg with he|hr
    · subst g; simp [prodFun,hg0]; grind
    · have h2 := ih ⟨g,hr,hg0⟩; simp [prodFun,h2]; grind

-- Polynomial interpolation on finitely many distinct points.
theorem allMon_delta (n : Nat) (z : Fin n→I→F)
    (hinj : ∀ x y, z x=z y → x=y) (i : Fin n) :
    LSpan (AllMon z) (fun x => if x=i then 1 else 0) := by
  classical
  have sep (j : Fin n) (hj : j≠i) : ∃ k : I, z i k ≠ z j k := by
    apply Classical.byContradiction
    intro hn
    have he : z i=z j := by
      funext k
      by_cases h : z i k=z j k
      · exact h
      · exact False.elim (hn ⟨k,h⟩)
    exact hj (hinj _ _ he).symm
  let factor (j : Fin n) : Fin n→F := if hj : j=i then fun _=>1 else
    let k := Classical.choose (sep j hj)
    fun x => (z x k-z j k)/(z i k-z j k)
  have hf (j : Fin n) : LSpan (AllMon z) (factor j) := by
    by_cases hj : j=i
    · simp [factor,hj]; exact allMon_const z 1
    · let k := Classical.choose (sep j hj)
      have hh := LSpan.add (allMon_coord z k) (allMon_const z (-z j k))
      have hs := LSpan.scale (1/(z i k-z j k)) hh
      have e : factor j=(fun x=>1/(z i k-z j k)*(z x k+-z j k)) := by
        funext x; simp only [factor,dif_neg hj]; dsimp [k]; grind
      rw [e]; exact hs
  have hi (j : Fin n) : factor j i=1 := by
    by_cases hj : j=i
    · simp [factor,hj]
    · have hk := Classical.choose_spec (sep j hj)
      simp only [factor,dif_neg hj]
      grind
  have hj0 (j : Fin n) (hj : j≠i) : factor j j=0 := by
    simp only [factor,dif_neg hj]
    grind
  let fs := (List.finRange n).map factor
  have hprod := allMon_prod z fs (by
    intro f hm
    obtain ⟨j,hj,he⟩ := List.mem_map.mp hm
    rw [←he]; exact hf j)
  have e : prodFun fs=(fun x=>if x=i then 1 else 0) := by
    funext x
    by_cases hx : x=i
    · subst x
      simp only [if_pos rfl]
      apply prod_all_one
      intro f hm
      obtain ⟨j,hj,he⟩ := List.mem_map.mp hm
      rw [←he]; exact hi j
    · simp only [if_neg hx]
      apply prod_has_zero
      exact ⟨factor x,List.mem_map.mpr ⟨x,by simp,rfl⟩,hj0 x hx⟩
  rw [e] at hprod; exact hprod

theorem sum_single (ls : List (Fin n)) (hn : ls.Nodup) (x : Fin n) (f : Fin n→F) :
    sumFun (ls.map (fun i y => f i*(if y=i then 1 else 0))) x =
      if x ∈ ls then f x else 0 := by
  induction ls with
  | nil => simp [sumFun]
  | cons i is ih =>
    have hn' := List.nodup_cons.mp hn
    by_cases hx : x=i
    · subst x
      simp [sumFun,ih hn'.2,hn'.1]; grind
    · by_cases hm : x ∈ is
      · simp [sumFun,ih hn'.2,hx,hm]; grind
      · simp [sumFun,ih hn'.2,hx,hm]; grind

theorem allMon_spans (n : Nat) (z : Fin n→I→F)
    (hinj : ∀ x y, z x=z y → x=y) (f : Fin n→F) : LSpan (AllMon z) f := by
  let ls := (List.finRange n).map (fun i y=>f i*(if y=i then 1 else 0))
  have hs := span_sum (AllMon z) ls (by
    intro g hg
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hg
    rw [←he]; exact .scale (f i) (allMon_delta n z hinj i))
  have e : sumFun ls=f := by
    funext x
    rw [show sumFun ls x = _ from sum_single (List.finRange n) (List.nodup_finRange n) x f]
    simp
  rw [e] at hs; exact hs

-- FULL finite-cardinality conclusion for any finite list of distinct roots.
-- Since any set with more roots would have a finite injective enumeration of
-- one more than the bound, this is exactly the algebraic root bound.
theorem finite_root_bound (n : Nat) (z : Fin n→I→F) (D : I→Nat)
    (vars : List I) (cover : ∀ i, i ∈ vars)
    (rhs : I→List (F×List I)) (hD : ∀ i, 0<D i)
    (hdegree : ∀ i t, t ∈ rhs i → t.2.length<D i)
    (heq : ∀ i x, z x i^D i=poly z (rhs i) x)
    (hinj : ∀ x y, z x=z y → x=y) : n≤basisBound D vars := by
  have hall (f : Fin n→F) : LSpan (Gen z D vars) f := by
    have hs := allMon_spans n z hinj f
    induction hs with
    | @gen f hf => obtain ⟨w,he⟩ := hf; rw [he]; exact mon_reduction z D vars cover rhs hD hdegree heq w
    | zero => exact .zero
    | add h1 h2 ih1 ih2 => exact .add ih1 ih2
    | scale a h ih => exact .scale a ih
  have h := span_rank n ((basisWords D vars).map (mon z)) hall
  simpa [basis_length] using h

end DistinctPowerRootsAgent18

#print axioms DistinctPowerRootsAgent18.basis_length
#print axioms DistinctPowerRootsAgent18.mon_reduction
#print axioms DistinctPowerRootsAgent18.span_rank
#print axioms DistinctPowerRootsAgent18.allMon_spans
#print axioms DistinctPowerRootsAgent18.finite_root_bound
