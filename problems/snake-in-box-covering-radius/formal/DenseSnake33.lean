import Std

namespace DenseSnake33
set_option linter.unusedVariables false

-- V n denotes binary strings of length n+1, with the low bit first.
abbrev V : Nat → Type
  | 0 => Bool
  | n+1 => Bool × V n

def adj : (n : Nat) → V n → V n → Prop
  | 0, x, y => x ≠ y
  | n+1, x, y => (x.1 ≠ y.1 ∧ x.2 = y.2) ∨ (x.1 = y.1 ∧ adj n x.2 y.2)

def parity : (n : Nat) → V n → Bool
  | 0, x => x
  | n+1, x => xor x.1 (parity n x.2)

def first : (n : Nat) → V n → Bool
  | 0, x => x
  | n+1, x => x.1

def toggle : (n : Nat) → V n → V n
  | 0, x => !x
  | n+1, x => (!x.1, x.2)

theorem adj_symm (n : Nat) (x y : V n) : adj n x y → adj n y x := by
  induction n with
  | zero => exact Ne.symm
  | succ n ih =>
    rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
    simp only [adj] at *
    intro h
    rcases h with h | h
    · exact Or.inl ⟨Ne.symm h.1, h.2.symm⟩
    · exact Or.inr ⟨h.1.symm, ih _ _ h.2⟩

theorem adj_irrefl (n : Nat) (x : V n) : ¬ adj n x x := by
  induction n with
  | zero => exact fun h => h rfl
  | succ n ih =>
    rcases x with ⟨a,u⟩
    simp only [adj, ne_eq, not_true_eq_false, false_and, true_and, false_or]
    exact ih u

theorem toggle_invol (n : Nat) (x : V n) : toggle n (toggle n x) = x := by
  cases n with
  | zero => cases x <;> rfl
  | succ n => rcases x with ⟨a,u⟩; cases a <;> rfl

theorem toggle_adj (n : Nat) (x : V n) : adj n x (toggle n x) := by
  cases n with
  | zero => cases x <;> simp [adj, toggle]
  | succ n => rcases x with ⟨a,u⟩; cases a <;> exact Or.inl ⟨by simp [toggle], rfl⟩

theorem parity_flip (n : Nat) (x y : V n) (h : adj n x y) : parity n x ≠ parity n y := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
    rcases h with h | h
    · rcases h with ⟨hab, huv⟩; change u = v at huv; subst v
      cases a <;> cases b <;> simp_all [parity, Bool.xor]
    · rcases h with ⟨hab, huv⟩; change a = b at hab; subst b
      have hp := ih u v huv
      cases a <;> simp_all [parity, Bool.xor]

-- The two alternating matchings in a cyclic reflected Gray traversal.
-- At dimension 1 the two parallel matching labels have the same endpoints.
def mate : (n : Nat) → V n → V n
  | 0, x => !x
  | n+1, x => (x.1, if x.1 then toggle n x.2 else mate n x.2)

theorem mate_invol (n : Nat) (x : V n) : mate n (mate n x) = x := by
  induction n with
  | zero => cases x <;> rfl
  | succ n ih =>
    rcases x with ⟨a,u⟩; cases a
    · simp [mate, ih] <;> rfl
    · simp [mate, toggle_invol] <;> rfl

theorem mate_adj (n : Nat) (x : V n) : adj n x (mate n x) := by
  induction n with
  | zero => cases x <;> simp [adj, mate]
  | succ n ih =>
    rcases x with ⟨a,u⟩; cases a
    · exact Or.inr ⟨rfl, ih u⟩
    · exact Or.inr ⟨rfl, toggle_adj n u⟩

theorem mate_same_first (n : Nat) (x : V (n+1)) : (mate (n+1) x).1 = x.1 := rfl

theorem matchings_distinct (n : Nat) (x : V (n+1)) : mate (n+1) x ≠ toggle (n+1) x := by
  rcases x with ⟨a,u⟩
  cases a <;> intro h <;> have he := congrArg Prod.fst h <;> contradiction

-- Three secondary colors suffice to avoid the two deeper edges.
abbrev Color := Bool × Fin 3

def pick (a b : Fin 3) : Fin 3 :=
  if a ≠ 0 ∧ b ≠ 0 then 0 else if a ≠ 1 ∧ b ≠ 1 then 1 else 2

theorem pick_avoids : ∀ a b : Fin 3, pick a b ≠ a ∧ pick a b ≠ b := by decide

def col : (n : Nat) → V n → Color
  | 0, _ => (false,0)
  | 1, (false,w) => col 0 w
  | 1, (true,_) => (false,1)
  | n+2, (false,w) => col (n+1) w
  | n+2, (true,(b,z)) => (parity n z,
      pick (col (n+1) (false,z)).2 (col (n+1) (true,z)).2)

theorem col_mate (n : Nat) (x : V n) : col n (mate n x) = col n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rcases x with ⟨a,b⟩; cases a <;> cases b <;> rfl
    | succ n =>
      rcases x with ⟨a,⟨b,z⟩⟩
      cases a
      · exact ih (b,z)
      · cases b <;> rfl

