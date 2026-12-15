import Std

/-! Combinatorial kernel of simultaneous component ownership. Each
incidence has one binary label at each end. Four owner classes partition
all marks, and different copies of one shared component cannot both be
selected. Incidence geometry and the crossing inequality remain in prose. -/
namespace ReciprocalOwnership143

def classCount (edges : List (Bool × Bool)) (a b : Bool) : Nat :=
  (edges.filter (fun x => x.1 == a && x.2 == b)).length

theorem fourClasses (edges : List (Bool × Bool)) :
    edges.length = classCount edges false false + classCount edges false true +
      classCount edges true false + classCount edges true true := by
  induction edges with
  | nil => simp [classCount]
  | cons e es ih =>
    rcases e with ⟨a,b⟩
    cases a <;> cases b <;> simp [classCount] at * <;> omega

theorem quarterRetained (edges : List (Bool × Bool)) :
    ∃ a b : Bool, edges.length ≤ 4 * classCount edges a b := by
  have h := fourClasses edges
  by_cases h00 : edges.length ≤ 4 * classCount edges false false
  · exact ⟨false,false,h00⟩
  by_cases h01 : edges.length ≤ 4 * classCount edges false true
  · exact ⟨false,true,h01⟩
  by_cases h10 : edges.length ≤ 4 * classCount edges true false
  · exact ⟨true,false,h10⟩
  exact ⟨true,true,by omega⟩

theorem noDuplicateOwner {Center Curve : Type} (label : Center → Curve → Bool)
    (copies : Center → Curve → Prop) (h : ∀ p q c, copies p c → copies q c →
       p ≠ q → label p c ≠ label q c) (p q : Center) (c : Curve) (bit : Bool)
    (hp : copies p c) (hq : copies q c) (hneq : p ≠ q)
    (hpl : label p c = bit) (hql : label q c = bit) : False := by
  exact h p q c hp hq hneq (hpl.trans hql.symm)

/-- An abstract shared-component mark cannot occur twice in one owner
class, regardless of how many marked points the shared curve carries. -/
theorem uniqueCommonMark {Center Curve Point : Type}
    (label : Center → Curve → Bool) (component : Center → Point → Curve)
    (copies : Center → Curve → Prop)
    (distinctLabels : ∀ p q c, copies p c → copies q c → p ≠ q → label p c ≠ label q c)
    (p q : Center) (x : Point) (bit : Bool)
    (hpc : copies p (component p x)) (hqc : copies q (component q x))
    (hp : label p (component p x) = bit)
    (hq : label q (component q x) = bit)
    (hs : component p x = component q x) : p = q := by
  by_cases he : p = q
  · exact he
  · have hqc' : copies q (component p x) := hs.symm ▸ hqc
    have hq' : label q (component p x) = bit := hs.symm ▸ hq
    exact False.elim (noDuplicateOwner label copies distinctLabels p q (component p x) bit hpc hqc' he hp hq')

end ReciprocalOwnership143

#print axioms ReciprocalOwnership143.fourClasses
#print axioms ReciprocalOwnership143.quarterRetained
#print axioms ReciprocalOwnership143.noDuplicateOwner
#print axioms ReciprocalOwnership143.uniqueCommonMark
