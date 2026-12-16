import Lean

/- All-order signed-subset arithmetic for the separated-cut theorem.
   No probability, P-partition or order-polynomial bridge is formalized here. -/
namespace SignedInjection11

def eps : Nat → Int
  | 0 => 1
  | n+1 => -(eps n)

@[simp] theorem eps_zero : eps 0 = 1 := rfl
@[simp] theorem eps_succ (n : Nat) : eps (n+1) = -(eps n) := rfl

theorem eps_add (a b : Nat) : eps (a+b) = eps a * eps b := by
  induction b with
  | zero => simp [eps]
  | succ b ih => rw [Nat.add_succ, eps_succ, ih, eps_succ, Int.mul_neg]

theorem eps_sq (a : Nat) : eps a * eps a = 1 := by
  induction a with
  | zero => decide
  | succ a ih => rw [eps_succ, Int.neg_mul, Int.mul_neg, Int.neg_neg, ih]

theorem eps_cancel_two (a b : Nat) : eps (a+b+b) = eps a := by
  rw [eps_add (a+b) b, eps_add a b, Int.mul_assoc, eps_sq, Int.mul_one]

def signed1 : List Int → Int → Int
  | [], x => if x ≤ 0 then 1 else 0
  | v::vs, x => signed1 vs x - signed1 vs (x+v)

def signed2 : List (Int × Int) → Int → Int → Int
  | [], x, y => if x ≤ 0 ∧ y ≤ 0 then 1 else 0
  | v::vs, x, y => signed2 vs x y - signed2 vs (x+v.1) (y+v.2)

def good1 (v : Int) : Prop := v = 0 ∨ v = -1

def negType (v : Int × Int) : Prop := good1 v.1 ∧ good1 v.2

def diagType (v : Int × Int) : Prop := v = (1,-1) ∨ v = (-1,1)

-- If the initial sum is nonpositive, all subsets of a nonpositive list
-- are feasible.  A nonempty list therefore cancels exactly.
theorem signed1_nonpos (vs : List Int) (h : ∀ v ∈ vs, good1 v)
    (x : Int) (hx : x ≤ 0) : signed1 vs x = if vs.isEmpty then 1 else 0 := by
  induction vs generalizing x with
  | nil => simp [signed1,hx]
  | cons v vs ih =>
    have hv := h v (by simp)
    have hv0 : v ≤ 0 := by rcases hv with hv|hv <;> omega
    have ht : ∀ u ∈ vs, good1 u := by intro u hu; exact h u (by simp [hu])
    rw [signed1, ih ht x hx, ih ht (x+v) (by omega)]
    simp

-- The alternating binomial tail sign, but proved on actual signed subsets
-- by Pascal recursion, with no imported combinatorial identities.
theorem signed1_tail (vs : List Int) (h : ∀ v ∈ vs, good1 v)
    (d : Nat) : 0 ≤ eps d * signed1 vs ((d : Int)) := by
  induction vs generalizing d with
  | nil =>
    cases d with
    | zero => decide
    | succ d => simp [signed1, show ¬ (d:Int)+1 ≤ 0 by omega]
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht : ∀ u ∈ vs, good1 u := by intro u hu; exact h u (by simp [hu])
    rcases hv with hv|hv
    · rw [hv, signed1, Int.add_zero, Int.sub_self, Int.mul_zero]
      omega
    · cases d with
      | zero =>
        have h0 := signed1_nonpos (v::vs) h 0 (by decide)
        simp [h0]
      | succ d =>
        have he : ((d+1:Nat):Int) + v = (d : Int) := by rw [hv]; omega
        rw [signed1, he, Int.mul_sub]
        have h1 := ih ht (d+1)
        have h2 := ih ht d
        simp only [eps_succ,Int.neg_mul]
        -- Rewrite only the term subtracted in the recurrence.
        rw [eps_succ,Int.neg_mul] at h1
        omega

