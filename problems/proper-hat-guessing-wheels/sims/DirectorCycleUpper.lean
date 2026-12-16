import Std

namespace DirectorCycleUpper

abbrev Rule (q : Nat) := Fin q → Fin q → List (Fin q)
abbrev State (q : Nat) := Fin q → List (Fin q)

def pairs {α β : Type} (bs : List β) (R : β → List α) : List (α × β) :=
  bs.flatMap (fun b => (R b).map (fun a => (a,b)))

theorem flat_lower {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, k ≤ (f a).length) : k * xs.length ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem flat_upper {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, (f a).length ≤ k) : (xs.flatMap f).length ≤ k * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem pairs_nodup {α β : Type} (bs : List β) (R : β → List α)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) : (pairs bs R).Nodup := by
  induction bs with
  | nil => simp [pairs]
  | cons b bs ih =>
    obtain ⟨hb0,hbs⟩ := List.nodup_cons.mp hb
    have H : ((R b).map (fun a => (a,b))).Nodup := by
      rw [List.Nodup, List.pairwise_map]
      apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => (a,b) ≠ (a',b)) _ (hR b)
      intro a a' hn he
      exact hn (congrArg Prod.fst he)
    rw [pairs, List.flatMap_cons, List.nodup_append]
    refine ⟨H, ih hbs, ?_⟩
    intro u hu v hv eq
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b',hb',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨a',ha',rfl⟩ := List.mem_map.mp hv
    have he : b = b' := congrArg Prod.snd eq
    exact hb0 (he ▸ hb')

-- Restricted-support version of Agent 9's double count.
theorem count {q s t : Nat} (S bs : List (Fin q)) (R : State q) (G : State q)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) (hlo : ∀ b ∈ bs, t ≤ (R b).length)
    (hsup : ∀ b, R b ⊆ S) (hcap : ∀ a, (G a).length ≤ s)
    (hall : ∀ b ∈ bs, ∀ a ∈ R b, b ∈ G a) : t * bs.length ≤ s * S.length := by
  let C := S.flatMap (fun a => (G a).map (fun b => (a,b)))
  have sub : pairs bs R ⊆ C := by
    intro x hx
    obtain ⟨b,hb',hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    exact List.mem_flatMap.mpr ⟨a,hsup b ha,List.mem_map.mpr ⟨b,hall b hb' a ha,rfl⟩⟩
  have low := flat_lower bs (fun b => (R b).map (fun a => (a,b))) t (by simpa using hlo)
  have up := flat_upper S (fun a => (G a).map (fun b => (a,b))) s (by simpa using fun a (_ : a ∈ S) => hcap a)
  have mid := (pairs_nodup bs R hb hR).length_le_of_subset sub
  exact Nat.le_trans low (Nat.le_trans mid up)

def initial {q : Nat} (A : List (Fin q)) (a : Fin q) (F : Rule q) (c : Fin q) : List (Fin q) :=
  A.filter (fun b => decide (b ≠ c ∧ b ∉ F a c))

def step {q : Nat} (R : State q) (G : Rule q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c ∧ ∃ a : Fin q, a ∈ R b ∧ b ∉ G a c))

def bad {q : Nat} (R : State q) (G : Rule q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c ∧ ∀ a : Fin q, a ∈ R b → b ∈ G a c))

def Dense {q : Nat} (t : Nat) (R : State q) : Prop := ∀ b, (R b).Nodup ∧ t ≤ (R b).length

theorem initial_dense {q s t : Nat} (A : List (Fin q)) (a : Fin q) (F : Rule q)
    (hA : A.Nodup) (hcap : ∀ a c, (F a c).length ≤ s)
    (h : t + s + 1 ≤ A.length) : Dense t (initial A a F) := by
  intro c
  refine ⟨List.Pairwise.filter _ hA, ?_⟩
  have sub : A ⊆ [c] ++ F a c ++ initial A a F c := by
    intro b hb
    by_cases hbc : b = c
    · simp [hbc]
    by_cases hf : b ∈ F a c
    · simp [hf]
    simp [initial, hb, hbc, hf]
  have hl := hA.length_le_of_subset sub
  simp only [List.length_append,List.length_cons,List.length_nil] at hl
  have hc := hcap a c
  omega

