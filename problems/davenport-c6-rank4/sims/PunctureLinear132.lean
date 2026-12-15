import PunctureSparse132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! A 35-dimensional coefficient representation and verified linear algebra
for the punctured cubic. The normalized basis is proved complete for the
arbitrary list-polynomial representation used by the atom bridge. -/
namespace DavenportPunctureLinear132
open DavenportPunctureDual132

def basis : List (List (Fin 4)) := [[],[0],[1],[2],[3],[0,0],[0,1],[0,2],[0,3],[1,1],[1,2],[1,3],[2,2],[2,3],[3,3],[0,0,0],[0,0,1],[0,0,2],[0,0,3],[0,1,1],[0,1,2],[0,1,3],[0,2,2],[0,2,3],[0,3,3],[1,1,1],[1,1,2],[1,1,3],[1,2,2],[1,2,3],[1,3,3],[2,2,2],[2,2,3],[2,3,3],[3,3,3]]

theorem basis_length : basis.length=35 := by decide
theorem basis_filter : ((words 3).filter (fun w => decide (w.Pairwise (·≤·)))).all (fun w => decide (w∈basis))=true := by decide

def norm (w : List (Fin 4)) : List (Fin 4) := w.mergeSort (fun a b => decide (a≤b))

theorem norm_mem (w : List (Fin 4)) (h : w.length≤3) : norm w∈basis := by
  have hp := List.mergeSort_perm w (fun a b : Fin 4 => decide (a≤b))
  have hs : (norm w).Pairwise (·≤·) := by
    simpa [norm] using List.pairwise_mergeSort
      (le:=fun a b : Fin 4 => decide (a≤b))
      (by intro a b c hab hbc; simp at *; omega)
      (by intro a b; simp; omega) w
  have hl : (norm w).length≤3 := by rw [show (norm w).length=w.length from hp.length_eq]; exact h
  have hm : norm w∈(words 3).filter (fun w => decide (w.Pairwise (·≤·))) := List.mem_filter.mpr ⟨word_mem 3 _ hl,by simp [hs]⟩
  simpa using List.all_eq_true.mp basis_filter (norm w) hm

theorem product_perm (w v : List (Fin 4)) (h : w.Perm v) (x : V) : product w x=product v x := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [product,ih]
  | swap a b l => simp only [product]; rw [← Fin.mul_assoc, Fin.mul_comm (x b) (x a),Fin.mul_assoc]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem product_norm (w : List (Fin 4)) (x : V) : product (norm w) x=product w x :=
  product_perm _ _ (List.mergeSort_perm _ _) x

abbrev Vec (n : Nat) := Fin n → F
abbrev Coeff := Vec 35

def basisWord (i : Fin 35) : List (Fin 4) := basis[i.val]'(by rw [basis_length]; exact i.isLt)
def basisEval (x : V) : Coeff := fun i => product (basisWord i) x

def wordIndex (w : List (Fin 4)) (h : w.length≤3) : Fin 35 :=
  ⟨basis.idxOf (norm w),by rw [←basis_length]; exact List.idxOf_lt_length_iff.mpr (norm_mem w h)⟩

theorem basisWord_index (w : List (Fin 4)) (h : w.length≤3) : basisWord (wordIndex w h)=norm w := by
  unfold basisWord wordIndex
  exact List.getElem_idxOf _

def sumOn {α : Type} (xs : List α) (f : α → F) : F :=
  match xs with | []=>0 | x::xs=>f x + sumOn xs f

def sumFin {n : Nat} (f : Fin n → F) : F := sumOn (List.finRange n) f

def dot {n : Nat} (a b : Vec n) : F := sumFin (fun i=>a i*b i)
def add {n : Nat} (a b : Vec n) : Vec n := fun i=>a i+b i
def scale {n : Nat} (a : F) (v : Vec n) : Vec n := fun i=>a*v i
def zero (n : Nat) : Vec n := fun _=>0
def delta {n : Nat} (j : Fin n) (a : F) : Vec n := fun i=>if i=j then a else 0

theorem sumOn_add {α : Type} (xs : List α) (f g : α→F) :
    sumOn xs (fun x=>f x+g x)=sumOn xs f+sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumOn,ih]; grind

theorem sumOn_mul {α : Type} (xs : List α) (a : F) (f : α→F) :
    sumOn xs (fun x=>a*f x)=a*sumOn xs f := by
  induction xs with
  | nil => simp [sumOn,Fin.mul_zero]
  | cons b xs ih => simp only [sumOn,ih]; grind

theorem sumOn_zero {α : Type} (xs : List α) : sumOn xs (fun _=>0)=0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumOn,ih]

theorem sumFin_add {n : Nat} (f g : Vec n) : sumFin (fun i=>f i+g i)=sumFin f+sumFin g := sumOn_add _ _ _
theorem sumFin_mul {n : Nat} (a : F) (f : Vec n) : sumFin (fun i=>a*f i)=a*sumFin f := sumOn_mul _ _ _
theorem sumFin_zero (n : Nat) : sumFin (fun _ : Fin n=>0)=0 := sumOn_zero _

