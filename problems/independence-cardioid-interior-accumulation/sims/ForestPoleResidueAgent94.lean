/-!
Finite-state algebra for the rooted-forest pole-residue theorem.

A message (a,b) records
  a = I(U; -1),  b = I(U - root; -1)
for one side U of a cut edge.  The four constructors encode
  X(s)=(s,s), P(s)=(s,0), Q(s)=(0,s), Z=(0,0),
where false represents +1 and true represents -1.

For actual forest messages the impossible case "both products nonzero
but unequal" cannot occur: every forest H has I(H;-1) in {0,+/-1},
and a=b-c with c in that same set forces a=b whenever both are nonzero.
The total transition below sends that impossible case to Z.
-/

inductive Msg where
  | x : Bool -> Msg
  | p : Bool -> Msg
  | q : Bool -> Msg
  | z : Msg
  deriving DecidableEq, Repr

def signProd : List Bool -> Bool
  | [] => false
  | s :: ss => Bool.xor s (signProd ss)

def firstProd : List Msg -> Option Bool
  | [] => some false
  | Msg.x s :: xs => (firstProd xs).map (Bool.xor s)
  | Msg.p s :: xs => (firstProd xs).map (Bool.xor s)
  | Msg.q _ :: _ => none
  | Msg.z :: _ => none

def secondProd : List Msg -> Option Bool
  | [] => some false
  | Msg.x s :: xs => (secondProd xs).map (Bool.xor s)
  | Msg.q s :: xs => (secondProd xs).map (Bool.xor s)
  | Msg.p _ :: _ => none
  | Msg.z :: _ => none

def out (xs : List Msg) : Msg :=
  match firstProd xs, secondProd xs with
  | some a, some b => if a = b then Msg.q a else Msg.z
  | some a, none => Msg.x a
  | none, some b => Msg.p (!b)
  | none, none => Msg.z

theorem firstProd_x (ss : List Bool) :
    firstProd (ss.map Msg.x) = some (signProd ss) := by
  induction ss with
  | nil => rfl
  | cons s ss ih => simp [firstProd, signProd, ih]

theorem secondProd_x (ss : List Bool) :
    secondProd (ss.map Msg.x) = some (signProd ss) := by
  induction ss with
  | nil => rfl
  | cons s ss ih => simp [secondProd, signProd, ih]

theorem firstProd_q_x (t : Bool) (ss : List Bool) :
    firstProd (Msg.q t :: ss.map Msg.x) = none := by
  rfl

theorem secondProd_q_x (t : Bool) (ss : List Bool) :
    secondProd (Msg.q t :: ss.map Msg.x) =
      some (Bool.xor t (signProd ss)) := by
  simp [secondProd, secondProd_x, signProd]

theorem firstProd_p_x (t : Bool) (ss : List Bool) :
    firstProd (Msg.p t :: ss.map Msg.x) =
      some (Bool.xor t (signProd ss)) := by
  simp [firstProd, firstProd_x, signProd]

theorem secondProd_p_x (t : Bool) (ss : List Bool) :
    secondProd (Msg.p t :: ss.map Msg.x) = none := by
  rfl

theorem out_q_xs (t : Bool) (ss : List Bool) :
    out (Msg.q t :: ss.map Msg.x) =
      Msg.p (!(Bool.xor t (signProd ss))) := by
  unfold out
  rw [firstProd_q_x, secondProd_q_x]
  rfl

theorem out_p_xs (t : Bool) (ss : List Bool) :
    out (Msg.p t :: ss.map Msg.x) =
      Msg.x (Bool.xor t (signProd ss)) := by
  unfold out
  rw [firstProd_p_x, secondProd_p_x]
  rfl

theorem out_x_xs (t : Bool) (ss : List Bool) :
    out (Msg.x t :: ss.map Msg.x) =
      Msg.q (Bool.xor t (signProd ss)) := by
  unfold out
  change (match firstProd ((t :: ss).map Msg.x),
                secondProd ((t :: ss).map Msg.x) with
    | some a, some b => if a = b then Msg.q a else Msg.z
    | some a, none => Msg.x a
    | none, some b => Msg.p (!b)
    | none, none => Msg.z) = _
  rw [firstProd_x, secondProd_x]
  rfl

theorem out_q_p_xs (t a : Bool) (ss : List Bool) :
    out (Msg.q t :: Msg.p a :: ss.map Msg.x) = Msg.z := by
  simp [out, firstProd, secondProd]

theorem out_p_q_xs (t b : Bool) (ss : List Bool) :
    out (Msg.p t :: Msg.q b :: ss.map Msg.x) = Msg.z := by
  simp [out, firstProd, secondProd]

/-!
The following are the signed three-step propagation identities.
They are the arithmetic core of the rooted-tree induction:
Q -> P -> X -> Q, with the original root sign s preserved.
-/

theorem step_one (s e a : Bool) (ss : List Bool)
    (h : signProd ss = Bool.xor e a) :
    out (Msg.q (Bool.xor s e) :: ss.map Msg.x) =
      Msg.p (!(Bool.xor s a)) := by
  rw [out_q_xs, h]
  cases s <;> cases e <;> cases a <;> rfl

theorem step_two (s a b : Bool) (ss : List Bool)
    (h : signProd ss = Bool.xor (!a) b) :
    out (Msg.p (!(Bool.xor s a)) :: ss.map Msg.x) =
      Msg.x (Bool.xor s b) := by
  rw [out_p_xs, h]
  cases s <;> cases a <;> cases b <;> rfl

theorem step_three (s b e : Bool) (ss : List Bool)
    (h : signProd ss = Bool.xor b e) :
    out (Msg.x (Bool.xor s b) :: ss.map Msg.x) =
      Msg.q (Bool.xor s e) := by
  rw [out_x_xs, h]
  cases s <;> cases b <;> cases e <;> rfl

/-- The closed-neighbourhood value of a rooted side, in message coordinates. -/
def closedPart : Msg -> Option Bool
  | Msg.x _ => none
  | Msg.p s => some (!s)
  | Msg.q s => some s
  | Msg.z => none

/-- A vertex term is parent-side second coordinate times the closed part. -/
def vertexTerm (parent subtree : Msg) : Option Bool :=
  match (match parent with
    | Msg.x s => some s
    | Msg.p _ => none
    | Msg.q s => some s
    | Msg.z => none), closedPart subtree with
  | some p, some c => some (Bool.xor p c)
  | _, _ => none

theorem root_term (s : Bool) :
    vertexTerm (Msg.x false) (Msg.q s) = some s := by
  cases s <;> rfl

theorem type_one_term (s e : Bool) :
    vertexTerm (Msg.q (Bool.xor s e)) (Msg.x e) = none := by
  rfl

theorem type_two_term (s a : Bool) :
    vertexTerm (Msg.p (!(Bool.xor s a))) (Msg.p a) = none := by
  rfl

theorem type_three_term (s b : Bool) :
    vertexTerm (Msg.x (Bool.xor s b)) (Msg.q b) = some s := by
  cases s <;> cases b <;> rfl

theorem dead_term (m : Msg) :
    vertexTerm Msg.z m = none := by
  cases m <;> rfl