theorem initial_support {q : Nat} (A : List (Fin q)) (a : Fin q) (F : Rule q) :
    ∀ c, initial A a F c ⊆ A := by
  intro c b hb
  exact (List.mem_filter.mp hb).1

theorem step_dense {q s t u : Nat} (S : List (Fin q)) (R : State q) (G : Rule q)
    (hR : Dense t R) (hsup : ∀ b, R b ⊆ S) (hcap : ∀ a c, (G a c).length ≤ s)
    (hu : u ≤ q) (hsep : s*S.length < t*(q-u)) : Dense u (step R G) := by
  intro c
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have hb : (bad R G c).Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hall : ∀ b ∈ bad R G c, ∀ a ∈ R b, b ∈ G a c := by
    intro b hb a ha
    have hh : b ≠ c ∧ ∀ a, a ∈ R b → b ∈ G a c := by simpa [bad,List.mem_finRange] using hb
    exact hh.2 a ha
  have hc := count S (bad R G c) R (fun a => G a c) hb (fun b => (hR b).1)
    (fun b _ => (hR b).2) hsup (fun a => hcap a c) hall
  have hbad : (bad R G c).length < q-u := by
    apply Classical.byContradiction
    intro hn
    have hh := Nat.mul_le_mul_left t (show q-u ≤ (bad R G c).length by omega)
    omega
  have sub : List.finRange q ⊆ [c] ++ bad R G c ++ step R G c := by
    intro b hb
    by_cases h : b = c
    · simp [h]
    by_cases hwin : ∃ a : Fin q, a ∈ R b ∧ b ∉ G a c
    · simp [step, h, hwin, List.mem_finRange]
    · have hmiss : ∀ a : Fin q, a ∈ R b → b ∈ G a c := by
        intro a ha
        apply Classical.byContradiction
        intro hn
        exact hwin ⟨a,ha,hn⟩
      simp [bad,h,List.mem_finRange]
      exact Or.inl hmiss
  have h := (List.nodup_finRange q).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  omega

def run {q : Nat} (R : State q) : List (Rule q) → State q
  | [] => R
  | G :: gs => run (step R G) gs

theorem stable {q s t : Nat} (R : State q) (gs : List (Rule q))
    (hR : Dense t R) (hcap : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s)
    (ht : t ≤ q) (hsep : s*q < t*(q-t)) : Dense t (run R gs) := by
  induction gs generalizing R with
  | nil => exact hR
  | cons G gs ih =>
    apply ih (step R G) _ (fun g hg => hcap g (by simp [hg]))
    apply step_dense (List.finRange q) R G hR (fun _ _ _ => List.mem_finRange _) (hcap G (by simp)) ht
    simpa using hsep

theorem finish {q s t : Nat} (S B : List (Fin q)) (R : State q) (G : Rule q) (d : Fin q)
    (hB : B.Nodup) (hR : Dense t R) (hsup : ∀ b, R b ⊆ S)
    (hcap : ∀ a c, (G a c).length ≤ s) (hsep : s*S.length < t*B.length) :
    ∃ x y, x ∈ R y ∧ y ∈ B ∧ y ∉ G x d := by
  apply Classical.byContradiction
  intro hn
  have hall : ∀ b ∈ B, ∀ a ∈ R b, b ∈ G a d := by
    intro b hb a ha
    apply Classical.byContradiction
    intro hm
    exact hn ⟨a,b,ha,hb,hm⟩
  have hc := count S B R (fun a => G a d) hB (fun b => (hR b).1)
    (fun b _ => (hR b).2) hsup (fun a => hcap a d) hall
  omega

-- A proper prefix trace, retaining the final two colors and all earlier failures.
def Reach {q : Nat} (R : State q) : List (Rule q) → Fin q → Fin q → Prop
  | [], x,y => x ∈ R y
  | G::gs, x,y => Reach (step R G) gs x y

theorem run_semantics {q : Nat} (R : State q) (gs : List (Rule q)) (x y : Fin q) :
    x ∈ run R gs y ↔ Reach R gs x y := by
  induction gs generalizing R with
  | nil => rfl
  | cons G gs ih => exact ih (step R G)

