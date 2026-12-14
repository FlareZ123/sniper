import Std

set_option warningAsError true
namespace ParityCube73

/-- All subset sums of a list, separated by the parity of the subset size.
    false means even. This enumerates subsets, not just distinct values. -/
def vals (l : List Int) (p : Bool) : List Int :=
  match l with
  | [] => if p then [] else [0]
  | x::xs => vals xs p ++ (vals xs (!p)).map (fun y => x+y)

/-- A zero increment gives an exact multiplicity-preserving parity trade. -/
theorem zero_perm (l : List Int) (hz : 0 ∈ l) :
    List.Perm (vals l false) (vals l true) := by
  induction l with
  | nil => simp at hz
  | cons x xs ih =>
    simp only [List.mem_cons] at hz
    rcases hz with h | h
    · subst x
      simp only [vals, Bool.not_false, Bool.not_true, Int.zero_add]
      simpa using (List.perm_append_comm (l₁ := vals xs false) (l₂ := vals xs true))
    · have hperm := ih h
      simp only [vals, Bool.not_false, Bool.not_true]
      exact hperm.append (hperm.symm.map (fun y => x+y))

abbrev Row := Int × Int

def addRow (u v : Row) : Row := (u.1+v.1,u.2+v.2)
def eval (j : Int) (r : Row) : Int := r.1+j*r.2

def cube (l : List Row) (p : Bool) : List Row :=
  match l with
  | [] => if p then [] else [(0,0)]
  | v::vs => cube vs p ++ (cube vs (!p)).map (addRow v)

theorem eval_add (j : Int) (u v : Row) :
    eval j (addRow u v) = eval j u + eval j v := by
  simp only [eval, addRow, Int.mul_add]
  omega

theorem eval_cube (j : Int) (l : List Row) (p : Bool) :
    (cube l p).map (eval j) = vals (l.map (eval j)) p := by
  induction l generalizing p with
  | nil => cases p <;> simp [cube, vals, eval]
  | cons v vs ih =>
    simp only [cube, vals, List.map_cons, List.map_append, List.map_map, ← ih]
    congr 1
    apply List.map_congr_left
    intro r hr
    simp only [Function.comp_apply, eval_add]

def shift (i h : Int) : Row := (-i*h,h)

theorem eval_shift (i j h : Int) : eval j (shift i h) = (j-i)*h := by
  simp only [eval, shift, Int.neg_mul, Int.sub_mul]
  omega

theorem parity_layers (j h : Int) (shifts : List Row) (hm : shift j h ∈ shifts) :
    List.Perm ((cube shifts false).map (eval j)) ((cube shifts true).map (eval j)) := by
  rw [eval_cube, eval_cube]
  apply zero_perm
  apply List.mem_map.mpr
  refine ⟨shift j h, hm, ?_⟩
  simp [eval_shift]

theorem translated_parity_layers (j h : Int) (base : Row) (shifts : List Row)
    (hm : shift j h ∈ shifts) :
    List.Perm (((cube shifts false).map (addRow base)).map (eval j))
      (((cube shifts true).map (addRow base)).map (eval j)) := by
  have h := (parity_layers j h shifts hm).map (fun y => eval j base+y)
  simpa only [List.map_map, Function.comp_def, eval_add] using h

/-- All the listed hit layers are cancelled, including multiplicities. -/
def layerVals (base : Row) (shifts : List Row) (p : Bool) (j : Int) : List Int :=
  ((cube shifts p).map (addRow base)).map (eval j)

def layers (base : Row) (shifts : List Row) (p : Bool) (js : List Int) : List Int :=
  js.flatMap (layerVals base shifts p)

theorem paired_layers (base : Row) (shifts : List Row) (js : List Int)
    (hm : ∀ j ∈ js, ∃ h : Int, shift j h ∈ shifts) :
    List.Perm (layers base shifts false js) (layers base shifts true js) := by
  induction js with
  | nil => simp [layers]
  | cons j js ih =>
    obtain ⟨h,hh⟩ := hm j (by simp)
    have he := translated_parity_layers j h base shifts hh
    have ht := ih (fun i hi => hm i (by simp [hi]))
    exact he.append ht

/-- The superincreasing coefficient test can be implemented by repeated
    divisibility. This lemma excludes nonzero bounded digits in a zero sum. -/
def horner (B : Int) (cs : List Int) : Int :=
  match cs with
  | [] => 0
  | c::cs => c+B*horner B cs

theorem bounded_digit_zero (B c z : Int) (hB : 0 < B)
    (hl : -B < c) (hu : c < B) (he : c+B*z=0) : c=0 ∧ z=0 := by
  have hn : z=0 := by
    rcases Int.lt_trichotomy z 0 with hz | hz | hz
    · have h := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) (Int.le_of_lt hB)
      simp at h
      omega
    · exact hz
    · have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z by omega) (Int.le_of_lt hB)
      simp at h
      omega
  simp [hn] at he
  exact ⟨he, hn⟩

theorem horner_unique_zero (B : Int) (cs : List Int) (hB : 0<B)
    (hb : ∀ c ∈ cs, -B<c ∧ c<B) (hz : horner B cs = 0) :
    ∀ c ∈ cs, c=0 := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have h := hb c (by simp)
    have he := bounded_digit_zero B c (horner B cs) hB h.1 h.2 hz
    have ht := ih (fun x hx => hb x (by simp [hx])) he.2
    intro x hx
    rcases List.mem_cons.mp hx with heq | hm
    · rw [heq,he.1]
    · exact ht x hm

#print axioms paired_layers
#print axioms bounded_digit_zero
#print axioms horner_unique_zero
#print axioms zero_perm
#print axioms eval_cube
#print axioms eval_shift
#print axioms parity_layers
#print axioms translated_parity_layers
end ParityCube73
