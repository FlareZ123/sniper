import Std

namespace JetPlanarity15

/-- The literal ordinary jet adjacency of GHW Lemma 2.5. -/
def Jet (E : V → V → Prop) (s : Nat) (a b : V × Fin (s+1)) : Prop :=
  E a.1 b.1 ∧ a.2.val + b.2.val ≤ s

/-- Equivalent first-jet layer indexing, false=0 and true=1. -/
def J1 (E : V → V → Prop) (a b : V × Bool) : Prop :=
  E a.1 b.1 ∧ (a.2 = false ∨ b.2 = false)

def toFin2 : Bool → Fin 2
  | false => 0
  | true => 1

theorem firstJet_literal (E : V → V → Prop) (a b : V) (i j : Bool) :
    J1 E (a,i) (b,j) ↔ Jet E 1 (a,toFin2 i) (b,toFin2 j) := by
  cases i <;> cases j <;> simp [J1, Jet, toFin2]

/-- Replace x--w by x--y--z--w; y and z are fresh. -/
def Subdiv (E : V → V → Prop) (x w : V) : Sum V Bool → Sum V Bool → Prop
  | .inl a, .inl b => E a b ∧ ¬(a = x ∧ b = w) ∧ ¬(a = w ∧ b = x)
  | .inl a, .inr false => a = x
  | .inl a, .inr true => a = w
  | .inr false, .inl b => b = x
  | .inr true, .inl b => b = w
  | .inr i, .inr j => i ≠ j

/-- A walk all of whose vertices belong to the same contracted fiber. -/
inductive FiberWalk (G : A → A → Prop) (f : A → B) (v : B) : A → A → Prop
  | refl (a : A) (ha : f a = v) : FiberWalk G f v a a
  | step {a b c : A} (hab : G a b) (ha : f a = v)
      (tail : FiberWalk G f v b c) : FiberWalk G f v a c

/-- A rooted full-vertex minor model: fibers are disjoint by construction,
    have a retained vertex, are connected, and realize every target edge.
    Other source edges may be deleted. In undirected finite graphs this
    is the usual branch-set minor certificate. -/
structure RootedMinor (G : A → A → Prop) (H : B → B → Prop) where
  proj : A → B
  root : B → A
  root_lift : ∀ b, proj (root b) = b
  connected : ∀ a, FiberWalk G proj (proj a) a (root (proj a))
  edges : ∀ a b, H a b → ∃ p q, proj p = a ∧ proj q = b ∧ G p q

theorem subdivision_symmetric (E : V → V → Prop)
    (h : ∀ a b, E a b → E b a) (x w : V) (a b : Sum V Bool) :
    Subdiv E x w a b → Subdiv E x w b a := by
  cases a with
  | inl a =>
    cases b with
    | inl b =>
      intro H
      exact ⟨h _ _ H.1, fun h' => H.2.2 ⟨h'.2,h'.1⟩,
        fun h' => H.2.1 ⟨h'.2,h'.1⟩⟩
    | inr j => cases j <;> simp [Subdiv]
  | inr i =>
    cases b with
    | inl b => cases i <;> simp [Subdiv]
    | inr j => cases i <;> cases j <;> simp [Subdiv]

theorem subdivision_irreflexive (E : V → V → Prop)
    (h : ∀ a, ¬ E a a) (x w : V) (a : Sum V Bool) :
    ¬ Subdiv E x w a a := by
  cases a with
  | inl a => exact fun H => h a H.1
  | inr i => simp [Subdiv]

/-- Root paths certified by strictly decreasing natural ranks. -/
theorem parent_connected (G : A → A → Prop) (f : A → B) (r : B → A)
    (p : A → A) (d : A → Nat)
    (ok : ∀ a, a = r (f a) ∨ (G a (p a) ∧ f (p a) = f a ∧ d (p a) < d a))
    (a : A) : FiberWalk G f (f a) a (r (f a)) := by
  rcases ok a with h | ⟨he,hf,hd⟩
  · exact Eq.mp (congrArg (fun t => FiberWalk G f (f a) a t) h) (FiberWalk.refl a rfl)
  · have tail := parent_connected G f r p d ok (p a)
    rw [hf] at tail
    exact FiberWalk.step he rfl tail
termination_by d a

def FlatJet (es : List (Nat × Nat)) (s : Nat) (a b : Fin (n*(s+1))) : Prop :=
  ((a.val/(s+1), b.val/(s+1)) ∈ es ∨ (b.val/(s+1), a.val/(s+1)) ∈ es) ∧
  a.val%(s+1) + b.val%(s+1) ≤ s

