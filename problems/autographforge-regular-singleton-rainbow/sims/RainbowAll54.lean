import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RainbowAll54

-- A finite graph represented by its closed neighborhoods. Symmetry and
-- self-membership are checked separately, so the cover predicates below
-- are exactly ordinary domination, Roman domination and singleton rainbow.
structure Model (V : Type) [DecidableEq V] where
  vertices : List V
  all : ∀ v, v ∈ vertices
  nodup : vertices.Nodup
  closed : V → List V

def Dom {V : Type} [DecidableEq V] (G : Model V) (R : List V) : Prop :=
  ∀ v, ∃ u ∈ R, v ∈ G.closed u

def Roman {V : Type} [DecidableEq V] (G : Model V) (A B : List V) : Prop :=
  (∀ v ∈ A, v ∉ B) ∧ ∀ v, v ∈ B ∨ ∃ u ∈ A, v ∈ G.closed u

def Rainbow {V : Type} [DecidableEq V] (G : Model V) (R B : List V) : Prop :=
  (∀ v ∈ R, v ∉ B) ∧
  (∀ v, v ∈ B ∨ ∃ u ∈ R, v ∈ G.closed u) ∧
  (∀ v, v ∈ R ∨ ∃ u ∈ B, v ∈ G.closed u)

def Adj {V : Type} [DecidableEq V] (G : Model V) (u v : V) : Prop :=
  u ≠ v ∧ v ∈ G.closed u

