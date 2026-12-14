import Std
set_option warningAsError true

namespace RankNineRoundingDirector

/-- A set of two-lift fibers encoded as singleton points S and paired centers P. -/
def LiftMem {w : Nat} (S : List (BitVec w × Bool)) (P : List (BitVec w))
    (x : BitVec w) (i : Bool) : Prop := (x,i) ∈ S ∨ x ∈ P

def LiftCover {w : Nat} (S T : List (BitVec w × Bool)) (P C : List (BitVec w)) : Prop :=
  ∀ q : BitVec w, ∀ k : Bool, ∃ x i y j,
    LiftMem S P x i ∧ LiftMem T C y j ∧ x ^^^ y = q ∧ (i ^^ j) = k

def QuotCover {w : Nat} (A B : List (BitVec w)) : Prop :=
  ∀ q : BitVec w, ∃ x ∈ A, ∃ y ∈ B, x ^^^ y = q

def roundA {w : Nat} (S : List (BitVec w × Bool)) (P : List (BitVec w))
    (u v : BitVec w) : List (BitVec w) :=
  S.map Prod.fst ++ P ++ P.map (fun x => x ^^^ v ^^^ u)

def roundB {w : Nat} (C : List (BitVec w)) (u : BitVec w) : List (BitVec w) := C ++ [u]

private theorem xor_cancel {w : Nat} {x y z : BitVec w}
    (h : x ^^^ y = z ^^^ y) : x = z := by
  have h' := congrArg (fun t => t ^^^ y) h
  simpa only [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero] using h'

private theorem proj_mem {w : Nat} {S : List (BitVec w × Bool)} {P : List (BitVec w)}
    {x u v : BitVec w} {i : Bool} (h : LiftMem S P x i) : x ∈ roundA S P u v := by
  unfold LiftMem at h
  unfold roundA
  rcases h with h | h
  · apply List.mem_append.mpr; left
    apply List.mem_append.mpr; left
    exact List.mem_map.mpr ⟨(x,i), h, rfl⟩
  · apply List.mem_append.mpr; left
    exact List.mem_append.mpr (Or.inr h)

/-- Removing two singleton fibers from an even factor and keeping one of their
    centers in the quotient costs at most one extra center for each paired
    fiber of the other factor. This is the actual XOR-cover implication. -/
theorem two_singleton_rounding {w : Nat} (S : List (BitVec w × Bool))
    (P C : List (BitVec w)) (u v : BitVec w) (i j : Bool)
    (single : ∀ x : BitVec w, ¬ ((x,false) ∈ S ∧ (x,true) ∈ S))
    (cover : LiftCover S [(u,i),(v,j)] P C) :
    QuotCover (roundA S P u v) (roundB C u) ∧
    (roundA S P u v).length = S.length + 2 * P.length ∧
    (roundB C u).length = C.length + 1 := by
  constructor
  · intro q
    apply Classical.byContradiction
    intro noCover
    have drop : ∀ x a y b, LiftMem S P x a →
        LiftMem [(u,i),(v,j)] C y b → x ^^^ y = q → y = v ∧ b = j := by
      intro x a y b hx hy hxy
      have hx' : x ∈ roundA S P u v := proj_mem hx
      have ny : y ∉ roundB C u := by
        intro hy'
        exact noCover ⟨x,hx',y,hy',hxy⟩
      unfold LiftMem at hy
      rcases hy with hy | hy
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with he | he
        · have e := congrArg Prod.fst he
          exact False.elim (ny (List.mem_append.mpr (Or.inr (by simpa using e))))
        · exact ⟨congrArg Prod.fst he, congrArg Prod.snd he⟩
      · exact False.elim (ny (List.mem_append.mpr (Or.inl hy)))
    obtain ⟨x,a,y,b,hx,hy,hxy,hk⟩ := cover q false
    obtain ⟨x',a',y',b',hx',hy',hxy',hk'⟩ := cover q true
    obtain ⟨ey,eb⟩ := drop x a y b hx hy hxy
    obtain ⟨ey',eb'⟩ := drop x' a' y' b' hx' hy' hxy'
    subst y; subst b; subst y'; subst b'
    have ex : x' = x := xor_cancel (hxy'.trans hxy.symm)
    subst x'
    have hp : x ∈ P := by
      apply Classical.byContradiction
      intro hn
      have hs : (x,a) ∈ S := (show (x,a) ∈ S ∨ x ∈ P from hx).resolve_right hn
      have hs' : (x,a') ∈ S := (show (x,a') ∈ S ∨ x ∈ P from hx').resolve_right hn
      cases a <;> cases a' <;> cases j <;> simp_all
      all_goals exact single x ⟨by assumption, by assumption⟩
    apply noCover
    refine ⟨x ^^^ v ^^^ u, ?_, u, ?_, ?_⟩
    · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨x,hp,rfl⟩))
    · exact List.mem_append.mpr (Or.inr (by simp))
    · simpa only [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero] using hxy
  · simp [roundA, roundB, List.length_append, List.length_map]
    omega