theorem col_strong (n : Nat) (x y : V n) (h : adj n x y) (hc : col n x = col n y) : mate n x = y := by
  induction n with
  | zero => cases x <;> cases y <;> simp_all [adj, mate] <;> first | contradiction | rfl
  | succ n ih =>
    cases n with
    | zero =>
      rcases x with ⟨a,b⟩; rcases y with ⟨c,d⟩
      cases a <;> cases b <;> cases c <;> cases d <;> simp_all [adj,col,mate,toggle] <;> first | contradiction | rfl
    | succ n =>
      rcases x with ⟨a,⟨b,u⟩⟩; rcases y with ⟨c,⟨d,v⟩⟩
      rcases h with h | h
      · rcases h with ⟨hac,huv⟩
        have hd : b=d := congrArg Prod.fst huv
        have hv : u=v := congrArg Prod.snd huv
        subst d; subst v
        cases a <;> cases c
        · exact False.elim (hac rfl)
        · have hs := congrArg Prod.snd hc
          cases b
          · exact False.elim ((pick_avoids (col (n+1) (false,u)).2 (col (n+1) (true,u)).2).1 hs.symm)
          · exact False.elim ((pick_avoids (col (n+1) (false,u)).2 (col (n+1) (true,u)).2).2 hs.symm)
        · have hs := congrArg Prod.snd hc
          cases b
          · exact False.elim ((pick_avoids (col (n+1) (false,u)).2 (col (n+1) (true,u)).2).1 hs)
          · exact False.elim ((pick_avoids (col (n+1) (false,u)).2 (col (n+1) (true,u)).2).2 hs)
        · exact False.elim (hac rfl)
      · rcases h with ⟨hac,huv⟩; change a = c at hac; subst c
        cases a
        · have he := ih (b,u) (d,v) huv hc
          exact congrArg (fun w : V (n+1) => ((false,w) : V (n+2))) he
        · rcases huv with huv | huv
          · rcases huv with ⟨hbd,huv⟩; change u = v at huv; subst v
            cases b <;> cases d <;> simp_all [mate,toggle]
          · rcases huv with ⟨hbd,huv⟩; change b = d at hbd; subst d
            have hs := congrArg Prod.fst hc
            exact False.elim (parity_flip n u v huv hs)

-- Connectivity of the two matchings, proved by contraction of first-bit pairs.
inductive Reach {X : Type} (R : X → X → Prop) : X → X → Prop
  | refl (x) : Reach R x x
  | step {x y z} : R x y → Reach R y z → Reach R x z

theorem Reach.trans {X : Type} {R : X → X → Prop} {x y z : X}
    (h : Reach R x y) (k : Reach R y z) : Reach R x z := by
  induction h with
  | refl => exact k
  | step hxy _ ih => exact Reach.step hxy (ih k)

def baseEdge (n : Nat) (x y : V n) : Prop := toggle n x = y ∨ mate n x = y

theorem baseEdge_symm (n : Nat) (x y : V n) (h : baseEdge n x y) : baseEdge n y x := by
  rcases h with h | h <;> subst y
  · exact Or.inl (toggle_invol n x)
  · exact Or.inr (mate_invol n x)

theorem reach_flip (n : Nat) (a b : Bool) (x : V n) :
    Reach (baseEdge (n+1)) (a,x) (b,x) := by
  cases a <;> cases b
  · exact .refl _
  · exact .step (Or.inl rfl) (.refl _)
  · exact .step (Or.inl rfl) (.refl _)
  · exact .refl _

theorem base_connected (n : Nat) (x y : V n) : Reach (baseEdge n) x y := by
  induction n with
  | zero =>
    cases x <;> cases y
    · exact .refl _
    · exact .step (Or.inl rfl) (.refl _)
    · exact .step (Or.inl rfl) (.refl _)
    · exact .refl _
  | succ n ih =>
    rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
    have h := ih u v
    have hl : Reach (baseEdge (n+1)) (false,u) (false,v) := by
      induction h with
      | refl => exact .refl _
      | step hxy _ ihw =>
        rcases hxy with he | he
        · exact (reach_flip n false true _).trans
              (.step (Or.inr (by simp [mate,he] <;> rfl))
                ((reach_flip n true false _).trans ihw))
        · exact .step (Or.inr (by simp [mate,he] <;> rfl)) ihw
    exact (reach_flip n a false u).trans (hl.trans (reach_flip n false b v))

-- Four tag bits. A-ports are antipodal; B-ports enumerate the six weight-2 words.
abbrev Tag := V 3

def weight (t : Tag) : Nat := t.1.toNat + t.2.1.toNat + t.2.2.1.toNat + t.2.2.2.toNat

def A (b : Bool) : Tag := (b,b,b,b)

def B (c : Color) : Tag :=
  match c.1, c.2.val with
  | false,0 => (true,true,false,false)
  | false,1 => (true,false,true,false)
  | false,_ => (true,false,false,true)
  | true,0 => (false,true,true,false)
  | true,1 => (false,true,false,true)
  | true,_ => (false,false,true,true)

-- A finite tag search, checked for all six colors and both A types.
def tags : List Tag := [
  (false,false,false,false),(false,false,false,true),(false,false,true,false),(false,false,true,true),
  (false,true,false,false),(false,true,false,true),(false,true,true,false),(false,true,true,true),
  (true,false,false,false),(true,false,false,true),(true,false,true,false),(true,false,true,true),
  (true,true,false,false),(true,true,false,true),(true,true,true,false),(true,true,true,true)]