theorem literal_rainbow {V : Type} [DecidableEq V] (G : Model V)
    (self : ∀ v, v ∈ G.closed v) (R B : List V) : Rainbow G R B ↔
    (∀ v ∈ R, v ∉ B) ∧ ∀ v, v ∈ R ∨ v ∈ B ∨
    ((∃ u ∈ R, Adj G u v) ∧ (∃ u ∈ B, Adj G u v)) := by
  constructor
  · intro h
    refine ⟨h.1, ?_⟩
    intro v
    by_cases hr : v ∈ R
    · exact Or.inl hr
    by_cases hb : v ∈ B
    · exact Or.inr (Or.inl hb)
    obtain ⟨u,hu,hv⟩ := (h.2.1 v).resolve_left hb
    obtain ⟨w,hw,hv'⟩ := (h.2.2 v).resolve_left hr
    exact Or.inr (Or.inr ⟨⟨u,hu,fun e => hr (e ▸ hu),hv⟩,⟨w,hw,fun e => hb (e ▸ hw),hv'⟩⟩)
  · intro h
    refine ⟨h.1, ?_, ?_⟩
    · intro v
      rcases h.2 v with hr | hb | ⟨⟨u,hu,_,hv⟩,_⟩
      · exact Or.inr ⟨v,hr,self v⟩
      · exact Or.inl hb
      · exact Or.inr ⟨u,hu,hv⟩
    · intro v
      rcases h.2 v with hr | hb | ⟨_,⟨u,hu,_,hv⟩⟩
      · exact Or.inl hr
      · exact Or.inr ⟨v,hb,self v⟩
      · exact Or.inr ⟨u,hu,hv⟩

theorem literal_roman {V : Type} [DecidableEq V] (G : Model V)
    (self : ∀ v, v ∈ G.closed v) (A B : List V) : Roman G A B ↔
    (∀ v ∈ A, v ∉ B) ∧ ∀ v, v ∈ A ∨ v ∈ B ∨ ∃ u ∈ A, Adj G u v := by
  constructor
  · intro h
    refine ⟨h.1, ?_⟩
    intro v
    by_cases ha : v ∈ A
    · exact Or.inl ha
    rcases h.2 v with hb | ⟨u,hu,hv⟩
    · exact Or.inr (Or.inl hb)
    · exact Or.inr (Or.inr ⟨u,hu,fun e => ha (e ▸ hu),hv⟩)
  · intro h
    refine ⟨h.1, ?_⟩
    intro v
    rcases h.2 v with ha | hb | ⟨u,hu,_,hv⟩
    · exact Or.inr ⟨v,ha,self v⟩
    · exact Or.inl hb
    · exact Or.inr ⟨u,hu,hv⟩

theorem literal_dom {V : Type} [DecidableEq V] (G : Model V)
    (self : ∀ v, v ∈ G.closed v) (R : List V) : Dom G R ↔
    ∀ v, v ∈ R ∨ ∃ u ∈ R, Adj G u v := by
  constructor
  · intro h v
    by_cases hr : v ∈ R
    · exact Or.inl hr
    obtain ⟨u,hu,hv⟩ := h v
    exact Or.inr ⟨u,hu,fun e => hr (e ▸ hu),hv⟩
  · intro h v
    rcases h v with hr | ⟨u,hu,_,hv⟩
    · exact ⟨v,hr,self v⟩
    · exact ⟨u,hu,hv⟩

theorem flat_len {V : Type} [DecidableEq V] (G : Model V) (d : Nat)
    (reg : ∀ v, (G.closed v).length = d+1) (R : List V) :
    (R.flatMap G.closed).length = (d+1)*R.length := by
  induction R with
  | nil => simp
  | cons a t ih =>
    rw [List.flatMap_cons, List.length_append, reg, ih]
    simp [Nat.mul_succ, Nat.add_comm]

theorem cover_bound {V : Type} [DecidableEq V] (G : Model V) (d : Nat)
    (reg : ∀ v, (G.closed v).length = d+1) (R B : List V)
    (h : ∀ v, v ∈ B ∨ ∃ u ∈ R, v ∈ G.closed u) :
    G.vertices.length ≤ (d+1)*R.length+B.length := by
  have sub : G.vertices ⊆ R.flatMap G.closed ++ B := by
    intro v _
    rcases h v with hb | ⟨u,hu,hv⟩
    · exact List.mem_append_right _ hb
    · exact List.mem_append_left _ (List.mem_flatMap.mpr ⟨u,hu,hv⟩)
  have cap := G.nodup.length_le_of_subset sub
  simpa [List.length_append, flat_len G d reg R] using cap

theorem dom_lower {V : Type} [DecidableEq V] (G : Model V) (d : Nat)
    (reg : ∀ v, (G.closed v).length = d+1) (order : G.vertices.length = 2*d+2)
    (R : List V) (h : Dom G R) : 2 ≤ R.length := by
  have h' := cover_bound G d reg R [] (fun v => Or.inr (h v))
  simp only [List.length_nil,Nat.add_zero,order] at h'
  by_cases ht : 2 ≤ R.length
  · exact ht
  exfalso
  have hl : R.length ≤ 1 := by omega
  have hh := Nat.mul_le_mul_left (d+1) hl
  simp at hh
  omega

theorem roman_lower {V : Type} [DecidableEq V] (G : Model V) (d : Nat)
    (hd : 1 ≤ d) (reg : ∀ v, (G.closed v).length = d+1)
    (order : G.vertices.length = 2*d+2) (A B : List V) (h : Roman G A B) :
    4 ≤ 2*A.length+B.length := by
  have h' := cover_bound G d reg A B h.2
  rw [order] at h'
  by_cases ht : 4 ≤ 2*A.length+B.length
  · exact ht
  exfalso
  have ha : A.length ≤ 1 := by omega
  rcases Nat.eq_zero_or_pos A.length with ha0 | hap
  · simp [ha0] at h' ht
    omega
  · have ha1 : A.length = 1 := by omega
    simp [ha1] at h' ht
    omega

theorem small_class {V : Type} [DecidableEq V] (G : Model V) (d : Nat)
    (hd : 3 ≤ d) (reg : ∀ v, (G.closed v).length = d+1)
    (order : G.vertices.length = 2*d+2) (R B : List V)
    (h : ∀ v, v ∈ B ∨ ∃ u ∈ R, v ∈ G.closed u)
    (hw : R.length+B.length ≤ 4) : 2 ≤ R.length := by
  have hc := cover_bound G d reg R B h
  rw [order] at hc
  by_cases ht : 2 ≤ R.length
  · exact ht
  exfalso
  have hl : R.length ≤ 1 := by omega
  rcases Nat.eq_zero_or_pos R.length with hz | hp
  · simp [hz] at hc hw
    omega
  · have h1 : R.length = 1 := by omega
    simp [h1] at hc hw
    omega

theorem two_list {V : Type} (R : List V) (h : R.length = 2) : ∃ a b, R=[a,b] := by
  cases R with
  | nil => simp at h
  | cons a t =>
    cases t with
    | nil => simp at h
    | cons b s =>
      have hs : s.length = 0 := by simp only [List.length_cons] at h; omega
      have he := List.eq_nil_of_length_eq_zero hs
      subst s
      exact ⟨a,b,rfl⟩

theorem rainbow_lower {V : Type} [DecidableEq V] (G : Model V) (d : Nat)
    (hd : 3 ≤ d) (reg : ∀ v, (G.closed v).length = d+1)
    (order : G.vertices.length = 2*d+2)
    (noquad : ∀ a b c e, ¬ Rainbow G [a,b] [c,e])
    (R B : List V) (h : Rainbow G R B) : 5 ≤ R.length+B.length := by
  by_cases ht : 5 ≤ R.length+B.length
  · exact ht
  exfalso
  have hr := small_class G d hd reg order R B h.2.1 (by omega)
  have hb := small_class G d hd reg order B R h.2.2 (by omega)
  obtain ⟨a,b,he⟩ := two_list R (by omega)
  obtain ⟨c,e,hf⟩ := two_list B (by omega)
  subst R B
  exact noquad a b c e h

-- The near-pair proof can use three distinct missing vertices instead of
-- calculating intersections, avoiding any cardinality assumptions.
theorem missing_three {V : Type} [DecidableEq V] (G : Model V) (a b c e x y z : V)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : x ∉ G.closed a ∧ x ∉ G.closed b)
    (hy : y ∉ G.closed a ∧ y ∉ G.closed b)
    (hz : z ∉ G.closed a ∧ z ∉ G.closed b) :
    ¬ (∀ v, v ∈ [c,e] ∨ ∃ u ∈ [a,b], v ∈ G.closed u) := by
  intro h
  have m (v : V) (hv : v ∉ G.closed a ∧ v ∉ G.closed b) : v ∈ [c,e] := by
    rcases h v with hv' | ⟨u,hu,hvu⟩
    · exact hv'
    · simp at hu
      rcases hu with hu | hu <;> subst u
      · exact (hv.1 hvu).elim
      · exact (hv.2 hvu).elim
  have cap : ([x,y,z] : List V).length ≤ ([c,e] : List V).length := by
    apply List.Nodup.length_le_of_subset
    · simp [hxy,hxz,hyz]
    · intro v hv
      simp at hv
      rcases hv with hv|hv|hv <;> subst v
      · exact m x hx
      · exact m y hy
      · exact m z hz
  simp at cap

