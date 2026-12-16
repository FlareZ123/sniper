import Std
open Lean.Grind
namespace Remark66
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
abbrev Triple := Nat × Nat × Nat
abbrev Edge := Nat × Nat
structure Frac where
  negative : Bool
  num : List Triple
  den : List Triple
  deriving DecidableEq, Repr, Inhabited

def oneF : Frac := ⟨false, [], []⟩
def mulF (f g : Frac) : Frac := ⟨f.negative != g.negative, f.num ++ g.num, f.den ++ g.den⟩
def divF (f g : Frac) : Frac := ⟨f.negative != g.negative, f.num ++ g.den, f.den ++ g.num⟩
def negF (f : Frac) : Frac := {f with negative := !f.negative}
def atom (t : Triple) : Frac :=
  let (i,j,k) := t
  let n := (if i > j then 1 else 0) + (if i > k then 1 else 0) + (if j > k then 1 else 0)
  ⟨n % 2 == 1, [(min i (min j k), max (min i j) (min (max i j) k), max i (max j k))], []⟩
def productF : List Frac → Frac
  | [] => oneF
  | f :: fs => mulF f (productF fs)
def bracketProduct (ts : List Triple) : Frac := productF (ts.map atom)

def m1 := divF (bracketProduct [(10,2,5),(2,3,8),(3,4,7),(4,10,9)]) (bracketProduct [(10,2,9),(2,3,5),(3,4,8),(4,10,7)])
def m2 := divF (bracketProduct [(10,4,7),(4,5,2),(5,6,1),(6,9,8),(9,10,2)]) (bracketProduct [(10,4,2),(4,5,7),(5,6,2),(6,9,1),(9,10,8)])
def m3 := divF (bracketProduct [(9,6,1),(6,7,4),(7,8,3),(8,9,10)]) (bracketProduct [(9,6,10),(6,7,1),(7,8,4),(8,9,3)])
def m4 := divF (bracketProduct [(9,8,3),(8,1,6),(1,2,5),(2,10,4),(10,9,6)]) (bracketProduct [(9,8,6),(8,1,3),(1,2,6),(2,10,5),(10,9,4)])
def m5 := divF (bracketProduct [(5,2,3),(2,10,9),(10,4,7),(4,5,6)]) (bracketProduct [(5,2,6),(2,10,3),(10,4,9),(4,5,7)])
def m6 := divF (bracketProduct [(5,2,1),(2,10,9),(10,4,7),(4,5,6)]) (bracketProduct [(5,2,6),(2,10,1),(10,4,9),(4,5,7)])
def sourceB := divF (bracketProduct [(1,2,5),(2,9,10),(4,5,6),(4,7,10)]) (bracketProduct [(1,2,6),(1,2,10),(1,3,8),(1,6,7),(2,3,10),(2,5,6),(2,5,6),(3,4,8),(4,5,7),(4,5,7),(4,7,8),(4,9,10),(4,9,10),(6,8,9)])

def sourceSummands : List Frac :=
 [productF [m5,m6], negF (productF [m5,m6,m1]), productF [m5,m6,m1,m4], negF (productF [m5,m6,m1,m3,m4]),
  negF m6, productF [m6,m4], negF (productF [m6,m3,m4]), productF [m6,m2,m3,m4],
  negF (productF [m4,m5]), productF [m4,m5,m3], negF (productF [m4,m5,m2,m3]), productF [m4,m5,m1,m2,m3]]

def splitCols : List (List Edge) :=
 [[(1,2),(2,1)],[(2,3),(3,2)],[(3,4),(4,3)],[(4,5),(5,4)],
  [(5,6),(6,5)],[(6,7),(7,6)],[(7,8),(8,7)],[(8,1),(1,8)],
  [(1,6)],[(6,1)],[(3,8)],[(8,3)],[(5,2),(2,5)],[(7,4)],[(4,7)],
  [(10,2),(2,10)],[(10,4),(4,10)],[(10,9),(9,10)],[(9,6),(6,9)],[(9,8),(8,9)]]