theorem step_semantics {q : Nat} (R : State q) (G : Rule q) (b c : Fin q) :
    b ∈ step R G c ↔ b ≠ c ∧ ∃ a, a ∈ R b ∧ b ∉ G a c := by
  simp [step,List.mem_finRange]

theorem initial_semantics {q : Nat} (A : List (Fin q)) (a : Fin q) (F : Rule q) (b c : Fin q) :
    b ∈ initial A a F c ↔ b ∈ A ∧ b ≠ c ∧ b ∉ F a c := by
  simp [initial]

-- The three generic inequalities used for propagation and terminal counting.
theorem case_one (s : Nat) (hs : 2 ≤ s) :
    s*(4*s+1) < (2*s+1)*((4*s+1)-(2*s+1)) ∧ s*(4*s+1) < (2*s+1)*(2*s) := by
  have he : 4*s+1-(2*s+1) = 2*s := by omega
  rw [he]
  have h : s*(4*s+1) < s*(4*s+2) := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  have he' : (2*s+1)*(2*s) = s*(4*s+2) := by
    simp [Nat.mul_add,Nat.mul_comm,Nat.mul_left_comm]
  rw [he']
  exact ⟨h,h⟩

theorem case_two (s : Nat) (hs : 2 ≤ s) :
    s*(4*s+1) < (2*s)*((4*s+1)-(2*s)) ∧ s*(4*s+1) < (2*s)*(3*s-1) := by
  have he : 4*s+1-2*s = 2*s+1 := by omega
  rw [he]
  have h₁ : s*(4*s+1) < s*(2*(2*s+1)) := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  have h₂ : s*(4*s+1) < s*(2*(3*s-1)) := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  constructor
  · simpa only [Nat.mul_assoc,Nat.mul_comm 2 s] using h₁
  · simpa only [Nat.mul_assoc,Nat.mul_comm 2 s] using h₂

theorem case_three (s : Nat) (hs : 3 ≤ s) :
    s*(4*s+1) < (2*s-1)*((4*s+1)-(2*s-1)) ∧ s*(4*s+1) < (2*s-1)*(3*s) := by
  obtain ⟨u,rfl⟩ : ∃ u, s = u+3 := ⟨s-3,by omega⟩
  have h1 : 2*(u+3)-1 = 2*u+5 := by omega
  have h2 : 4*(u+3)+1-(2*u+5) = 2*u+8 := by omega
  rw [h1,h2]
  have hmono := Nat.mul_le_mul_left u (show u*4 ≤ u*6 by omega)
  constructor <;> simp only [Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] <;> simp <;> omega

-- Fixed edge theorem: A and B are the endpoint-safe color sets, p/r the losses.
-- The list of middle rules is in spatial order, between first and last interior vertices.
theorem fixed_edge (s : Nat) (hs : 2 ≤ s) (A B : List (Fin (4*s+1)))
    (p r : Nat) (hpr : p+r ≤ 2*s) (hp : p ≤ r)
    (ha : A.length+p=4*s) (hb : B.length+r=4*s) (hA : A.Nodup) (hB : B.Nodup)
    (a d : Fin (4*s+1)) (F L : Rule (4*s+1)) (gs : List (Rule (4*s+1)))
    (hF : ∀ a c, (F a c).length ≤ s) (hL : ∀ a c, (L a c).length ≤ s)
    (hgs : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s) :
    ∃ x y, Reach (initial A a F) gs x y ∧ y ∈ B ∧ y ∉ L x d := by
  let q := 4*s+1
  let R := initial A a F
  have gen : ∀ t : Nat, t+s+1 ≤ A.length → t ≤ q → s*q < t*(q-t) → s*q < t*B.length →
      ∃ x y, Reach R gs x y ∧ y ∈ B ∧ y ∉ L x d := by
    intro t hinit ht hstep hend
    have hd := stable R gs (initial_dense A a F hA hF hinit) hgs ht hstep
    have he := finish (List.finRange q) B (run R gs) L d hB hd
      (fun _ _ _ => List.mem_finRange _) hL (by simpa using hend)
    obtain ⟨x,y,hx,hy,hl⟩ := he
    exact ⟨x,y,(run_semantics R gs x y).mp hx,hy,hl⟩
  by_cases h1 : p+2 ≤ s
  · obtain ⟨hstep,hend⟩ := case_one s hs
    exact gen (2*s+1) (by omega) (by dsimp [q]; omega) hstep
      (Nat.lt_of_lt_of_le hend (Nat.mul_le_mul_left _ (by omega)))
  by_cases h2 : p+1 ≤ s
  · obtain ⟨hstep,hend⟩ := case_two s hs
    exact gen (2*s) (by omega) (by dsimp [q]; omega) hstep
      (Nat.lt_of_lt_of_le hend (Nat.mul_le_mul_left _ (by omega)))
  have hpe : p=s := by omega
  have hre : r=s := by omega
  by_cases h3 : 3 ≤ s
  · obtain ⟨hstep,hend⟩ := case_three s h3
    exact gen (2*s-1) (by omega) (by dsimp [q]; omega) hstep
      (Nat.lt_of_lt_of_le hend (Nat.mul_le_mul_left _ (by omega)))
  have he : s=2 := by omega
  subst p
  subst r
  subst s
  have hi : Dense 3 R := initial_dense A a F hA hF (by omega)
  cases gs with
  | nil =>
    have hh : 2*A.length < 3*B.length := by omega
    obtain ⟨x,y,hx,hy,hl⟩ := finish A B R L d hB hi (initial_support A a F) hL hh
    exact ⟨x,y,hx,hy,hl⟩
  | cons G gs =>
    have hboost : Dense 4 (step R G) := step_dense A R G hi (initial_support A a F)
      (hgs G (by simp)) (by decide) (by omega)
    have hd := stable (step R G) gs hboost (fun g hg => hgs g (by simp [hg])) (by decide) (by decide)
    obtain ⟨x,y,hx,hy,hl⟩ := finish (List.finRange 9) B (run (step R G) gs) L d hB hd
      (fun _ _ _ => List.mem_finRange _) hL (by simp; omega)
    exact ⟨x,y,(run_semantics (step R G) gs x y).mp hx,hy,hl⟩

-- More explicit existence semantics for the finite coloring trace.

def Trail {q : Nat} (a b : Fin q) : List (Rule q) → Fin q → Fin q → Prop
  | [], u,v => a=u ∧ b=v
  | G::gs, u,v => ∃ c, b≠c ∧ b ∉ G a c ∧ Trail b c gs u v

theorem trace_iff {q : Nat} (R : State q) (gs : List (Rule q)) (u v : Fin q) :
    Reach R gs u v ↔ ∃ a b, a ∈ R b ∧ Trail a b gs u v := by
  induction gs generalizing R with
  | nil => simp [Reach,Trail]
  | cons G gs ih =>
    rw [Reach, ih (step R G)]
    constructor
    · rintro ⟨b,c,h,ht⟩
      obtain ⟨hn,a,ha,hg⟩ := (step_semantics R G b c).mp h
      exact ⟨a,b,ha,c,hn,hg,ht⟩
    · rintro ⟨a,b,ha,c,hn,hg,ht⟩
      exact ⟨b,c,(step_semantics R G b c).mpr ⟨hn,a,ha,hg⟩,ht⟩

def flip {q : Nat} (G : Rule q) : Rule q := fun a b => G b a

theorem trail_append {q : Nat} (a b u v w : Fin q) (gs : List (Rule q)) (G : Rule q)
    (ht : Trail a b gs u v) (hn : v ≠ w) (hg : v ∉ G u w) : Trail a b (gs++[G]) v w := by
  induction gs generalizing a b with
  | nil =>
    obtain ⟨rfl,rfl⟩ := ht
    exact ⟨w,hn,hg,rfl,rfl⟩
  | cons H hs ih =>
    obtain ⟨c,hc,hh,htrail⟩ := ht
    exact ⟨c,hc,hh,ih b c htrail⟩

theorem trail_reverse {q : Nat} (a b u v : Fin q) (gs : List (Rule q))
    (ht : Trail a b gs u v) (hproper : a ≠ b) : Trail v u (gs.reverse.map flip) b a := by
  induction gs generalizing a b with
  | nil => obtain ⟨rfl,rfl⟩ := ht; exact ⟨rfl,rfl⟩
  | cons G gs ih =>
    obtain ⟨c,hn,hg,htrail⟩ := ht
    have hr := ih b c htrail hn
    simpa [List.reverse_cons,List.map_append,flip] using trail_append v u c b a (gs.reverse.map flip) (flip G) hr (Ne.symm hproper) hg

-- All vertices are covered, including the two adjacent endpoints.
def CycleLose {q : Nat} (E F : Rule q) (gs : List (Rule q)) (L D : Rule q) : Prop :=
  ∃ a d b c u v : Fin q, a ≠ d ∧ b ≠ a ∧ a ∉ E d b ∧ b ≠ c ∧ b ∉ F a c ∧
    Trail b c gs u v ∧ v ≠ d ∧ v ∉ L u d ∧ d ∉ D v a

def safe {q : Nat} (a : Fin q) (G : State q) : List (Fin q) :=
  (List.finRange q).filter (fun x => decide (x ≠ a ∧ a ∉ G x))

def loss {q : Nat} (a : Fin q) (G : State q) : List (Fin q) :=
  (List.finRange q).filter (fun x => decide (x ≠ a ∧ a ∈ G x))

theorem safe_len {q : Nat} (a : Fin q) (G : State q) : (safe a G).length ≤ q-1 := by
  have hn : (a::safe a G).Nodup := by
    apply List.nodup_cons.mpr
    exact ⟨by simp [safe],List.Pairwise.filter _ (List.nodup_finRange _)⟩
  have h := hn.length_le_of_subset (fun x _ => List.mem_finRange x)
  simp at h
  omega

theorem safe_loss {q : Nat} (a : Fin q) (G : State q) : q-1 ≤ (safe a G).length+(loss a G).length := by
  have sub : List.finRange q ⊆ [a] ++ safe a G ++ loss a G := by
    intro x hx
    by_cases h : x=a
    · simp [h]
    by_cases hg : a ∈ G x <;> simp [safe,loss,h,hg,List.mem_finRange]
  have hh := (List.nodup_finRange q).length_le_of_subset sub
  simp at hh
  omega

theorem lose_of_edge (s : Nat) (hs : 2 ≤ s) (E F : Rule (4*s+1)) (gs : List (Rule (4*s+1))) (L D : Rule (4*s+1))
    (a d : Fin (4*s+1)) (had : a ≠ d) (p r : Nat)
    (hp : p ≤ r) (hpr : p+r ≤ 2*s)
    (ha : (safe a (E d)).length+p=4*s) (hb : (safe d (fun x => D x a)).length+r=4*s)
    (hF : ∀ a c, (F a c).length ≤ s) (hL : ∀ a c, (L a c).length ≤ s)
    (hgs : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s) : CycleLose E F gs L D := by
  obtain ⟨u,v,hr,hv,hl⟩ := fixed_edge s hs _ _ p r hpr hp ha hb
    (List.Pairwise.filter _ (List.nodup_finRange _)) (List.Pairwise.filter _ (List.nodup_finRange _)) a d F L gs hF hL hgs
  obtain ⟨b,c,hinit,ht⟩ := (trace_iff _ _ _ _).mp hr
  obtain ⟨hbs,hbc,hf⟩ := (initial_semantics _ _ _ _ _).mp hinit
  have hb' : b ≠ a ∧ a ∉ E d b := by simpa [safe,List.mem_finRange] using hbs
  have hv' : v ≠ d ∧ d ∉ D v a := by simpa [safe,List.mem_finRange] using hv
  exact ⟨a,d,b,c,u,v,had,hb'.1,hb'.2,hbc,hf,ht,hv'.1,hl,hv'.2⟩

-- A proper initial pair remains proper through the trace.
theorem trail_end_proper {q : Nat} (a b u v : Fin q) (gs : List (Rule q)) (ht : Trail a b gs u v)
    (hab : a ≠ b) : u ≠ v := by
  induction gs generalizing a b with
  | nil => obtain ⟨rfl,rfl⟩ := ht; exact hab
  | cons G gs ih => obtain ⟨c,hn,_,ht⟩ := ht; exact ih b c ht hn

theorem cycle_reverse {q : Nat} (E F : Rule q) (gs : List (Rule q)) (L D : Rule q)
    (h : CycleLose E F gs L D) : CycleLose (flip D) (flip L) (gs.reverse.map flip) (flip F) (flip E) := by
  obtain ⟨a,d,b,c,u,v,had,hba,he,hbc,hf,ht,hvd,hl,hd⟩ := h
  exact ⟨d,a,v,u,c,b,Ne.symm had,hvd,hd,Ne.symm (trail_end_proper b c u v gs ht hbc),hl,
    trail_reverse b c u v gs ht hbc,hba,hf,he⟩

def distinct {q : Nat} (d : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun a => decide (a ≠ d))

theorem distinct_lower {q : Nat} (d : Fin q) : q-1 ≤ (distinct d).length := by
  have sub : List.finRange q ⊆ d::distinct d := by
    intro a ha
    by_cases h : a=d <;> simp [distinct,h,List.mem_finRange]
  have hh := (List.nodup_finRange q).length_le_of_subset sub
  simp at hh
  omega

def taggedLoss {q : Nat} (E D : Rule q) (ad : Fin q × Fin q) : List (Bool × Fin q) :=
  ((loss ad.1 (E ad.2)).map (fun x => (false,x))) ++
  ((loss ad.2 (fun x => D x ad.1)).map (fun x => (true,x)))

theorem tagged_nodup {q : Nat} (E D : Rule q) (ad : Fin q × Fin q) : (taggedLoss E D ad).Nodup := by
  rw [taggedLoss,List.nodup_append]
  refine ⟨?_,?_,?_⟩
  · rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun h hn => h (congrArg Prod.snd hn)) (List.Pairwise.filter _ (List.nodup_finRange _))
  · rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun h hn => h (congrArg Prod.snd hn)) (List.Pairwise.filter _ (List.nodup_finRange _))
  · intro u hu v hv he
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp hv
    exact Bool.noConfusion (congrArg Prod.fst he)

