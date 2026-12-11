import Std

namespace CatenaryModules60

/-- A finite chain with the stated oriented edge restriction. -/
inductive Path {X : Type} (E : X → X → Prop) : X → X → Prop where
  | refl (a : X) : Path E a a
  | step {a b c : X} : E a b → Path E b c → Path E a c

namespace Path
variable {X Y : Type} {E F : X → X → Prop}

theorem append {a b c : X} (p : Path E a b) (q : Path E b c) : Path E a c := by
  induction p with
  | refl _ => exact q
  | step e _ ih => exact .step e (ih q)

theorem map {G : Y → Y → Prop} (f : X → Y) (H : ∀ a b, E a b → G (f a) (f b))
    {a b : X} (p : Path E a b) : Path G (f a) (f b) := by
  induction p with
  | refl a => exact .refl _
  | @step a b c e _ ih => exact .step (H a b e) ih

theorem replace (H : ∀ a b, E a b → Path F a b) {a b : X} (p : Path E a b) :
    Path F a b := by
  induction p with
  | refl a => exact .refl a
  | @step a b c e _ ih => exact (H a b e).append ih
end Path

/-- Local criterion for an admissible pair to have a chain at threshold N.
    E contains the fiber/length constraints, D the actual distance. -/
def Edge {X : Type} (E : X → X → Prop) (D : X → X → Nat) (N : Nat) : X → X → Prop :=
  fun a b => E a b ∧ D a b <= N

def LowerEdge {X : Type} (E : X → X → Prop) (D : X → X → Nat) (n : Nat) : X → X → Prop :=
  fun a b => E a b ∧ D a b < n

/-- This is the nonredundant-pair characterization. Crucially, a chain
    that is shorter in distance need not yet be an N-chain; strong
    induction refines every edge. The statement also works for directed
    monotone paths, not only equivalence relations. -/
theorem refinement {X : Type} (E : X → X → Prop) (D : X → X → Nat) (N : Nat) :
    (∀ a b, E a b → Path (Edge E D N) a b) ↔
    (∀ a b, E a b → N < D a b → Path (LowerEdge E D (D a b)) a b) := by
  constructor
  · intro H a b he hn
    exact (H a b he).map id (fun x y h => ⟨h.1, by have hd := h.2; change D x y < D a b; omega⟩)
  · intro H
    have aux : ∀ n : Nat, ∀ a b, D a b = n → E a b → Path (Edge E D N) a b := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro a b hn he
        by_cases hb : n <= N
        · exact .step ⟨he,by omega⟩ (.refl b)
        · have p := H a b he (by omega)
          apply p.replace
          intro x y hxy
          exact ih (D x y) (by have h := hxy.2; omega) x y rfl hxy.1
    intro a b he
    exact aux (D a b) a b rfl he

/-- For homogeneous chains the permitted length cap is the maximum
    endpoint length, rather than a fixed global cap. Restrict once to an
    arbitrary cap L and use refinement. Every replacement has its own cap
    <= L. -/
def CapEdge {X : Type} (E : X → X → Prop) (len : X → Nat) (L : Nat) : X → X → Prop :=
  fun a b => E a b ∧ len a <= L ∧ len b <= L

theorem homogeneousRefinement {X : Type} (E : X → X → Prop)
    (D : X → X → Nat) (len : X → Nat) (N : Nat) :
    (∀ a b, E a b → Path (Edge (CapEdge E len (max (len a) (len b))) D N) a b) ↔
    (∀ a b, E a b → N < D a b →
       Path (LowerEdge (CapEdge E len (max (len a) (len b))) D (D a b)) a b) := by
  constructor
  · intro H a b he hn
    exact (H a b he).map id (fun x y h => ⟨h.1, by have hd := h.2; change D x y < D a b; omega⟩)
  · intro H a b he
    let L := max (len a) (len b)
    refine (refinement (CapEdge E len L) D N).mpr ?_ a b ?_
    · intro x y hxy hn
      have p := H x y hxy.1 hn
      exact p.map id (fun u v h => ⟨⟨h.1.1,by change len u <= L; have := h.1.2.1; have := hxy.2.1; have := hxy.2.2; omega,
          by change len v <= L; have := h.1.2.2; have := hxy.2.1; have := hxy.2.2; omega⟩,h.2⟩)
    · exact ⟨he,by dsimp [L]; omega,by dsimp [L]; omega⟩