def choices (cols : List (List Edge)) : List (List Edge) :=
  match cols with
  | [] => [[]]
  | c :: cs => c.flatMap (fun e => (choices cs).map (fun es => e :: es))
def vertices : List Nat := (List.range 10).map (·+1)
def validChoice (es : List Edge) : Bool := vertices.all (fun v => es.countP (fun e => e.1 == v) == 2)
-- Carry an ordered partial assignment, rejecting a third use of any vertex.
-- This is exhaustive: every pre of a valid assignment uses each vertex at most twice.
def boundedChoices (pre : List Edge) (cols : List (List Edge)) : List (List Edge) :=
  match cols with
  | [] => if validChoice pre then [pre] else []
  | c :: cs => c.flatMap (fun e =>
      if pre.countP (fun f => f.1 == e.1) < 2 then boundedChoices (pre ++ [e]) cs else [])
def assignments : List (List Edge) := boundedChoices [] splitCols

-- A verified pruning lemma: every unpruned endpoint assignment with valid
-- final capacities is retained. The capacity premise only needs vertices
-- that actually occur in the assignment.
theorem bounded_complete (pre : List Edge) (cols : List (List Edge)) (es : List Edge)
    (hm : es ∈ choices cols) (hv : validChoice (pre ++ es) = true)
    (hc : ∀ v, (pre ++ es).countP (fun e => e.1 == v) ≤ 2) :
    pre ++ es ∈ boundedChoices pre cols := by
  induction cols generalizing pre es with
  | nil =>
    simp [choices] at hm
    subst es
    simp [boundedChoices] at hv ⊢
    simp [hv]
  | cons c cs ih =>
    simp only [choices,List.mem_flatMap,List.mem_map] at hm
    obtain ⟨e,he,tail,ht,eq⟩ := hm
    subst es
    have hcount := hc e.1
    simp only [List.countP_append,List.countP_cons,BEq.rfl,ite_true] at hcount
    have bound : pre.countP (fun f => f.1 == e.1) < 2 := by omega
    simp only [boundedChoices,List.mem_flatMap]
    refine ⟨e,he,?_⟩
    simp only [bound,ite_true]
    have hp : (pre ++ [e]) ++ tail = pre ++ e :: tail := by simp
    rw [← hp] at hv hc ⊢
    exact ih (pre ++ [e]) tail ht hv hc

theorem bounded_sound (pre : List Edge) (cols : List (List Edge)) (out : List Edge)
    (hm : out ∈ boundedChoices pre cols) : ∃ es ∈ choices cols, out = pre ++ es ∧ validChoice out = true := by
  induction cols generalizing pre out with
  | nil =>
    by_cases h : validChoice pre = true
    · simp [boundedChoices,h] at hm
      subst out
      exact ⟨[],by simp [choices],by simp,h⟩
    · simp [boundedChoices,h] at hm
  | cons c cs ih =>
    simp only [boundedChoices,List.mem_flatMap] at hm
    obtain ⟨e,he,hm⟩ := hm
    by_cases h : pre.countP (fun f => f.1 == e.1) < 2
    · simp only [h,ite_true] at hm
      obtain ⟨tail,ht,eq,hv⟩ := ih (pre ++ [e]) out hm
      refine ⟨e :: tail,?_,?_,hv⟩
      · simp only [choices,List.mem_flatMap,List.mem_map]
        exact ⟨e,he,tail,ht,rfl⟩
      · rw [eq]; simp
    · simp [h] at hm

theorem choices_edge (cols : List (List Edge)) (es : List Edge) (e : Edge)
    (hm : es ∈ choices cols) (he : e ∈ es) : ∃ c ∈ cols, e ∈ c := by
  induction cols generalizing es with
  | nil => simp [choices] at hm; subst es; simp at he
  | cons c cs ih =>
    simp only [choices,List.mem_flatMap,List.mem_map] at hm
    obtain ⟨f,hf,tail,ht,eq⟩ := hm
    subst es
    rcases List.mem_cons.mp he with eq | ht'
    · subst e; exact ⟨c,by simp,hf⟩
    · obtain ⟨d,hd,he'⟩ := ih tail ht ht'
      exact ⟨d,by simp [hd],he'⟩