-- A finite Boolean pair certificate over all vertices; test the two
-- covers, not just numerical invariants or an assumed optimum.
def coverB {V : Type} [DecidableEq V] (G : Model V) (a b c e : V) : Bool :=
  G.vertices.all (fun v => (v == c || v == e || (G.closed a).contains v || (G.closed b).contains v))

def quadB {V : Type} [DecidableEq V] (G : Model V) (a b c e : V) : Bool :=
  !(a==c || a==e || b==c || b==e) && coverB G a b c e && coverB G c e a b

theorem rainbow_quadB {V : Type} [DecidableEq V] (G : Model V) (a b c e : V)
    (h : Rainbow G [a,b] [c,e]) : quadB G a b c e = true := by
  have hneq (u v : V) (hu : u ∈ [a,b]) (hv : v ∈ [c,e]) : u ≠ v := by
    intro h'
    subst v
    exact h.1 u hu hv
  have cv (a b c e : V) (hc : ∀ v, v ∈ [c,e] ∨ ∃ u ∈ [a,b], v ∈ G.closed u) : coverB G a b c e = true := by
    apply List.all_eq_true.mpr
    intro v _
    rcases hc v with hv | ⟨u,hu,hv⟩
    · simp at hv
      rcases hv with hv|hv <;> subst v <;> simp
    · simp at hu
      rcases hu with hu|hu <;> subst u <;> simp [hv]
  simp [quadB,hneq a c (by simp) (by simp), hneq a e (by simp) (by simp),
    hneq b c (by simp) (by simp), hneq b e (by simp) (by simp), cv a b c e h.2.1, cv c e a b h.2.2]

#print axioms literal_rainbow
#print axioms literal_roman
#print axioms literal_dom
#print axioms cover_bound
#print axioms dom_lower
#print axioms roman_lower
#print axioms small_class
#print axioms rainbow_lower
#print axioms missing_three
#print axioms rainbow_quadB


-- Finite graph certificates for the exceptional degrees 4 through 10.
def maskModel {n : Nat} (cm : Fin n → Nat) : Model (Fin n) where
  vertices := List.finRange n
  all := List.mem_finRange
  nodup := List.nodup_finRange n
  closed u := (List.finRange n).filter (fun v => (cm u).testBit v.val)

theorem mask_mem {n : Nat} (cm : Fin n → Nat) (u v : Fin n) :
    v ∈ (maskModel cm).closed u ↔ (cm u).testBit v.val = true := by
  simp [maskModel,List.mem_finRange]

def covMask {n : Nat} (cm : Fin n → Nat) (a b c e : Fin n) : Nat :=
  cm a ||| cm b ||| 2^c.val ||| 2^e.val

def quadMask {n : Nat} (cm : Fin n → Nat) (a b c e : Fin n) : Bool :=
  !(a==c || a==e || b==c || b==e) &&
  (covMask cm a b c e == 2^n-1) && (covMask cm c e a b == 2^n-1)