-- Project away a coordinate that starts nonpositive and can only decrease.
theorem signed2_proj1 (vs : List (Int×Int))
    (h : ∀ v ∈ vs, v.2 ≤ 0) (x y : Int) (hy : y ≤ 0) :
    signed2 vs x y = signed1 (vs.map Prod.fst) x := by
  induction vs generalizing x y with
  | nil => simp [signed2,signed1,hy]
  | cons v vs ih =>
    have hv0 := h v (by simp)
    have ht : ∀ u ∈ vs, u.2 ≤ 0 := by intro u hu; exact h u (by simp [hu])
    simp only [signed2,List.map_cons,signed1]
    rw [ih ht x y hy, ih ht (x+v.1) (y+v.2) (by omega)]

theorem signed2_proj2 (vs : List (Int×Int))
    (h : ∀ v ∈ vs, negType v) (x y : Int) (hx : x ≤ 0) :
    signed2 vs x y = signed1 (vs.map Prod.snd) y := by
  induction vs generalizing x y with
  | nil => simp [signed2,signed1,hx]
  | cons v vs ih =>
    have hv := (h v (by simp)).1
    have hv0 : v.1 ≤ 0 := by rcases hv with hv|hv <;> omega
    have ht : ∀ u ∈ vs, negType u := by intro u hu; exact h u (by simp [hu])
    simp only [signed2,List.map_cons,signed1]
    rw [ih ht x y hx, ih ht (x+v.1) (y+v.2) (by omega)]

-- Every diagonal-prefix choice leaves a nonnegative signed contribution.
theorem neg_tail (vs : List (Int×Int)) (h : ∀ v ∈ vs, negType v)
    (i j : Nat) : 0 ≤ eps (i+j) * signed2 vs ((i:Int)-j) ((j:Int)-i) := by
  by_cases hij : j ≤ i
  · have he : eps (i+j) = eps (i-j) := by
      have eq : i+j = (i-j)+j+j := by omega
      rw [eq, eps_cancel_two]
    have hmap : ∀ v ∈ vs.map Prod.fst, good1 v := by
      intro v hv; obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hv; exact (h u hu).1
    have eq : (i:Int)-j = ((i-j:Nat):Int) := by omega
    rw [he,signed2_proj1 vs (by intro v hv; rcases (h v hv).2 with hz|hz <;> omega) _ _ (by omega),eq]
    exact signed1_tail _ hmap _
  · have hji : i ≤ j := by omega
    have he : eps (i+j) = eps (j-i) := by
      have eq : i+j = (j-i)+i+i := by omega
      rw [eq, eps_cancel_two]
    have hmap : ∀ v ∈ vs.map Prod.snd, good1 v := by
      intro v hv; obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hv; exact (h u hu).2
    have eq : (j:Int)-i = ((j-i:Nat):Int) := by omega
    rw [he,signed2_proj2 vs h _ _ (by omega),eq]
    exact signed1_tail _ hmap _

-- Sum over diagonal choices: inclusion flips the eps sign, so both
-- terms inherit the induction hypothesis with updated counts.
theorem diagonal_prefix (ds ns : List (Int×Int))
    (hd : ∀ v ∈ ds, diagType v) (hn : ∀ v ∈ ns, negType v)
    (i j : Nat) :
    0 ≤ eps (i+j) * signed2 (ds++ns) ((i:Int)-j) ((j:Int)-i) := by
  induction ds generalizing i j with
  | nil => simpa using neg_tail ns hn i j
  | cons v ds ih =>
    have hv := hd v (by simp)
    have ht : ∀ u ∈ ds, diagType u := by intro u hu; exact hd u (by simp [hu])
    rcases hv with hv|hv
    · subst v
      simp only [List.cons_append,signed2,Int.mul_sub]
      have eq1 : (i:Int)-j+1 = ((i+1:Nat):Int)-j := by omega
      have eq2 : (j:Int)-i+-1 = (j:Int)-((i+1:Nat):Int) := by omega
      rw [eq1,eq2]
      have h0 := ih ht i j
      have h1 := ih ht (i+1) j
      have es : (i+1)+j = (i+j)+1 := by omega
      rw [es,eps_succ,Int.neg_mul] at h1
      omega
    · subst v
      simp only [List.cons_append,signed2,Int.mul_sub]
      have eq1 : (i:Int)-j+-1 = (i:Int)-((j+1:Nat):Int) := by omega
      have eq2 : (j:Int)-i+1 = ((j+1:Nat):Int)-i := by omega
      rw [eq1,eq2]
      have h0 := ih ht i j
      have h1 := ih ht i (j+1)
      rw [Nat.add_succ,eps_succ,Int.neg_mul] at h1
      omega