theorem column_vertices : splitCols.all (fun c => c.all (fun e => vertices.contains e.1)) = true := by decide

theorem exact_assignments (es : List Edge) : es ∈ assignments ↔ es ∈ choices splitCols ∧ validChoice es = true := by
  constructor
  · intro hm
    obtain ⟨tail,ht,eq,hv⟩ := bounded_sound [] splitCols es hm
    simp at eq; subst tail; exact ⟨ht,hv⟩
  · intro h
    have cap : ∀ v, es.countP (fun e => e.1 == v) ≤ 2 := by
      intro v
      by_cases hv : v ∈ vertices
      · have hc := List.all_eq_true.mp h.2 v hv
        simp at hc
        omega
      · have hz : es.countP (fun e => e.1 == v) = 0 := by
          apply List.countP_eq_zero.mpr
          intro e he heq
          obtain ⟨c,hc,he'⟩ := choices_edge splitCols es e h.1 he
          have hv' := List.all_eq_true.mp (List.all_eq_true.mp column_vertices c hc) e he'
          have hmem := List.contains_iff_mem.mp hv'
          have eq : e.1 = v := by simpa using heq
          rw [eq] at hmem
          exact hv hmem
        omega
    have hh := bounded_complete [] splitCols es h.1 (by simpa using h.2) (by simpa using cap)
    exact hh

def inversions : List Edge → Nat
  | [] => 0
  | e :: es => es.countP (fun f => f.1 < e.1) + inversions es
def localFactor (es : List Edge) (v : Nat) : Frac :=
  match (es.filter (fun e => e.1 == v)).map Prod.snd with
  | [i,j] => atom (v,i,j)
  | _ => oneF
def orientWeight (es : List Edge) : Frac :=
  let f := productF (vertices.map (localFactor es))
  if inversions es % 2 == 1 then negF f else f

def orientTerms : List Frac := assignments.map orientWeight

-- Replace the unique bracket [123] by the local Plucker formula at vertex 2:
-- [123] = ([125][2,3,10] - [1,2,10][235])/[2,5,10].
def expand123 (f : Frac) : List Frac :=
  if f.num.contains (1,2,3) then
    let g : Frac := {f with num := f.num.erase (1,2,3)}
    [mulF g (divF (bracketProduct [(1,2,5),(2,3,10)]) (atom (2,5,10))),
     negF (mulF g (divF (bracketProduct [(1,2,10),(2,3,5)]) (atom (2,5,10))))]
  else [f]

def expandedTerms : List Frac := orientTerms.flatMap expand123

def matching (f g : Frac) : Prop := f.negative = g.negative ∧ (f.num ++ g.den).Perm (g.num ++ f.den)
instance (f g : Frac) : Decidable (matching f g) := by unfold matching; infer_instance

-- Certificate: order of expanded assignment summands corresponds to these original F/B summands.
-- Use a computed permutation check rather than a numeric evaluation of any geometric bracket.
def matchingIndices : List Nat := [4,0,1,5,8,6,9,7,10,2,3,11]

-- All required triples are genuinely incident brackets (in the original graph).
def graphEdges : List Edge := [(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,1),(1,6),(3,8),(5,2),(7,4),(10,2),(10,4),(10,9),(9,6),(9,8)]
def neighbor (v w : Nat) : Bool := graphEdges.contains (v,w) || graphEdges.contains (w,v)
def incident (t : Triple) : Bool :=
  let (i,j,k) := t
  (neighbor i j && neighbor i k) || (neighbor j i && neighbor j k) || (neighbor k i && neighbor k j)

def allSourceFracs := [m1,m2,m3,m4,m5,m6,sourceB]
def rhsTerms := sourceSummands.map (fun f => divF f sourceB)
def selectedRhs := matchingIndices.map (fun i => rhsTerms[i]!)
def needed : List Triple := (allSourceFracs ++ orientTerms ++ expandedTerms ++ rhsTerms ++ selectedRhs).flatMap (fun f => f.num ++ f.den)

