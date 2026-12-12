import Std

namespace GapExpand26

abbrev W (A T : Type) := List (Sum A T)
abbrev Gap (A T : Type) := T × List A
abbrev Block (A T : Type) := W A T × List A

def free {A T : Type} (w : List A) : W A T := w.map Sum.inl
def singles {A T : Type} (w : List A) : List (W A T) := w.map (fun x => [Sum.inl x])
def rareStart {A T : Type} (w : W A T) : Prop := ∃ t : T, ∃ v, w=Sum.inr t::v
def blockFactors {A T : Type} (p : Block A T) : List (W A T) := p.1 :: singles p.2
def gapLiteral {A T : Type} (p : Gap A T) : W A T := Sum.inr p.1 :: free p.2
def expand {A T : Type} (p : List (Gap A T)) : W A T := (p.map gapLiteral).flatten
def UD {A : Type} (C : List A → Prop) : Prop :=
  ∀ p q : List (List A), (∀ w ∈ p, C w) → (∀ w ∈ q, C w) → p.flatten=q.flatten → p=q

theorem free_flatten {A T : Type} (w : List A) : (singles (T:=T) w).flatten=free w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [singles,free,List.flatten_cons] at ih ⊢; exact ih

theorem rare_not_singleton {A T : Type} {p : W A T} (hp : rareStart p) (a : A) : p≠[Sum.inl a] := by
  obtain ⟨t,v,rfl⟩ := hp
  simp

theorem singles_unique {A T : Type} (x y : List A) (P Q : List (W A T))
    (hp : P=[] ∨ ∃ w V, P=w::V ∧ rareStart w)
    (hq : Q=[] ∨ ∃ w V, Q=w::V ∧ rareStart w)
    (he : singles x ++ P = singles y ++ Q) : x=y ∧ P=Q := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => exact ⟨rfl,by simpa [singles] using he⟩
    | cons b y =>
      rcases hp with h|⟨w,V,h,hrare⟩
      · simp [singles,h] at he
      · have hh : w=[Sum.inl b] := (List.cons.inj (by simpa [singles,h] using he : w::V = [Sum.inl b] :: (singles y ++ Q))).1
        exact False.elim (rare_not_singleton hrare b hh)
  | cons a x ih =>
    cases y with
    | nil =>
      rcases hq with h|⟨w,V,h,hrare⟩
      · simp [singles,h] at he
      · have hh : [Sum.inl a]=w := (List.cons.inj (by simpa [singles,h] using he : [Sum.inl a] :: (singles x ++ P) = w::V)).1
        exact False.elim (rare_not_singleton hrare a hh.symm)
    | cons b y =>
      have hh := List.cons.inj (by simpa [singles] using he : [Sum.inl a] :: (singles x ++ P) = [Sum.inl b] :: (singles y ++ Q))
      have hab : a=b := by simpa using hh.1
      obtain ⟨hxy,hPQ⟩ := ih y hh.2
      exact ⟨by rw [hab,hxy],hPQ⟩

theorem block_flatten_head {A T : Type} (p : List (Block A T)) (hp : ∀ b ∈ p, rareStart b.1) :
    (p.map blockFactors).flatten=[] ∨ ∃ w V, (p.map blockFactors).flatten=w::V ∧ rareStart w := by
  cases p with
  | nil => left; rfl
  | cons b p =>
    right; refine ⟨b.1, singles b.2 ++ (p.map blockFactors).flatten, ?_, hp b (by simp)⟩
    simp [blockFactors,List.flatten_cons]

-- Factor lists of the form [rare-start word] followed by free singletons
-- admit a unique block segmentation, even if the free tail is empty.
theorem block_flatten_injective {A T : Type} (p q : List (Block A T))
    (hp : ∀ b ∈ p, rareStart b.1) (hq : ∀ b ∈ q, rareStart b.1)
    (he : (p.map blockFactors).flatten=(q.map blockFactors).flatten) : p=q := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => rfl
    | cons b q => simp [blockFactors,List.flatten_cons] at he
  | cons a p ih =>
    cases q with
    | nil => simp [blockFactors,List.flatten_cons] at he
    | cons b q =>
      have h := List.cons.inj (by simpa [blockFactors,List.flatten_cons] using he : a.1 :: (singles a.2 ++ (p.map blockFactors).flatten) = b.1 :: (singles b.2 ++ (q.map blockFactors).flatten))
      have hp' : ∀ c ∈ p, rareStart c.1 := fun c hc => hp c (by simp [hc])
      have hq' : ∀ c ∈ q, rareStart c.1 := fun c hc => hq c (by simp [hc])
      obtain ⟨hpad,hrem⟩ := singles_unique a.2 b.2 _ _ (block_flatten_head p hp') (block_flatten_head q hq') h.2
      have hab : a=b := Prod.ext h.1 hpad
      rw [hab,ih q hp' hq' hrem]

theorem expand_head {A T : Type} (p : List (Gap A T)) : expand p=[] ∨ ∃ t : T, ∃ v, expand p=Sum.inr t::v := by
  cases p with
  | nil => left; rfl
  | cons g p => right; exact ⟨g.1,free g.2 ++ expand p,by simp [expand,gapLiteral,List.flatten_cons]⟩