def Complete5 (a b : Fin 5) : Prop := a ≠ b

def Bip33 (a b : Fin 6) : Prop :=
  (a.val < 3 ∧ 3 ≤ b.val) ∨ (b.val < 3 ∧ 3 ≤ a.val)

instance (es : List (Nat × Nat)) (s : Nat) (a b : Fin (n*(s+1))) : Decidable (FlatJet es s a b) :=
  inferInstanceAs (Decidable (_ ∧ _))
instance (a b : Fin 5) : Decidable (Complete5 a b) := inferInstanceAs (Decidable (a ≠ b))
instance (a b : Fin 6) : Decidable (Bip33 a b) := inferInstanceAs (Decidable (_ ∨ _))

/-- The arithmetic indexing of literal ordinary jet vertices. -/
def encode (a : Fin n × Fin (s+1)) : Fin (n*(s+1)) :=
  ⟨a.1.val*(s+1)+a.2.val, by
    have h := a.1.isLt
    have h' := a.2.isLt
    have h'' : (a.1.val+1)*(s+1) ≤ n*(s+1) := Nat.mul_le_mul_right _ (by omega)
    rw [Nat.add_mul, Nat.one_mul] at h''
    omega⟩

def decode (a : Fin (n*(s+1))) : Fin n × Fin (s+1) :=
  (⟨a.val/(s+1), (Nat.div_lt_iff_lt_mul (by omega)).2 a.isLt⟩,
   ⟨a.val%(s+1), Nat.mod_lt _ (by omega)⟩)

theorem decode_encode (a : Fin n × Fin (s+1)) : decode (encode a) = a := by
  rcases a with ⟨u,i⟩
  apply Prod.ext
  · apply Fin.ext
    simp [decode, encode, Nat.mul_comm u.val (s+1), Nat.mul_add_div, Nat.div_eq_of_lt i.isLt]
  · apply Fin.ext
    simp [decode, encode, Nat.mul_comm u.val (s+1), Nat.mod_eq_of_lt i.isLt]

theorem encode_decode (a : Fin (n*(s+1))) : encode (decode a) = a := by
  apply Fin.ext
  simp [encode, decode, Nat.mul_comm (a.val / (s+1)) (s+1), Nat.mod_add_div, Nat.add_comm]

def Base (es : List (Nat × Nat)) (a b : Fin n) : Prop :=
  (a.val,b.val) ∈ es ∨ (b.val,a.val) ∈ es

theorem flatJet_literal (es : List (Nat × Nat)) (s : Nat) (a b : Fin (n*(s+1))) :
    FlatJet es s a b ↔ Jet (Base es) s (decode a) (decode b) := by rfl

/-- A finite certificate check has the full minor semantics, not just
    a matching or an edge count. -/
def Checked (G : Fin m → Fin m → Prop) (H : Fin n → Fin n → Prop)
    (f : Fin m → Fin n) (r : Fin n → Fin m) (p : Fin m → Fin m) (d : Fin m → Nat) : Prop :=
  (∀ b, f (r b) = b) ∧
  (∀ a, a = r (f a) ∨ (G a (p a) ∧ f (p a) = f a ∧ d (p a) < d a)) ∧
  (∀ a b, H a b → ∃ x y, f x = a ∧ f y = b ∧ G x y)

instance (G : Fin m → Fin m → Prop) (H : Fin n → Fin n → Prop)
    [DecidableRel G] [DecidableRel H]
    (f : Fin m → Fin n) (r : Fin n → Fin m) (p : Fin m → Fin m) (d : Fin m → Nat) :
    Decidable (Checked G H f r p d) := by unfold Checked; infer_instance