-- All computations are of finite lists of integers/triples, kernel checked.
theorem assignment_count : assignments.length = 9 := by decide
theorem matching_count : expandedTerms.length = 12 := by decide
def matchList : List Frac → List Frac → Bool
  | [], [] => true
  | f :: fs, g :: gs => decide (matching f g) && matchList fs gs
  | _, _ => false
theorem matched_terms : matchList expandedTerms selectedRhs = true := by decide
theorem indices_perm : matchingIndices.Perm (List.range 12) := by decide
theorem selected_perm : selectedRhs.Perm rhsTerms := by decide
theorem all_incident : needed.all incident = true := by decide
theorem all_sorted : needed.all (fun t => decide (t.1 < t.2.1) && decide (t.2.1 < t.2.2)) = true := by decide
theorem assignment_nodup : assignments.Nodup := by decide

section Algebra
variable {K : Type} [Field K]
def fp (b : Triple → K) (l : List Triple) : K := (l.map b).prod
def val (b : Triple → K) (f : Frac) : K := (if f.negative then -1 else 1) * fp b f.num / fp b f.den

theorem perm_prod (b : Triple → K) {l m : List Triple} (h : l.Perm m) : fp b l = fp b m := by
  unfold fp
  induction h with
  | nil => rfl
  | cons a _ ih => simp [List.prod_cons,ih]
  | swap a c l => simp only [List.map_cons,List.prod_cons]; grind
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem nonzero_prod (b : Triple → K) (l : List Triple) (h : ∀ t ∈ l, b t ≠ 0) : fp b l ≠ 0 := by
  induction l with
  | nil => simp [fp,List.prod_nil]; grind
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs := ih (by intro u hu; exact h u (by simp [hu]))
    simp [fp,List.prod_cons] at *
    grind

theorem fp_append (b : Triple → K) (l m : List Triple) : fp b (l ++ m) = fp b l * fp b m := by
  induction l with
  | nil => simp [fp,List.prod_nil]; grind
  | cons t ts ih =>
    simp [fp,List.prod_cons] at *
    grind

theorem eval_match (b : Triple → K) (f g : Frac) (hm : matching f g)
    (hf : fp b f.den ≠ 0) (hg : fp b g.den ≠ 0) : val b f = val b g := by
  obtain ⟨hn,hp⟩ := hm
  have e := perm_prod b hp
  rw [fp_append,fp_append] at e
  unfold val
  rw [hn]
  grind

theorem eval_one (b : Triple → K) : val b oneF = 1 := by
  simp [val,oneF,fp,List.prod_nil]; grind

theorem eval_mul (b : Triple → K) (f g : Frac) : val b (mulF f g) = val b f * val b g := by
  cases f with | mk sf nf df =>
    cases g with | mk sg ng dg =>
      cases sf <;> cases sg <;> simp [mulF,val,fp_append] <;> grind

theorem eval_neg (b : Triple → K) (f : Frac) : val b (negF f) = -val b f := by
  cases f with | mk sf nf df =>
    cases sf <;> simp [negF,val] <;> grind

theorem eval_div_all (b : Triple → K) (f g : Frac) : val b (divF f g) = val b f / val b g := by
  cases f with | mk sf nf df =>
    cases g with | mk sg ng dg =>
      cases sf <;> cases sg <;> simp [divF,val,fp_append] at * <;> grind

theorem eval_div (b : Triple → K) (f g : Frac) (_h : fp b g.num ≠ 0) (_hd : fp b g.den ≠ 0) : val b (divF f g) = val b f / val b g := eval_div_all b f g

theorem eval_product (b : Triple → K) (fs : List Frac) : val b (productF fs) = (fs.map (val b)).prod := by
  induction fs with
  | nil => simp [productF,eval_one,List.prod_nil]
  | cons f fs ih => simp [productF,eval_mul,List.prod_cons,ih]

def evalSum (b : Triple → K) (fs : List Frac) : K := (fs.map (val b)).sum

