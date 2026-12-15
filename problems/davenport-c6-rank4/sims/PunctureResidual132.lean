import PunctureCodes132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! Large nullity: share evaluation of the affine polynomial family over
all 625 points. Every rejected center receives a small residual row dual.
This avoids enumerating 5^k coefficient assignments. -/
namespace DavenportPunctureResidual132
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132

def evalLin (x : V) : LinRow 35 := ⟨basisEval x,0⟩
def atRow {k : Nat} (a : AffineCert 35 k) (x : V) : LinRow k := project a (evalLin x)

theorem project_add {n k : Nat} (a : AffineCert n k) (r s : LinRow n) :
    project a (addLin r s)=addLin (project a r) (project a s) := by
  have h : (project a (addLin r s)).coeff=(addLin (project a r) (project a s)).coeff := by
    funext j
    change dot (add r.coeff s.coeff) (a.dirs j)=dot r.coeff (a.dirs j)+dot s.coeff (a.dirs j)
    exact dot_add _ _ _
  have he : (project a (addLin r s)).rhs=(addLin (project a r) (project a s)).rhs := by
    change r.rhs+s.rhs-dot (add r.coeff s.coeff) a.offset=(r.rhs-dot r.coeff a.offset)+(s.rhs-dot s.coeff a.offset)
    rw [dot_add]; grind
  cases h₁ : project a (addLin r s)
  cases h₂ : addLin (project a r) (project a s)
  simp_all

theorem atRow_reflection {k : Nat} (a : AffineCert 35 k) (t : Vec k) (x y : V)
    (h : polyAt (affine a t) x+polyAt (affine a t) y=0) :
    Satisfies (addLin (atRow a x) (atRow a y)) t := by
  rw [atRow,atRow,←project_add]
  apply project_holds
  change dot (add (basisEval x) (basisEval y)) (affine a t)=0
  rw [dot_add,dot_comm (basisEval x),dot_comm (basisEval y)]
  exact h

def tableCheck {k : Nat} (a : AffineCert 35 k) (table : Nat→LinRow k) : Bool :=
  (List.range 625).all (fun n=>eqCheck (atRow a (decodeV n)) (table n))

theorem tableCheck_eq {k : Nat} (a : AffineCert 35 k) (table : Nat→LinRow k)
    (h : tableCheck a table=true) (x : V) : table (encodeV x)=atRow a x := by
  have hh := List.all_eq_true.mp h (encodeV x) (List.mem_range.mpr (encodeV_lt x))
  have he := eqCheck_eq _ _ hh
  rw [decode_encodeV] at he
  exact he.symm

def residualRows {k : Nat} (table : Nat→LinRow k) (x : V) : List (LinRow k) :=
  (zero 4::curvProbes).map (fun v=>addLin (table (encodeV (add x v))) (table (encodeV (sub x v))))

theorem residualRows_holds {k : Nat} (a : AffineCert 35 k) (table : Nat→LinRow k)
    (ht : tableCheck a table=true) (t : Vec k) (x : V)
    (h : ∀ v∈zero 4::curvProbes,polyAt (affine a t) (add x v)+polyAt (affine a t) (sub x v)=0) :
    ∀ r∈residualRows table x,Satisfies r t := by
  intro r hr
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hr
  rw [tableCheck_eq a table ht,tableCheck_eq a table ht]
  exact atRow_reflection a t _ _ (h v hv)

def checkResidualDomain {k : Nat} (table : Nat→LinRow k) (U : V) (allowed : List V) (duals : Nat→List Entry) : Bool :=
  (List.range 625).all (fun n=> containsVec allowed (labelOfCenter U (decodeV n)) ||
    residualCheck (residualRows table (decodeV n)) (duals n))

theorem checkResidualDomain_sound {k : Nat} (base : List (LinRow 35)) (a : AffineCert 35 k)
    (table : Nat→LinRow k) (U x : V) (allowed : List V) (duals : Nat→List Entry) (c : Coeff)
    (hb : checkAffine base a=true) (ht : tableCheck a table=true)
    (hd : checkResidualDomain table U allowed duals=true) (hc : ∀ r∈base,Satisfies r c)
    (hr : ∀ v∈zero 4::curvProbes,polyAt c (add x v)+polyAt c (sub x v)=0) : labelOfCenter U x∈allowed := by
  let n:=encodeV x
  have H := List.all_eq_true.mp hd n (List.mem_range.mpr (encodeV_lt x))
  change (containsVec allowed (labelOfCenter U (decodeV n)) || residualCheck (residualRows table (decodeV n)) (duals n))=true at H
  rw [show decodeV n=x from decode_encodeV x] at H
  simp only [Bool.or_eq_true_iff] at H
  rcases H with h|h
  · exact containsVec_mem _ _ h
  · exfalso
    let t : Vec k := fun j=>c (a.free j)
    have he : c=affine a t := affine_sound base a c hb hc
    apply residualCheck_sound _ _ t h
    apply residualRows_holds a table ht t x
    rw [←he]
    exact hr

-- Batching keeps each kernel reduction small. The arithmetic coverage is
-- symbolic, not a trusted external division of the domain.
def tableBlock {k : Nat} (a : AffineCert 35 k) (table : Nat→LinRow k) (b : Fin 25) : Bool :=
  (List.range 25).all (fun j=>let n:=25*b.val+j; eqCheck (atRow a (decodeV n)) (table n))

theorem tableCheck_blocks {k : Nat} (a : AffineCert 35 k) (table : Nat→LinRow k)
    (h : ∀ b : Fin 25, tableBlock a table b=true) : tableCheck a table=true := by
  apply List.all_eq_true.mpr
  intro n hn
  have hlt : n<625 := List.mem_range.mp hn
  let b : Fin 25 := ⟨n/25,by omega⟩
  have he := List.all_eq_true.mp (h b) (n%25) (List.mem_range.mpr (by omega))
  change eqCheck (atRow a (decodeV (25*b.val+n%25))) (table (25*b.val+n%25))=true at he
  rwa [show 25*b.val+n%25=n by simp only [b]; omega] at he

def residualBlock {k : Nat} (table : Nat→LinRow k) (U : V) (allowed : List V) (duals : Nat→List Entry) (b : Fin 25) : Bool :=
  (List.range 25).all (fun j=>let n:=25*b.val+j; containsVec allowed (labelOfCenter U (decodeV n)) ||
    residualCheck (residualRows table (decodeV n)) (duals n))

theorem residualCheck_blocks {k : Nat} (table : Nat→LinRow k) (U : V) (allowed : List V) (duals : Nat→List Entry)
    (h : ∀ b : Fin 25, residualBlock table U allowed duals b=true) : checkResidualDomain table U allowed duals=true := by
  apply List.all_eq_true.mpr
  intro n hn
  have hlt : n<625 := List.mem_range.mp hn
  let b : Fin 25 := ⟨n/25,by omega⟩
  have he := List.all_eq_true.mp (h b) (n%25) (List.mem_range.mpr (by omega))
  change (containsVec allowed (labelOfCenter U (decodeV (25*b.val+n%25))) ||
    residualCheck (residualRows table (decodeV (25*b.val+n%25))) (duals (25*b.val+n%25)))=true at he
  rwa [show 25*b.val+n%25=n by simp only [b]; omega] at he

#print axioms project_add
#print axioms atRow_reflection
#print axioms tableCheck_eq
#print axioms checkResidualDomain_sound
#print axioms tableCheck_blocks
#print axioms residualCheck_blocks
end DavenportPunctureResidual132
