import QuadraticCyclotomy52

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace GeneralQuadratic52
open QuadraticCyclotomy52

def value (F : Ops) (c l m x : Nat) : Nat :=
  if isSquare F x then sq F x else F.add (F.add (F.mul c (sq F x)) (F.mul l x)) m

def intersections (F : Ops) (c l m a b : Nat) : Nat :=
  ((List.range F.q).tail.filter fun x => value F c l m x == F.add (F.mul a x) b).length

def maxOutside (F : Ops) (c l m forbiddenA forbiddenB : Nat) : Nat :=
  ((List.range F.q).filter (· != forbiddenA)).foldl (fun w a =>
    ((List.range F.q).filter (· != forbiddenB)).foldl (fun v b =>
      max v (intersections F c l m a b)) w) 0

-- F25 = F5[t]/(t^2+2), with encoding u+5*v.
theorem field25_irreducible : noRoot 5 2 0 = true := by decide

theorem distinct_constant_sharp : maxOutside (quadOps 5 2 0) 22 5 7 7 16 = 3 := by decide

theorem common_constant_sharp : maxOutside (quadOps 5 2 0) 23 0 0 0 0 = 3 := by decide

theorem common_constant_nonsquare_sharp : maxOutside (primeOps 7) 6 0 0 0 0 = 2 := by decide

theorem common_constant_square_ratio : isSquare (quadOps 5 2 0) 23 = true := by decide

theorem common_constant_nonsquare_ratio : isNonSquare (primeOps 7) 6 = true := by decide

-- Robustness certificate: rich points outside each of the two possible
-- rows/columns through an initial rich point use two different coordinates.
theorem notCovered {a b a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ : Nat}
    (h₁ : a₁ ≠ a) (h₂ : a₂ ≠ a) (h₃ : b₁ ≠ b₂)
    (h₄ : b₃ ≠ b) (h₅ : b₄ ≠ b) (h₆ : a₃ ≠ a₄) :
    ¬ ∃ A B : Nat,
      (a=A ∨ b=B) ∧ (a₁=A ∨ b₁=B) ∧ (a₂=A ∨ b₂=B) ∧
      (a₃=A ∨ b₃=B) ∧ (a₄=A ∨ b₄=B) := by
  rintro ⟨A,B,h,hp,hq,hr,hs⟩
  rcases h with ha | hb
  · subst A
    have hb₁ := hp.resolve_left h₁
    have hb₂ := hq.resolve_left h₂
    exact h₃ (hb₁.trans hb₂.symm)
  · subst B
    have ha₃ := hr.resolve_right h₄
    have ha₄ := hs.resolve_right h₅
    exact h₆ (ha₃.trans ha₄.symm)

#print axioms field25_irreducible
#print axioms distinct_constant_sharp
#print axioms common_constant_sharp
#print axioms common_constant_nonsquare_sharp
#print axioms common_constant_square_ratio
#print axioms common_constant_nonsquare_ratio
#print axioms notCovered

end GeneralQuadratic52