theorem sum_append (b : Triple → K) (l m : List Frac) : evalSum b (l ++ m) = evalSum b l + evalSum b m := by
  induction l with
  | nil => simp [evalSum,List.sum_nil]; grind
  | cons f fs ih => simp [evalSum,List.sum_cons] at *; grind

theorem sum_perm (b : Triple → K) {l m : List Frac} (h : l.Perm m) : evalSum b l = evalSum b m := by
  unfold evalSum
  induction h with
  | nil => rfl
  | cons f _ ih => simp [List.sum_cons,ih]
  | swap f g l => simp only [List.map_cons,List.sum_cons]; grind
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem matchList_sum (b : Triple → K) (l m : List Frac) (hm : matchList l m = true)
    (hl : ∀ f ∈ l, fp b f.den ≠ 0) (hr : ∀ f ∈ m, fp b f.den ≠ 0) : evalSum b l = evalSum b m := by
  induction l generalizing m with
  | nil => cases m <;> simp [matchList,evalSum] at *
  | cons f fs ih =>
    cases m with
    | nil => simp [matchList] at hm
    | cons g gs =>
      simp only [matchList,Bool.and_eq_true] at hm
      have e := eval_match b f g (of_decide_eq_true hm.1) (hl f (by simp)) (hr g (by simp))
      have et := ih gs hm.2 (by intro a ha; exact hl a (by simp [ha])) (by intro a ha; exact hr a (by simp [ha]))
      simp [evalSum,List.sum_cons] at *
      rw [e,et]

def sourceF (b : Triple → K) : K :=
  let a := val b m1; let c := val b m2; let d := val b m3
  let e := val b m4; let f := val b m5; let g := val b m6
  f*g*(1-a+a*e-a*d*e) - g*(1-e+d*e-c*d*e) - e*f*(1-d+c*d-a*c*d)

theorem sourceSum_eq (b : Triple → K) : evalSum b sourceSummands = sourceF b := by
  simp [evalSum,sourceSummands,sourceF,productF,eval_one,eval_mul,eval_neg,List.sum_cons,List.sum_nil]
  grind

theorem sum_div (b : Triple → K) (fs : List Frac) (g : Frac) (hn : fp b g.num ≠ 0) (hd : fp b g.den ≠ 0) :
    evalSum b (fs.map (fun f => divF f g)) = evalSum b fs / val b g := by
  induction fs with
  | nil => simp [evalSum,List.sum_nil]; grind
  | cons f fs ih => simp [evalSum,List.sum_cons,eval_div b f g hn hd] at *; grind

theorem val_pos (b : Triple → K) :
    val b (divF (bracketProduct [(1,2,5),(2,3,10)]) (atom (2,5,10))) = b (1,2,5)*b (2,3,10)/b (2,5,10) := by
  change (1 * (b (1,2,5) * (b (2,3,10) * 1))) / (b (2,5,10) * 1) = _
  grind

theorem val_negpart (b : Triple → K) :
    val b (divF (bracketProduct [(1,2,10),(2,3,5)]) (atom (2,5,10))) = b (1,2,10)*b (2,3,5)/b (2,5,10) := by
  change (1 * (b (1,2,10) * (b (2,3,5) * 1))) / (b (2,5,10) * 1) = _
  grind

def Plucker (b : Triple → K) : Prop :=
  b (1,2,3) = (b (1,2,5)*b (2,3,10)-b (1,2,10)*b (2,3,5))/b (2,5,10)

theorem expand_correct (b : Triple → K) (h : Plucker b) (f : Frac) : evalSum b (expand123 f) = val b f := by
  unfold expand123
  split
  next hc =>
    have hp : (1,2,3) ∈ f.num := List.contains_iff_mem.mp hc
    have e := perm_prod b (List.perm_cons_erase hp)
    have e' : fp b f.num = b (1,2,3) * fp b (f.num.erase (1,2,3)) := by
      simpa [fp,List.prod_cons] using e
    simp [evalSum,List.sum_cons,List.sum_nil,eval_mul,eval_neg,val_pos,val_negpart]
    unfold val
    unfold Plucker at h
    grind
  next hc => simp [evalSum,List.sum_cons,List.sum_nil]; grind

