import Std
namespace PrismDimension10

variable {α : Type}

def edgeCoeff (c : α → Bool) (e : α × α) : Int :=
  if c e.1 then (if c e.2 then 0 else 1)
  else (if c e.2 then -1 else 0)

def ends (es : List (α × α)) : List α :=
  es.flatMap (fun e => [e.1,e.2])

def coeff (c : α → Bool) (es : List (α × α)) : Int :=
  (es.map (edgeCoeff c)).prod

def vertCoeff (i j : α → Bool) (x : α) : Int :=
  if j x then (if i x then -1 else 0)
  else (if i x then 0 else 1)

def cutCoeff (i j : α → Bool) (a b : List (α × α)) (v : List α) : Int :=
  coeff (fun x => !j x) a * coeff i b * (v.map (vertCoeff i j)).prod

theorem edgeComplement (c : α → Bool) (e : α × α) :
    edgeCoeff (fun x => !c x) e = -edgeCoeff c e := by
  cases h1 : c e.1 <;> cases h2 : c e.2 <;> simp [edgeCoeff,h1,h2]

theorem coeffNonzeroCross (c : α → Bool) (es : List (α × α))
    (h : coeff c es ≠ 0) : ∀ e ∈ es, c e.1 ≠ c e.2 := by
  induction es with
  | nil => simp
  | cons a es ih =>
    have h' : edgeCoeff c a * coeff c es ≠ 0 := by
      simpa [coeff] using h
    have ha : edgeCoeff c a ≠ 0 := by
      intro h0
      simp [h0] at h'
    have hb : coeff c es ≠ 0 := by
      intro h0
      simp [h0] at h'
    intro e he
    simp only [List.mem_cons] at he
    rcases he with rfl | he
    · intro heq
      cases hc : c e.2 <;> simp [edgeCoeff,heq,hc] at ha
    · exact ih hb e he

theorem crossCount (c : α → Bool) (es : List (α × α))
    (h : ∀ e ∈ es, c e.1 ≠ c e.2) :
    (ends es).countP c = es.length := by
  induction es with
  | nil => rfl
  | cons a es ih =>
    have ha := h a (by simp)
    have hb : ∀ e ∈ es, c e.1 ≠ c e.2 := by
      intro e he
      exact h e (by simp [he])
    simp only [ends,List.flatMap_cons,List.countP_append,List.length_cons]
    have htail := ih hb
    change ([a.1,a.2].countP c) + (ends es).countP c = es.length + 1
    rw [htail]
    cases h1 : c a.1 <;> cases h2 : c a.2 <;>
      simp [h1,h2] at ha ⊢ <;> omega

theorem endsLength (es : List (α × α)) : (ends es).length = 2*es.length := by
  induction es with
  | nil => rfl
  | cons a es ih =>
    simp only [ends,List.flatMap_cons,List.length_append,List.length_cons,List.length_nil] at *
    omega

theorem disjointCount (i j : α → Bool) (s : List α)
    (hd : ∀ x, i x = true → j x = false) :
    s.countP i + s.countP j ≤ s.length := by
  induction s with
  | nil => simp
  | cons a s ih =>
    cases hi : i a <;> cases hj : j a
    · simp [hi,hj]; omega
    · simp [hi,hj]; omega
    · simp [hi,hj]; omega
    · have h := hd a hi
      simp [hj] at h

theorem unionComplement (i j : α → Bool) (s : List α)
    (hd : ∀ x, i x = true → j x = false)
    (h : s.countP i + s.countP j = s.length) :
    ∀ x ∈ s, i x = !j x := by
  induction s with
  | nil => simp
  | cons a s ih =>
    have hbound := disjointCount i j s hd
    have ha : i a = !j a := by
      cases hi : i a <;> cases hj : j a
      · simp [hi,hj] at h ⊢
        omega
      · simp [hi,hj]
      · simp [hi,hj]
      · have hh := hd a hi
        simp [hj] at hh
    have ht : s.countP i + s.countP j = s.length := by
      cases hi : i a <;> cases hj : j a <;>
        simp [hi,hj] at h ha ⊢ <;> omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ha
    · exact ih ht x hx

theorem coeffCongr (c d : α → Bool) (es : List (α × α))
    (h : ∀ x ∈ ends es, c x = d x) :
    coeff c es = coeff d es := by
  induction es with
  | nil => rfl
  | cons a es ih =>
    have ha : c a.1 = d a.1 := h a.1 (by simp [ends])
    have hb : c a.2 = d a.2 := h a.2 (by simp [ends])
    have ht : ∀ x ∈ ends es, c x = d x := by
      intro x hx
      exact h x (by simpa [ends] using Or.inr (Or.inr hx) :
        x ∈ ends (a::es))
    have hh := ih ht
    change edgeCoeff c a * coeff c es = edgeCoeff d a * coeff d es
    rw [hh]
    simp [edgeCoeff,ha,hb]

