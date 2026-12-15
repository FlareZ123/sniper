import FamilyALinear19
open Lean.Grind

/-! Explicit basis selection and one-coordinate exchange over F5. -/
namespace DavenportFamilyABasis19
open DavenportCoefficient117 DavenportFamilyALinear19 DavenportFamilyASpan19 DavenportFamilyAAffine19

structure LinIso (n : Nat) where
  toFun : VecF n → VecF n
  invFun : VecF n → VecF n
  add : ∀ a b, toFun (av a b)=av (toFun a) (toFun b)
  scale : ∀ c a, toFun (sv c a)=sv c (toFun a)
  left : ∀ a, invFun (toFun a)=a
  right : ∀ a, toFun (invFun a)=a

def LinIso.ident (n : Nat) : LinIso n := ⟨id,id,fun _ _ => rfl,fun _ _ => rfl,fun _ => rfl,fun _ => rfl⟩

def LinIso.comp {n : Nat} (T S : LinIso n) : LinIso n where
  toFun x := T.toFun (S.toFun x)
  invFun x := S.invFun (T.invFun x)
  add a b := by rw [S.add,T.add]
  scale c a := by rw [S.scale,T.scale]
  left a := by rw [T.left,S.left]
  right a := by rw [S.right,T.right]

def pivot {n : Nat} (j : Fin n) (v x : VecF n) : VecF n := fun i =>
  if i=j then invF (v j)*x j else x i-invF (v j)*x j*v i

def unpivot {n : Nat} (j : Fin n) (v x : VecF n) : VecF n := fun i =>
  if i=j then x j*v j else x i+x j*v i

def pivotIso {n : Nat} (j : Fin n) (v : VecF n) (hv : v j≠0) : LinIso n where
  toFun := pivot j v
  invFun := unpivot j v
  add a b := by
    funext i; by_cases h : i=j <;> simp only [pivot,av,h,ite_true,ite_false] <;> grind
  scale c a := by
    funext i; by_cases h : i=j <;> simp only [pivot,sv,h,ite_true,ite_false] <;> grind
  left a := by
    have hi := invF_good _ hv
    funext i; by_cases h : i=j
    · subst i; simp only [unpivot,pivot,ite_true]; grind
    · simp only [unpivot,pivot,h,ite_false,ite_true]; grind
  right a := by
    have hi := invF_good _ hv
    funext i; by_cases h : i=j
    · subst i; simp only [pivot,unpivot,ite_true]; grind
    · simp only [pivot,unpivot,h,ite_false,ite_true]; grind

theorem pivot_self {n : Nat} (j : Fin n) (v : VecF n) (hv : v j≠0) : pivot j v v=unit j := by
  have hi := invF_good _ hv
  funext i; by_cases h : i=j
  · subst i; simp only [pivot,unit,ite_true]; exact hi
  · have h' : j≠i := Ne.symm h
    simp only [pivot,unit,h,h',ite_false]; grind

theorem pivot_other {n : Nat} (j k : Fin n) (v : VecF n) (hk : k≠j) : pivot j v (unit k)=unit k := by
  funext i; by_cases h : i=j
  · subst i; simp [pivot,unit,hk,Fin.mul_zero]
  · simp only [pivot,unit,h,hk,ite_false,Fin.mul_zero,Fin.zero_mul]; grind

theorem coord_linear {n : Nat} (T : LinIso n) (j : Fin n) : LinearF (fun w => T.toFun w j) :=
  ⟨fun a b => by rw [T.add]; rfl, fun c a => by rw [T.scale]; rfl⟩

theorem coord_nonzero {n : Nat} (T : LinIso n) (j : Fin n) : ∃ w, T.toFun w j≠0 := by
  refine ⟨T.invFun (unit j),?_⟩
  rw [T.right]; simp [unit]

-- A set presented by an arbitrary finite list, or any predicate, spans
-- if every nonzero functional is nonzero on some permitted vector.
def Spans {n : Nat} (P : VecF n → Prop) : Prop :=
  ∀ f : VecF n → F, LinearF f → (∃ w, f w≠0) → ∃ w, P w ∧ f w≠0

-- A partial basis: coordinates for processed indices have been installed.
theorem basis_extend {n : Nat} (P : VecF n → Prop) (hP : Spans P)
    (todo : List (Fin n)) (hnt : todo.Nodup) (T : LinIso n) (b : Fin n → VecF n)
    (hb : ∀ i, i∉todo → P (b i) ∧ T.toFun (b i)=unit i) :
    ∃ S : LinIso n, ∃ a : Fin n → VecF n, ∀ i, P (a i) ∧ S.toFun (a i)=unit i := by
  induction todo generalizing T b with
  | nil => exact ⟨T,b,fun i => hb i (by simp)⟩
  | cons j todo ih =>
    obtain ⟨hj,hnd⟩ := List.nodup_cons.mp hnt
    obtain ⟨w,hw,hv⟩ := hP (fun w => T.toFun w j) (coord_linear T j) (coord_nonzero T j)
    let U := (pivotIso j (T.toFun w) hv).comp T
    let a : Fin n → VecF n := fun i => if i=j then w else b i
    apply ih hnd U a
    intro i hi
    by_cases h : i=j
    · subst i
      simp only [a,ite_true]
      exact ⟨hw,pivot_self j (T.toFun w) hv⟩
    · have hnot : i∉j::todo := by simp [h,hi]
      obtain ⟨hp,he⟩ := hb i hnot
      simp only [a,h,ite_false]
      refine ⟨hp,?_⟩
      change pivot j (T.toFun w) (T.toFun (b i))=unit i
      rw [he,pivot_other j i _ h]

theorem basis_exists {n : Nat} (P : VecF n → Prop) (hP : Spans P) :
    ∃ S : LinIso n, ∃ a : Fin n → VecF n, ∀ i, P (a i) ∧ S.toFun (a i)=unit i := by
  apply basis_extend P hP (inds n) (inds_nd n) (LinIso.ident n) (fun _ => zv)
  intro i hi; exact False.elim (hi (inds_mem n i))

-- A coordinate swap is legal exactly when the entering vector has a
-- nonzero coefficient at the departing basis index.
theorem basis_exchange {n : Nat} (P : VecF n → Prop) (T : LinIso n) (a : Fin n → VecF n)
    (hb : ∀ i, P (a i) ∧ T.toFun (a i)=unit i) (j : Fin n) (w : VecF n) (hw : P w) (hv : T.toFun w j≠0) :
    ∃ S : LinIso n, ∀ i, P (if i=j then w else a i) ∧ S.toFun (if i=j then w else a i)=unit i := by
  refine ⟨(pivotIso j (T.toFun w) hv).comp T,?_⟩
  intro i; by_cases h : i=j
  · subst i; simp only [ite_true]; exact ⟨hw,pivot_self j (T.toFun w) hv⟩
  · simp only [h,ite_false]; refine ⟨(hb i).1,?_⟩
    change pivot j (T.toFun w) (T.toFun (a i))=unit i
    rw [(hb i).2,pivot_other j i _ h]

#print axioms basis_exists
#print axioms basis_exchange
end DavenportFamilyABasis19