theorem expanded_correct (b : Triple → K) (h : Plucker b) (fs : List Frac) :
    evalSum b (fs.flatMap expand123) = evalSum b fs := by
  induction fs with
  | nil => rfl
  | cons f fs ih =>
    rw [List.flatMap_cons,sum_append,expand_correct b h f,ih]
    rfl

theorem needed_den (b : Triple → K) (h : ∀ t ∈ needed, b t ≠ 0) (f : Frac)
    (hf : f ∈ allSourceFracs ++ orientTerms ++ expandedTerms ++ rhsTerms ++ selectedRhs) : fp b f.den ≠ 0 := by
  apply nonzero_prod
  intro t ht
  apply h t
  unfold needed
  exact List.mem_flatMap.mpr ⟨f,hf,List.mem_append.mpr (Or.inr ht)⟩

theorem needed_num (b : Triple → K) (h : ∀ t ∈ needed, b t ≠ 0) (f : Frac)
    (hf : f ∈ allSourceFracs ++ orientTerms ++ expandedTerms ++ rhsTerms ++ selectedRhs) : fp b f.num ≠ 0 := by
  apply nonzero_prod
  intro t ht
  apply h t
  unfold needed
  exact List.mem_flatMap.mpr ⟨f,hf,List.mem_append.mpr (Or.inl ht)⟩

theorem source_identity (b : Triple → K) (h : ∀ t ∈ needed, b t ≠ 0) (hp : Plucker b) :
    evalSum b orientTerms = sourceF b / val b sourceB := by
  have en : ∀ f ∈ expandedTerms, fp b f.den ≠ 0 := by
    intro f hf; apply needed_den b h f; simp [hf]
  have sn : ∀ f ∈ selectedRhs, fp b f.den ≠ 0 := by
    intro f hf; apply needed_den b h f; simp [hf]
  have bn := needed_num b h sourceB (by simp [allSourceFracs])
  have bd := needed_den b h sourceB (by simp [allSourceFracs])
  calc
    evalSum b orientTerms = evalSum b expandedTerms := (expanded_correct b hp orientTerms).symm
    _ = evalSum b selectedRhs := matchList_sum b _ _ matched_terms en sn
    _ = evalSum b rhsTerms := sum_perm b selected_perm
    _ = evalSum b sourceSummands / val b sourceB := sum_div b sourceSummands sourceB bn bd
    _ = sourceF b / val b sourceB := by rw [sourceSum_eq]

-- Actual affine brackets; the exact local Plucker relation is kernel checked.
def bracket (p : Nat → K × K) (t : Triple) : K :=
  let (i,j,k) := t
  ((p j).1-(p i).1)*((p k).2-(p i).2)-((p j).2-(p i).2)*((p k).1-(p i).1)

theorem atom_geometry (p : Nat → K × K) (i j k : Nat) :
    val (bracket p) (atom (i,j,k)) = bracket p (i,j,k) := by
  by_cases hij : i ≤ j <;> by_cases hik : i ≤ k <;> by_cases hjk : j ≤ k <;>
    simp [atom,val,fp,Nat.min_def,Nat.max_def,hij,hik,hjk,List.prod_cons,List.prod_nil] <;> grind [bracket]

theorem bracket_product_geometry (p : Nat → K × K) (ts : List Triple) :
    val (bracket p) (bracketProduct ts) = (ts.map (bracket p)).prod := by
  induction ts with
  | nil => simp [bracketProduct,productF,eval_one,List.prod_nil]
  | cons t ts ih =>
    rcases t with ⟨i,j,k⟩
    simp [bracketProduct,productF,eval_mul,List.prod_cons,atom_geometry] at *
    rw [ih]

theorem ratio_geometry (p : Nat → K × K) (us vs : List Triple) :
    val (bracket p) (divF (bracketProduct us) (bracketProduct vs)) = (us.map (bracket p)).prod / (vs.map (bracket p)).prod := by
  rw [eval_div_all,bracket_product_geometry,bracket_product_geometry]