theorem choose_edge (s : Nat) (hs : 2 ≤ s) (E D : Rule (4*s+1))
    (hE : ∀ a c, (E a c).length ≤ s) (hD : ∀ a c, (D a c).length ≤ s) :
    ∃ a d, a ≠ d ∧ (loss a (E d)).length+(loss d (fun x => D x a)).length ≤ 2*s := by
  let q := 4*s+1
  let Q := List.finRange q
  let P := pairs Q distinct
  let T := pairs P (taggedLoss E D)
  let CE := Q.flatMap (fun d => Q.flatMap (fun x => (E d x).map (fun a => ((false,x),(a,d)))))
  let CD := Q.flatMap (fun a => Q.flatMap (fun x => (D x a).map (fun d => ((true,x),(a,d)))))
  have hP : P.Nodup := pairs_nodup Q distinct (List.nodup_finRange _) (fun _ => List.Pairwise.filter _ (List.nodup_finRange _))
  have hPlen : (q-1)*q ≤ P.length := by
    have hl := flat_lower Q (fun d => (distinct d).map (fun a => (a,d))) (q-1) (by simpa using fun d (_ : d∈Q) => distinct_lower d)
    simpa [P,pairs,Q] using hl
  apply Classical.byContradiction
  intro hn
  have hall : ∀ ad ∈ P, 2*s+1 ≤ (taggedLoss E D ad).length := by
    intro ad hm
    obtain ⟨d,_,hm⟩ := List.mem_flatMap.mp hm
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    have hne : a ≠ d := by simpa [distinct,List.mem_finRange] using ha
    have hh : ¬ (loss a (E d)).length+(loss d (fun x => D x a)).length ≤ 2*s := fun h => hn ⟨a,d,hne,h⟩
    simpa only [taggedLoss,List.length_append,List.length_map,Prod.fst,Prod.snd] using Nat.succ_le_of_lt (Nat.lt_of_not_ge hh)
  have htlo : (2*s+1)*P.length ≤ T.length := by
    exact flat_lower P (fun ad => (taggedLoss E D ad).map (fun x => (x,ad))) (2*s+1) (by simpa using hall)
  have hsub : T ⊆ CE++CD := by
    intro z hz
    obtain ⟨ad,_,hm⟩ := List.mem_flatMap.mp hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hm
    rcases List.mem_append.mp hx with he|hd
    · obtain ⟨b,hb,rfl⟩ := List.mem_map.mp he
      have hh : b ≠ ad.1 ∧ ad.1 ∈ E ad.2 b := by simpa [loss,List.mem_finRange] using hb
      exact List.mem_append.mpr (Or.inl (List.mem_flatMap.mpr ⟨ad.2,List.mem_finRange _,List.mem_flatMap.mpr ⟨b,List.mem_finRange _,List.mem_map.mpr ⟨ad.1,hh.2,by cases ad; rfl⟩⟩⟩))
    · obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hd
      have hh : b ≠ ad.2 ∧ ad.2 ∈ D b ad.1 := by simpa [loss,List.mem_finRange] using hb
      exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨ad.1,List.mem_finRange _,List.mem_flatMap.mpr ⟨b,List.mem_finRange _,List.mem_map.mpr ⟨ad.2,hh.2,by cases ad; rfl⟩⟩⟩))
  have hT := (pairs_nodup P (taggedLoss E D) hP (tagged_nodup E D)).length_le_of_subset hsub
  have hCE : CE.length ≤ (s*q)*q := by
    have hQ : Q.length = q := List.length_finRange
    have hbound : CE.length ≤ (s*q)*Q.length := by
      apply flat_upper Q _ (s*q)
      intro d hd
      have h := flat_upper Q (fun x => (E d x).map (fun a => ((false,x),(a,d)))) s (by simpa using fun x (_ : x∈Q) => hE d x)
      simpa [Q] using h
    rwa [hQ] at hbound
  have hCD : CD.length ≤ (s*q)*q := by
    have hQ : Q.length = q := List.length_finRange
    have hbound : CD.length ≤ (s*q)*Q.length := by
      apply flat_upper Q _ (s*q)
      intro a ha
      have h := flat_upper Q (fun x => (D x a).map (fun d => ((true,x),(a,d)))) s (by simpa using fun x (_ : x∈Q) => hD x a)
      simpa [Q] using h
    rwa [hQ] at hbound
  have hlow := Nat.le_trans (Nat.mul_le_mul_left (2*s+1) hPlen) htlo
  change T.length ≤ (CE++CD).length at hT
  simp only [List.length_append] at hT
  have hup : T.length ≤ (2*(s*q))*q := by
    rw [Nat.mul_assoc]
    omega
  have hh : ((2*s+1)*(q-1))*q ≤ (2*(s*q))*q := by
    rw [Nat.mul_assoc]
    exact Nat.le_trans hlow hup
  have hcancel := Nat.le_of_mul_le_mul_right hh (show 0<q by dsimp [q]; omega)
  have hleft : (2*s+1)*(q-1) = s*(4*(2*s+1)) := by
    have he : q-1 = 4*s := by dsimp [q]
    rw [he]; ac_rfl
  have hright : 2*(s*q) = s*(2*q) := by ac_rfl
  rw [hleft,hright] at hcancel
  have hcontra := Nat.le_of_mul_le_mul_left hcancel (show 0<s by omega)
  dsimp [q] at hcontra
  omega