/-- Exact adjacent-length reduction for monotone catenary chains. -/
def MonEdge {X : Type} (F : X → Prop) (D : X → X → Nat)
    (len : X → Nat) (N : Nat) : X → X → Prop :=
  fun a b => F a ∧ F b ∧ len a <= len b ∧ D a b <= N

def EqEdge {X : Type} (F : X → Prop) (D : X → X → Nat)
    (len : X → Nat) (N : Nat) : X → X → Prop :=
  fun a b => F a ∧ F b ∧ len a = len b ∧ D a b <= N

def Adjacent {X : Type} (F : X → Prop) (len : X → Nat) (l u : Nat) : Prop :=
  l < u ∧ (∃ x, F x ∧ len x = l) ∧ (∃ y, F y ∧ len y = u) ∧
  ¬ ∃ z, F z ∧ l < len z ∧ len z < u

theorem monLength {X : Type} {F : X → Prop} {D : X → X → Nat}
    {len : X → Nat} {N : Nat} {a b : X}
    (p : Path (MonEdge F D len N) a b) : len a <= len b := by
  induction p with
  | refl _ => exact Nat.le_refl _
  | step h _ ih => have h1 := h.2.2.1; omega

theorem equalize {X : Type} {F : X → Prop} {D : X → X → Nat}
    {len : X → Nat} {N : Nat} {a b : X}
    (p : Path (MonEdge F D len N) a b) (he : len a = len b) :
    Path (EqEdge F D len N) a b := by
  induction p with
  | refl a => exact .refl a
  | @step a c b h p ih =>
    have h1 := h.2.2.1
    have h2 := monLength p
    exact .step ⟨h.1,h.2.1,by omega,h.2.2.2⟩ (ih (by omega))

theorem crossing {X : Type} {F : X → Prop} {D : X → X → Nat}
    {len : X → Nat} {N : Nat} {a b : X}
    (p : Path (MonEdge F D len N) a b) (l u : Nat)
    (ha : len a = l) (hb : len b = u) (hadj : Adjacent F len l u) :
    ∃ x y, F x ∧ F y ∧ len x = l ∧ len y = u ∧ D x y <= N := by
  induction p with
  | refl a => have h := hadj.1; omega
  | @step a c b h p ih =>
    have h1 := h.2.2.1
    have h2 := monLength p
    by_cases hc : len c = l
    · exact ih hc hb
    · have hcu : len c = u := by
        by_cases hc' : len c = u
        · exact hc'
        · exfalso
          exact hadj.2.2.2 ⟨c,h.2.1,by omega,by omega⟩
      exact ⟨a,c,h.1,h.2.1,ha,hcu,h.2.2.2⟩

theorem equal_to_mon {X : Type} {F : X → Prop} {D : X → X → Nat}
    {len : X → Nat} {N : Nat} {a b : X}
    (p : Path (EqEdge F D len N) a b) : Path (MonEdge F D len N) a b := by
  exact p.map id (fun x y h => ⟨h.1,h.2.1,Nat.le_of_eq h.2.2.1,h.2.2.2⟩)

