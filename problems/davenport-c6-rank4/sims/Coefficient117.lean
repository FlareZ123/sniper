import Std
open Lean.Grind

/-! Signed subset-sum coefficient function on (Fin 5)^4.
All list occurrences are independently selected.  No finite census or
additional axiom is used for the degree/translation/complement arguments. -/
namespace DavenportCoefficient117
abbrev F := Fin 5
abbrev V := Fin 4 → F
abbrev Mon := F × List (Fin 4)
abbrev Poly := List Mon

def zeroV : V := fun _ => 0
def addV (a b : V) : V := fun k => a k+b k
def subV (a b : V) : V := fun k => a k-b k

def product (is : List (Fin 4)) (x : V) : F :=
  match is with
  | [] => 1
  | i::is => x i * product is x

def eval (p : Poly) (x : V) : F :=
  match p with
  | [] => 0
  | (c,is)::p => c * product is x + eval p x

def degreeLE (d : Nat) (p : Poly) : Prop := ∀ m ∈ p, m.2.length ≤ d

def scale (a : F) (p : Poly) : Poly := p.map fun (c,is) => (a*c,is)
def varMul (i : Fin 4) (p : Poly) : Poly := p.map fun (c,is) => (c,i::is)

theorem eval_append (p q : Poly) (x : V) : eval (p++q) x = eval p x+eval q x := by
  induction p with
  | nil => simp [eval]
  | cons m p ih => rcases m with ⟨c,is⟩; simp only [List.cons_append,eval,ih]; grind

theorem eval_scale (a : F) (p : Poly) (x : V) : eval (scale a p) x = a*eval p x := by
  induction p with
  | nil => simp [scale,eval,Fin.mul_zero]
  | cons m p ih => rcases m with ⟨c,is⟩; simp only [scale,List.map_cons,eval] at ih ⊢; grind

theorem eval_varMul (i : Fin 4) (p : Poly) (x : V) : eval (varMul i p) x = x i*eval p x := by
  induction p with
  | nil => simp [varMul,eval,Fin.mul_zero]
  | cons m p ih => rcases m with ⟨c,is⟩; simp only [varMul,List.map_cons,eval,product] at ih ⊢; grind

theorem degree_append {d : Nat} {p q : Poly} (hp : degreeLE d p) (hq : degreeLE d q) :
    degreeLE d (p++q) := by
  intro m hm; rcases List.mem_append.mp hm with hm|hm
  · exact hp m hm
  · exact hq m hm

theorem degree_scale {d : Nat} {p : Poly} (hp : degreeLE d p) (a : F) : degreeLE d (scale a p) := by
  intro m hm
  unfold scale at hm
  obtain ⟨⟨c,is⟩,hmem,heq⟩ := List.mem_map.mp hm
  rw [← heq]
  exact hp (c,is) hmem

theorem degree_varMul {d : Nat} {p : Poly} (hp : degreeLE d p) (i : Fin 4) : degreeLE (d+1) (varMul i p) := by
  intro m hm
  unfold varMul at hm
  obtain ⟨⟨c,is⟩,hmem,heq⟩ := List.mem_map.mp hm
  rw [← heq]
  have h := hp (c,is) hmem
  simp only [List.length_cons] at *; omega

theorem degree_mono {d e : Nat} {p : Poly} (h : d ≤ e) (hp : degreeLE d p) : degreeLE e p :=
  fun m hm => Nat.le_trans (hp m hm) h

-- Telescoping the product difference removes one coordinate factor.
-- D_a (X_i M) = a_i M + (X_i-a_i) D_a M.
def diffMon (a : V) (is : List (Fin 4)) : Poly :=
  match is with
  | [] => []
  | i::is => [(a i,is)] ++ varMul i (diffMon a is) ++ scale (-a i) (diffMon a is)

theorem eval_diffMon (a x : V) (is : List (Fin 4)) :
    eval (diffMon a is) x = product is x - product is (subV x a) := by
  induction is with
  | nil => simp [diffMon,eval,product]
  | cons i is ih =>
    simp only [diffMon,eval_append,eval,eval_varMul,eval_scale,ih,product,subV]
    grind

theorem degree_diffMon (a : V) (is : List (Fin 4)) (m : Mon) (hm : m ∈ diffMon a is) : m.2.length < is.length := by
  induction is generalizing m with
  | nil => simp [diffMon] at hm
  | cons i is ih =>
    simp only [diffMon,List.mem_append,List.mem_singleton] at hm
    rcases hm with (hm|hm)|hm
    · subst m; simp
    · unfold varMul at hm
      obtain ⟨⟨c,js⟩,hj,heq⟩ := List.mem_map.mp hm
      rw [← heq]
      have h := ih (c,js) hj
      simp only [List.length_cons] at *; omega
    · unfold scale at hm
      obtain ⟨⟨c,js⟩,hj,heq⟩ := List.mem_map.mp hm
      rw [← heq]
      have h := ih (c,js) hj
      simp only [List.length_cons] at *; omega