theorem free_prefix_injective {A T : Type} (x y : List A) (P Q : W A T)
    (hp : P=[] ∨ rareStart P) (hq : Q=[] ∨ rareStart Q)
    (he : free x ++ P = free y ++ Q) : x=y ∧ P=Q := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => exact ⟨rfl,by simpa [free] using he⟩
    | cons b y =>
      rcases hp with h|⟨t,v,h⟩ <;> simp [free,h] at he
  | cons a x ih =>
    cases y with
    | nil => rcases hq with h|⟨t,v,h⟩ <;> simp [free,h] at he
    | cons b y =>
      have h := List.cons.inj (by simpa [free] using he : Sum.inl a :: (free x++P) = Sum.inl b :: (free y++Q))
      obtain ⟨hxy,hPQ⟩ := ih y h.2
      exact ⟨by rw [Sum.inl.inj h.1,hxy],hPQ⟩

theorem expand_injective {A T : Type} (p q : List (Gap A T)) (he : expand p=expand q) : p=q := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => rfl
    | cons b q => simp [expand,gapLiteral,List.flatten_cons] at he
  | cons a p ih =>
    cases q with
    | nil => simp [expand,gapLiteral,List.flatten_cons] at he
    | cons b q =>
      have h := List.cons.inj (by simpa [expand,gapLiteral,List.flatten_cons] using he : Sum.inr a.1 :: (free a.2++expand p) = Sum.inr b.1 :: (free b.2++expand q))
      obtain ⟨hgap,hrem⟩ := free_prefix_injective a.2 b.2 _ _ (expand_head p) (expand_head q) h.2
      have hab : a=b := Prod.ext (Sum.inr.inj h.1) hgap
      rw [hab,ih q hrem]

theorem expand_append {A T : Type} (p q : List (Gap A T)) : expand (p++q)=expand p++expand q := by
  simp [expand,List.flatten_append]

theorem expand_flatten {A T : Type} (p : List (List (Gap A T))) : expand p.flatten=(p.map expand).flatten := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [List.flatten_cons,expand_append,ih]

-- The gap-expanded code is UD: literal expansion is injective, and original
-- factor lists are uniquely regrouped into a rare-start factor plus its free
-- singleton tail. The theorem allows arbitrary (including infinite) E.
theorem gap_expansion_UD {A T : Type} (C : W A T → Prop) (hUD : UD C)
    (hS : ∀ a : A, C [Sum.inl a]) (E : List (Gap A T) → Prop)
    (hE : ∀ p, E p → ∃ w : W A T, ∃ x : List A, C w ∧ rareStart w ∧ expand p=w++free x) : UD E := by
  classical
  let d : List (Gap A T) → Block A T := fun p => if h : E p then (Classical.choose (hE p h),Classical.choose (Classical.choose_spec (hE p h))) else ([],[])
  have hd : ∀ p, E p → C (d p).1 ∧ rareStart (d p).1 ∧ expand p=(d p).1++free (d p).2 := by
    intro p hp
    simp only [d,dite_eq_left hp]
    exact Classical.choose_spec (Classical.choose_spec (hE p hp))
  have valid : ∀ p : List (List (Gap A T)), (∀ w ∈ p, E w) → ∀ v ∈ ((p.map d).map blockFactors).flatten, C v := by
    intro p hp v hv
    simp only [List.mem_flatten,List.mem_map] at hv
    obtain ⟨block,⟨b,⟨w,hw,rfl⟩,rfl⟩,hv⟩ := hv
    have h := hd w (hp w hw)
    simp [blockFactors,singles] at hv
    rcases hv with he|⟨a,_,he⟩
    · exact he ▸ h.1
    · exact he ▸ hS a
  have hflat : ∀ p : List (List (Gap A T)), (∀ w ∈ p, E w) → (((p.map d).map blockFactors).flatten).flatten=expand p.flatten := by
    intro p hp
    induction p with
    | nil => rfl
    | cons a p ih =>
      have h := hd a (hp a (by simp))
      simp only [List.map_cons,List.flatten_cons,List.flatten_append,expand_append]
      rw [ih (fun w hw => hp w (by simp [hw])),h.2.2]
      simp [blockFactors,List.flatten_cons,free_flatten]
  intro p q hp hq he
  have he' : (((p.map d).map blockFactors).flatten).flatten=(((q.map d).map blockFactors).flatten).flatten := by rw [hflat p hp,hflat q hq,he]
  have hf := hUD _ _ (valid p hp) (valid q hq) he'
  have hb : ∀ p : List (List (Gap A T)), (∀ w ∈ p, E w) → ∀ b ∈ p.map d, rareStart b.1 := by
    intro p hp b hb
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hb
    exact (hd w (hp w hw)).2.1
  have hm := block_flatten_injective _ _ (hb p hp) (hb q hq) hf
  have hdecoded : ∀ p q : List (List (Gap A T)), (∀ w ∈ p, E w) → (∀ w ∈ q, E w) → p.map d=q.map d → p=q := by
    intro p q hp hq he
    induction p generalizing q with
    | nil => cases q <;> simp at he ⊢
    | cons a p ih =>
      cases q with
      | nil => simp at he
      | cons b q =>
        have h := List.cons.inj he
        have ha := hd a (hp a (by simp))
        have hb := hd b (hq b (by simp))
        have hh : expand a=expand b := by rw [ha.2.2,h.1,hb.2.2]
        rw [expand_injective _ _ hh,ih q (fun w hw => hp w (by simp [hw])) (fun w hw => hq w (by simp [hw])) h.2]
  exact hdecoded p q hp hq hm

#print axioms block_flatten_injective
#print axioms expand_injective
#print axioms gap_expansion_UD

end GapExpand26