theorem covMask_full {n : Nat} (cm : Fin n → Nat) (cap : ∀ v, cm v < 2^n)
    (a b c e : Fin n)
    (h : ∀ v, v ∈ [c,e] ∨ ∃ u ∈ [a,b], v ∈ (maskModel cm).closed u) :
    covMask cm a b c e = 2^n-1 := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<n
  · let v : Fin n := ⟨i,hi⟩
    change (covMask cm a b c e).testBit v.val = (2^n-1).testBit v.val
    simp only [covMask,Nat.testBit_or,Nat.testBit_two_pow,Nat.testBit_two_pow_sub_one]
    rw [show decide (v.val<n) = true by simp [v,hi]]
    rcases h v with hv | ⟨u,hu,hv⟩
    · simp at hv
      rcases hv with he | he
      · have hvv := congrArg Fin.val he; simp [hvv.symm]
      · have hvv := congrArg Fin.val he; simp [hvv.symm]
    · have hp := (mask_mem cm u v).mp hv
      simp at hu
      rcases hu with he | he <;> subst u <;> simp [hp]
  · have pow : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    have h' : covMask cm a b c e < 2^n := by
      apply Nat.or_lt_two_pow
      · apply Nat.or_lt_two_pow
        · exact Nat.or_lt_two_pow (cap a) (cap b)
        · exact Nat.pow_lt_pow_right (by decide) c.isLt
      · exact Nat.pow_lt_pow_right (by decide) e.isLt
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le h' pow),Nat.testBit_two_pow_sub_one]
    simp [hi]

theorem mask_noquad {n : Nat} (cm : Fin n → Nat) (cap : ∀ v, cm v < 2^n)
    (check : ∀ a b c e, quadMask cm a b c e = false) :
    ∀ a b c e, ¬ Rainbow (maskModel cm) [a,b] [c,e] := by
  intro a b c e h
  have ne (u v : Fin n) (hu : u ∈ [a,b]) (hv : v ∈ [c,e]) : u ≠ v := by
    intro eq
    subst v
    exact h.1 u hu hv
  have hc : quadMask cm a b c e = true := by
    simp [quadMask,ne a c (by simp) (by simp),ne a e (by simp) (by simp),
      ne b c (by simp) (by simp),ne b e (by simp) (by simp),
      covMask_full cm cap a b c e h.2.1,covMask_full cm cap c e a b h.2.2]
  rw [check] at hc
  contradiction

def domB {V : Type} [DecidableEq V] (G : Model V) (R : List V) : Bool :=
  G.vertices.all (fun v => R.any (fun u => (G.closed u).contains v))

def rainB {V : Type} [DecidableEq V] (G : Model V) (R B : List V) : Bool :=
  R.all (fun v => !B.contains v) &&
  G.vertices.all (fun v => B.contains v || R.any (fun u => (G.closed u).contains v)) &&
  G.vertices.all (fun v => R.contains v || B.any (fun u => (G.closed u).contains v))

theorem domB_correct {V : Type} [DecidableEq V] (G : Model V) (R : List V) :
    domB G R = true ↔ Dom G R := by
  simp [domB,Dom,List.all_eq_true,List.any_eq_true,G.all]

theorem rainB_correct {V : Type} [DecidableEq V] (G : Model V) (R B : List V) :
    rainB G R B = true ↔ Rainbow G R B := by
  simp [rainB,Rainbow,List.all_eq_true,List.any_eq_true,G.all,and_assoc]

-- Paths are literal adjacency paths, with no numerical connectivity oracle.
def walk {V : Type} [DecidableEq V] (G : Model V) : List V → Bool
  | a::b::t => (a != b) && (G.closed a).contains b && walk G (b::t)
  | _ => true

def rootPaths {V : Type} [DecidableEq V] (G : Model V) (root : V) (p : V → List V) : Prop :=
  ∀ v, (p v).head? = some root ∧ (p v).getLast? = some v ∧ walk G (p v) = true

structure Exact {V : Type} [DecidableEq V] (G : Model V) (d : Nat) : Prop where
  order : G.vertices.length = 2*d+2
  self : ∀ v, v ∈ G.closed v
  symm : ∀ u v, (v ∈ G.closed u ↔ u ∈ G.closed v)
  distinct_closed : ∀ v, (G.closed v).Nodup
  reg : ∀ v, (G.closed v).length = d+1
  connected : ∃ root p, rootPaths G root p
  dom_upper : ∃ R : List V, R.length=2 ∧ Dom G R
  dom_lower : ∀ R : List V, Dom G R → 2 ≤ R.length
  roman_upper : ∃ A B : List V, 2*A.length+B.length=4 ∧ Roman G A B
  roman_lower : ∀ A B : List V, Roman G A B → 4 ≤ 2*A.length+B.length
  rainbow_upper : ∃ R B : List V, R.length+B.length=5 ∧ Rainbow G R B
  rainbow_lower : ∀ R B : List V, Rainbow G R B → 5 ≤ R.length+B.length

