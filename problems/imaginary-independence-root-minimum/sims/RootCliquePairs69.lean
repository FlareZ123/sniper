import Std

namespace Pairs69

def weight (w : α → Nat) (xs : List α) : Nat := (xs.map w).sum
@[simp] theorem weight_nil (w : α → Nat) : weight w [] = 0 := rfl
@[simp] theorem weight_cons (w : α → Nat) (x : α) (xs : List α) :
    weight w (x :: xs) = w x + weight w xs := rfl

def gaps (w : α → Nat) : List (α × α) → Nat
  | [] => 0
  | (x,y) :: ps => (w x - w y) + gaps w ps

def flat : List (α × α) → List α
  | [] => []
  | (x,y) :: ps => x :: y :: flat ps

def split (c : α → Nat) (ps : List (α × α)) : List α × List α :=
  match ps with
  | [] => ([], [])
  | (x,y) :: rest =>
    let (a,b) := split c rest
    if (weight c a ≤ weight c b ∧ c y ≤ c x) ∨ (weight c b ≤ weight c a ∧ c x ≤ c y)
    then (x :: a, y :: b) else (y :: a, x :: b)

private theorem move_cons (x : α) (a b : List α) :
    (a ++ x :: b).Perm (x :: (a ++ b)) := by
  induction a with
  | nil => simp
  | cons y ys ih =>
    simpa using (List.Perm.cons y ih).trans (List.Perm.swap x y (ys ++ b))

theorem split_spec (w c : α → Nat) (ps : List (α × α)) (q : Nat)
    (hw : ∀ t ∈ ps, w t.2 ≤ w t.1)
    (hc : ∀ t ∈ ps, c t.1 ≤ q ∧ c t.2 ≤ q) :
    let (a,b) := split c ps
    (a ++ b).Perm (flat ps) ∧
    weight w a + weight w b = weight w (flat ps) ∧
    weight c a + weight c b = weight c (flat ps) ∧
    weight w a ≤ weight w b + gaps w ps ∧
    weight w b ≤ weight w a + gaps w ps ∧
    weight c a ≤ weight c b + q ∧
    weight c b ≤ weight c a + q := by
  induction ps with
  | nil => simp [split, flat, gaps]
  | cons xy ps ih =>
    rcases xy with ⟨x,y⟩
    have hxy : w y ≤ w x := hw (x,y) (by simp)
    obtain ⟨hcx,hcy⟩ := hc (x,y) (by simp)
    change c x ≤ q at hcx
    change c y ≤ q at hcy
    have hwr : ∀ t ∈ ps, w t.2 ≤ w t.1 := by
      intro t ht; exact hw t (by simp [ht])
    have hcr : ∀ t ∈ ps, c t.1 ≤ q ∧ c t.2 ≤ q := by
      intro t ht; exact hc t (by simp [ht])
    cases he : split c ps with
    | mk a b =>
      have hr := ih hwr hcr
      rw [he] at hr
      obtain ⟨hp, hs, ht, h1,h2,h3,h4⟩ := hr
      let cond := (weight c a ≤ weight c b ∧ c y ≤ c x) ∨ (weight c b ≤ weight c a ∧ c x ≤ c y)
      by_cases hh : cond
      · have hh' : (weight c a ≤ weight c b ∧ c y ≤ c x) ∨ (weight c b ≤ weight c a ∧ c x ≤ c y) := hh
        simp only [split, he, ite_eq_left hh', flat, gaps]
        refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
        · simpa only [List.cons_append] using (List.Perm.cons x ((move_cons y a b).trans (List.Perm.cons y hp)))
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; rcases hh' with h|h <;> omega
        · simp only [weight_cons]; rcases hh' with h|h <;> omega
      · have hh' : ¬ ((weight c a ≤ weight c b ∧ c y ≤ c x) ∨ (weight c b ≤ weight c a ∧ c x ≤ c y)) := hh
        simp only [split, he, ite_eq_right hh', flat, gaps]
        refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
        · simpa only [List.cons_append] using ((List.Perm.cons y ((move_cons x a b).trans (List.Perm.cons x hp))).trans (List.Perm.swap x y (flat ps)))
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega

theorem half_bounds (a b s t R B p q cp : Nat)
    (h1 : a ≤ b + p) (h2 : b ≤ a + p) (h3 : a+b+p ≤ R)
    (h4 : s ≤ t+q) (h5 : t ≤ s+q) (h6 : s+t+cp ≤ B) :
    a ≤ R/2 ∧ b ≤ R/2 ∧ s ≤ (B-cp+q)/2 ∧ t ≤ (B-cp+q)/2 := by omega

-- Adjacent pairs in a decreasing weight list, with an optional zero dummy.
def chain (w : α → Nat) (p : Nat) : List (α × α) → Prop
  | [] => True
  | (x,y) :: ps => w x ≤ p ∧ w y ≤ w x ∧ chain w (w y) ps

theorem chain_gaps (w : α → Nat) (ps : List (α × α)) (p : Nat)
    (h : chain w p ps) : gaps w ps ≤ p := by
  induction ps generalizing p with
  | nil => simp [gaps]
  | cons xy ps ih =>
    rcases xy with ⟨x,y⟩
    obtain ⟨h1,h2,h3⟩ := h
    have h4 := ih (w y) h3
    simp only [gaps]
    omega

theorem chain_ordered (w : α → Nat) (ps : List (α × α)) (p : Nat)
    (h : chain w p ps) : ∀ t ∈ ps, w t.2 ≤ w t.1 := by
  induction ps generalizing p with
  | nil => simp
  | cons xy ps ih =>
    rcases xy with ⟨x,y⟩
    obtain ⟨h1,h2,h3⟩ := h
    intro t ht
    simp only [List.mem_cons] at ht
    rcases ht with rfl|ht
    · exact h2
    · exact ih (w y) h3 t ht

theorem pivot_pairs_cover (w c : α → Nat) (ps : List (α × α)) (R B p q cp : Nat)
    (hchain : chain w p ps)
    (hc : ∀ t ∈ ps, c t.1 ≤ q ∧ c t.2 ≤ q)
    (hR : weight w (flat ps)+p ≤ R) (hB : weight c (flat ps)+cp ≤ B) :
    ∃ a b : List α, (a ++ b).Perm (flat ps) ∧
      weight w a + weight w b = weight w (flat ps) ∧
      weight c a + weight c b = weight c (flat ps) ∧
      weight w a ≤ weight w b ∧ weight w a ≤ (R-p)/2 ∧ weight w b ≤ R/2 ∧
      weight c a ≤ (B-cp+q)/2 ∧ weight c b ≤ (B-cp+q)/2 := by
  have hg := chain_gaps w ps p hchain
  have hw := chain_ordered w ps p hchain
  cases he : split c ps with
  | mk a b =>
    have hr := split_spec w c ps q hw hc
    rw [he] at hr
    obtain ⟨hp,hs,ht,h1,h2,h3,h4⟩ := hr
    by_cases hab : weight w a ≤ weight w b
    · exact ⟨a,b,hp,hs,ht,hab,by omega,by omega,by omega,by omega⟩
    · exact ⟨b,a,List.perm_append_comm.trans hp,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩

#print axioms split_spec
#print axioms half_bounds
#print axioms chain_gaps
#print axioms chain_ordered
#print axioms pivot_pairs_cover
end Pairs69
