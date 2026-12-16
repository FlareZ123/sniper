import Std
open Lean.Grind

namespace QuadraticCliqueBinary19

def Q {K : Type} [CommRing K] (b x y : K) : K := x*x+b*x*y+y*y

-- The rank-two relation behind the binary affine dependence argument.
theorem tripleRelation {K : Type} [CommRing K] (h2 : (2 : K)=0) (b x t : K) :
    Q b x 1+Q b x t+Q b x (1+t)=x*x := by
  simp [Q]; grind

theorem insideTripleRelation {K : Type} [CommRing K] (h2 : (2 : K)=0) (b x y : K) :
    Q b x y+Q b x (x+y)=(1+b)*x*x := by
  simp [Q]; grind

-- Reduction and factorization used to exclude the six-vertex case d=3.
theorem quarticReduction {K : Type} [CommRing K] (t a c d : K)
    (ht : t*t*t=a*t*t+c*t+d) :
    t*t*t*t=(a*a+c)*t*t+(a*c+d)*t+a*d := by
  grind

theorem cubicFactor {K : Type} [CommRing K] (a t : K) (ha : a*a*a=1) :
    t*t*t+a*t*t+a*a*t+1=(t+a)*(t*t+a*a) := by grind

-- Exact edge tables; these are identities over any ring with the specified
-- characteristic and root equation, not just numerical tests.
theorem fourCliqueTable {K : Type} [CommRing K] (t : K)
    (h2 : (2 : K)=0) (ht : t*t*t=t+1) :
    Q (1+t) 1 t=1+t ∧ Q (1+t) 1 (1+t)=1 ∧
    Q (1+t) 1 (1+t+t*t)=0 ∧ Q (1+t) t (1+t)=0 ∧
    Q (1+t) t (1+t+t*t)=1+t ∧
    Q (1+t) (1+t) (1+t+t*t)=0 := by
  simp [Q]; grind

theorem fiveCliqueTable {K : Type} [CommRing K] (t : K)
    (h2 : (2 : K)=0) (ht : t*t*t*t=t+1) :
    Q 1 1 (t*t*t)=1+t*t ∧
    Q 1 1 (1+t+t*t*t)=1+t ∧
    Q 1 1 (1+t*t+t*t*t)=t ∧
    Q 1 1 (1+t+t*t+t*t*t)=t*t ∧
    Q 1 (t*t*t) (1+t+t*t*t)=t ∧
    Q 1 (t*t*t) (1+t*t+t*t*t)=0 ∧
    Q 1 (t*t*t) (1+t+t*t+t*t*t)=1+t+t*t ∧
    Q 1 (1+t+t*t*t) (1+t*t+t*t*t)=1 ∧
    Q 1 (1+t+t*t*t) (1+t+t*t+t*t*t)=0 ∧
    Q 1 (1+t*t+t*t*t) (1+t+t*t+t*t*t)=1+t := by
  simp [Q]; grind

abbrev C3 := Fin 2 × Fin 2 × Fin 2
abbrev C4 := Fin 2 × Fin 2 × Fin 2 × Fin 2

def coef {K : Type} [CommRing K] (a : Fin 2) : K := if a=0 then 0 else 1

def eval3 {K : Type} [CommRing K] (t : K) (p : C3) : K :=
  coef p.1+coef p.2.1*t+coef p.2.2*t*t

def eval4 {K : Type} [CommRing K] (t : K) (p : C4) : K :=
  coef p.1+coef p.2.1*t+coef p.2.2.1*t*t+coef p.2.2.2*t*t*t

def plane {K : Type} [CommRing K] (t z : K) : Prop :=
  ∃ (i j : Fin 2), z=eval3 t (i,j,0)

def threeSpace {K : Type} [CommRing K] (t z : K) : Prop :=
  ∃ (i j k : Fin 2), z=eval4 t (i,j,k,0)

def c3 : List C3 := [(1,0,0),(0,1,0),(1,1,0),(1,1,1)]
def c4 : List C4 := [(1,0,0,0),(0,0,0,1),(1,1,0,1),(1,0,1,1),(1,1,1,1)]

