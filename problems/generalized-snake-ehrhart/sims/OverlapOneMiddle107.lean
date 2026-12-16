import Lean

namespace OverlapOneMiddle107

def eps : Nat → Int
  | 0 => 1
  | n+1 => -(eps n)

theorem eps_double (n : Nat) : eps (n+n)=1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : n+1+(n+1)=n+n+1+1 := by omega
    rw [he,eps,eps,ih]; decide

def signed1 : List Int → Int → Int
  | [], x => if x=0 then 1 else 0
  | v::vs, x => signed1 vs x - signed1 vs (x+v)

def signed2 : List (Int×Int) → Int → Int → Int
  | [], x, y => if 0 ≤ x ∧ 0 ≤ y then 1 else 0
  | v::vs, x, y => signed2 vs x y - signed2 vs (x+v.1) (y+v.2)

def strip : List (Int×Int) → Int → Int → Int
  | [], x, y => if x=0 ∧ 0≤y then 1 else 0
  | v::vs, x, y => strip vs x y - strip vs (x+v.1) (y+v.2)

theorem strip_diff (vs : List (Int×Int)) (x y : Int) :
    signed2 vs x y - signed2 vs (x-1) y = strip vs x y := by
  induction vs generalizing x y with
  | nil =>
    simp only [signed2,strip]
    split <;> split <;> split <;> omega
  | cons v vs ih =>
    simp only [signed2,strip]
    have h1 := ih x y
    have h2 := ih (x+v.1) (y+v.2)
    have he : x-1+v.1=x+v.1-1 := by omega
    rw [he]
    omega

theorem strip_proj (vs : List (Int×Int)) (h : ∀ v ∈ vs, 0≤v.1+v.2)
    (x y : Int) (hxy : 0≤x+y) :
    strip vs x y = signed1 (vs.map Prod.fst) x := by
  induction vs generalizing x y with
  | nil =>
    simp only [strip,signed1,List.map_nil]
    split <;> split <;> omega
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht : ∀ u ∈ vs, 0≤u.1+u.2 := by intro u hu; exact h u (by simp [hu])
    simp only [strip,signed1,List.map_cons]
    rw [ih ht x y hxy,ih ht (x+v.1) (y+v.2) (by omega)]

theorem parity_nonneg (vs : List Int) (h : ∀ v ∈ vs, v=-1 ∨ v=0 ∨ v=1)
    (i j : Nat) : 0≤eps (i+j)*signed1 vs ((i:Int)-j) := by
  induction vs generalizing i j with
  | nil =>
    simp only [signed1]
    split
    · rename_i he
      have hij : i=j := by omega
      subst j
      rw [eps_double,Int.mul_one]; omega
    · rw [Int.mul_zero]; omega
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht : ∀ u ∈ vs, u=-1 ∨ u=0 ∨ u=1 := by intro u hu; exact h u (by simp [hu])
    rcases hv with hv|hv|hv
    · subst v
      simp only [signed1,Int.mul_sub]
      have he : (i:Int)-j+-1=(i:Int)-((j+1:Nat):Int) := by omega
      rw [he]
      have h0 := ih ht i j
      have h1 := ih ht i (j+1)
      rw [Nat.add_succ,eps,Int.neg_mul] at h1
      omega
    · subst v; simp [signed1]
    · subst v
      simp only [signed1,Int.mul_sub]
      have he : (i:Int)-j+1=((i+1:Nat):Int)-j := by omega
      rw [he]
      have h0 := ih ht i j
      have h1 := ih ht (i+1) j
      have he1 : i+1+j=i+j+1 := by omega
      rw [he1,eps,Int.neg_mul] at h1
      omega

theorem one_negative_nonneg (vs : List (Int×Int))
    (h : ∀ v ∈ vs, v.1+v.2≥0 ∧ (v.1=-1 ∨ v.1=0 ∨ v.1=1)) :
    0 ≤ signed2 ((-1,0)::vs) 0 0 := by
  change 0 ≤ signed2 vs 0 0 - signed2 vs (-1) 0
  rw [show (-1:Int)=0-1 by decide,strip_diff,strip_proj vs (by intro v hv; exact (h v hv).1) 0 0 (by decide)]
  have hh : ∀ v ∈ vs.map Prod.fst, v=-1 ∨ v=0 ∨ v=1 := by
    intro v hv
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hv
    exact (h u hu).2
  simpa [eps] using parity_nonneg (vs.map Prod.fst) hh 0 0

#print axioms strip_diff
#print axioms strip_proj
#print axioms parity_nonneg
#print axioms one_negative_nonneg
end OverlapOneMiddle107