def adjBool : (n : Nat) → V n → V n → Bool
  | 0,x,y => x != y
  | n+1,x,y => ((x.1 != y.1) && eqBool n x.2 y.2) || ((x.1 == y.1) && adjBool n x.2 y.2)
where eqBool : (n : Nat) → V n → V n → Bool
  | 0,x,y => x == y
  | n+1,x,y => (x.1 == y.1) && eqBool n x.2 y.2

theorem eqBool_correct (n : Nat) (x y : V n) : adjBool.eqBool n x y = true ↔ x=y := by
  induction n with
  | zero => simp [adjBool.eqBool]
  | succ n ih =>
    rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
    simp [adjBool.eqBool, ih]

theorem adjBool_correct (n : Nat) (x y : V n) : adjBool n x y = true ↔ adj n x y := by
  induction n with
  | zero => simp [adjBool,adj]
  | succ n ih =>
    rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
    simp [adjBool,adj,ih,eqBool_correct]

def mids (a : Bool) (c : Color) : List Tag :=
  tags.filter (fun t => adjBool 3 t (A a) && adjBool 3 t (B c))

def mid1 (a : Bool) (c : Color) : Tag := (mids a c)[0]!
def mid2 (a : Bool) (c : Color) : Tag := (mids a c)[1]!

def okMid (a : Bool) (c : Color) (t : Tag) : Bool :=
  adjBool 3 (A a) t && adjBool 3 t (B c) && (weight t == if a then 3 else 1)

-- Use finite enumeration of the small tag domain, with kernel reduction.
theorem mid1_ok : ∀ a : Bool, ∀ b : Bool, ∀ i : Fin 3, okMid a (b,i) (mid1 a (b,i)) = true := by decide
theorem mid2_ok : ∀ a : Bool, ∀ b : Bool, ∀ i : Fin 3, okMid a (b,i) (mid2 a (b,i)) = true := by decide
theorem mids_distinct : ∀ a : Bool, ∀ b : Bool, ∀ i : Fin 3, mid1 a (b,i) ≠ mid2 a (b,i) := by decide
theorem A_weight (a : Bool) : weight (A a) = if a then 4 else 0 := by cases a <;> rfl
theorem B_weight : ∀ b : Bool, ∀ i : Fin 3, weight (B (b,i)) = 2 := by decide
theorem B_injective_aux : ∀ a b : Bool, ∀ i j : Fin 3, B (a,i) = B (b,j) → (a,i) = (b,j) := by decide
theorem B_injective (c d : Color) : B c = B d → c = d := B_injective_aux c.1 d.1 c.2 d.2

theorem A_injective (a b : Bool) (h : A a = A b) : a=b := congrArg Prod.fst h

theorem A_B_nonadj : ∀ a b : Bool, ∀ i : Fin 3, adjBool 3 (A a) (B (b,i)) = false := by decide

def aType (n : Nat) (x : V (n+1)) : Bool := parity n x.2

def portA (n : Nat) (x : V (n+1)) : Tag := A (aType n x)
def portB (n : Nat) (x : V (n+1)) : Tag := B (col (n+1) x)

def middle (n : Nat) (x : V (n+1)) : Tag :=
  let t := mid1 (aType n x) (col (n+1) x)
  if x.1 && (t == mid1 (aType n x) (col (n+1) (false,x.2))) then
    mid2 (aType n x) (col (n+1) x)
  else t

theorem middle_ok (n : Nat) (x : V (n+1)) : okMid (aType n x) (col (n+1) x) (middle n x) = true := by
  simp only [middle]
  split
  · exact mid2_ok _ _ _
  · exact mid1_ok _ _ _

theorem middle_adjA (n : Nat) (x : V (n+1)) : adj 3 (portA n x) (middle n x) := by
  have h := middle_ok n x
  simp only [okMid,Bool.and_eq_true] at h
  exact (adjBool_correct _ _ _).mp h.1.1

theorem middle_adjB (n : Nat) (x : V (n+1)) : adj 3 (middle n x) (portB n x) := by
  have h := middle_ok n x
  simp only [okMid,Bool.and_eq_true] at h
  exact (adjBool_correct _ _ _).mp h.1.2

theorem middle_weight (n : Nat) (x : V (n+1)) : weight (middle n x) = if aType n x then 3 else 1 := by
  have h := middle_ok n x
  simp only [okMid,Bool.and_eq_true,beq_iff_eq] at h
  exact h.2

theorem middle_across_toggle (n : Nat) (x : V (n+1)) : middle n x ≠ middle n (toggle (n+1) x) := by
  rcases x with ⟨a,u⟩
  have h : middle n (false,u) ≠ middle n (true,u) := by
    change mid1 (parity n u) (col (n+1) (false,u)) ≠ middle n (true,u)
    unfold middle
    simp only [aType, Bool.true_and]
    split
    · rename_i h
      have he := (beq_iff_eq.mp h)
      rw [← he]
      exact mids_distinct _ _ _
    · rename_i h
      intro he
      exact h (beq_iff_eq.mpr he.symm)
  cases a
  · exact h
  · exact Ne.symm h


