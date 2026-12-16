import Std
namespace BlockTree17

-- A bipartite-tree degree profile stores each degree minus one.  A rooted
-- tree with one edge is the base case.  Each constructor attaches a new
-- degree-one vertex at one specified old vertex on the other side.
inductive TreeProfile : List Nat → List Nat → Prop where
  | edge : TreeProfile [0] [0]
  | addWhite (a b c d : List Nat) (v : Nat) :
      TreeProfile (a ++ b) (c ++ v :: d) →
      TreeProfile (a ++ 0 :: b) (c ++ (v+1) :: d)
  | addBlack (a b c d : List Nat) (v : Nat) :
      TreeProfile (a ++ v :: b) (c ++ d) →
      TreeProfile (a ++ (v+1) :: b) (c ++ 0 :: d)

-- If every entry is positive, the sum is at least the number of entries.
theorem sum_ge_length_of_no_zero (xs : List Nat) (h : 0 ∉ xs) :
    xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.mem_cons, not_or] at h
    simp only [List.sum_cons, List.length_cons]
    have hp : 1 ≤ x := by omega
    have hs := ih h.2
    omega

theorem split_zero (xs : List Nat) (h : 0 ∈ xs) :
    ∃ a b : List Nat, xs = a ++ 0 :: b := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst x
      exact ⟨[], xs, rfl⟩
    · obtain ⟨a,b,he⟩ := ih h
      exact ⟨x::a,b,by simp [he]⟩

theorem split_positive (xs : List Nat) (h : 0 < xs.sum) :
    ∃ (a b : List Nat) (v : Nat), xs = a ++ (v+1) :: b := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    by_cases hz : x=0
    · subst x
      have hp : 0 < xs.sum := by simpa using h
      obtain ⟨a,b,v,he⟩ := ih hp
      exact ⟨0::a,b,v,by simp [he]⟩
    · have hp : x = (x-1)+1 := by omega
      exact ⟨[],xs,x-1,by simpa only [List.nil_append] using congrArg (· :: xs) hp⟩

-- Characterization for nonempty white and black parts. This theorem is
-- an exact constructive existence result for the leaf-growth tree profile,
-- not merely a check of the necessary degree sums.
theorem realize (xs ys : List Nat) (hx : 0 < xs.length) (hy : 0 < ys.length)
    (hs : xs.sum + 1 = ys.length) (ht : ys.sum + 1 = xs.length) :
    TreeProfile xs ys := by
  generalize hn : xs.length + ys.length = n
  induction n using Nat.strongRecOn generalizing xs ys with
  | ind n ih =>
    by_cases hbase : xs.length = 1 ∧ ys.length = 1
    · have hx0 : xs.sum = 0 := by omega
      have hy0 : ys.sum = 0 := by omega
      cases xs with
      | nil => simp at hx
      | cons x xs =>
        cases xs with
        | nil =>
          cases ys with
          | nil => simp at hy
          | cons y ys =>
            cases ys with
            | nil =>
              simp at hx0 hy0
              subst x; subst y
              exact TreeProfile.edge
            | cons z zs => simp at hbase
        | cons z zs => simp at hbase
    · have hz : 0 ∈ xs ∨ 0 ∈ ys := by
        by_cases h0 : 0 ∈ xs
        · exact Or.inl h0
        · by_cases h1 : 0 ∈ ys
          · exact Or.inr h1
          · have h2 := sum_ge_length_of_no_zero xs h0
            have h3 := sum_ge_length_of_no_zero ys h1
            omega
      -- We need a leaf in a part with at least two vertices.
      have hleaf : (0 ∈ xs ∧ 1 < xs.length) ∨ (0 ∈ ys ∧ 1 < ys.length) := by
        rcases hz with h0 | h0
        · by_cases h1 : 1 < xs.length
          · exact Or.inl ⟨h0,h1⟩
          · have hlen : xs.length=1 := by omega
            obtain ⟨a,b,he⟩ := split_zero xs h0
            have hab : a.length=0 ∧ b.length=0 := by
              simp [he] at hlen; omega
            have ha := List.length_eq_zero_iff.mp hab.1
            have hb := List.length_eq_zero_iff.mp hab.2
            simp [he,ha,hb] at hs
            omega
        · by_cases h1 : 1 < ys.length
          · exact Or.inr ⟨h0,h1⟩
          · have hlen : ys.length=1 := by omega
            obtain ⟨a,b,he⟩ := split_zero ys h0
            have hab : a.length=0 ∧ b.length=0 := by
              simp [he] at hlen; omega
            have ha := List.length_eq_zero_iff.mp hab.1
            have hb := List.length_eq_zero_iff.mp hab.2
            simp [he,ha,hb] at ht
            omega
      rcases hleaf with ⟨h0,hx2⟩ | ⟨h0,hy2⟩
      · have hypos : 0 < ys.sum := by omega
        obtain ⟨a,b,he⟩ := split_zero xs h0
        obtain ⟨c,d,v,hf⟩ := split_positive ys hypos
        subst xs; subst ys
        simp only [List.length_append, List.length_cons, List.sum_append, List.sum_cons] at *
        apply TreeProfile.addWhite
        apply ih ((a++b).length+(c++v::d).length)
        · simp only [List.length_append,List.length_cons]; omega
        · simp only [List.length_append]; omega
        · simp only [List.length_append,List.length_cons]; omega
        · simp only [List.length_append,List.length_cons,List.sum_append,List.sum_cons]; omega
        · simp only [List.length_append,List.length_cons,List.sum_append,List.sum_cons]; omega
        · rfl
      · have hxpos : 0 < xs.sum := by omega
        obtain ⟨a,b,v,he⟩ := split_positive xs hxpos
        obtain ⟨c,d,hf⟩ := split_zero ys h0
        subst xs; subst ys
        simp only [List.length_append, List.length_cons, List.sum_append, List.sum_cons] at *
        apply TreeProfile.addBlack
        apply ih ((a++v::b).length+(c++d).length)
        · simp only [List.length_append,List.length_cons]; omega
        · simp only [List.length_append,List.length_cons]; omega
        · simp only [List.length_append]; omega
        · simp only [List.length_append,List.length_cons,List.sum_append,List.sum_cons]; omega
        · simp only [List.length_append,List.length_cons,List.sum_append,List.sum_cons]; omega
        · rfl

