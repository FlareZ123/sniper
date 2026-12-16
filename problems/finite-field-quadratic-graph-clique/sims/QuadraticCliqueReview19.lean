import Std
open Lean.Grind

namespace QuadraticCliqueReview19

-- The original cancellation, now kernel-checked over the actual generic ring
-- structure rather than only the integers.
theorem fourPointRing {K : Type} [CommRing K] (b a a' c c' : K) :
    (a*a+b*a*c+c*c) - (a*a+b*a*c'+c'*c') -
    (a'*a'+b*a'*c+c*c) + (a'*a'+b*a'*c'+c'*c') = b*(a-a')*(c-c') := by
  grind

-- The arithmetic is universal in any characteristic-three commutative ring
-- containing t with t^3=t+1; no finite computation or field axiom is hidden.
def qb {K : Type} [CommRing K] (b x y : K) : K := x*x+b*x*y+y*y

def b {K : Type} [CommRing K] (t : K) : K := 2+2*t+t*t
def a0 {K : Type} [CommRing K] (t : K) : K := 2+t+2*t*t
def a1 {K : Type} [CommRing K] (t : K) : K := t+2*t*t
def a2 {K : Type} [CommRing K] (t : K) : K := 2+2*t+2*t*t

theorem fiveCliqueTable {K : Type} [CommRing K] (t : K)
    (hc : (3 : K) = 0) (ht : t*t*t = t+1) :
    qb (b t) (a0 t) (a1 t) = t ∧
    qb (b t) (a0 t) (a2 t) = t+2*t*t ∧
    qb (b t) (a0 t) t = t ∧
    qb (b t) (a0 t) 2 = 2*t ∧
    qb (b t) (a1 t) (a2 t) = t ∧
    qb (b t) (a1 t) t = 0 ∧
    qb (b t) (a1 t) 2 = 2*t ∧
    qb (b t) (a2 t) t = 0 ∧
    qb (b t) (a2 t) 2 = t+t*t ∧
    qb (b t) t 2 = 2*t*t := by
  simp only [qb,b,a0,a1,a2]
  grind

-- A coefficient representation over F_3.  Independence is the standard
-- degree-three basis assertion for 1,t,t^2; use exact finite coordinates.
abbrev Coord := Fin 3 × Fin 3 × Fin 3

def coef {K : Type} [CommRing K] (a : Fin 3) : K :=
  if a = 0 then 0 else if a = 1 then 1 else 2

def eval {K : Type} [CommRing K] (t : K) (p : Coord) : K :=
  coef p.1 + coef p.2.1*t + coef p.2.2*t*t

def vspace {K : Type} [CommRing K] (t z : K) : Prop :=
  ∃ (i j : Fin 3), z = eval t (0,i,j)

def coords : List Coord := [(2,1,2),(0,1,2),(2,2,2),(0,1,0),(2,0,0)]

-- All ten edges, nonzero b, and distinctness of the five vertices, now
-- stated as actual clique membership rather than just a multiplication table.
theorem fiveClique {K : Type} [CommRing K] (t : K)
    (hc : (3 : K) = 0) (ht : t*t*t = t+1)
    (hi : Function.Injective (eval t)) :
    ∃ (b' : K) (s : List K), b' ≠ 0 ∧ s.length = 5 ∧ s.Nodup ∧
      s.Pairwise (fun x y => vspace t (qb b' x y)) := by
  refine ⟨b t, coords.map (eval t), ?_, by simp [coords], ?_, ?_⟩
  · have hb : eval t (2,2,1) = b t := by simp [eval,coef,b]; grind
    have hz : eval t (0,0,0) = 0 := by simp [eval,coef]; grind
    rw [← hb, ← hz]
    exact hi.ne (by decide)
  · rw [List.Nodup, List.pairwise_map]
    exact List.Pairwise.imp (fun h => hi.ne h) (by decide : coords.Pairwise (· ≠ ·))
  · have h := fiveCliqueTable t hc ht
    have hs : coords.map (eval t) = [a0 t,a1 t,a2 t,t,2] := by
      simp [coords,eval,coef,a0,a1,a2]; grind
    rw [hs]
    simp [List.pairwise_cons]
    rcases h with ⟨h01,h02,h03,h04,h12,h13,h14,h23,h24,h34⟩
    refine ⟨⟨?_,?_,?_,?_⟩,⟨?_,?_,?_⟩,⟨?_,?_⟩,?_⟩
    all_goals first
      | exact ⟨1,0,by simp [eval,coef]; grind⟩
      | exact ⟨1,2,by simp [eval,coef]; grind⟩
      | exact ⟨2,0,by simp [eval,coef]; grind⟩
      | exact ⟨0,0,by simp [eval,coef]; grind⟩
      | exact ⟨1,1,by simp [eval,coef]; grind⟩
      | exact ⟨0,2,by simp [eval,coef]; grind⟩

-- A scalar dilate of the proposed plane.  Every subfield contains 1 and
-- is closed under multiplication and division by nonzero members.
def dilate {K : Type} [CommRing K] (t l z : K) : Prop :=
  ∃ v, vspace t v ∧ z = l*v

theorem noSubfieldDilate {K : Type} [Field K] (t l : K)
    (ht : t*t*t = t+1) (hi : Function.Injective (eval t)) :
    ¬ (dilate t l 1 ∧
       (∀ x y, dilate t l x → dilate t l y → dilate t l (x*y)) ∧
       (∀ x y, dilate t l x → dilate t l y → y ≠ 0 → dilate t l (x/y))) := by
  rintro ⟨hone,hmul,hdiv⟩
  have hl : l ≠ 0 := by
    rintro rfl
    obtain ⟨v,hv,he⟩ := hone
    grind
  have htz : t ≠ 0 := by
    have h1 : eval t (0,1,0) = t := by simp [eval,coef]; grind
    have h0 : eval t (0,0,0) = 0 := by simp [eval,coef]; grind
    rw [← h1, ← h0]
    exact hi.ne (by decide)
  have hlt : l*t ≠ 0 := by grind
  have ht1 : dilate t l (l*t) := by
    exact ⟨t, ⟨1,0,by simp [eval,coef]; grind⟩, rfl⟩
  have ht2 : dilate t l (l*(t*t)) := by
    exact ⟨t*t, ⟨0,1,by simp [eval,coef]; grind⟩, rfl⟩
  have hd := hdiv _ _ ht2 ht1 hlt
  have hquot : l*(t*t)/(l*t) = t := by grind
  rw [hquot] at hd
  obtain ⟨v,⟨i,j,hv⟩,he⟩ := hmul _ _ ht2 hd
  have hv3 : v = t+1 := by grind
  have h31 : eval t (1,1,0) = t+1 := by simp [eval,coef]; grind
  have hcontra : eval t (0,i,j) = eval t (1,1,0) := by grind
  have heq := hi hcontra
  have h01 : (0 : Fin 3) = 1 := congrArg Prod.fst heq
  exact (by decide : (0 : Fin 3) ≠ 1) h01

-- The cubic t^3-t-1 has no root in F3, hence is irreducible by degree.
theorem cubicNoRoot : ∀ a : Fin 3, a*a*a ≠ a+1 := by decide

#print axioms fourPointRing
#print axioms fiveCliqueTable
#print axioms fiveClique
#print axioms noSubfieldDilate
#print axioms cubicNoRoot
end QuadraticCliqueReview19
