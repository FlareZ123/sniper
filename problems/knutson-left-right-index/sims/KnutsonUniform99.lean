import Std

/-! Uniform dihedral disparity arithmetic. The cyclic coefficient model in the
manuscript identifies a genuine module x=(a+t)(1+s) and its virtual inverses.
The generic lower bound does not even require predecessor to be a permutation.
The right witness is explicit on the 2k positions, indexed by Fin k × Bool. -/
set_option linter.unusedSimpArgs false
namespace KnutsonUniform99

theorem lower_divisibility {I : Type} (xs : List I) (all : ∀ i, i ∈ xs)
    (i0 : I) (p : I → I) (u : I → Int) (a n : Int) (ha : 2≤a)
    (eqs : ∀ i, a*u i+u (p i)=n) : (a+1) ∣ n := by
  let ys := xs.map u
  have hmem : ∀ i, u i ∈ ys := fun i => List.mem_map.mpr ⟨i,all i,rfl⟩
  have hne : ys ≠ [] := by
    intro h
    have h0 := hmem i0
    rw [h] at h0
    simp at h0
  cases hlo : ys.min? with
  | none => exact False.elim (hne (List.min?_eq_none_iff.mp hlo))
  | some lo =>
    cases hhi : ys.max? with
    | none => exact False.elim (hne (List.max?_eq_none_iff.mp hhi))
    | some hi =>
      have hlo' := List.min?_eq_some_iff.mp hlo
      have hhi' := List.max?_eq_some_iff.mp hhi
      obtain ⟨il,_,el⟩ := List.mem_map.mp hlo'.1
      obtain ⟨ih,_,eh⟩ := List.mem_map.mp hhi'.1
      have hl := eqs il
      have hh := eqs ih
      rw [el] at hl
      rw [eh] at hh
      have bl := hlo'.2 _ (hmem (p ih))
      have bh := hhi'.2 _ (hmem (p il))
      have blo := hlo'.2 _ hhi'.1
      have hle : a*hi+lo ≤ a*lo+hi := by omega
      have hm : (a-1)*(hi-lo) ≤ 0 := by
        rw [Int.sub_mul, Int.mul_sub, Int.one_mul]
        omega
      have hEq : lo=hi := by
        by_cases h : lo=hi
        · exact h
        · have hp : 0 < (a-1)*(hi-lo) := Int.mul_pos (by omega) (by omega)
          omega
      have allEq : ∀ i, u i=lo := by
        intro i
        have l := hlo'.2 _ (hmem i)
        have h := hhi'.2 _ (hmem i)
        omega
      refine ⟨lo,?_⟩
      have he := eqs i0
      rw [allEq i0,allEq (p i0)] at he
      rw [Int.add_mul,Int.one_mul]
      omega

-- A finite even cycle of length 2k, with predecessor/successor.
abbrev Pos (k : Nat) := Fin k × Bool

def predJ {k : Nat} (j : Fin k) : Fin k :=
  if h : j.val=0 then ⟨k-1,by have hj := j.isLt; omega⟩ else ⟨j.val-1,by have hj := j.isLt; omega⟩
def succJ {k : Nat} (j : Fin k) : Fin k :=
  if h : j.val+1=k then ⟨0,by have hj := j.isLt; omega⟩ else ⟨j.val+1,by have hj := j.isLt; omega⟩
def prev {k : Nat} (i : Pos k) : Pos k :=
  if i.2 then (i.1,false) else (predJ i.1,true)
def next {k : Nat} (i : Pos k) : Pos k :=
  if i.2 then (succJ i.1,false) else (i.1,true)

-- U=C+D is supported at positions 0 and 1 (the two entries with j=0).
def U {k : Nat} (i : Pos k) : Int := if i.1.val=0 then 1 else 0

def C {k : Nat} (i : Pos k) : Int :=
  if i.2 then -(i.1.val : Int) else if i.1.val=0 then 0 else (k:Int)-1-(i.1.val:Int)
def D {k : Nat} (i : Pos k) : Int := U i-C i

-- The two polynomials C,D give C(a+t)+D(a+t^{-1})=R, a=k-1.
theorem right_witness {k : Nat} [NeZero k] (hk : 3≤k) (i : Pos k) :
    ((k:Int)-1)*(C i+D i)+C (prev i)+D (next i)=1 := by
  have ha : C i+D i=U i := by unfold D; omega
  rw [ha]
  rcases i with ⟨j,b⟩
  cases b
  · change ((k:Int)-1)*(if j.val=0 then 1 else 0) - ((predJ j).val:Int) +
      ((if j.val=0 then 1 else 0) - (-(j.val:Int)))=1
    by_cases hz : j.val=0
    · simp [predJ,hz]
      omega
    · simp [predJ,hz]
      omega
  · change ((k:Int)-1)*(if j.val=0 then 1 else 0) +
      (if j.val=0 then 0 else (k:Int)-1-(j.val:Int)) +
      ((if (succJ j).val=0 then 1 else 0) -
      (if (succJ j).val=0 then 0 else (k:Int)-1-((succJ j).val:Int)))=1
    by_cases hz : j.val=0
    · have he : j.val+1≠k := by omega
      have hs : (succJ j).val=1 := by
        unfold succJ
        rw [dite_eq_right he]
        change j.val+1=1
        omega
      rw [hs]
      simp only [hz,ite_eq_left,ite_eq_right,Nat.one_ne_zero,Int.mul_one]
      simp
      omega
    · by_cases he : j.val+1=k
      · simp [succJ,hz,he]
        omega
      · have hn : j.val+1≠0 := by omega
        simp [succJ,hz,he,hn]
        omega
-- The rotation coefficient system for left inverses has minimum k.
theorem left_minimum {k : Nat} [NeZero k] (hk : 3≤k) :
    (∃ u : Pos k → Int, ∀ i, ((k:Int)-1)*u i+u (prev i)=k) ∧
    (∀ n : Int, (∃ u : Pos k → Int, ∀ i, ((k:Int)-1)*u i+u (prev i)=n) → (k:Int) ∣ n) := by
  constructor
  · exact ⟨fun _ => 1,by intro i; simp⟩
  · intro n ⟨u,h⟩
    let xs : List (Pos k) := (List.finRange k).flatMap (fun j => [(j,false),(j,true)])
    have all : ∀ i, i∈xs := by
      intro i
      rcases i with ⟨j,b⟩
      apply List.mem_flatMap.mpr
      refine ⟨j,List.mem_finRange j,?_⟩
      cases b <;> simp
    have hdiv := lower_divisibility xs all ((0:Fin k),false) prev u ((k:Int)-1) n (by omega) h
    have he : (k:Int)-1+1=k := by omega
    rwa [he] at hdiv

#print axioms lower_divisibility
#print axioms right_witness
#print axioms left_minimum
end KnutsonUniform99