theorem portA_eq (n : Nat) (x y : V (n+1)) (h : adj (n+1) x y) :
    portA n x = portA n y ↔ toggle (n+1) x = y := by
  rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
  rcases h with h | h
  · rcases h with ⟨hab,huv⟩; change u=v at huv; subst v
    cases a <;> cases b <;> first | exact False.elim (hab rfl) | exact ⟨fun _ => rfl, fun _ => rfl⟩
  · rcases h with ⟨hab,huv⟩; change a=b at hab; subst b
    constructor
    · intro he
      exact False.elim (parity_flip n u v huv (A_injective _ _ he))
    · intro he
      have hb := congrArg Prod.fst he
      cases a <;> contradiction

theorem portB_eq (n : Nat) (x y : V (n+1)) (h : adj (n+1) x y) :
    portB n x = portB n y ↔ mate (n+1) x = y := by
  constructor
  · intro he
    exact col_strong _ _ _ h (B_injective _ _ he)
  · intro he; subst y
    unfold portB
    rw [col_mate]

theorem middle_ne (n : Nat) (x y : V (n+1)) (h : adj (n+1) x y) : middle n x ≠ middle n y := by
  rcases x with ⟨a,u⟩; rcases y with ⟨b,v⟩
  rcases h with h | h
  · rcases h with ⟨hab,huv⟩; change u=v at huv; subst v
    cases a <;> cases b <;> first | exact False.elim (hab rfl) | exact middle_across_toggle n _
  · rcases h with ⟨hab,huv⟩; change a=b at hab; subst b
    intro he
    have hw := congrArg weight he
    rw [middle_weight, middle_weight] at hw
    have hp := parity_flip n u v huv
    change parity n u ≠ parity n v at hp
    change (if parity n u then 3 else 1) = (if parity n v then 3 else 1) at hw
    cases hu : parity n u <;> cases hv : parity n v <;> simp_all

inductive Role | a | m | b deriving DecidableEq

def tag (n : Nat) (x : V (n+1)) : Role → Tag
  | .a => portA n x
  | .m => middle n x
  | .b => portB n x

theorem tag_weight (n : Nat) (x : V (n+1)) (r : Role) :
    weight (tag n x r) = match r with
    | .a => if aType n x then 4 else 0
    | .m => if aType n x then 3 else 1
    | .b => 2 := by
  cases r
  · exact A_weight _
  · exact middle_weight _ _
  · exact B_weight _ _

theorem tag_roles (n : Nat) (x y : V (n+1)) (r s : Role)
    (h : tag n x r = tag n y s) : r=s := by
  have hw := congrArg weight h
  rw [tag_weight, tag_weight] at hw
  cases r <;> cases s <;> cases hx : aType n x <;> cases hy : aType n y <;> simp_all

theorem no_AB (n : Nat) (x : V (n+1)) : ¬ adj 3 (portA n x) (portB n x) := by
  intro h
  have he := (adjBool_correct _ _ _).mpr h
  rw [portA, portB, A_B_nonadj] at he
  contradiction

theorem tag_adj (n : Nat) (x : V (n+1)) (r s : Role) :
    adj 3 (tag n x r) (tag n x s) ↔
    (r = .m ∧ (s = .a ∨ s = .b)) ∨ (s = .m ∧ (r = .a ∨ r = .b)) := by
  have hmA := adj_symm _ _ _ (middle_adjA n x)
  have hbM := adj_symm _ _ _ (middle_adjB n x)
  have hBA : ¬ adj 3 (portB n x) (portA n x) := fun h => no_AB n x (adj_symm _ _ _ h)
  cases r <;> cases s <;> simp [tag, adj_irrefl, middle_adjA, middle_adjB, no_AB, hmA, hbM, hBA]

def cartAdj {X Y : Type} (R : X → X → Prop) (S : Y → Y → Prop) (u v : X × Y) : Prop :=
  (u.1 = v.1 ∧ S u.2 v.2) ∨ (R u.1 v.1 ∧ u.2 = v.2)

def embed (n : Nat) (p : V (n+1) × Role) : V (n+1) × Tag := (p.1, tag n p.1 p.2)

theorem embed_injective (n : Nat) (p q : V (n+1) × Role) (h : embed n p = embed n q) : p=q := by
  rcases p with ⟨x,r⟩; rcases q with ⟨y,s⟩
  have he : x=y := congrArg Prod.fst h
  have hr : r=s := tag_roles n x y r s (congrArg Prod.snd h)
  subst y; subst s; rfl

def liftedAdj (n : Nat) (p q : V (n+1) × Role) : Prop :=
  cartAdj (adj (n+1)) (adj 3) (embed n p) (embed n q)

def nbr1 (n : Nat) (p : V (n+1) × Role) : V (n+1) × Role :=
  match p.2 with
  | .a => (p.1,.m)
  | .m => (p.1,.a)
  | .b => (p.1,.m)
def nbr2 (n : Nat) (p : V (n+1) × Role) : V (n+1) × Role :=
  match p.2 with
  | .a => (toggle (n+1) p.1,.a)
  | .m => (p.1,.b)
  | .b => (mate (n+1) p.1,.b)