-- Main statement for arbitrary local strategies on every cycle with at least four vertices.
theorem cycle_losing (s : Nat) (hs : 2 ≤ s) (E F : Rule (4*s+1)) (gs : List (Rule (4*s+1))) (L D : Rule (4*s+1))
    (hE : ∀ a c, (E a c).length ≤ s) (hF : ∀ a c, (F a c).length ≤ s)
    (hL : ∀ a c, (L a c).length ≤ s) (hD : ∀ a c, (D a c).length ≤ s)
    (hgs : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s) : CycleLose E F gs L D := by
  obtain ⟨a,d,had,hloss⟩ := choose_edge s hs E D hE hD
  let p := 4*s-(safe a (E d)).length
  let r := 4*s-(safe d (fun x => D x a)).length
  have hA := safe_len a (E d)
  have hB := safe_len d (fun x => D x a)
  have hA' := safe_loss a (E d)
  have hB' := safe_loss d (fun x => D x a)
  have ha : (safe a (E d)).length+p=4*s := by dsimp [p]; omega
  have hb : (safe d (fun x => D x a)).length+r=4*s := by dsimp [r]; omega
  have hpr : p+r ≤ 2*s := by omega
  by_cases hp : p ≤ r
  · exact lose_of_edge s hs E F gs L D a d had p r hp hpr ha hb hF hL hgs
  · have hh : CycleLose (flip D) (flip L) (gs.reverse.map flip) (flip F) (flip E) := by
      apply lose_of_edge s hs _ _ _ _ _ d a (Ne.symm had) r p (by omega) (by omega) hb ha
      · exact fun a c => hL c a
      · exact fun a c => hF c a
      · intro G hm a c
        obtain ⟨G',hg,rfl⟩ := List.mem_map.mp hm
        exact hgs G' (by simpa using hg) c a
    have hr := cycle_reverse _ _ _ _ _ hh
    have hf : ∀ G : Rule (4*s+1), flip (flip G) = G := fun _ => rfl
    simpa [hf,List.map_map,Function.comp_def] using hr