theorem exact_of_data {V : Type} [DecidableEq V] (G : Model V) (d : Nat) (hd : 3≤d)
    (order : G.vertices.length = 2*d+2)
    (self : ∀ v, v ∈ G.closed v) (symm : ∀ u v, v ∈ G.closed u ↔ u ∈ G.closed v)
    (nd : ∀ v, (G.closed v).Nodup) (reg : ∀ v, (G.closed v).length = d+1)
    (conn : ∃ root p, rootPaths G root p)
    (a b : V) (_ab : a ≠ b) (hdom : Dom G [a,b])
    (R B : List V) (w : R.length+B.length=5) (hr : Rainbow G R B)
    (noquad : ∀ a b c e, ¬ Rainbow G [a,b] [c,e]) : Exact G d := by
  refine ⟨order,self,symm,nd,reg,conn,⟨[a,b],rfl,hdom⟩,dom_lower G d reg order,
    ⟨[a,b],[],rfl,?_,?_⟩,roman_lower G d (by omega) reg order,⟨R,B,w,hr⟩,rainbow_lower G d hd reg order noquad⟩
  · simp
  · intro v; exact Or.inr (hdom v)


def missing {V : Type} [DecidableEq V] (G : Model V) (a b : V) : List V :=
  G.vertices.filter (fun v => !(G.closed a).contains v && !(G.closed b).contains v)

