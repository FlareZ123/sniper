import StrongArboricity42

namespace StrongArboricity42
namespace CliquePalette

-- Edges 0,1 and 2,3 and 4,5 are the three pairs of opposite edges.
def edgeL (e : Fin 6) : Fin 4 :=
  if e.val = 0 then 0 else if e.val = 1 then 2 else
  if e.val = 2 then 0 else if e.val = 3 then 1 else
  if e.val = 4 then 0 else 1

def edgeR (e : Fin 6) : Fin 4 :=
  if e.val = 0 then 1 else if e.val = 1 then 3 else
  if e.val = 2 then 2 else if e.val = 3 then 3 else
  if e.val = 4 then 3 else 2

def Inc (e : Fin 6) (i : Fin 4) : Prop := i = edgeL e ∨ i = edgeR e
instance (e : Fin 6) (i : Fin 4) : Decidable (Inc e i) := inferInstanceAs (Decidable (_ ∨ _))

def Opp (e : Fin 6) : Fin 6 := ⟨if e.val % 2 = 0 then e.val+1 else e.val-1, by
  have := e.isLt; split <;> omega⟩

private theorem opp_ne : ∀ e, Opp e ≠ e := by decide
private theorem opp_invol : ∀ e, Opp (Opp e) = e := by decide
private theorem opp_cover : ∀ e i, Inc e i ∨ Inc (Opp e) i := by decide
private theorem opp_disj : ∀ e i, Inc e i → ¬ Inc (Opp e) i := by decide
private theorem shared : ∀ e f, e ≠ f → f ≠ Opp e → ∃ i, Inc e i ∧ Inc f i := by decide
private theorem ends_ne : ∀ e, edgeL e ≠ edgeR e := by decide
private theorem other_endpoint : ∀ e f i, e ≠ f → Inc e i → Inc f i →
  (if i = edgeL e then edgeR e else edgeL e) ≠ (if i = edgeL f then edgeR f else edgeL f) := by decide
private theorem endpoint_ne : ∀ e i, Inc e i →
  i ≠ (if i = edgeL e then edgeR e else edgeL e) := by decide

abbrev EdgeColors := Fin 6 → Fin 8
abbrev Tuple := Fin 4 → Fin 8

def Proper (g : EdgeColors) : Prop :=
  ∀ e f, e ≠ f → f ≠ Opp e → g e ≠ g f

def Legal (g : EdgeColors) (x : Tuple) : Prop :=
  Function.Injective x ∧ ∀ e i, Inc e i → x i ≠ g e

/-- A map from a smaller finite ordinal omits some element of the larger one. -/
theorem exists_fresh {m n : Nat} (h : m < n) (g : Fin m → Fin n) :
    ∃ d, ∀ e, g e ≠ d := by
  classical
  apply Classical.byContradiction
  intro hn
  have hsur : ∀ d : Fin n, ∃ e : Fin m, g e = d := by
    intro d
    apply Classical.byContradiction
    intro he
    exact hn ⟨d,fun e h => he ⟨e,h⟩⟩
  let inv : Fin n → Fin m := fun d => Classical.choose (hsur d)
  have hi : Function.Injective inv := by
    intro a b hab
    have ha := Classical.choose_spec (hsur a)
    have hb := Classical.choose_spec (hsur b)
    change g (inv a) = a at ha
    change g (inv b) = b at hb
    exact ha.symm.trans ((congrArg g hab).trans hb)
  exact Nat.not_le_of_lt h (fin_injection_bound inv hi)