theorem monotoneIffAdjacent {X : Type} (F : X → Prop) (D : X → X → Nat)
    (len : X → Nat) (N : Nat) :
    (∀ a b, F a → F b → len a <= len b → Path (MonEdge F D len N) a b) ↔
    ((∀ a b, F a → F b → len a = len b → Path (EqEdge F D len N) a b) ∧
      ∀ l u, Adjacent F len l u →
        ∃ x y, F x ∧ F y ∧ len x = l ∧ len y = u ∧ D x y <= N) := by
  constructor
  · intro H
    constructor
    · intro a b ha hb he
      exact equalize (H a b ha hb (Nat.le_of_eq he)) he
    · intro l u h
      obtain ⟨a,ha,hal⟩ := h.2.1
      obtain ⟨b,hb,hbu⟩ := h.2.2.1
      exact crossing (H a b ha hb (by have := h.1; omega)) l u hal hbu h
  · rintro ⟨He,Ha⟩
    have aux : ∀ n : Nat, ∀ a b, F a → F b → len a <= len b →
        len b-len a=n → Path (MonEdge F D len N) a b := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro a b hfa hfb hab hn
        by_cases h : len a = len b
        · exact equal_to_mon (He a b hfa hfb h)
        · by_cases mid : ∃ c, F c ∧ len a < len c ∧ len c < len b
          · obtain ⟨c,hfc,hac,hcb⟩ := mid
            exact (ih (len c-len a) (by omega) a c hfa hfc (by omega) rfl).append
              (ih (len b-len c) (by omega) c b hfc hfb (by omega) rfl)
          · have hadj : Adjacent F len (len a) (len b) :=
              ⟨by omega,⟨a,hfa,rfl⟩,⟨b,hfb,rfl⟩,mid⟩
            obtain ⟨x,y,hfx,hfy,hxl,hyl,hxy⟩ := Ha (len a) (len b) hadj
            have p := equal_to_mon (He a x hfa hfx (by omega))
            have q := equal_to_mon (He y b hfy hfb hyl)
            exact p.append (.step ⟨hfx,hfy,by omega,hxy⟩ q)
    intro a b hfa hfb hab
    exact aux (len b-len a) a b hfa hfb hab rfl

/-- Factorization vectors and literal distance of Definition 6.1. -/
abbrev Vec (r : Nat) := Fin r → Nat

def len {r : Nat} (a : Vec r) : Nat := (List.ofFn a).sum

def add {r : Nat} (a b : Vec r) : Vec r := fun i => a i+b i

def rem {r : Nat} (a b : Vec r) : Vec r := fun i => a i-min (a i) (b i)

def distance {r : Nat} (a b : Vec r) : Nat := max (len (rem a b)) (len (rem b a))

theorem len_add {r : Nat} (a b : Vec r) : len (add a b) = len a+len b := by
  induction r with
  | zero => simp [len,List.ofFn_zero]
  | succ r ih =>
    simp only [len,List.ofFn_succ,List.sum_cons,add] at *
    have h := ih (fun i => a i.succ) (fun i => b i.succ)
    change (List.ofFn (fun i : Fin r => a i.succ+b i.succ)).sum =
      (List.ofFn (fun i : Fin r => a i.succ)).sum + (List.ofFn (fun i : Fin r => b i.succ)).sum at h
    omega

theorem rem_add {r : Nat} (a b c : Vec r) : rem (add a c) (add b c) = rem a b := by
  funext i
  simp only [rem,add]
  omega

theorem dist_add {r : Nat} (a b c : Vec r) :
    distance (add a c) (add b c) = distance a b := by
  simp only [distance,rem_add]

theorem len_order_add {r : Nat} (a b c : Vec r) :
    len (add a c) <= len (add b c) ↔ len a <= len b := by
  simp only [len_add]; omega

theorem len_eq_add {r : Nat} (a b c : Vec r) :
    len (add a c) = len (add b c) ↔ len a = len b := by
  simp only [len_add]; omega

theorem len_cap_add {r : Nat} (a b x c : Vec r) :
    len (add x c) <= max (len (add a c)) (len (add b c)) ↔
    len x <= max (len a) (len b) := by
  simp only [len_add]; omega

/-- Finite generation: removing the coordinatewise gcd leaves bounded,
    disjoint residual vectors, and recovers the original pair by translation. -/
def common {r : Nat} (a b : Vec r) : Vec r := fun i => min (a i) (b i)

theorem pair_decomposition {r : Nat} (a b : Vec r) :
    add (rem a b) (common a b) = a ∧ add (rem b a) (common a b) = b ∧
    (∀ i, min (rem a b i) (rem b a i) = 0) := by
  refine ⟨?_,?_,?_⟩
  · funext i; simp only [add,rem,common]; omega
  · funext i; simp only [add,rem,common]; omega
  · intro i; simp only [rem]; omega

theorem residual_len_bound {r : Nat} (a b : Vec r) :
    len (rem a b) <= distance a b ∧ len (rem b a) <= distance a b := by
  unfold distance
  omega