theorem lifted_forward (n : Nat) (p q : V (n+1) × Role) (h : liftedAdj n p q) :
    q = nbr1 n p ∨ q = nbr2 n p := by
  rcases p with ⟨x,r⟩; rcases q with ⟨y,s⟩
  rcases h with h | h
  · rcases h with ⟨he,h⟩; change x=y at he; subst y
    have hh := (tag_adj n x r s).mp h
    cases r <;> cases s <;> simp_all [nbr1,nbr2]
  · rcases h with ⟨ha,he⟩
    have hs : r=s := tag_roles n x y r s he
    subst s
    cases r
    · right
      have hh := (portA_eq n x y ha).mp he
      exact congrArg (fun z : V (n+1) => (z,Role.a)) hh.symm
    · exact False.elim (middle_ne n x y ha he)
    · right
      have hh := (portB_eq n x y ha).mp he
      exact congrArg (fun z : V (n+1) => (z,Role.b)) hh.symm

theorem lifted_nbr1 (n : Nat) (p : V (n+1) × Role) : liftedAdj n p (nbr1 n p) := by
  rcases p with ⟨x,r⟩
  cases r
  · exact Or.inl ⟨rfl,middle_adjA n x⟩
  · exact Or.inl ⟨rfl,adj_symm _ _ _ (middle_adjA n x)⟩
  · exact Or.inl ⟨rfl,adj_symm _ _ _ (middle_adjB n x)⟩

theorem lifted_nbr2 (n : Nat) (p : V (n+1) × Role) : liftedAdj n p (nbr2 n p) := by
  rcases p with ⟨x,r⟩
  cases r
  · exact Or.inr ⟨toggle_adj _ _, (portA_eq n x _ (toggle_adj _ _)).mpr rfl⟩
  · exact Or.inl ⟨rfl,middle_adjB n x⟩
  · exact Or.inr ⟨mate_adj _ _, (portB_eq n x _ (mate_adj _ _)).mpr rfl⟩

theorem nbr_distinct (n : Nat) (p : V (n+1) × Role) : nbr1 n p ≠ nbr2 n p := by
  rcases p with ⟨x,r⟩
  cases r <;> intro he <;> have h := congrArg Prod.snd he <;> contradiction

theorem exact_neighbours (n : Nat) (p q : V (n+1) × Role) :
    liftedAdj n p q ↔ q = nbr1 n p ∨ q = nbr2 n p := by
  constructor
  · exact lifted_forward n p q
  · intro h; rcases h with h | h <;> subst q
    · exact lifted_nbr1 n p
    · exact lifted_nbr2 n p

theorem fiber_to_A (n : Nat) (x : V (n+1)) (r : Role) : Reach (liftedAdj n) (x,r) (x,.a) := by
  cases r
  · exact .refl _
  · exact .step (lifted_nbr1 n _) (.refl _)
  · exact .step (lifted_nbr1 n _) (.step (lifted_nbr1 n _) (.refl _))

theorem fiber_from_A (n : Nat) (x : V (n+1)) (r : Role) : Reach (liftedAdj n) (x,.a) (x,r) := by
  cases r
  · exact .refl _
  · exact .step (lifted_nbr1 n _) (.refl _)
  · exact .step (lifted_nbr1 n _) (.step (lifted_nbr2 n _) (.refl _))

theorem lift_base_reach (n : Nat) (x y : V (n+1)) (h : Reach (baseEdge (n+1)) x y) :
    Reach (liftedAdj n) (x,.a) (y,.a) := by
  induction h with
  | refl => exact .refl _
  | @step u v w huv _ ih =>
    rcases huv with he | he
    · have hstep : liftedAdj n (u,.a) (v,.a) := by
        rw [← he]; exact lifted_nbr2 n (u,.a)
      exact .step hstep ih
    · have hstep : liftedAdj n (u,.b) (v,.b) := by
        rw [← he]; exact lifted_nbr2 n (u,.b)
      exact (fiber_from_A n u .b).trans (.step hstep ((fiber_to_A n v .b).trans ih))

theorem lifted_connected (n : Nat) (p q : V (n+1) × Role) : Reach (liftedAdj n) p q := by
  exact (fiber_to_A n p.1 p.2).trans ((lift_base_reach n p.1 q.1 (base_connected _ _ _)).trans (fiber_from_A n q.1 q.2))


def Near2 {X : Type} (R : X → X → Prop) (x y : X) : Prop :=
  x=y ∨ R x y ∨ ∃ z, R x z ∧ R z y

def Near1 {X : Type} (R : X → X → Prop) (x y : X) : Prop := x=y ∨ R x y

def near1Bool (n : Nat) (x y : V n) : Bool := adjBool.eqBool n x y || adjBool n x y

def tagNear2Bool (x y : Tag) : Bool :=
  near1Bool 3 x y || tags.any (fun z => adjBool 3 x z && adjBool 3 z y)

theorem near1Bool_correct (n : Nat) (x y : V n) : near1Bool n x y = true ↔ Near1 (adj n) x y := by
  simp [near1Bool, Near1, adjBool_correct, eqBool_correct]