/-- Splitting one repeated edge colour into a new colour cannot decrease the
number of legal distinct tuples. It preserves all existing colour inequalities. -/
theorem split_one {n : Nat} (g : EdgeColors) (x : Fin n → Tuple)
    (hp : Proper g) (hx : ∀ b, Legal g (x b)) (hi : Function.Injective x) (e : Fin 6) :
    ∃ (g' : EdgeColors) (x' : Fin n → Tuple), Proper g' ∧ (∀ b, Legal g' (x' b)) ∧ Function.Injective x' ∧
      (∀ a b, g a ≠ g b → g' a ≠ g' b) ∧ (∀ f, f ≠ e → g' e ≠ g' f) := by
  classical
  by_cases he : g e = g (Opp e)
  · obtain ⟨d,hd⟩ := exists_fresh (by decide : 6 < 8) g
    let g' : EdgeColors := fun f => if f = e then d else g f
    let changeColor (u : Tuple) (i : Fin 4) := if Inc e i ∧ u i = d then g e else u i
    let x' : Fin n → Tuple := fun b => changeColor (x b)
    have hnold : ∀ b i, x b i ≠ g e := by
      intro b i
      rcases opp_cover e i with h | h
      · exact (hx b).2 e i h
      · rw [he]; exact (hx b).2 (Opp e) i h
    have hpres : ∀ a b, g a ≠ g b → g' a ≠ g' b := by
      intro a b hab
      by_cases ha : a = e <;> by_cases hb : b = e
      · exact False.elim (hab (by rw [ha,hb]))
      · simpa [g',ha,hb] using Ne.symm (hd b)
      · simpa [g',ha,hb] using hd a
      · simpa [g',ha,hb] using hab
    have hlegal : ∀ b, Legal g' (x' b) := by
      intro b
      constructor
      · intro i j hij
        change changeColor (x b) i = changeColor (x b) j at hij
        unfold changeColor at hij
        split at hij <;> split at hij
        · rename_i h1 h2
          exact (hx b).1 (h1.2.trans h2.2.symm)
        · exact False.elim (hnold b j hij.symm)
        · exact False.elim (hnold b i hij)
        · exact (hx b).1 hij
      · intro f i hinc
        change changeColor (x b) i ≠ g' f
        by_cases hf : f = e
        · subst f
          simp only [g', if_pos rfl, changeColor]
          split
          · exact hd e
          · rename_i hh
            exact fun h => hh ⟨hinc,h⟩
        · simp only [g', if_neg hf, changeColor]
          split
          · rename_i hh
            have hne : f ≠ Opp e := by
              intro h
              subst f
              exact opp_disj e i hh.1 hinc
            exact hp e f (Ne.symm hf) hne
          · exact (hx b).2 f i hinc
    have hinj : Function.Injective x' := by
      intro a b hab
      apply hi
      funext i
      have hh := congrFun hab i
      change changeColor (x a) i = changeColor (x b) i at hh
      unfold changeColor at hh
      split at hh <;> split at hh
      · rename_i h1 h2
        exact h1.2.trans h2.2.symm
      · exact False.elim (hnold b i hh.symm)
      · exact False.elim (hnold a i hh)
      · exact hh
    exact ⟨g',x',fun a b ha hb => hpres a b (hp a b ha hb),hlegal,hinj,hpres,
      fun f hf => by simpa [g',hf] using Ne.symm (hd f)⟩
  · refine ⟨g,x,hp,hx,hi,fun _ _ h => h,?_⟩
    intro f hf
    by_cases h : f = Opp e
    · simpa [h] using he
    · exact hp e f (Ne.symm hf) h

/-- Process all six edges; the transformed family has a rainbow anchor. -/
theorem rainbow_family {n : Nat} (l : List (Fin 6)) (g : EdgeColors) (x : Fin n → Tuple)
    (hp : Proper g) (hx : ∀ b, Legal g (x b)) (hi : Function.Injective x) :
    ∃ (g' : EdgeColors) (x' : Fin n → Tuple), Proper g' ∧ (∀ b, Legal g' (x' b)) ∧ Function.Injective x' ∧
      (∀ a b, g a ≠ g b → g' a ≠ g' b) ∧
      (∀ e ∈ l, ∀ f, f ≠ e → g' e ≠ g' f) := by
  induction l generalizing g x with
  | nil => exact ⟨g,x,hp,hx,hi,fun _ _ h => h,by simp⟩
  | cons e l ih =>
    obtain ⟨g1,x1,hp1,hx1,hi1,hpr1,hfix1⟩ := split_one g x hp hx hi e
    obtain ⟨g2,x2,hp2,hx2,hi2,hpr2,hfix2⟩ := ih g1 x1 hp1 hx1 hi1
    refine ⟨g2,x2,hp2,hx2,hi2,fun a b h => hpr2 a b (hpr1 a b h),?_⟩
    intro a ha f hf
    rcases List.mem_cons.mp ha with h | h
    · subst a; exact hpr2 e f (hfix1 f hf)
    · exact hfix2 a h f hf

/-- A rainbow map is extended with the two remaining colours and inverted. -/
def emb6 (e : Fin 6) : Fin 8 := ⟨e.val,by omega⟩

theorem finite_surj {q : Nat} (f : Fin (q+1) → Fin (q+1)) (h : Function.Injective f) :
    Function.Surjective f := by
  intro c
  classical
  apply Classical.byContradiction
  intro hn
  let r : Fin (q+1) → Fin q := fun i => dropDigit c (f i) (fun he => hn ⟨i,he⟩)
  have hr : Function.Injective r := by
    intro a b he
    exact h (dropDigit_inj c (f a) (f b) _ _ he)
  have hh := fin_injection_bound r hr
  omega

theorem canonical_renaming (g : EdgeColors) (hg : Function.Injective g) :
    ∃ r : Fin 8 → Fin 8, Function.Injective r ∧ ∀ e, r (g e) = emb6 e := by
  classical
  obtain ⟨d,hd⟩ := exists_fresh (by decide : 6 < 8) g
  let g7 : Fin 7 → Fin 8 := fun i => if h : i.val < 6 then g ⟨i.val,h⟩ else d
  obtain ⟨z,hz⟩ := exists_fresh (by decide : 7 < 8) g7
  let g8 : Fin 8 → Fin 8 := fun i => if h : i.val < 7 then g7 ⟨i.val,h⟩ else z
  have h7 : Function.Injective g7 := by
    intro i j h
    simp only [g7] at h
    split at h <;> split at h
    · apply Fin.ext
      exact congrArg (fun x : Fin 6 => x.val) (hg h)
    · exact False.elim (hd _ h)
    · exact False.elim (hd _ h.symm)
    · apply Fin.ext; omega
  have h8 : Function.Injective g8 := by
    intro i j h
    simp only [g8] at h
    split at h <;> split at h
    · apply Fin.ext
      exact congrArg (fun x : Fin 7 => x.val) (h7 h)
    · exact False.elim (hz _ h)
    · exact False.elim (hz _ h.symm)
    · apply Fin.ext; omega
  have hsur := finite_surj g8 h8
  let r : Fin 8 → Fin 8 := fun c => Classical.choose (hsur c)
  have hr : ∀ c, g8 (r c) = c := fun c => Classical.choose_spec (hsur c)
  refine ⟨r,?_,?_⟩
  · intro a b he
    exact (hr a).symm.trans ((congrArg g8 he).trans (hr b))
  · intro e
    apply h8
    rw [hr]
    simp [g8,g7,emb6,e.isLt,show e.val < 7 by omega]

-- Concrete enumeration of the canonical rainbow anchor, only 8^4 tuples.
abbrev Pack := Fin 8 × Fin 8 × Fin 8 × Fin 8

def pack (f : Tuple) : Pack := (f 0,f 1,f 2,f 3)

private theorem pack_inj : Function.Injective pack := by
  intro f g h
  have h0 := congrArg Prod.fst h
  have h1 := congrArg (fun p : Pack => p.2.1) h
  have h2 := congrArg (fun p : Pack => p.2.2.1) h
  have h3 := congrArg (fun p : Pack => p.2.2.2) h
  funext i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
    have hh := i.isLt
    rcases (show i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 by omega) with h | h | h | h
    all_goals first | exact Or.inl (Fin.ext h) | exact Or.inr (Or.inl (Fin.ext h)) | exact Or.inr (Or.inr (Or.inl (Fin.ext h))) | exact Or.inr (Or.inr (Or.inr (Fin.ext h)))
  rcases hi with h | h | h | h <;> subst i <;> assumption

def packs : List Pack :=
  (List.finRange 8).flatMap fun a => (List.finRange 8).flatMap fun b =>
    (List.finRange 8).flatMap fun c => (List.finRange 8).map fun d => (a,b,c,d)

def allowed (p : Pack) : Bool :=
  let (a,b,c,d) := p
  decide (a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
    a ≠ 0 ∧ a ≠ 2 ∧ a ≠ 4 ∧ b ≠ 0 ∧ b ≠ 3 ∧ b ≠ 5 ∧
    c ≠ 1 ∧ c ≠ 2 ∧ c ≠ 5 ∧ d ≠ 1 ∧ d ≠ 3 ∧ d ≠ 4)

def legalPacks : List Pack := packs.filter allowed

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
set_option maxRecDepth 100000 in
theorem legalPacks_count : legalPacks.length = 270 := by decide

private theorem pack_mem (f : Tuple) (h : Legal emb6 f) : pack f ∈ legalPacks := by
  apply List.mem_filter.mpr
  constructor
  · simp [packs,pack,List.mem_finRange]
  · have hh : ∀ i j, i ≠ j → f i ≠ f j := fun i j he hh => he (h.1 hh)
    have ha := h.2
    simp only [allowed, pack]
    apply decide_eq_true
    exact ⟨hh 0 1 (by decide),hh 0 2 (by decide),hh 0 3 (by decide),
      hh 1 2 (by decide),hh 1 3 (by decide),hh 2 3 (by decide),
      ha 0 0 (by decide),ha 2 0 (by decide),ha 4 0 (by decide),
      ha 0 1 (by decide),ha 3 1 (by decide),ha 5 1 (by decide),
      ha 1 2 (by decide),ha 2 2 (by decide),ha 5 2 (by decide),
      ha 1 3 (by decide),ha 3 3 (by decide),ha 4 3 (by decide)⟩

theorem legal_family_bound {n : Nat} (g : EdgeColors) (x : Fin n → Tuple)
    (hp : Proper g) (hx : ∀ b, Legal g (x b)) (hi : Function.Injective x) : n ≤ 270 := by
  obtain ⟨g',x',hp',hx',hi',_,hfix⟩ := rainbow_family (List.finRange 6) g x hp hx hi
  have hg : Function.Injective g' := by
    intro a b he
    apply Classical.byContradiction
    intro hn
    exact (hfix a (List.mem_finRange a) b (Ne.symm hn)) he
  obtain ⟨r,hr,hre⟩ := canonical_renaming g' hg
  let y : Fin n → Tuple := fun b i => r (x' b i)
  have hy : ∀ b, Legal emb6 (y b) := by
    intro b
    constructor
    · intro i j he; exact (hx' b).1 (hr he)
    · intro e i hinc he
      exact (hx' b).2 e i hinc (hr (he.trans (hre e).symm))
  have hyi : Function.Injective y := by
    intro a b he
    apply hi'
    funext i
    exact hr (congrFun he i)
  let L : List Pack := (List.finRange n).map (fun b => pack (y b))
  have hn : L.Nodup := (List.nodup_finRange n).map _ (fun a b hne he => hne (hyi (pack_inj he)))
  have hs : L ⊆ legalPacks := by
    intro p hp
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp hp
    exact pack_mem (y b) (hy b)
  have hh := hn.length_le_of_subset hs
  simpa [L,legalPacks_count] using hh

#print axioms legalPacks_count
#print axioms legal_family_bound
open Vertex

/-- Transfer the exact finite palette bound to an arbitrary strong colouring
of the actual clique-anchored graph, without enumerating its colourings. -/
theorem sharp_palette_lower {n : Nat} (hn : 270 < n)
    (C : Vertex 4 n 5 → Vertex 4 n 5 → Fin 8) (hs : SymColor (Adj true) C) :
    ¬ Strong (Adj true) C := by
  intro h
  let g : EdgeColors := fun e => C (a (edgeL e)) (a (edgeR e))
  let other (e : Fin 6) (i : Fin 4) := if i = edgeL e then edgeR e else edgeL e
  have hcolor : ∀ e i, Inc e i → C (a i) (a (other e i)) = g e := by
    intro e i hinc
    rcases hinc with he | he
    · subst i; simp [other,g]
    · subst i
      simp only [other,g,if_neg (Ne.symm (ends_ne e))]
      exact hs _ _ ⟨rfl,Ne.symm (ends_ne e)⟩
  have hp : Proper g := by
    intro e f hef hnf
    obtain ⟨i,hei,hfi⟩ := shared e f hef hnf
    have he := endpoint_ne e i hei
    have hf := endpoint_ne f i hfi
    have hne := other_endpoint e f i hef hei hfi
    have hd := triangle_different hs h (a i) (a (other e i)) (a (other f i))
      (fun h => he (Vertex.a.inj h)) (fun h => hf (Vertex.a.inj h)) (fun h => hne (Vertex.a.inj h))
      ⟨rfl,he⟩ ⟨rfl,hf⟩ ⟨rfl,hne⟩ ⟨rfl,Ne.symm he⟩
    rw [hcolor e i hei,hcolor f i hfi] at hd
    exact hd
  let x : Fin n → Tuple := fun u i => C (a i) (b u)
  have hx : ∀ u, Legal g (x u) := by
    intro u
    constructor
    · intro i j hij
      apply Classical.byContradiction
      intro hne
      have hd := triangle_different hs h (b u) (a i) (a j)
        (by simp) (by simp) (fun h => hne (Vertex.a.inj h)) trivial trivial ⟨rfl,hne⟩ trivial
      rw [hs (b u) (a i) trivial,hs (b u) (a j) trivial] at hd
      exact hd hij
    · intro e i hei
      have he := endpoint_ne e i hei
      have hd := triangle_different hs h (a i) (b u) (a (other e i))
        (by simp) (fun h => he (Vertex.a.inj h)) (by simp) trivial ⟨rfl,he⟩ trivial trivial
      rw [hcolor e i hei] at hd
      exact hd
  have hi : Function.Injective x := by
    intro u v he
    apply Classical.byContradiction
    intro hne
    cases Nat.lt_or_gt_of_ne (show u.val ≠ v.val from fun he => hne (Fin.ext he)) with
    | inl hlt => exact lower_from_twins (by decide) C hs h u v hlt (congrFun he)
    | inr hgt => exact lower_from_twins (by decide) C hs h v u hgt (congrFun he.symm)
  exact Nat.not_le_of_lt hn (legal_family_bound g x hp hx hi)

/-- A literal 271-twin counterexample, including a four-forest decomposition.
The active graph has 183,200 vertices; the extra invalid indices are isolated. -/
theorem sharp_palette_counterexample :
    (∃ C : Vertex 4 271 5 → Vertex 4 271 5 → Fin 4,
      SymColor (Adj true) C ∧ Woody (Adj true) C) ∧
    (∀ C : Vertex 4 271 5 → Vertex 4 271 5 → Fin 8,
      SymColor (Adj true) C → ¬ Strong (Adj true) C) :=
  ⟨literal_four_woody true, sharp_palette_lower (by decide)⟩

#print axioms sharp_palette_lower
#print axioms sharp_palette_counterexample

end CliquePalette
end StrongArboricity42