def checkedMinor (G : Fin m → Fin m → Prop) (H : Fin n → Fin n → Prop)
    (f : Fin m → Fin n) (r : Fin n → Fin m) (p : Fin m → Fin m) (d : Fin m → Nat)
    (h : Checked G H f r p d) : RootedMinor G H where
  proj := f
  root := r
  root_lift := h.1
  connected := parent_connected G f r p d h.2.1
  edges := h.2.2

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def odd5 : RootedMinor (@FlatJet 5 [(0,1), (1,2), (2,3), (3,4), (4,0)] 1) Complete5 :=
  checkedMinor _ _
    (fun a => (#[0, 2, 2, 0, 3, 2, 4, 3, 1, 0] : Array (Fin 5))[a.val]!)
    (fun a => (#[0, 8, 2, 4, 6] : Array (Fin 10))[a.val]!)
    (fun a => (#[0, 2, 2, 0, 4, 2, 6, 4, 8, 0] : Array (Fin 10))[a.val]!)
    (fun a => (#[0, 1, 0, 1, 0, 1, 0, 1, 0, 1] : Array Nat)[a.val]!)
    (by decide)

def evenTheta : RootedMinor (@FlatJet 5 [(0,2), (0,3), (0,4), (1,2), (1,3), (1,4)] 1) Bip33 :=
  checkedMinor _ _
    (fun a => (#[4, 0, 1, 2, 4, 4, 5, 4, 3, 4] : Array (Fin 6))[a.val]!)
    (fun a => (#[1, 2, 3, 8, 4, 6] : Array (Fin 10))[a.val]!)
    (fun a => (#[4, 1, 2, 3, 4, 0, 6, 0, 8, 0] : Array (Fin 10))[a.val]!)
    (fun a => (#[1, 0, 0, 0, 0, 2, 0, 2, 0, 2] : Array Nat)[a.val]!)
    (by decide)

def oddTheta : RootedMinor (@FlatJet 6 [(0,1), (0,2), (2,3), (3,1), (0,4), (4,5), (5,1)] 1) Bip33 :=
  checkedMinor _ _
    (fun a => (#[0, 2, 4, 5, 2, 0, 5, 4, 3, 0, 1, 3] : Array (Fin 6))[a.val]!)
    (fun a => (#[0, 10, 4, 8, 2, 6] : Array (Fin 12))[a.val]!)
    (fun a => (#[0, 4, 2, 6, 4, 0, 6, 2, 8, 0, 10, 8] : Array (Fin 12))[a.val]!)
    (fun a => (#[0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1] : Array Nat)[a.val]!)
    (by decide)

def markedDiamond : RootedMinor (@FlatJet 5 [(0,1), (0,2), (1,2), (0,3), (1,3), (0,4)] 1) Complete5 :=
  checkedMinor _ _
    (fun a => (#[0, 1, 2, 3, 3, 0, 4, 0, 0, 0] : Array (Fin 5))[a.val]!)
    (fun a => (#[0, 1, 2, 4, 6] : Array (Fin 10))[a.val]!)
    (fun a => (#[0, 1, 2, 4, 4, 0, 6, 0, 0, 0] : Array (Fin 10))[a.val]!)
    (fun a => (#[0, 0, 0, 1, 0, 1, 0, 1, 1, 1] : Array Nat)[a.val]!)
    (by decide)

def markedTriangle : RootedMinor (@FlatJet 6 [(0,1), (1,2), (2,0), (0,3), (1,4), (2,5)] 1) Bip33 :=
  checkedMinor _ _
    (fun a => (#[0, 3, 1, 4, 2, 5, 0, 0, 1, 1, 2, 2] : Array (Fin 6))[a.val]!)
    (fun a => (#[0, 2, 4, 1, 3, 5] : Array (Fin 12))[a.val]!)
    (fun a => (#[0, 1, 2, 3, 4, 5, 0, 0, 2, 2, 4, 4] : Array (Fin 12))[a.val]!)
    (fun a => (#[0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1] : Array Nat)[a.val]!)
    (by decide)

def star2 : RootedMinor (@FlatJet 4 [(0,1), (0,2), (0,3)] 2) Bip33 :=
  checkedMinor _ _
    (fun a => (#[0, 1, 2, 4, 0, 0, 5, 0, 0, 3, 0, 0] : Array (Fin 6))[a.val]!)
    (fun a => (#[0, 1, 2, 9, 3, 6] : Array (Fin 12))[a.val]!)
    (fun a => (#[0, 1, 2, 3, 0, 0, 6, 0, 0, 9, 0, 0] : Array (Fin 12))[a.val]!)
    (fun a => (#[0, 0, 0, 0, 1, 1, 0, 1, 1, 0, 1, 1] : Array Nat)[a.val]!)
    (by decide)

def even4jet2 : RootedMinor (@FlatJet 4 [(0,1), (1,2), (2,3), (3,0)] 2) Bip33 :=
  checkedMinor _ _
    (fun a => (#[5, 0, 3, 5, 5, 5, 1, 2, 5, 3, 4, 1] : Array (Fin 6))[a.val]!)
    (fun a => (#[1, 6, 7, 9, 10, 4] : Array (Fin 12))[a.val]!)
    (fun a => (#[4, 1, 9, 0, 4, 0, 6, 7, 3, 9, 10, 6] : Array (Fin 12))[a.val]!)
    (fun a => (#[1, 0, 1, 2, 0, 2, 0, 0, 3, 0, 0, 1] : Array Nat)[a.val]!)
    (by decide)

def path3jet3 : RootedMinor (@FlatJet 3 [(0,1), (1,2)] 3) Bip33 :=
  checkedMinor _ _
    (fun a => (#[3, 0, 3, 3, 3, 4, 5, 3, 1, 2, 3, 3] : Array (Fin 6))[a.val]!)
    (fun a => (#[1, 8, 9, 4, 5, 6] : Array (Fin 12))[a.val]!)
    (fun a => (#[4, 1, 4, 4, 4, 5, 6, 0, 8, 9, 4, 4] : Array (Fin 12))[a.val]!)
    (fun a => (#[1, 0, 1, 1, 0, 0, 0, 2, 0, 0, 1, 1] : Array Nat)[a.val]!)
    (by decide)

def edgejet4 : RootedMinor (@FlatJet 2 [(0,1)] 4) Bip33 :=
  checkedMinor _ _
    (fun a => (#[0, 1, 2, 3, 3, 3, 4, 5, 0, 0] : Array (Fin 6))[a.val]!)
    (fun a => (#[0, 1, 2, 5, 6, 7] : Array (Fin 10))[a.val]!)
    (fun a => (#[0, 1, 2, 5, 5, 5, 6, 7, 0, 0] : Array (Fin 10))[a.val]!)
    (fun a => (#[0, 0, 0, 1, 1, 0, 0, 0, 1, 1] : Array Nat)[a.val]!)
    (by decide)

#print axioms firstJet_literal
#print axioms subdivision_symmetric
#print axioms subdivision_irreflexive
#print axioms parent_connected
#print axioms decode_encode
#print axioms encode_decode
#print axioms flatJet_literal
#print axioms checkedMinor
#print axioms odd5
#print axioms evenTheta
#print axioms oddTheta
#print axioms markedDiamond
#print axioms markedTriangle
#print axioms star2
#print axioms even4jet2
#print axioms path3jet3
#print axioms edgejet4

/-- Every odd subdivision preserves the whole earlier jet as a minor,
    for arbitrary jet order, by putting each new y_(s-i),z_i in x_i's fiber. -/
def mirror (i : Fin (s+1)) : Fin (s+1) := ⟨s-i.val, by omega⟩

theorem mirror_mirror (i : Fin (s+1)) : mirror (mirror i) = i := by
  apply Fin.ext
  simp [mirror]
  omega

theorem mirror_sum (i : Fin (s+1)) : i.val + (mirror i).val = s := by
  simp [mirror]
  omega

def retainS (a : V × Fin (s+1)) : Sum V Bool × Fin (s+1) := (.inl a.1,a.2)

def contractS (x : V) : Sum V Bool × Fin (s+1) → V × Fin (s+1)
  | (.inl v,i) => (v,i)
  | (.inr false,i) => (x,mirror i)
  | (.inr true,i) => (x,i)

theorem retainS_contractS (x : V) (a : V × Fin (s+1)) : contractS x (retainS a) = a := by
  cases a <;> rfl

theorem shortenS_connected (E : V → V → Prop) (x w : V) (a : Sum V Bool × Fin (s+1)) :
    FiberWalk (Jet (Subdiv E x w) s) (contractS x) (contractS x a)
      a (retainS (contractS x a)) := by
  rcases a with ⟨a,i⟩
  cases a with
  | inl a => exact FiberWalk.refl _ rfl
  | inr j =>
    cases j
    · exact FiberWalk.step (b := (.inl x,mirror i)) (by simp [Jet,Subdiv,mirror_sum]) rfl
        (FiberWalk.refl ((Sum.inl x : Sum V Bool),mirror i) rfl)
    · exact FiberWalk.step (b := (.inr false,mirror i)) (by simp [Jet,Subdiv,mirror_sum]) rfl
        (FiberWalk.step (b := (.inl x,i))
          (by simp [Jet,Subdiv, Nat.add_comm, mirror_sum]) (by simp [contractS, mirror_mirror])
          (FiberWalk.refl ((Sum.inl x : Sum V Bool),i) rfl))

theorem shortenS_edges (E : V → V → Prop) (x w : V) (a b : V × Fin (s+1))
    (H : Jet E s a b) : ∃ p q, contractS x p = a ∧ contractS x q = b ∧ Jet (Subdiv E x w) s p q := by
  rcases a with ⟨a,i⟩
  rcases b with ⟨b,j⟩
  rcases H with ⟨hE,hL⟩
  by_cases h1 : a = x ∧ b = w
  · obtain ⟨ha,hb⟩ := h1
    subst a
    subst b
    exact ⟨(.inr true,i),(.inl w,j),rfl,rfl,⟨rfl,hL⟩⟩
  · by_cases h2 : a = w ∧ b = x
    · obtain ⟨ha,hb⟩ := h2
      subst a
      subst b
      exact ⟨(.inl w,i),(.inr true,j),rfl,rfl,⟨rfl,hL⟩⟩
    · exact ⟨(.inl a,i),(.inl b,j),rfl,rfl,⟨⟨hE,h1,h2⟩,hL⟩⟩

def oddSubdivisionMinorAll (E : V → V → Prop) (s : Nat) (x w : V) :
    RootedMinor (Jet (Subdiv E x w) s) (Jet E s) where
  proj := contractS x
  root := retainS
  root_lift := retainS_contractS x
  connected := shortenS_connected E x w
  edges := shortenS_edges E x w

#print axioms mirror_mirror
#print axioms mirror_sum
#print axioms retainS_contractS
#print axioms shortenS_connected
#print axioms shortenS_edges
#print axioms oddSubdivisionMinorAll

/-- Composition of connected-fiber minor models in undirected graphs. -/
theorem FiberWalk.append {G : A → A → Prop} {f : A → B} {v : B}
    {a b c : A} (h : FiberWalk G f v a b) (k : FiberWalk G f v b c) :
    FiberWalk G f v a c := by
  induction h with
  | refl _ _ => exact k
  | step he hp ht ih => exact FiberWalk.step he hp (ih k)

theorem FiberWalk.start {G : A → A → Prop} {f : A → B} {v : B}
    {a b : A} (h : FiberWalk G f v a b) : f a = v := by
  cases h with
  | refl _ hp => exact hp
  | step _ hp _ => exact hp

theorem FiberWalk.reverse {G : A → A → Prop} {f : A → B} {v : B}
    (symm : ∀ a b, G a b → G b a) {a b : A} (h : FiberWalk G f v a b) :
    FiberWalk G f v b a := by
  induction h with
  | refl a hp => exact FiberWalk.refl a hp
  | @step a b c he hp ht ih =>
    exact ih.append (FiberWalk.step (symm _ _ he) ht.start (FiberWalk.refl a hp))

theorem FiberWalk.mapProj {G : A → A → Prop} {f : A → B} {v : B} (g : B → C)
    {a b : A} (h : FiberWalk G f v a b) : FiberWalk G (g ∘ f) (g v) a b := by
  induction h with
  | refl a hp => exact FiberWalk.refl a (congrArg g hp)
  | step he hp _ ih => exact FiberWalk.step he (congrArg g hp) ih

theorem RootedMinor.liftWalk {G : A → A → Prop} {H : B → B → Prop}
    (m : RootedMinor G H) (symm : ∀ a b, G a b → G b a) (g : B → C) {v : C}
    {b c : B} (h : FiberWalk H g v b c) :
    FiberWalk G (g ∘ m.proj) v (m.root b) (m.root c) := by
  induction h with
  | refl b hp => exact FiberWalk.refl _ (by simp [m.root_lift, hp])
  | @step b c d he hp ht ih =>
    obtain ⟨p,q,hp',hq',he'⟩ := m.edges b c he
    have wp := (m.connected p).reverse symm
    have wq := m.connected q
    rw [hp'] at wp
    rw [hq'] at wq
    have wp' := wp.mapProj g
    have wq' := wq.mapProj g
    rw [hp] at wp'
    rw [ht.start] at wq'
    exact wp'.append (FiberWalk.step he' (by simp [hp', hp]) (wq'.append ih))

def RootedMinor.trans {G : A → A → Prop} {H : B → B → Prop} {K : C → C → Prop}
    (m : RootedMinor G H) (k : RootedMinor H K) (symm : ∀ a b, G a b → G b a) : RootedMinor G K where
  proj := k.proj ∘ m.proj
  root := m.root ∘ k.root
  root_lift := by intro c; simp [m.root_lift, k.root_lift]
  connected := by
    intro a
    exact ((m.connected a).mapProj k.proj).append (m.liftWalk symm k.proj (k.connected (m.proj a)))
  edges := by
    intro a b he
    obtain ⟨p,q,hp,hq,hpq⟩ := k.edges a b he
    obtain ⟨x,y,hx,hy,hxy⟩ := m.edges p q hpq
    exact ⟨x,y,by simp [hx,hp],by simp [hy,hq],hxy⟩

#print axioms RootedMinor.trans

end JetPlanarity15
