import Std
open Lean.Grind

/-! A small proof-producing linear contradiction checker for degree-three
polynomial interpolation over F5^4. Rows consist of literal evaluations;
no solver, matrix-rank claim, or distinct-monomial assumption is trusted. -/
namespace DavenportPunctureDual132
abbrev F := Fin 5
abbrev V := Fin 4 → F
abbrev Mon := F × List (Fin 4)
abbrev Poly := List Mon

def product (is : List (Fin 4)) (x : V) : F :=
  match is with
  | [] => 1
  | i::is => x i * product is x

def eval (p : Poly) (x : V) : F :=
  match p with
  | [] => 0
  | (c,is)::p => c * product is x + eval p x

def degreeLE (d : Nat) (p : Poly) : Prop := ∀ m ∈ p, m.2.length ≤ d

abbrev Term := F × V
structure Row where
  terms : List Term
  rhs : F

def applyTerms (ts : List Term) (f : V → F) : F :=
  match ts with
  | [] => 0
  | (a,x)::ts => a*f x + applyTerms ts f

def Holds (r : Row) (p : Poly) : Prop := applyTerms r.terms (eval p) = r.rhs

def scaled (a : F) (ts : List Term) : List Term := ts.map fun (b,x) => (a*b,x)

def combine (ws : List F) (rs : List Row) : List Term :=
  match ws,rs with
  | a::ws,r::rs => scaled a r.terms ++ combine ws rs
  | _,_ => []

def combineRhs (ws : List F) (rs : List Row) : F :=
  match ws,rs with
  | a::ws,r::rs => a*r.rhs + combineRhs ws rs
  | _,_ => 0

theorem apply_append (ts us : List Term) (f : V → F) :
    applyTerms (ts++us) f = applyTerms ts f + applyTerms us f := by
  induction ts with
  | nil => simp [applyTerms,Fin.zero_add]
  | cons t ts ih => rcases t with ⟨a,x⟩; simp only [List.cons_append,applyTerms,ih]; grind

theorem apply_scaled (a : F) (ts : List Term) (f : V → F) :
    applyTerms (scaled a ts) f = a*applyTerms ts f := by
  induction ts with
  | nil => simp [scaled,applyTerms,Fin.mul_zero]
  | cons t ts ih => rcases t with ⟨b,x⟩; simp only [scaled,List.map_cons,applyTerms] at ih ⊢; grind

theorem apply_add (ts : List Term) (f g : V → F) :
    applyTerms ts (fun x => f x+g x) = applyTerms ts f + applyTerms ts g := by
  induction ts with
  | nil => rfl
  | cons t ts ih => rcases t with ⟨b,x⟩; simp only [applyTerms,ih]; grind

theorem apply_mul (ts : List Term) (a : F) (f : V → F) :
    applyTerms ts (fun x => a*f x) = a*applyTerms ts f := by
  induction ts with
  | nil => simp [applyTerms,Fin.mul_zero]
  | cons t ts ih => rcases t with ⟨b,x⟩; simp only [applyTerms,ih]; grind

theorem apply_zero (ts : List Term) : applyTerms ts (fun _ => 0)=0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih => rcases t with ⟨b,x⟩; simp [applyTerms,ih,Fin.mul_zero,Fin.add_zero]

theorem combined_eq_rhs (ws : List F) (rs : List Row) (p : Poly)
    (h : ∀ r ∈ rs, Holds r p) :
    applyTerms (combine ws rs) (eval p) = combineRhs ws rs := by
  induction ws generalizing rs with
  | nil => rfl
  | cons a ws ih =>
    cases rs with
    | nil => rfl
    | cons r rs =>
      simp only [combine,combineRhs,apply_append,apply_scaled]
      have hr := h r List.mem_cons_self
      have ht := ih rs (fun u hu => h u (List.mem_cons_of_mem _ hu))
      rw [hr,ht]

-- Checking every word of length at most three (85 rows) avoids any reliance
-- on exponent sorting or an external monomial basis enumeration.
def coords : List (Fin 4) := [0,1,2,3]

def words : Nat → List (List (Fin 4))
  | 0 => [[]]
  | n+1 => [[]] ++ coords.flatMap (fun i => (words n).map (List.cons i))

theorem coords_all : ∀ i : Fin 4, i ∈ coords := by decide

theorem word_mem (n : Nat) (is : List (Fin 4)) (h : is.length ≤ n) : is ∈ words n := by
  induction n generalizing is with
  | zero => have he : is=[] := List.length_eq_zero_iff.mp (by omega); subst is; simp [words]
  | succ n ih =>
    cases is with
    | nil => simp [words]
    | cons i is =>
      apply List.mem_append.mpr; right
      apply List.mem_flatMap.mpr
      exact ⟨i,coords_all i,List.mem_map.mpr ⟨is,ih is (by simp at h; omega),rfl⟩⟩

theorem words_count : (words 3).length=85 := by decide

theorem annihilates_poly (ts : List Term) (p : Poly) (hd : degreeLE 3 p)
    (h : ∀ is ∈ words 3, applyTerms ts (product is)=0) :
    applyTerms ts (eval p)=0 := by
  induction p with
  | nil => exact apply_zero ts
  | cons m p ih =>
    rcases m with ⟨a,is⟩
    have hm : is.length≤3 := hd (a,is) List.mem_cons_self
    have ht : degreeLE 3 p := fun m hm => hd m (List.mem_cons_of_mem _ hm)
    change applyTerms ts (fun x => a*product is x+eval p x)=0
    rw [apply_add,apply_mul,h is (word_mem 3 is hm),ih ht]
    simp [Fin.mul_zero,Fin.add_zero]

def check (rs : List Row) (ws : List F) : Bool :=
  (ws.length == rs.length) &&
  (words 3).all (fun is => applyTerms (combine ws rs) (product is) == 0) &&
  (combineRhs ws rs != 0)

/-- A verified dual certifies inconsistency for every degree-at-most-three
polynomial, not only a selected coefficient representation. -/
theorem check_sound (rs : List Row) (ws : List F) (p : Poly)
    (hd : degreeLE 3 p) (h : check rs ws=true) (hp : ∀ r∈rs,Holds r p) : False := by
  simp only [check,Bool.and_eq_true,beq_iff_eq,List.all_eq_true, bne_iff_ne] at h
  have hz := annihilates_poly (combine ws rs) p hd h.1.2
  rw [combined_eq_rhs ws rs p hp] at hz
  exact h.2 hz

-- A nontrivial exact regression: over F5, the fourth difference of every
-- cubic on one coordinate is zero. It cannot interpolate (0,0,0,0,1).
def axis (t : F) : V := fun i => if i=0 then t else 0

def evalRow (x : V) (b : F) : Row := ⟨[(1,x)],b⟩

def fourthDifferenceRows : List Row := [evalRow (axis 0) 0,evalRow (axis 1) 0,
    evalRow (axis 2) 0,evalRow (axis 3) 0,evalRow (axis 4) 1]

theorem fourthDifferenceCheck : check fourthDifferenceRows [1,1,1,1,1]=true := by decide

theorem fourthDifferenceImpossible (p : Poly) (h : degreeLE 3 p)
    (hp : ∀ r∈fourthDifferenceRows,Holds r p) : False :=
  check_sound _ _ p h fourthDifferenceCheck hp

#print axioms word_mem
#print axioms annihilates_poly
#print axioms check_sound
#print axioms fourthDifferenceCheck
#print axioms fourthDifferenceImpossible
end DavenportPunctureDual132
