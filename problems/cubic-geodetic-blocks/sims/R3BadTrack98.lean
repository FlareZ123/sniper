import Std.Tactic

/-! Discrete lemmas in the all-good-track exclusion. The graph-to-state
correspondences and incidence inequalities are established analytically. -/
namespace R3BadTrack98

/-- The uniform track count has only two possible values. -/
theorem twoSizes (a q t : Nat) (ha : 0 < a) (hq : q=a*t)
    (hp : 0 < q) (hb : q ≤ 2*a) : q=a ∨ q=2*a := by
  have ht : t ≤ 2 := by
    by_cases h : t ≤ 2
    · exact h
    · have h3 : 3 ≤ t := by omega
      have H : 3*a ≤ q := by
        calc
          3*a = a*3 := Nat.mul_comm 3 a
          _ ≤ a*t := Nat.mul_le_mul_left a h3
          _ = q := hq.symm
      omega
  have hp' : 0 < t := by
    by_cases h : t=0
    · simp [h] at hq
      omega
    · omega
  have h : t=1 ∨ t=2 := by omega
  rcases h with h | h
  · left
    simpa [h] using hq
  · right
    rw [hq,h,Nat.mul_comm]

/-- If every length-(r-3) state is on one track, a window of length r
is unmarked iff all three transitions are T. The F2 mark pattern
00111 then yields the repeated transition block TTTTS. -/
theorem q2TTTTS (b c : Int → Nat) (i : Int)
    (bit : ∀ j, b j ≤ 1)
    (mark : ∀ j, c j=0 ↔ b j+b (j+1)+b (j+2)=3)
    (h0 : c i=0) (h1 : c (i+1)=0) (h2 : c (i+2)=1) :
    b i=1 ∧ b (i+1)=1 ∧ b (i+2)=1 ∧ b (i+3)=1 ∧ b (i+4)=0 := by
  have p0 := (mark i).mp h0
  have p1 := (mark (i+1)).mp h1
  have e1 : i+1+1=i+2 := by omega
  have e2 : i+1+2=i+3 := by omega
  have e3 : i+2+1=i+3 := by omega
  have e4 : i+2+2=i+4 := by omega
  rw [e1,e2] at p1
  have n2 : b (i+2)+b (i+3)+b (i+4) ≠ 3 := by
    intro H
    have H' := (mark (i+2)).mpr (by rwa [e3,e4])
    omega
  have b0 := bit i
  have b1 := bit (i+1)
  have b2 := bit (i+2)
  have b3 := bit (i+3)
  have b4 := bit (i+4)
  omega

/-- A class-4 girth word has no TT (no H1). If it also has no TSS,
any T forces alternation to its right. -/
theorem alternatingStep (b : Int → Nat) (i : Int)
    (bit : ∀ j, b j ≤ 1)
    (noTT : ∀ j, b j+b (j+1) ≤ 1)
    (noTSS : ∀ j, b j=1 → b (j+1)+b (j+2) ≥ 1)
    (hi : b i=1) : b (i+1)=0 ∧ b (i+2)=1 := by
  have h1 := noTT i
  have h2 := noTSS i hi
  have h3 := bit (i+2)
  omega

/-- On an odd cycle, such a class-4 word is entirely S. -/
theorem oddAllS (b : Int → Nat) (k : Nat)
    (period : ∀ j, b (j+(2*(k:Int)+1))=b j)
    (bit : ∀ j, b j ≤ 1)
    (noTT : ∀ j, b j+b (j+1) ≤ 1)
    (noTSS : ∀ j, b j=1 → b (j+1)+b (j+2) ≥ 1) :
    ∀ i, b i=0 := by
  intro i
  by_cases h : b i=0
  · exact h
  · have hi : b i=1 := by have H := bit i; omega
    have ev : ∀ n : Nat, b (i+2*(n:Int))=1 := by
      intro n
      induction n with
      | zero => simpa using hi
      | succ n ih =>
        have H := (alternatingStep b (i+2*(n:Int)) bit noTT noTSS ih).2
        have E : i+2*((n+1:Nat):Int)=i+2*(n:Int)+2 := by omega
        rwa [E]
    have he := ev (k+1)
    have hp := period (i+1)
    have E : i+1+(2*(k:Int)+1)=i+2*((k+1:Nat):Int) := by omega
    rw [E,he] at hp
    have H := noTT i
    omega

/-- Finite nonnegative incidence domination plus equal totals forces
pointwise equality. Each pair is (class-4 incidence, F3 incidence). -/
theorem incidenceEquality (xs : List (Nat × Nat))
    (dom : ∀ p, p ∈ xs → p.1 ≤ p.2)
    (total : (xs.map Prod.fst).sum=(xs.map Prod.snd).sum) :
    ∀ p, p ∈ xs → p.1=p.2 := by
  have sumLe : ∀ ys : List (Nat × Nat),
      (∀ p, p ∈ ys → p.1 ≤ p.2) → (ys.map Prod.fst).sum ≤ (ys.map Prod.snd).sum := by
    intro ys
    induction ys with
    | nil => simp
    | cons h t ih =>
      intro d
      have hdom := d h (by simp)
      have tdom : ∀ p, p ∈ t → p.1 ≤ p.2 := by
        intro p hp
        exact d p (by simp [hp])
      have H := ih tdom
      simp only [List.map_cons,List.sum_cons]
      omega
  induction xs with
  | nil => simp
  | cons h t ih =>
    have hdom := dom h (by simp)
    have tdom : ∀ p, p ∈ t → p.1 ≤ p.2 := by
      intro p hp
      exact dom p (by simp [hp])
    have ts := sumLe t tdom
    simp only [List.map_cons,List.sum_cons] at total
    have heq : h.1=h.2 := by omega
    have teq : (t.map Prod.fst).sum=(t.map Prod.snd).sum := by omega
    intro p hp
    simp only [List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact heq
    · exact ih tdom teq p hp

#print axioms twoSizes
#print axioms q2TTTTS
#print axioms alternatingStep
#print axioms oddAllS
#print axioms incidenceEquality
end R3BadTrack98