def NonHypercollinear (p : Nat → K × K) : Prop :=
  ∀ v w z, neighbor v w = true → neighbor v z = true → w ≠ z → bracket p (v,w,z) ≠ 0

theorem needed_nonzero (p : Nat → K × K) (h : NonHypercollinear p) : ∀ t ∈ needed, bracket p t ≠ 0 := by
  intro t ht
  have hi := List.all_eq_true.mp all_incident t ht
  have hs := List.all_eq_true.mp all_sorted t ht
  rcases t with ⟨i,j,k⟩
  simp [incident,Bool.or_eq_true,Bool.and_eq_true] at hi
  simp [Bool.and_eq_true] at hs
  have hij : i ≠ j := by omega
  have hik : i ≠ k := by omega
  have hjk : j ≠ k := by omega
  rcases hi with (h₁ | h₂) | h₃
  · exact h i j k h₁.1 h₁.2 hjk
  · have nz := h j i k h₂.1 h₂.2 hik
    intro eq
    apply nz
    grind [bracket]
  · have nz := h k i j h₃.1 h₃.2 hij
    intro eq
    apply nz
    grind [bracket]

theorem geometric_plucker (p : Nat → K × K) :
    bracket p (1,2,3)*bracket p (2,5,10) = bracket p (1,2,5)*bracket p (2,3,10)-bracket p (1,2,10)*bracket p (2,3,5) := by
  unfold bracket
  grind

theorem geometry_reduction (p : Nat → K × K) (h : ∀ t ∈ needed, bracket p t ≠ 0) :
    evalSum (bracket p) orientTerms = sourceF (bracket p) / val (bracket p) sourceB := by
  have nz : bracket p (2,5,10) ≠ 0 := h _ (by decide)
  have hp := geometric_plucker p
  apply source_identity _ h
  unfold Plucker
  grind

theorem source_domain_reduction (p : Nat → K × K) (h : NonHypercollinear p) :
    evalSum (bracket p) orientTerms = sourceF (bracket p) / val (bracket p) sourceB :=
  geometry_reduction p (needed_nonzero p h)

-- The force/moment factor: determinant of the three split-edge wrenches.
abbrev Vec3 (K : Type) := K × K × K
def det3 (a b c : Vec3 K) : K :=
  a.1*(b.2.1*c.2.2-b.2.2*c.2.1) - a.2.1*(b.1*c.2.2-b.2.2*c.1) + a.2.2*(b.1*c.2.1-b.2.1*c.1)
def wrench (p : Nat → K × K) (i j : Nat) : Vec3 K :=
  let dx := (p j).1-(p i).1
  let dy := (p j).2-(p i).2
  (dx,dy,(p i).1*dy-(p i).2*dx)
def sourceLambda (p : Nat → K × K) : K := bracket p (4,7,6)*bracket p (1,8,3)-bracket p (4,7,1)*bracket p (6,8,3)

theorem wrench_factor (p : Nat → K × K) : det3 (wrench p 4 7) (wrench p 6 1) (wrench p 8 3) = -sourceLambda p := by
  unfold det3 wrench sourceLambda bracket
  grind

theorem deleted_coordinate_factor (x1 y1 y2 : K) : det3 (1,0,-y1) (0,1,x1) (1,0,-y2) = y1-y2 := by
  unfold det3
  grind

end Algebra
end Remark66

#print axioms Remark66.exact_assignments
#print axioms Remark66.assignment_count
#print axioms Remark66.assignment_nodup
#print axioms Remark66.matched_terms
#print axioms Remark66.selected_perm
#print axioms Remark66.all_incident
#print axioms Remark66.all_sorted
#print axioms Remark66.atom_geometry
#print axioms Remark66.ratio_geometry
#print axioms Remark66.geometric_plucker
#print axioms Remark66.source_identity
#print axioms Remark66.source_domain_reduction
#print axioms Remark66.wrench_factor
#print axioms Remark66.deleted_coordinate_factor