theorem fourClique {K : Type} [CommRing K] (t : K)
    (h2 : (2 : K)=0) (ht : t*t*t=t+1)
    (hi : Function.Injective (eval3 t)) :
    ∃ (b : K) (s : List K), b≠0 ∧ s.length=4 ∧ s.Nodup ∧
      s.Pairwise (fun x y => plane t (Q b x y)) := by
  refine ⟨1+t,c3.map (eval3 t),?_,by simp [c3],?_,?_⟩
  · have hb : eval3 t (1,1,0)=1+t := by simp [eval3,coef]; grind
    have hz : eval3 t (0,0,0)=0 := by simp [eval3,coef]; grind
    rw [←hb,←hz]; exact hi.ne (by decide)
  · rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun h => hi.ne h) (by decide : c3.Pairwise (· ≠ ·))
  · have h := fourCliqueTable t h2 ht
    have hs : c3.map (eval3 t)=[1,t,1+t,1+t+t*t] := by simp [c3,eval3,coef]; grind
    rw [hs]; simp [List.pairwise_cons]
    rcases h with ⟨h01,h02,h03,h12,h13,h23⟩
    refine ⟨⟨?_,?_,?_⟩,⟨?_,?_⟩,?_⟩
    all_goals first
      | exact ⟨1,1,by simp [eval3,coef]; grind⟩
      | exact ⟨1,0,by simp [eval3,coef]; grind⟩
      | exact ⟨0,0,by simp [eval3,coef]; grind⟩

theorem fiveClique {K : Type} [CommRing K] (t : K)
    (h2 : (2 : K)=0) (ht : t*t*t*t=t+1)
    (hi : Function.Injective (eval4 t)) :
    ∃ (b : K) (s : List K), b≠0 ∧ s.length=5 ∧ s.Nodup ∧
      s.Pairwise (fun x y => threeSpace t (Q b x y)) := by
  refine ⟨1,c4.map (eval4 t),?_,by simp [c4],?_,?_⟩
  · have hb : eval4 t (1,0,0,0)=1 := by simp [eval4,coef]; grind
    have hz : eval4 t (0,0,0,0)=0 := by simp [eval4,coef]; grind
    rw [←hb,←hz]; exact hi.ne (by decide)
  · rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun h => hi.ne h) (by decide : c4.Pairwise (· ≠ ·))
  · have h := fiveCliqueTable t h2 ht
    have hs : c4.map (eval4 t)=[1,t*t*t,1+t+t*t*t,1+t*t+t*t*t,1+t+t*t+t*t*t] := by
      simp [c4,eval4,coef]; grind
    rw [hs]; simp [List.pairwise_cons]
    rcases h with ⟨h01,h02,h03,h04,h12,h13,h14,h23,h24,h34⟩
    refine ⟨⟨?_,?_,?_,?_⟩,⟨?_,?_,?_⟩,⟨?_,?_⟩,?_⟩
    all_goals first
      | exact ⟨1,0,1,by simp [eval4,coef]; grind⟩
      | exact ⟨1,1,0,by simp [eval4,coef]; grind⟩
      | exact ⟨0,1,0,by simp [eval4,coef]; grind⟩
      | exact ⟨0,0,1,by simp [eval4,coef]; grind⟩
      | exact ⟨0,0,0,by simp [eval4,coef]; grind⟩
      | exact ⟨1,1,1,by simp [eval4,coef]; grind⟩
      | exact ⟨1,0,0,by simp [eval4,coef]; grind⟩

theorem cubicNoRoot : ∀ a : Fin 2, a*a*a≠a+1 := by decide
theorem quarticNoRoot : ∀ a : Fin 2, a*a*a*a≠a+1 := by decide
-- The sole irreducible binary quadratic x^2+x+1 cannot divide x^4+x+1.
theorem quarticNotQuadraticFactor {K : Type} [CommRing K] (t : K)
    (h2 : (2 : K)=0) (h1 : (1 : K)≠0) (ht : t*t=t+1) :
    t*t*t*t≠t+1 := by grind

#print axioms tripleRelation
#print axioms insideTripleRelation
#print axioms quarticReduction
#print axioms cubicFactor
#print axioms fourCliqueTable
#print axioms fiveCliqueTable
#print axioms fourClique
#print axioms fiveClique
#print axioms cubicNoRoot
#print axioms quarticNoRoot
#print axioms quarticNotQuadraticFactor
end QuadraticCliqueBinary19