theorem near_of_cover {V : Type} [DecidableEq V] (G : Model V) (a b c e : V)
    (h : ∀ v, v ∈ [c,e] ∨ ∃ u ∈ [a,b], v ∈ G.closed u) :
    (missing G a b).length ≤ 2 := by
  have sub : missing G a b ⊆ [c,e] := by
    intro v hv
    have hn := (List.mem_filter.mp hv).2
    simp at hn
    rcases h v with hb | ⟨u,hu,hv'⟩
    · exact hb
    · simp at hu
      rcases hu with hu|hu <;> subst u
      · exact (hn.1 hv').elim
      · exact (hn.2 hv').elim
  have nd : (missing G a b).Nodup := (List.filter_sublist ..).nodup G.nodup
  simpa using nd.length_le_of_subset sub

theorem mask_noquad_pairs {n : Nat} (cm : Fin n → Nat) (cap : ∀ v, cm v < 2^n)
    (pairs : List (Fin n × Fin n))
    (complete : ∀ a b, (missing (maskModel cm) a b).length ≤ 2 → (a,b) ∈ pairs)
    (check : pairs.all (fun p => pairs.all (fun q => !(quadMask cm p.1 p.2 q.1 q.2))) = true) :
    ∀ a b c e, ¬ Rainbow (maskModel cm) [a,b] [c,e] := by
  intro a b c e h
  have hab := complete a b (near_of_cover (maskModel cm) a b c e h.2.1)
  have hce := complete c e (near_of_cover (maskModel cm) c e a b h.2.2)
  have hc := List.all_eq_true.mp (List.all_eq_true.mp check (a,b) hab) (c,e) hce
  simp at hc
  have ne (u v : Fin n) (hu : u ∈ [a,b]) (hv : v ∈ [c,e]) : u ≠ v := by
    intro eq
    subst v
    exact h.1 u hu hv
  have h' : quadMask cm a b c e = true := by
    simp [quadMask,ne a c (by simp) (by simp),ne a e (by simp) (by simp),
      ne b c (by simp) (by simp),ne b e (by simp) (by simp),
      covMask_full cm cap a b c e h.2.1,covMask_full cm cap c e a b h.2.2]
  rw [h'] at hc
  contradiction

def cm4 (v : Fin 10) : Nat :=
  match v.val with
  | 0 => 295
  | 1 => 595
  | 2 => 421
  | 3 => 632
  | 4 => 410
  | 5 => 557
  | 6 => 458
  | 7 => 724
  | 8 => 341
  | _ => 682
def path4 (v : Fin 10) : List (Fin 10) :=
  match v.val with
  | 0 => [8, 0]
  | 1 => [8, 0, 1]
  | 2 => [8, 2]
  | 3 => [8, 4, 3]
  | 4 => [8, 4]
  | 5 => [8, 0, 5]
  | 6 => [8, 6]
  | 7 => [8, 2, 7]
  | 8 => [8]
  | _ => [8, 0, 1, 9]
def pairs4 : List (Fin 10 × Fin 10) := [(0,1), (0,3), (0,4), (0,6), (0,7), (0,9), (1,0), (1,2), (1,4), (1,5), (1,6), (1,9), (2,1), (2,3), (2,4), (2,6), (2,7), (2,9), (3,0), (3,2), (3,4), (3,6), (3,8), (4,0), (4,1), (4,2), (4,3), (4,5), (4,7), (4,8), (5,1), (5,4), (5,6), (5,7), (5,8), (6,0), (6,1), (6,2), (6,3), (6,5), (6,7), (6,8), (7,0), (7,2), (7,4), (7,5), (7,6), (7,9), (8,3), (8,4), (8,5), (8,6), (8,9), (9,0), (9,1), (9,2), (9,7), (9,8)]
theorem exact4 : Exact (maskModel cm4) 4 := by
  apply exact_of_data (maskModel cm4) 4 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨8,path4,by unfold rootPaths; decide⟩ 8 9 (by decide)
    ((domB_correct _ _).mp (by decide)) [1, 2] [0, 3, 4] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm4 (by decide) pairs4 (by decide) (by decide)
#print axioms exact4

def cm5 (v : Fin 12) : Nat :=
  match v.val with
  | 0 => 1237
  | 1 => 2962
  | 2 => 1445
  | 3 => 2904
  | 4 => 1083
  | 5 => 2868
  | 6 => 1737
  | 7 => 2247
  | 8 => 1326
  | 9 => 2666
  | 10 => 1365
  | _ => 2730
def path5 (v : Fin 12) : List (Fin 12) :=
  match v.val with
  | 0 => [10, 0]
  | 1 => [10, 4, 1]
  | 2 => [10, 2]
  | 3 => [10, 4, 3]
  | 4 => [10, 4]
  | 5 => [10, 2, 5]
  | 6 => [10, 6]
  | 7 => [10, 0, 7]
  | 8 => [10, 8]
  | 9 => [10, 6, 9]
  | 10 => [10]
  | _ => [10, 0, 7, 11]
def pairs5 : List (Fin 12 × Fin 12) := [(0,1), (0,3), (0,5), (0,8), (0,9), (0,11), (1,0), (1,2), (1,4), (1,6), (1,8), (1,10), (2,1), (2,3), (2,9), (2,11), (3,0), (3,2), (3,4), (3,7), (3,8), (4,1), (4,3), (4,5), (4,7), (5,0), (5,4), (5,6), (5,7), (6,1), (6,5), (6,8), (7,3), (7,4), (7,5), (7,8), (8,0), (8,1), (8,3), (8,6), (8,7), (9,0), (9,2), (9,10), (10,1), (10,9), (10,11), (11,0), (11,2), (11,10)]
theorem exact5 : Exact (maskModel cm5) 5 := by
  apply exact_of_data (maskModel cm5) 5 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨10,path5,by unfold rootPaths; decide⟩ 10 11 (by decide)
    ((domB_correct _ _).mp (by decide)) [0, 1] [2, 3, 5] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm5 (by decide) pairs5 (by decide) (by decide)
#print axioms exact5

def cm6 (v : Fin 14) : Nat :=
  match v.val with
  | 0 => 7239
  | 1 => 10383
  | 2 => 4383
  | 3 => 8766
  | 4 => 5244
  | 5 => 10488
  | 6 => 4593
  | 7 => 9186
  | 8 => 6084
  | 9 => 12168
  | 10 => 7953
  | 11 => 11811
  | 12 => 5461
  | _ => 10922
def path6 (v : Fin 14) : List (Fin 14) :=
  match v.val with
  | 0 => [12, 0]
  | 1 => [12, 0, 1]
  | 2 => [12, 2]
  | 3 => [12, 2, 3]
  | 4 => [12, 4]
  | 5 => [12, 4, 5]
  | 6 => [12, 6]
  | 7 => [12, 6, 7]
  | 8 => [12, 8]
  | 9 => [12, 8, 9]
  | 10 => [12, 10]
  | 11 => [12, 0, 11]
  | 12 => [12]
  | _ => [12, 0, 1, 13]
def pairs6 : List (Fin 14 × Fin 14) := [(0,3), (0,5), (0,7), (0,9), (0,13), (1,4), (1,6), (1,8), (1,10), (1,12), (2,5), (2,7), (2,9), (2,11), (2,13), (3,0), (3,6), (3,8), (3,10), (3,12), (4,1), (4,7), (4,9), (4,11), (4,13), (5,0), (5,2), (5,8), (5,10), (5,12), (6,1), (6,3), (6,9), (6,11), (6,13), (7,0), (7,2), (7,4), (7,10), (7,12), (8,1), (8,3), (8,5), (8,11), (8,13), (9,0), (9,2), (9,4), (9,6), (9,12), (10,1), (10,3), (10,5), (10,7), (10,13), (11,2), (11,4), (11,6), (11,8), (11,12), (12,1), (12,3), (12,5), (12,7), (12,9), (12,11), (12,13), (13,0), (13,2), (13,4), (13,6), (13,8), (13,10), (13,12)]
theorem exact6 : Exact (maskModel cm6) 6 := by
  apply exact_of_data (maskModel cm6) 6 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨12,path6,by unfold rootPaths; decide⟩ 12 13 (by decide)
    ((domB_correct _ _).mp (by decide)) [12, 13] [0, 2, 7] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm6 (by decide) pairs6 (by decide) (by decide)
#print axioms exact6

def cm7 (v : Fin 16) : Nat :=
  match v.val with
  | 0 => 29223
  | 1 => 42063
  | 2 => 18591
  | 3 => 37182
  | 4 => 25212
  | 5 => 34041
  | 6 => 18930
  | 7 => 37860
  | 8 => 26568
  | 9 => 36753
  | 10 => 24354
  | 11 => 48708
  | 12 => 31881
  | 13 => 47379
  | 14 => 21845
  | _ => 43690
def path7 (v : Fin 16) : List (Fin 16) :=
  match v.val with
  | 0 => [14, 0]
  | 1 => [14, 0, 1]
  | 2 => [14, 2]
  | 3 => [14, 2, 3]
  | 4 => [14, 4]
  | 5 => [14, 0, 5]
  | 6 => [14, 6]
  | 7 => [14, 2, 7]
  | 8 => [14, 8]
  | 9 => [14, 0, 9]
  | 10 => [14, 10]
  | 11 => [14, 2, 11]
  | 12 => [14, 12]
  | 13 => [14, 0, 13]
  | 14 => [14]
  | _ => [14, 0, 1, 15]
def pairs7 : List (Fin 16 × Fin 16) := [(0,5), (0,9), (1,6), (1,10), (2,7), (2,11), (3,8), (3,12), (4,9), (4,13), (5,0), (5,10), (6,1), (6,11), (7,2), (7,12), (8,3), (8,13), (9,0), (9,4), (10,1), (10,5), (11,2), (11,6), (12,3), (12,7), (13,4), (13,8), (14,15), (15,14)]
theorem exact7 : Exact (maskModel cm7) 7 := by
  apply exact_of_data (maskModel cm7) 7 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨14,path7,by unfold rootPaths; decide⟩ 14 15 (by decide)
    ((domB_correct _ _).mp (by decide)) [14, 15] [0, 1, 6] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm7 (by decide) pairs7 (by decide) (by decide)
#print axioms exact7

def cm8 (v : Fin 18) : Nat :=
  match v.val with
  | 0 => 123151
  | 1 => 180767
  | 2 => 99391
  | 3 => 133247
  | 4 => 69886
  | 5 => 139772
  | 6 => 82936
  | 7 => 165872
  | 8 => 69601
  | 9 => 139202
  | 10 => 81796
  | 11 => 163592
  | 12 => 130576
  | 13 => 195617
  | 14 => 129091
  | 15 => 192647
  | 16 => 87381
  | _ => 174762
def path8 (v : Fin 18) : List (Fin 18) :=
  match v.val with
  | 0 => [16, 0]
  | 1 => [16, 0, 1]
  | 2 => [16, 2]
  | 3 => [16, 0, 3]
  | 4 => [16, 4]
  | 5 => [16, 2, 5]
  | 6 => [16, 6]
  | 7 => [16, 4, 7]
  | 8 => [16, 8]
  | 9 => [16, 6, 9]
  | 10 => [16, 10]
  | 11 => [16, 8, 11]
  | 12 => [16, 12]
  | 13 => [16, 0, 13]
  | 14 => [16, 14]
  | 15 => [16, 0, 15]
  | 16 => [16]
  | _ => [16, 0, 1, 17]
def pairs8 : List (Fin 18 × Fin 18) := [(0,7), (0,9), (1,8), (1,10), (2,9), (2,11), (3,10), (3,12), (4,11), (4,13), (5,12), (5,14), (6,13), (6,15), (7,0), (7,14), (8,1), (8,15), (9,0), (9,2), (10,1), (10,3), (11,2), (11,4), (12,3), (12,5), (13,4), (13,6), (14,5), (14,7), (15,6), (15,8), (16,17), (17,16)]
theorem exact8 : Exact (maskModel cm8) 8 := by
  apply exact_of_data (maskModel cm8) 8 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨16,path8,by unfold rootPaths; decide⟩ 16 17 (by decide)
    ((domB_correct _ _).mp (by decide)) [16, 17] [0, 2, 9] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm8 (by decide) pairs8 (by decide) (by decide)
#print axioms exact8

def cm9 (v : Fin 20) : Nat :=
  match v.val with
  | 0 => 495695
  | 1 => 729247
  | 2 => 409919
  | 3 => 557695
  | 4 => 328958
  | 5 => 657916
  | 6 => 267257
  | 7 => 534514
  | 8 => 282596
  | 9 => 565192
  | 10 => 343952
  | 11 => 687904
  | 12 => 327233
  | 13 => 654466
  | 14 => 522500
  | 15 => 782857
  | 16 => 517139
  | 17 => 772135
  | 18 => 349525
  | _ => 699050
def path9 (v : Fin 20) : List (Fin 20) :=
  match v.val with
  | 0 => [18, 0]
  | 1 => [18, 0, 1]
  | 2 => [18, 2]
  | 3 => [18, 0, 3]
  | 4 => [18, 4]
  | 5 => [18, 2, 5]
  | 6 => [18, 6]
  | 7 => [18, 4, 7]
  | 8 => [18, 8]
  | 9 => [18, 6, 9]
  | 10 => [18, 10]
  | 11 => [18, 8, 11]
  | 12 => [18, 12]
  | 13 => [18, 10, 13]
  | 14 => [18, 14]
  | 15 => [18, 0, 15]
  | 16 => [18, 16]
  | 17 => [18, 0, 17]
  | 18 => [18]
  | _ => [18, 0, 1, 19]
def pairs9 : List (Fin 20 × Fin 20) := [(0,7), (0,11), (1,8), (1,12), (2,9), (2,13), (3,10), (3,14), (4,11), (4,15), (5,12), (5,16), (6,13), (6,17), (7,0), (7,14), (8,1), (8,15), (9,2), (9,16), (10,3), (10,17), (11,0), (11,4), (12,1), (12,5), (13,2), (13,6), (14,3), (14,7), (15,4), (15,8), (16,5), (16,9), (17,6), (17,10), (18,19), (19,18)]
theorem exact9 : Exact (maskModel cm9) 9 := by
  apply exact_of_data (maskModel cm9) 9 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨18,path9,by unfold rootPaths; decide⟩ 18 19 (by decide)
    ((domB_correct _ _).mp (by decide)) [18, 19] [0, 1, 8] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm9 (by decide) pairs9 (by decide) (by decide)
#print axioms exact9

def cm10 (v : Fin 22) : Nat :=
  match v.val with
  | 0 => 2032671
  | 1 => 3016767
  | 2 => 1839231
  | 3 => 2629887
  | 4 => 1065471
  | 5 => 2130942
  | 6 => 1116156
  | 7 => 2232312
  | 8 => 1318896
  | 9 => 2637792
  | 10 => 1081281
  | 11 => 2162562
  | 12 => 1179396
  | 13 => 2358792
  | 14 => 1571856
  | 15 => 3143712
  | 16 => 2093121
  | 17 => 3137667
  | 18 => 2081031
  | 19 => 3113487
  | 20 => 1398101
  | _ => 2796202
def path10 (v : Fin 22) : List (Fin 22) :=
  match v.val with
  | 0 => [20, 0]
  | 1 => [20, 0, 1]
  | 2 => [20, 2]
  | 3 => [20, 0, 3]
  | 4 => [20, 4]
  | 5 => [20, 2, 5]
  | 6 => [20, 6]
  | 7 => [20, 4, 7]
  | 8 => [20, 8]
  | 9 => [20, 6, 9]
  | 10 => [20, 10]
  | 11 => [20, 8, 11]
  | 12 => [20, 12]
  | 13 => [20, 10, 13]
  | 14 => [20, 14]
  | 15 => [20, 12, 15]
  | 16 => [20, 16]
  | 17 => [20, 0, 17]
  | 18 => [20, 18]
  | 19 => [20, 0, 19]
  | 20 => [20]
  | _ => [20, 0, 1, 21]
def pairs10 : List (Fin 22 × Fin 22) := [(0,9), (0,11), (1,10), (1,12), (2,11), (2,13), (3,12), (3,14), (4,13), (4,15), (5,14), (5,16), (6,15), (6,17), (7,16), (7,18), (8,17), (8,19), (9,0), (9,18), (10,1), (10,19), (11,0), (11,2), (12,1), (12,3), (13,2), (13,4), (14,3), (14,5), (15,4), (15,6), (16,5), (16,7), (17,6), (17,8), (18,7), (18,9), (19,8), (19,10), (20,21), (21,20)]
theorem exact10 : Exact (maskModel cm10) 10 := by
  apply exact_of_data (maskModel cm10) 10 (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
    ⟨20,path10,by unfold rootPaths; decide⟩ 20 21 (by decide)
    ((domB_correct _ _).mp (by decide)) [20, 21] [0, 2, 11] (by decide)
    ((rainB_correct _ _ _).mp (by decide))
  exact mask_noquad_pairs cm10 (by decide) pairs10 (by decide) (by decide)
#print axioms exact10


end RainbowAll54