theorem coeffComplement (c : α → Bool) (es : List (α × α)) :
    coeff (fun x => !c x) es = (-1 : Int)^es.length * coeff c es := by
  induction es with
  | nil => simp [coeff]
  | cons a es ih =>
    change edgeCoeff (fun x => !c x) a * coeff (fun x => !c x) es =
      (-1 : Int)^(es.length+1) * (edgeCoeff c a * coeff c es)
    rw [edgeComplement,ih,Int.pow_succ]
    simp only [Int.mul_neg,Int.mul_one,Int.neg_mul,Int.neg_inj]
    ac_rfl

theorem vertSwap (i j : α → Bool) (x : α)
    (hd : i x = true → j x = false) :
    vertCoeff i j x = vertCoeff j i x := by
  cases hi : i x <;> cases hj : j x <;> simp [vertCoeff,hi,hj]

theorem cutSymmetryWhenCross (i j : α → Bool)
    (a b : List (α × α)) (v : List α)
    (hp : (ends a).Perm (ends b))
    (hd : ∀ x, i x = true → j x = false)
    (hc : cutCoeff i j a b v ≠ 0) :
    cutCoeff i j a b v = cutCoeff j i a b v := by
  have ha : coeff (fun x => !j x) a ≠ 0 := by
    intro hz
    simp [cutCoeff,hz] at hc
  have hb : coeff i b ≠ 0 := by
    intro hz
    simp [cutCoeff,hz] at hc
  have hja : ∀ e ∈ a, j e.1 ≠ j e.2 := by
    intro e he hh
    exact coeffNonzeroCross (fun x => !j x) a ha e he (by simp [hh])
  have hj := crossCount j a hja
  have hi := crossCount i b (coeffNonzeroCross i b hb)
  have hlen : a.length = b.length := by
    have h := hp.length_eq
    rw [endsLength,endsLength] at h
    omega
  have hcount : (ends a).countP i = (ends b).countP i := hp.countP_eq i
  have hsum : (ends a).countP i + (ends a).countP j = (ends a).length := by
    rw [hcount,hi,hj,endsLength]
    omega
  have hu := unionComplement i j (ends a) hd hsum
  have hA : coeff (fun x => !j x) a = coeff i a :=
    coeffCongr _ _ a (fun x hx => (hu x hx).symm)
  have hB : coeff j b = coeff (fun x => !i x) b := by
    apply coeffCongr
    intro x hx
    have hh := hu x (hp.mem_iff.mpr hx)
    cases hi : i x <;> cases hj : j x <;> simp [hi,hj] at hh ⊢
  have hV : (v.map (vertCoeff i j)).prod = (v.map (vertCoeff j i)).prod := by
    have he : vertCoeff i j = vertCoeff j i := by
      funext x
      exact vertSwap i j x (hd x)
    rw [he]
  rw [cutCoeff,cutCoeff,hA,hB,coeffComplement,coeffComplement,hlen,← hV]
  have hpow : (-1 : Int)^b.length * (-1 : Int)^b.length = 1 := by
    rw [← Int.mul_pow]
    exact Int.one_pow
  calc
    coeff i a * coeff i b * (v.map (vertCoeff i j)).prod =
      (1 : Int) * (coeff i a * coeff i b * (v.map (vertCoeff i j)).prod) := by simp
    _ = ((-1 : Int)^b.length * (-1 : Int)^b.length) *
        (coeff i a * coeff i b * (v.map (vertCoeff i j)).prod) := by rw [hpow]
    _ = _ := by ac_rfl

theorem cutSymmetry (i j : α → Bool)
    (a b : List (α × α)) (v : List α)
    (hp : (ends a).Perm (ends b))
    (hd : ∀ x, i x = true → j x = false) :
    cutCoeff i j a b v = cutCoeff j i a b v := by
  by_cases h : cutCoeff i j a b v = 0
  · by_cases h' : cutCoeff j i a b v = 0
    · rw [h,h']
    · symm
      apply cutSymmetryWhenCross j i a b v hp _ h'
      intro x hx
      cases hix : i x
      · rfl
      · have := hd x hix
        simp [hx] at this
  · exact cutSymmetryWhenCross i j a b v hp hd h

/-- The Weyl-character coefficient difference is one iff both gaps are even.
    The half counts are encoded without negative indices. -/
theorem parityMultiplicity (a b : Nat) :
    (a+b)/2+1 = (a+1)/2+(b+1)/2 +
      (if a % 2 = 0 ∧ b % 2 = 0 then 1 else 0) := by
  by_cases ha : a % 2 = 0 <;> by_cases hb : b % 2 = 0 <;>
    simp [ha,hb] <;> omega

#print axioms cutSymmetry
#print axioms parityMultiplicity
end PrismDimension10