def diff (a : V) (p : Poly) : Poly := p.flatMap fun (c,is) => scale c (diffMon a is)

theorem eval_diff (a x : V) (p : Poly) : eval (diff a p) x = eval p x - eval p (subV x a) := by
  induction p with
  | nil => simp [diff,eval]
  | cons m p ih =>
    rcases m with ⟨c,is⟩
    simp only [diff,List.flatMap_cons,eval_append,eval_scale,eval_diffMon,eval] at ih ⊢
    grind

theorem degree_diff (a : V) {d : Nat} {p : Poly} (hp : degreeLE (d+1) p) : degreeLE d (diff a p) := by
  intro m hm
  obtain ⟨⟨c,is⟩,hi,hm⟩ := List.mem_flatMap.mp hm
  obtain ⟨⟨b,js⟩,hj,rfl⟩ := List.mem_map.mp hm
  have h1 := degree_diffMon a is (b,js) hj
  have h2 := hp (c,is) hi
  simp only at *; omega

-- Delta function from the literal four-coordinate characteristic-five identity.
def deltaPoly : List (Fin 4) → Poly
  | [] => [(1,[])]
  | i::is => let p := deltaPoly is; p ++ scale (-1) (varMul i (varMul i (varMul i (varMul i p))))

theorem deltaScalar : ∀ a : F, 1-a*a*a*a = if a=0 then 1 else 0 := by decide

theorem eval_deltaPoly (is : List (Fin 4)) (x : V) : eval (deltaPoly is) x = if ∀ i ∈ is, x i=0 then 1 else 0 := by
  induction is with
  | nil => simp [deltaPoly,eval,product]
  | cons i is ih =>
    simp only [deltaPoly,eval_append,eval_scale,eval_varMul,ih]
    have he := deltaScalar (x i)
    simp only [List.mem_cons,forall_eq_or_imp]
    split <;> rename_i h
    · by_cases hi : x i=0 <;> simp [hi] at he ⊢ <;> grind
    · simp [h]; grind

theorem degree_deltaPoly (is : List (Fin 4)) : degreeLE (4*is.length) (deltaPoly is) := by
  induction is with
  | nil => intro m hm; simp [deltaPoly] at hm; subst m; decide
  | cons i is ih =>
    simp only [deltaPoly,List.length_cons]
    apply degree_append (degree_mono (by omega) ih)
    have h := degree_scale (degree_varMul (degree_varMul (degree_varMul (degree_varMul ih i) i) i) i) (-1)
    exact degree_mono (by omega) h

def coords : List (Fin 4) := [0,1,2,3]

theorem coords_complete : ∀ i : Fin 4, i ∈ coords := by decide

def delta (x : V) : F := if ∀ i : Fin 4, x i=0 then 1 else 0

theorem delta_eval (x : V) : eval (deltaPoly coords) x = delta x := by
  rw [eval_deltaPoly]
  unfold delta
  have he : (∀ i ∈ coords, x i=0) ↔ ∀ i : Fin 4, x i=0 := by
    constructor
    · intro h i; exact h i (coords_complete i)
    · intro h i _; exact h i
  simp only [he]

def coeff : List V → V → F
  | [], x => delta x
  | a::as, x => coeff as x - coeff as (subV x a)

def coeffPoly : List V → Poly
  | [] => deltaPoly coords
  | a::as => diff a (coeffPoly as)

theorem coeff_eval (as : List V) (x : V) : eval (coeffPoly as) x = coeff as x := by
  induction as generalizing x with
  | nil => exact delta_eval x
  | cons a as ih => simp only [coeffPoly,eval_diff,coeff,ih]

theorem coeff_degree (as : List V) (hlen : as.length ≤ 16) : degreeLE (16-as.length) (coeffPoly as) := by
  induction as with
  | nil => exact degree_deltaPoly coords
  | cons a as ih =>
    have htail : as.length ≤ 16 := by simp at hlen; omega
    have h := ih htail
    have eq : 16-as.length = (16-(a::as).length)+1 := by simp at hlen ⊢; omega
    rw [eq] at h
    exact degree_diff a h