-- Triangle: the same edge averaging leaves two safe sets with too large an intersection.
theorem triangle_losing (s : Nat) (hs : 2 ≤ s) (E G D : Rule (4*s+1))
    (hE : ∀ a c, (E a c).length ≤ s) (hG : ∀ a c, (G a c).length ≤ s)
    (hD : ∀ a c, (D a c).length ≤ s) :
    ∃ a b d : Fin (4*s+1), a ≠ d ∧ b ≠ a ∧ b ≠ d ∧ a ∉ E d b ∧ b ∉ G a d ∧ d ∉ D b a := by
  obtain ⟨a,d,had,hloss⟩ := choose_edge s hs E D hE hD
  let A := safe a (E d)
  let B := safe d (fun x => D x a)
  let C := A.filter (fun x => decide (x ∉ B))
  have hA := safe_loss a (E d)
  have hB := safe_loss d (fun x => D x a)
  have hAn : A.Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hBn : B.Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hCn : C.Nodup := List.Pairwise.filter _ hAn
  have hCB : (C++B).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hCn,hBn,?_⟩
    intro u hu v hv he
    subst v
    exact (of_decide_eq_true (List.mem_filter.mp hu).2) hv
  have hc := hCB.length_le_of_subset (fun x _ => List.mem_finRange x)
  simp only [List.length_append,List.length_finRange] at hc
  apply Classical.byContradiction
  intro hn
  have sub : A ⊆ G a d ++ C := by
    intro b hb
    by_cases h : b ∈ B
    · have hba : b ≠ a ∧ a ∉ E d b := by simpa [A,safe,List.mem_finRange] using hb
      have hbd : b ≠ d ∧ d ∉ D b a := by simpa [B,safe,List.mem_finRange] using h
      have hg : b ∈ G a d := by
        apply Classical.byContradiction
        intro hng
        exact hn ⟨a,b,d,had,hba.1,hbd.1,hba.2,hng,hbd.2⟩
      exact List.mem_append.mpr (Or.inl hg)
    · exact List.mem_append.mpr (Or.inr (List.mem_filter.mpr ⟨hb,decide_eq_true h⟩))
  have ha := hAn.length_le_of_subset sub
  simp only [List.length_append] at ha
  have hg := hG a d
  change 4*s+1-1 ≤ A.length+(loss a (E d)).length at hA
  change 4*s+1-1 ≤ B.length+(loss d (fun x => D x a)).length at hB
  omega

#print axioms triangle_losing
#print axioms choose_edge
#print axioms trace_iff
#print axioms cycle_reverse
#print axioms cycle_losing
#print axioms count
#print axioms step_dense
#print axioms fixed_edge
#print axioms run_semantics
#print axioms initial_semantics
#print axioms step_semantics
end DirectorCycleUpper