theorem coordinate_len_bound {r : Nat} (a : Vec r) (i : Fin r) : a i <= len a := by
  have H : ∀ (xs : List Nat) (n : Nat), n ∈ xs → n <= xs.sum := by
    intro xs
    induction xs with
    | nil => simp
    | cons x xs ih =>
      intro n hn
      simp only [List.mem_cons] at hn
      simp only [List.sum_cons]
      rcases hn with rfl | hn
      · omega
      · have := ih n hn; omega
  exact H (List.ofFn a) (a i) (List.mem_ofFn.mpr ⟨i,rfl⟩)

theorem dist_self {r : Nat} (a : Vec r) : distance a a = 0 := by
  have h : rem a a = (fun _ => 0) := by funext i; simp [rem]
  rw [distance,h]
  have hz : ∀ r : Nat, len (fun _ : Fin r => 0) = 0 := by
    intro r
    induction r with
    | zero => simp [len,List.ofFn_zero]
    | succ r ih => simp [len,List.ofFn_succ] at *; exact ih
  simp [hz]

/-- The factorization degree map is allowed to be any additive map, so
    this argument also admits finite torsion in the grading monoid. -/
def FiberEdge {r : Nat} {G : Type} (π : Vec r → G) (n : G)
    (E : Vec r → Vec r → Prop) : Vec r → Vec r → Prop :=
  fun a b => π a = n ∧ π b = n ∧ E a b

theorem chain_translate {r : Nat} {G : Type} [Add G] (π : Vec r → G)
    (hπ : ∀ a b, π (add a b) = π a + π b)
    (E F : Vec r → Vec r → Prop) (n : G) (N : Nat) (a b c : Vec r)
    (hE : ∀ x y, E x y → F (add x c) (add y c))
    (p : Path (Edge (FiberEdge π n E) distance N) a b) :
    Path (Edge (FiberEdge π (n+π c) F) distance N) (add a c) (add b c) := by
  apply p.map (fun x => add x c)
  intro x y he
  refine ⟨⟨?_,?_,hE x y he.1.2.2⟩,?_⟩
  · rw [hπ,he.1.1]
  · rw [hπ,he.1.2.1]
  · simpa only [dist_add] using he.2

/-- Tame redundancy translates because a factorization containing the
    distinguished atom still contains it after adding a common vector. -/
def TameCloser {r : Nat} {G : Type} (π : Vec r → G) (i : Fin r)
    (j : Nat) (a : Vec r) : Prop :=
  ∃ b : Vec r, π b = π a ∧ 0 < b i ∧ distance a b < j

theorem tame_translate {r : Nat} {G : Type} [Add G] (π : Vec r → G)
    (hπ : ∀ a b, π (add a b) = π a + π b)
    (i : Fin r) (j : Nat) (a c : Vec r) (H : TameCloser π i j a) :
    TameCloser π i j (add a c) := by
  obtain ⟨b,hb,hi,hd⟩ := H
  refine ⟨add b c,?_,?_,?_⟩
  · rw [hπ,hπ,hb]
  · simp only [add]; omega
  · simpa only [dist_add] using hd

theorem tame_nonredundant_source {r : Nat} {G : Type} (π : Vec r → G)
    (i : Fin r) (j : Nat) (a : Vec r) (hj : 0 < j)
    (H : ¬ TameCloser π i j a) : a i = 0 := by
  by_cases hn : a i = 0
  · exact hn
  · exfalso
    apply H
    exact ⟨a,rfl,by omega,by simpa only [dist_self] using hj⟩

end CatenaryModules60

#print axioms CatenaryModules60.refinement
#print axioms CatenaryModules60.homogeneousRefinement
#print axioms CatenaryModules60.len_add
#print axioms CatenaryModules60.dist_add
#print axioms CatenaryModules60.len_order_add
#print axioms CatenaryModules60.len_eq_add
#print axioms CatenaryModules60.len_cap_add
#print axioms CatenaryModules60.pair_decomposition
#print axioms CatenaryModules60.residual_len_bound
#print axioms CatenaryModules60.coordinate_len_bound
#print axioms CatenaryModules60.chain_translate
#print axioms CatenaryModules60.tame_translate
#print axioms CatenaryModules60.tame_nonredundant_source
#print axioms CatenaryModules60.monotoneIffAdjacent