/-- If the second factor has no singleton fibers, simply project. -/
theorem zero_singleton_rounding {w : Nat} (S : List (BitVec w × Bool))
    (P C : List (BitVec w)) (cover : LiftCover S [] P C) :
    QuotCover (S.map Prod.fst ++ P) C := by
  intro q
  obtain ⟨x,i,y,j,hx,hy,hxy,_⟩ := cover q false
  refine ⟨x, ?_, y, ?_, hxy⟩
  · unfold LiftMem at hx
    rcases hx with hx | hx
    · exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨(x,i),hx,rfl⟩))
    · exact List.mem_append.mpr (Or.inr hx)
  · simpa [LiftMem] using hy

/-- Two scalar budget inequalities from the dense-fiber lemma. H is the
    fiber size; Q is the number of quotient cells; x is the distinguished
    A-fiber occupancy, d the duplicate B-points. -/
theorem dense_four_flat_cases (a b x d : Nat) (hab : (a=20 ∧ b=27) ∨ (a=21 ∧ b=26) ∨
    (a=22 ∧ b=25) ∨ (a=23 ∧ b=24) ∨ (a=24 ∧ b=23) ∨ (a=25 ∧ b=22) ∨
    (a=26 ∧ b=21) ∨ (a=27 ∧ b=20)) (hx : x ≤ 16) (hd : d < b)
    (hole1 : 16*(32-b+d) ≤ (a-x)*b)
    (hole2 : 16*(32-b+d) ≤ (a-x)*(32-b+2*d))
    (excess : (2*x-16)*d ≤ a*b-512) :
    (a=20 → x≤9) ∧ (a=21 → x≤10) ∧ (a=22 → x≤11) ∧ (a=23 → x≤11) ∧
    (a=24 → x≤12) ∧ (a=25 → x≤12) ∧ (a=26 → x≤12) ∧ (a=27 → x≤13) := by
  have xcase : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 ∨ x = 9 ∨ x = 10 ∨ x = 11 ∨ x = 12 ∨ x = 13 ∨ x = 14 ∨ x = 15 ∨ x = 16 := by omega
  rcases hab with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    rcases xcase with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega

/-- Five-dimensional affine fibers: B must have at least b-16 duplicate
    points in its 16 quotient cells. The excess budget is already decisive. -/
theorem dense_five_flat_cases (a b x d : Nat) (hab : (a=20 ∧ b=27) ∨ (a=21 ∧ b=26) ∨
    (a=22 ∧ b=25) ∨ (a=23 ∧ b=24) ∨ (a=24 ∧ b=23) ∨ (a=25 ∧ b=22) ∨
    (a=26 ∧ b=21) ∨ (a=27 ∧ b=20)) (hx : x ≤ 27) (hd : b-16 ≤ d)
    (excess : (2*x-32)*d ≤ a*b-512) :
    (a=20 → x≤17) ∧ (a=21 → x≤17) ∧ (a=22 → x≤18) ∧ (a=23 → x≤18) ∧
    (a=24 → x≤18) ∧ (a=25 → x≤19) ∧ (a=26 → x≤19) ∧ (a=27 → x≤19) := by
  have xcase : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 ∨ x = 9 ∨ x = 10 ∨ x = 11 ∨ x = 12 ∨ x = 13 ∨ x = 14 ∨ x = 15 ∨ x = 16 ∨ x = 17 ∨ x = 18 ∨ x = 19 ∨ x = 20 ∨ x = 21 ∨ x = 22 ∨ x = 23 ∨ x = 24 ∨ x = 25 ∨ x = 26 ∨ x = 27 := by omega
  rcases hab with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    rcases xcase with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega

end RankNineRoundingDirector

#print axioms RankNineRoundingDirector.two_singleton_rounding
#print axioms RankNineRoundingDirector.zero_singleton_rounding
#print axioms RankNineRoundingDirector.dense_four_flat_cases
#print axioms RankNineRoundingDirector.dense_five_flat_cases