theorem necessary {xs ys : List Nat} (h : TreeProfile xs ys) :
    0 < xs.length ∧ 0 < ys.length ∧ xs.sum+1=ys.length ∧ ys.sum+1=xs.length := by
  induction h with
  | edge => decide
  | addWhite a b c d v h ih =>
    simp only [List.length_append,List.length_cons,List.sum_append,List.sum_cons] at *
    omega
  | addBlack a b c d v h ih =>
    simp only [List.length_append,List.length_cons,List.sum_append,List.sum_cons] at *
    omega

theorem tree_profile_iff (xs ys : List Nat) : TreeProfile xs ys ↔
    0 < xs.length ∧ 0 < ys.length ∧ xs.sum+1=ys.length ∧ ys.sum+1=xs.length := by
  constructor
  · exact necessary
  · rintro ⟨hx,hy,hs,ht⟩
    exact realize xs ys hx hy hs ht

theorem sum_replicate_one (n : Nat) : (List.replicate n (1:Nat)).sum = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih, Nat.add_comm]

-- Black vertices are actual cut vertices, so none may be degree one.
-- In excess coordinates, their entries must all be positive.
theorem no_black_leaf_iff (xs : List Nat) :
    (∃ ys : List Nat, TreeProfile xs ys ∧ 0 ∉ ys) ↔ xs.sum+1 < xs.length := by
  constructor
  · rintro ⟨ys,ht,hz⟩
    obtain ⟨hx,hy,hs,hh⟩ := necessary ht
    have hb := sum_ge_length_of_no_zero ys hz
    omega
  · intro h
    let c := xs.sum+1
    let ys := (xs.length-c) :: List.replicate (c-1) (1:Nat)
    have hy : ys.length = c := by simp [ys]; dsimp [c]
    have hs : ys.sum+1=xs.length := by
      simp only [ys,List.sum_cons,sum_replicate_one]
      dsimp [c] at *
      omega
    have hz : 0 ∉ ys := by
      simp only [ys,List.mem_cons,List.mem_replicate,not_or]
      constructor
      · dsimp [c]; omega
      · omega
    exact ⟨ys,realize xs ys (by omega) (by omega) (by omega) hs,hz⟩

#print axioms tree_profile_iff
#print axioms no_black_leaf_iff
end BlockTree17