theorem thirteen_cubic (as : List V) (h : as.length=13) : ∃ p : Poly, degreeLE 3 p ∧ ∀ x, eval p x=coeff as x := by
  refine ⟨coeffPoly as, ?_,coeff_eval as⟩
  have hd := coeff_degree as (by omega)
  simpa [h] using hd

theorem twelve_quartic (as : List V) (h : as.length=12) : ∃ p : Poly, degreeLE 4 p ∧ ∀ x, eval p x=coeff as x := by
  refine ⟨coeffPoly as, ?_,coeff_eval as⟩
  have hd := coeff_degree as (by omega)
  simpa [h] using hd

-- A concrete occurrence enumeration, retaining duplicates when distinct
-- index sets give equal value lists.
def selections {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::as => selections as ++ (selections as).map (List.cons a)

def sumV : List V → V
  | [] => zeroV
  | a::as => addV a (sumV as)

def sign : Nat → F
  | 0 => 1
  | n+1 => -sign n

def sumF : List F → F
  | [] => 0
  | a::as => a+sumF as

theorem sumF_append (xs ys : List F) : sumF (xs++ys)=sumF xs+sumF ys := by
  induction xs with
  | nil => simp [sumF,Fin.zero_add]
  | cons a xs ih => simp only [List.cons_append,sumF,ih]; grind

theorem sumF_neg (xs : List F) : sumF (xs.map Neg.neg) = -sumF xs := by
  induction xs with
  | nil => decide
  | cons a xs ih => simp only [List.map_cons,sumF,ih]; grind

theorem sumF_zero (xs : List F) (h : ∀ a ∈ xs, a=0) : sumF xs=0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sumF,h a List.mem_cons_self,ih (fun b hb => h b (List.mem_cons_of_mem _ hb))]
    decide

theorem subV_zero (x : V) : subV x zeroV=x := by
  funext k; simp only [subV,zeroV]; grind

theorem subV_add (x a b : V) : subV x (addV a b) = subV (subV x a) b := by
  funext k; simp only [subV,addV]; grind

theorem delta_one (x : V) (h : x=zeroV) : delta x=1 := by subst x; simp [delta,zeroV]

theorem delta_zero (x : V) (h : x≠zeroV) : delta x=0 := by
  have hn : ¬ ∀ k : Fin 4, x k=0 := fun h' => h (funext h')
  simp [delta,hn]

theorem subV_eq_zero (x y : V) : subV x y=zeroV ↔ x=y := by
  constructor
  · intro h; funext k; have hk := congrFun h k; simp only [subV,zeroV] at hk; grind
  · intro h; subst y; funext k; simp only [subV,zeroV]; grind

def term (x : V) (us : List V) : F := sign us.length * delta (subV x (sumV us))
def signedCount (as : List V) (x : V) : F := sumF ((selections as).map (term x))

theorem term_cons (x a : V) (us : List V) : term x (a::us) = -(term (subV x a) us) := by
  simp only [term,List.length_cons,sign,sumV,subV_add]; grind

theorem coeff_signedCount (as : List V) (x : V) : coeff as x = signedCount as x := by
  induction as generalizing x with
  | nil => simp [coeff,signedCount,selections,sumF,term,sign,sumV,subV_zero,Fin.one_mul,Fin.add_zero]
  | cons a as ih =>
    simp only [coeff,ih,signedCount,selections,List.map_append,List.map_map,sumF_append,Function.comp_def,term_cons]
    have he : List.map (fun us => -term (subV x a) us) (selections as) =
        ((selections as).map (term (subV x a))).map Neg.neg := by simp [List.map_map,Function.comp_def]
    rw [he,sumF_neg]; grind

theorem selections_sublist {α : Type} (xs : List α) (us : List α) :
    us ∈ selections xs ↔ us.Sublist xs := by
  induction xs generalizing us with
  | nil => simp [selections]
  | cons a xs ih =>
    simp only [selections,List.mem_append,List.mem_map]
    constructor
    · intro h; rcases h with h|⟨ys,hy,rfl⟩
      · exact (ih us).mp h |>.cons a
      · exact (ih ys).mp hy |>.cons_cons a
    · intro h
      cases h with
      | cons _ h => exact Or.inl ((ih us).mpr h)
      | cons_cons _ h => exact Or.inr ⟨_,(ih _).mpr h,rfl⟩