theorem sumOn_delta {α : Type} [DecidableEq α] (xs : List α) (h : xs.Nodup) (j : α) (a : F) :
    sumOn xs (fun i=>if i=j then a else 0)=(if j∈xs then a else 0) := by
  induction xs with
  | nil => simp [sumOn]
  | cons i xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    by_cases he : i=j
    · subst i; simp [sumOn,ih ht,hn]
    · have hne : j≠i := Ne.symm he
      simp [sumOn,ih ht,he,hne,Fin.zero_add]

theorem sumFin_delta {n : Nat} (j : Fin n) (a : F) : sumFin (delta j a)=a := by
  unfold sumFin delta
  rw [sumOn_delta _ (List.nodup_finRange n)]
  simp [List.mem_finRange]

theorem dot_zero {n : Nat} (a : Vec n) : dot (zero n) a=0 := by
  unfold dot zero
  simp only [Fin.zero_mul]
  exact sumFin_zero _

theorem dot_comm {n : Nat} (a b : Vec n) : dot a b=dot b a := by
  unfold dot; congr 1; funext i; exact Fin.mul_comm _ _

theorem dot_add {n : Nat} (a b c : Vec n) : dot (add a b) c=dot a c+dot b c := by
  unfold dot add
  rw [show (fun i => (a i+b i)*c i) = (fun i=>a i*c i+b i*c i) by funext i; grind]
  exact sumFin_add _ _

theorem dot_scale {n : Nat} (a : F) (b c : Vec n) : dot (scale a b) c=a*dot b c := by
  unfold dot scale
  rw [show (fun i => (a*b i)*c i) = (fun i=>a*(b i*c i)) by funext i; grind]
  exact sumFin_mul _ _

theorem dot_add_right {n : Nat} (a b c : Vec n) : dot a (add b c)=dot a b+dot a c := calc
  dot a (add b c)=dot (add b c) a := dot_comm _ _
  _=dot b a+dot c a := dot_add _ _ _
  _=dot a b+dot a c := by rw [dot_comm b a,dot_comm c a]

theorem dot_scale_right {n : Nat} (a : Vec n) (b : F) (c : Vec n) : dot a (scale b c)=b*dot a c := calc
  dot a (scale b c)=dot (scale b c) a := dot_comm _ _
  _=b*dot c a := dot_scale _ _ _
  _=b*dot a c := by rw [dot_comm c a]

theorem dot_delta {n : Nat} (j : Fin n) (a : F) (b : Vec n) : dot (delta j a) b=a*b j := by
  unfold dot delta
  rw [show (fun i=>(if i=j then a else 0)*b i) = delta j (a*b j) by
    funext i; by_cases h : i=j <;> simp [delta,h,Fin.zero_mul]]
  exact sumFin_delta _ _

theorem coefficient_rep (p : Poly) (h : degreeLE 3 p) : ∃ c : Coeff, ∀ x, eval p x=dot c (basisEval x) := by
  induction p with
  | nil => exact ⟨zero 35,fun x=>(dot_zero _).symm⟩
  | cons m p ih =>
    rcases m with ⟨a,w⟩
    have hw : w.length≤3 := h (a,w) List.mem_cons_self
    have hp : degreeLE 3 p := fun m hm=>h m (List.mem_cons_of_mem _ hm)
    obtain ⟨c,hc⟩ := ih hp
    refine ⟨add (delta (wordIndex w hw) a) c,?_⟩
    intro x
    rw [dot_add,dot_delta,←hc]
    simp [eval,basisEval,basisWord_index,product_norm]

-- A literal functional evaluation row becomes a row in coefficient space.
structure LinRow (n : Nat) where
  coeff : Vec n
  rhs : F

def Satisfies {n : Nat} (r : LinRow n) (c : Vec n) : Prop := dot r.coeff c=r.rhs

def rowVec (r : Row) : Coeff := fun i=>applyTerms r.terms (fun x=>basisEval x i)
def ofRow (r : Row) : LinRow 35 := ⟨rowVec r,r.rhs⟩

theorem terms_dot (ts : List Term) (c : Coeff) :
    applyTerms ts (fun x=>dot c (basisEval x)) = dot c (fun i=>applyTerms ts (fun x=>basisEval x i)) := by
  induction ts with
  | nil =>
    change 0=dot c (zero 35)
    rw [dot_comm c (zero 35),dot_zero]
  | cons t ts ih =>
    rcases t with ⟨a,x⟩
    simp only [applyTerms,ih]
    let b : Coeff := fun i=>applyTerms ts (fun x=>basisEval x i)
    change a*dot c (basisEval x)+dot c b = dot c (add (scale a (basisEval x)) b)
    rw [dot_add_right,dot_scale_right]

theorem ofRow_satisfies (r : Row) (p : Poly) (c : Coeff) (h : ∀ x, eval p x=dot c (basisEval x))
    (hr : Holds r p) : Satisfies (ofRow r) c := by
  have hf : eval p=(fun x=>dot c (basisEval x)) := funext h
  unfold Holds at hr
  rw [hf,terms_dot,dot_comm] at hr
  exact hr

#print axioms coefficient_rep
#print axioms terms_dot
#print axioms ofRow_satisfies
end DavenportPunctureLinear132