theorem signed2_perm {xs ys : List (Int×Int)} (p : xs.Perm ys) (x y : Int) :
    signed2 xs x y = signed2 ys x y := by
  induction p generalizing x y with
  | nil => rfl
  | cons v p ih => simp only [signed2]; rw [ih x y,ih (x+v.1) (y+v.2)]
  | swap a b l =>
    simp only [signed2]
    have ex : x+b.1+a.1 = x+a.1+b.1 := by omega
    have ey : y+b.2+a.2 = y+a.2+b.2 := by omega
    rw [ex,ey]
    omega
  | trans p q hp hq => exact (hp x y).trans (hq x y)

theorem move_head (v : Int×Int) (ds ns : List (Int×Int)) :
    (v::(ds++ns)).Perm (ds++(v::ns)) := by
  induction ds with
  | nil => exact List.Perm.refl _
  | cons a ds ih => exact (List.Perm.swap a v (ds++ns)).trans (ih.cons a)

theorem signed2_nonneg (vs : List (Int×Int))
    (h : ∀ v ∈ vs, diagType v ∨ negType v) : 0 ≤ signed2 vs 0 0 := by
  have split : ∃ ds ns : List (Int×Int), vs.Perm (ds++ns) ∧
      (∀ v ∈ ds, diagType v) ∧ (∀ v ∈ ns, negType v) := by
    induction vs with
    | nil => exact ⟨[],[],List.Perm.nil,by simp,by simp⟩
    | cons v vs ih =>
      obtain ⟨ds,ns,hp,hd,hn⟩ := ih (by intro u hu; exact h u (by simp [hu]))
      rcases h v (by simp) with hv|hv
      · refine ⟨v::ds,ns,hp.cons v,?_,hn⟩
        intro u hu; rcases List.mem_cons.mp hu with rfl|hu; exact hv; exact hd u hu
      · refine ⟨ds,v::ns,?_,hd,?_⟩
        · exact (hp.cons v).trans (move_head v ds ns)
        · intro u hu; rcases List.mem_cons.mp hu with rfl|hu; exact hv; exact hn u hu
  obtain ⟨ds,ns,hp,hd,hn⟩ := split
  rw [signed2_perm hp]
  simpa [eps] using diagonal_prefix ds ns hd hn 0 0

-- A scalar cut is embedded as a two-cut instance with a vacuous second cut.
def embed (v : Int) : Int×Int := (v, if v = 1 then -1 else 0)

theorem signed1_nonneg (vs : List Int) (h : ∀ v ∈ vs, v = 1 ∨ good1 v) :
    0 ≤ signed1 vs 0 := by
  have hh : ∀ w ∈ vs.map embed, diagType w ∨ negType w := by
    intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    rcases h v hv with hp|hn
    · left; simp [hp, embed,diagType]
    · right; rcases hn with hz|hm <;> simp_all [embed,negType,good1]
  have h2 : ∀ w ∈ vs.map embed, w.2 ≤ 0 := by
    intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    simp [embed]; split <;> omega
  have z := signed2_nonneg (vs.map embed) hh
  rw [signed2_proj1 _ h2 0 0 (by decide),List.map_map] at z
  have eq : Prod.fst ∘ embed = id := rfl
  rw [eq,List.map_id] at z
  exact z

def indicator (b : Bool) : Int := if b then 1 else 0

-- Nested prefixes (A_p ⊂ A_{r-1} and B_s ⊂ B_{q-1}) give exactly
-- the diagonal or coordinatewise-nonpositive types.
theorem nested_prefix_types (ap ar bs bq : Bool)
    (ha : ap = true → ar = true) (hb : bs = true → bq = true) :
    let v := (indicator ap - indicator bq, indicator bs - indicator ar)
    diagType v ∨ negType v := by
  cases ap <;> cases ar <;> cases bs <;> cases bq <;>
    simp_all [indicator,diagType,negType,good1]

#print axioms signed1_tail
#print axioms signed1_nonneg
#print axioms nested_prefix_types
#print axioms signed2_nonneg
end SignedInjection11