theorem tagNear2_sound (x y : Tag) (h : tagNear2Bool x y = true) : Near2 (adj 3) x y := by
  simp only [tagNear2Bool,Bool.or_eq_true] at h
  rcases h with h | h
  · rcases (near1Bool_correct _ _ _).mp h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · obtain ⟨z,_,hz⟩ := List.any_eq_true.mp h
    simp only [Bool.and_eq_true] at hz
    exact Or.inr (Or.inr ⟨z,(adjBool_correct _ _ _).mp hz.1,(adjBool_correct _ _ _).mp hz.2⟩)

theorem tagCoverFinite : ∀ a b c d e : Bool,
    tagNear2Bool (b,c,d,e) (A a) || near1Bool 3 (b,c,d,e) (A (!a)) = true := by decide

theorem tagCover (a : Bool) (t : Tag) : Near2 (adj 3) t (A a) ∨ Near1 (adj 3) t (A (!a)) := by
  rcases t with ⟨b,c,d,e⟩
  have h := tagCoverFinite a b c d e
  rw [Bool.or_eq_true] at h
  exact h.imp (tagNear2_sound _ _) ((near1Bool_correct _ _ _).mp)

theorem cubeProduct_dense (n : Nat) (p : V (n+1) × Tag) :
    ∃ q : V (n+1) × Role, Near2 (cartAdj (adj (n+1)) (adj 3)) p (embed n q) := by
  rcases p with ⟨x,t⟩
  rcases tagCover (aType n x) t with h | h
  · refine ⟨(x,.a),?_⟩
    rcases h with h | h | ⟨z,h1,h2⟩
    · exact Or.inl (congrArg (fun u : Tag => (x,u)) h)
    · exact Or.inr (Or.inl (Or.inl ⟨rfl,h⟩))
    · exact Or.inr (Or.inr ⟨(x,z),Or.inl ⟨rfl,h1⟩,Or.inl ⟨rfl,h2⟩⟩)
  · let y : V (n+1) := (x.1,toggle n x.2)
    have he : adj (n+1) x y := Or.inr ⟨rfl,toggle_adj n x.2⟩
    have hp : aType n y = !(aType n x) := by
      have hn := parity_flip n x.2 (toggle n x.2) (toggle_adj n x.2)
      change aType n x ≠ aType n y at hn
      cases hx : aType n x <;> cases hy : aType n y <;> simp_all
    refine ⟨(y,.a),?_⟩
    have ht : portA n y = A (!(aType n x)) := congrArg A hp
    change Near2 _ (x,t) (y,portA n y)
    rw [ht]
    rcases h with h | h
    · exact Or.inr (Or.inl (Or.inr ⟨he,h⟩))
    · exact Or.inr (Or.inr ⟨(y,t),Or.inr ⟨he,rfl⟩,Or.inl ⟨rfl,h⟩⟩)

-- A nonempty connected induced subgraph with exactly two neighbours at every
-- vertex is precisely one cycle on a finite simple ambient graph. Near2 is
-- the literal closed radius-two neighbourhood, not a density surrogate.
def DenseCycle {X : Type} (R : X → X → Prop) (P : X → Prop) : Prop :=
  (∃ x, P x) ∧
  (∀ x, P x → ∃ y z, P y ∧ P z ∧ y≠z ∧ ∀ w, P w → (R x w ↔ w=y ∨ w=z)) ∧
  (∀ x y, P x → P y → Reach (fun a b => P a ∧ P b ∧ R a b) x y) ∧
  (∀ x, ∃ y, P y ∧ Near2 R x y)

theorem image_reach {X Y : Type} (R : Y → Y → Prop) (f : X → Y) (u v : X)
    (h : Reach (fun a b => R (f a) (f b)) u v) :
    Reach (fun a b => (∃ x, f x=a) ∧ (∃ x, f x=b) ∧ R a b) (f u) (f v) := by
  induction h with
  | refl => exact .refl _
  | @step a b c hab _ ih => exact .step ⟨⟨a,rfl⟩,⟨b,rfl⟩,hab⟩ ih

theorem image_cycle {X Y : Type} (R : Y → Y → Prop) (f : X → Y) (start : X)
    (g h : X → X)
    (hinj : ∀ x y, f x = f y → x=y)
    (hne : ∀ x, g x ≠ h x)
    (hedge : ∀ x y, R (f x) (f y) ↔ y=g x ∨ y=h x)
    (hconn : ∀ x y, Reach (fun a b => R (f a) (f b)) x y)
    (hdense : ∀ y, ∃ x, Near2 R y (f x)) : DenseCycle R (fun y => ∃ x, f x=y) := by
  refine ⟨⟨f start,start,rfl⟩,?_,?_,?_⟩
  · intro y hy
    obtain ⟨x,rfl⟩ := hy
    refine ⟨f (g x), f (h x),⟨g x,rfl⟩,⟨h x,rfl⟩,fun he => hne x (hinj _ _ he),?_⟩
    intro w hw
    obtain ⟨v,rfl⟩ := hw
    rw [hedge]
    constructor
    · exact fun hz => hz.imp (congrArg f) (congrArg f)
    · exact fun hz => hz.imp (hinj _ _) (hinj _ _)
  · intro a b ha hb
    obtain ⟨x,rfl⟩ := ha; obtain ⟨y,rfl⟩ := hb
    exact image_reach R f x y (hconn x y)
  · intro y
    obtain ⟨x,hx⟩ := hdense y
    exact ⟨f x,⟨x,rfl⟩,hx⟩