theorem signedCount_no_hit (as : List V) (x : V) (h : ∀ us, us.Sublist as → sumV us ≠ x) : coeff as x=0 := by
  rw [coeff_signedCount,signedCount]
  apply sumF_zero
  intro a ha
  obtain ⟨us,hu,rfl⟩ := List.mem_map.mp ha
  have hz : subV x (sumV us) ≠ zeroV := by
    intro he; exact h us ((selections_sublist as us).mp hu) ((subV_eq_zero x (sumV us)).mp he).symm
  simp [term,delta_zero _ hz,Fin.mul_zero]

-- If the empty selection is the only hit, it contributes exactly once even
-- when many distinct index sets evaluate to equal lists at other sums.
theorem coeff_only_empty (as : List V) (x : V) (hx : x=zeroV)
    (h : ∀ us, us.Sublist as → sumV us=x → us=[]) : coeff as x=1 := by
  induction as generalizing x with
  | nil => exact delta_one x hx
  | cons a as ih =>
    rw [coeff,ih x hx (fun us hu he => h us (hu.cons a) he)]
    have hn : coeff as (subV x a)=0 := by
      apply signedCount_no_hit
      intro us hu he
      have heq : sumV (a::us)=x := by
        simp only [sumV]
        funext k; have hk := congrFun he k; simp only [addV,subV] at hk ⊢; grind
      have bad := h (a::us) (hu.cons_cons a) heq
      cases bad
    rw [hn]; decide

-- Reflection follows by complementing all occurrences, with the sign
-- (-1)^length, without relying on distinct group elements.
theorem delta_reflect (x : V) : delta (subV zeroV x)=delta x := by
  by_cases h : x=zeroV
  · subst x; rw [subV_zero]
  · have hn : subV zeroV x ≠ zeroV := by
      intro he; exact h ((subV_eq_zero zeroV x).mp he).symm
    rw [delta_zero _ hn,delta_zero _ h]

theorem subV_add_cancel (a b x : V) : subV (subV (addV a b) x) a = subV b x := by
  funext k; simp only [subV,addV]; grind

theorem reflected_tail (a b x : V) : subV (addV a b) x = subV b (subV x a) := by
  funext k; simp only [subV,addV]; grind

theorem coeff_reflect (as : List V) (x : V) : coeff as (subV (sumV as) x)=sign as.length * coeff as x := by
  induction as generalizing x with
  | nil => simp [sumV,coeff,delta_reflect,sign,Fin.one_mul]
  | cons a as ih =>
    simp only [coeff,sumV,List.length_cons,sign]
    rw [subV_add_cancel,reflected_tail,ih (subV x a),ih x]
    grind

theorem sign13 : sign 13 = -1 := by decide
theorem sign12 : sign 12 = 1 := by decide

theorem coeff13_odd (as : List V) (h : as.length=13) (x : V) : coeff as (subV (sumV as) x) = -coeff as x := by
  rw [coeff_reflect,h,sign13]; grind

theorem coeff12_even (as : List V) (h : as.length=12) (x : V) : coeff as (subV (sumV as) x) = coeff as x := by
  rw [coeff_reflect,h,sign12]; grind

-- Full-hit counterpart to the empty-hit theorem, by a direct induction
-- rather than an appeal to uniqueness of distinct selected values.
theorem coeff_only_full (as : List V) (x : V) (hx : x=sumV as)
    (h : ∀ us, us.Sublist as → sumV us=x → us=as) : coeff as x=sign as.length := by
  induction as generalizing x with
  | nil => simp only [coeff,List.length_nil,sign,sumV] at hx ⊢; exact delta_one x hx
  | cons a as ih =>
    rw [coeff]
    have hz : coeff as x=0 := by
      apply signedCount_no_hit
      intro us hu he
      have heq := h us (hu.cons a) he
      have hl := hu.length_le
      rw [heq,List.length_cons] at hl; omega
    have ht : subV x a=sumV as := by
      rw [hx]; funext k; simp only [subV,sumV,addV]; grind
    have hall : ∀ us, us.Sublist as → sumV us=subV x a → us=as := by
      intro us hu he
      have heq : sumV (a::us)=x := by
        simp only [sumV]; funext k; have hk := congrFun he k; simp only [addV,subV] at hk ⊢; grind
      exact List.cons.inj (h (a::us) (hu.cons_cons a) heq) |>.2
    rw [hz,ih _ ht hall,List.length_cons,sign]; grind

#print axioms coeff_signedCount
#print axioms selections_sublist
#print axioms signedCount_no_hit
#print axioms coeff_only_empty
#print axioms coeff_only_full
#print axioms coeff13_odd
#print axioms coeff12_even

#print axioms degree_diffMon
#print axioms eval_diff
#print axioms delta_eval
#print axioms thirteen_cubic
#print axioms twelve_quartic
end DavenportCoefficient117