-- Flatten the four tag bits followed by the base bits. The index on V is
-- dimension minus one, so this is the ordinary (n+6)-dimensional cube.
def flat (n : Nat) (p : V (n+1) × Tag) : V (n+5) :=
  (p.2.1,p.2.2.1,p.2.2.2.1,p.2.2.2.2,p.1)

def unflat (n : Nat) (v : V (n+5)) : V (n+1) × Tag :=
  (v.2.2.2.2,(v.1,v.2.1,v.2.2.1,v.2.2.2.1))

theorem unflat_flat (n : Nat) (p : V (n+1) × Tag) : unflat n (flat n p)=p := by
  rcases p with ⟨u,a,b,c,d⟩; rfl

theorem flat_unflat (n : Nat) (v : V (n+5)) : flat n (unflat n v)=v := by
  rcases v with ⟨a,b,c,d,u⟩; rfl

theorem flat_adj (n : Nat) (p q : V (n+1) × Tag) :
    adj (n+5) (flat n p) (flat n q) ↔ cartAdj (adj (n+1)) (adj 3) p q := by
  rcases p with ⟨x,a,b,c,d⟩; rcases q with ⟨y,e,f,g,h⟩
  change adj (n+5) (a,b,c,d,x) (e,f,g,h,y) ↔ cartAdj _ _ (x,a,b,c,d) (y,e,f,g,h)
  simp only [adj,cartAdj,Prod.mk.injEq]
  grind

theorem near2_map {X Y : Type} {R : X → X → Prop} {S : Y → Y → Prop} (f : X → Y)
    (h : ∀ x y, R x y → S (f x) (f y)) {x y : X} (hn : Near2 R x y) : Near2 S (f x) (f y) := by
  rcases hn with hn | hn | ⟨z,ha,hb⟩
  · exact Or.inl (congrArg f hn)
  · exact Or.inr (Or.inl (h _ _ hn))
  · exact Or.inr (Or.inr ⟨f z,h _ _ ha,h _ _ hb⟩)

theorem reach_mono {X : Type} {R S : X → X → Prop} (h : ∀ x y, R x y → S x y)
    {x y : X} (hr : Reach R x y) : Reach S x y := by
  induction hr with
  | refl => exact .refl _
  | step hxy _ ih => exact .step (h _ _ hxy) ih

def zeros : (n : Nat) → V n
  | 0 => false
  | n+1 => (false, zeros n)

theorem dense_large (n : Nat) : ∃ P : V (n+5) → Prop, DenseCycle (adj (n+5)) P := by
  let f := fun p : V (n+1) × Role => flat n (embed n p)
  refine ⟨fun y => ∃ p, f p=y, image_cycle _ f (zeros (n+1),Role.a) (nbr1 n) (nbr2 n) ?_ (nbr_distinct n) ?_ ?_ ?_⟩
  · intro p q he
    exact embed_injective n p q (by
      have hh := congrArg (unflat n) he
      simpa only [f,unflat_flat] using hh)
  · intro p q
    exact (flat_adj n (embed n p) (embed n q)).trans (exact_neighbours n p q)
  · intro p q
    exact reach_mono (fun a b h => (flat_adj n (embed n a) (embed n b)).mpr h) (lifted_connected n p q)
  · intro y
    obtain ⟨p,hp⟩ := cubeProduct_dense n (unflat n y)
    refine ⟨p,?_⟩
    have hh := near2_map (flat n) (fun a b h => (flat_adj n a b).mpr h) hp
    simpa only [flat_unflat,f] using hh


-- Explicit small cycles complete the literal quantifier n>1.
def nextIdx {k : Nat} (i : Fin k) : Fin k :=
  if h : i.val+1<k then ⟨i.val+1,h⟩ else ⟨0,Nat.zero_lt_of_lt i.isLt⟩
def prevIdx {k : Nat} (i : Fin k) : Fin k :=
  if h : i.val=0 then ⟨k-1,by omega⟩ else ⟨i.val-1,by omega⟩

theorem index_connected {k : Nat} (R : Fin k → Fin k → Prop)
    (h : ∀ i j, R i j ↔ j=nextIdx i ∨ j=prevIdx i) (i j : Fin k) : Reach R i j := by
  let z : Fin k := ⟨0,Nat.zero_lt_of_lt i.isLt⟩
  have all : ∀ (v : Nat) (hv : v<k), Reach R z ⟨v,hv⟩ ∧ Reach R ⟨v,hv⟩ z := by
    intro v
    induction v with
    | zero => intro hv; exact ⟨.refl _, .refl _⟩
    | succ v ih =>
      intro hv
      have hl : v<k := by omega
      have hnext : nextIdx (⟨v,hl⟩ : Fin k) = ⟨v+1,hv⟩ := by
        simp [nextIdx,hv]
      have hprev : prevIdx (⟨v+1,hv⟩ : Fin k) = ⟨v,hl⟩ := by
        simp [prevIdx]
      have he := (h ⟨v,hl⟩ ⟨v+1,hv⟩).mpr (Or.inl hnext.symm)
      have hf := (h ⟨v+1,hv⟩ ⟨v,hl⟩).mpr (Or.inr hprev.symm)
      exact ⟨(ih hl).1.trans (.step he (.refl _)), .step hf (ih hl).2⟩
  exact (all i.val i.isLt).2.trans (all j.val j.isLt).1

def small2 (i : Fin 4) : V 1 :=
  match i.val with
  | 0 => (false,false)
  | 1 => (true,false)
  | 2 => (true,true)
  | _ => (false,true)
def small3 (i : Fin 6) : V 2 :=
  match i.val with
  | 0 => (false,false,false)
  | 1 => (true,false,false)
  | 2 => (true,true,false)
  | 3 => (true,true,true)
  | 4 => (false,true,true)
  | _ => (false,false,true)
def small4 (i : Fin 8) : V 3 :=
  match i.val with
  | 0 => (false,false,false,false)
  | 1 => (true,false,false,false)
  | 2 => (true,false,false,true)
  | 3 => (true,false,true,true)
  | 4 => (false,false,true,true)
  | 5 => (false,true,true,true)
  | 6 => (false,true,true,false)
  | _ => (false,true,false,false)
def small5 (i : Fin 8) : V 4 := (false,small4 i)

def words : (n : Nat) → List (V n)
  | 0 => [false,true]
  | n+1 => (words n).map (fun x => (false,x)) ++ (words n).map (fun x => (true,x))

def near2Bool (n : Nat) (x y : V n) : Bool :=
  near1Bool n x y || (words n).any (fun z => adjBool n x z && adjBool n z y)

theorem near2Bool_sound (n : Nat) (x y : V n) (h : near2Bool n x y = true) : Near2 (adj n) x y := by
  simp only [near2Bool,Bool.or_eq_true] at h
  rcases h with h | h
  · rcases (near1Bool_correct _ _ _).mp h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · obtain ⟨z,_,hz⟩ := List.any_eq_true.mp h
    simp only [Bool.and_eq_true] at hz
    exact Or.inr (Or.inr ⟨z,(adjBool_correct _ _ _).mp hz.1,(adjBool_correct _ _ _).mp hz.2⟩)

theorem smallCycle {n k : Nat} (f : Fin k → V n) (i : Fin k)
    (hinj : ∀ u v, f u = f v → u=v)
    (hne : ∀ u : Fin k, nextIdx u ≠ prevIdx u)
    (hedge : ∀ u v, adjBool n (f u) (f v) = true ↔ v=nextIdx u ∨ v=prevIdx u)
    (hd : ∀ x, ∃ u, near2Bool n x (f u)=true) : ∃ P : V n → Prop, DenseCycle (adj n) P := by
  have he : ∀ u v, adj n (f u) (f v) ↔ v=nextIdx u ∨ v=prevIdx u :=
    fun u v => ((adjBool_correct _ _ _).symm).trans (hedge u v)
  exact ⟨_,image_cycle _ f i nextIdx prevIdx hinj hne he (index_connected _ he)
    (fun x => by obtain ⟨u,hu⟩ := hd x; exact ⟨u,near2Bool_sound _ _ _ hu⟩)⟩

theorem dense2 : ∃ P : V 1 → Prop, DenseCycle (adj 1) P := by
  apply smallCycle small2 0 (by decide) (by decide) (by decide)
  intro x; rcases x with ⟨a,b⟩; cases a <;> cases b <;> decide

theorem dense3 : ∃ P : V 2 → Prop, DenseCycle (adj 2) P := by
  apply smallCycle small3 0 (by decide) (by decide) (by decide)
  intro x; rcases x with ⟨a,b,c⟩; cases a <;> cases b <;> cases c <;> decide

theorem dense4 : ∃ P : V 3 → Prop, DenseCycle (adj 3) P := by
  apply smallCycle small4 0 (by decide) (by decide) (by decide)
  intro x; rcases x with ⟨a,b,c,d⟩; cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem dense5 : ∃ P : V 4 → Prop, DenseCycle (adj 4) P := by
  apply smallCycle small5 0 (by decide) (by decide) (by decide)
  intro x; rcases x with ⟨a,b,c,d,e⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

-- The exact universal statement. V n is the (n+1)-cube. Thus for every
-- dimension >1 there is an induced cycle of closed covering radius <=2.
theorem all_dimensions (n : Nat) (h : 1≤n) : ∃ P : V n → Prop, DenseCycle (adj n) P := by
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero => exact dense2
    | succ n =>
      cases n with
      | zero => exact dense3
      | succ n =>
        cases n with
        | zero => exact dense4
        | succ n =>
          cases n with
          | zero => exact dense5
          | succ n => exact dense_large n

#print axioms col_mate
#print axioms col_strong
#print axioms base_connected
#print axioms mid1_ok
#print axioms mid2_ok
#print axioms middle_across_toggle
#print axioms tag_roles
#print axioms exact_neighbours
#print axioms lifted_connected
#print axioms cubeProduct_dense
#print axioms flat_adj
#print axioms dense_large
#print axioms dense2
#print axioms dense3
#print axioms dense4
#print axioms dense5
#print axioms all_dimensions

end DenseSnake33
