import Std

namespace PrismKernel130

def digit (x i : Nat) : Nat := x / (3^(4-i)) % 3

def adj (x y : Nat) : Bool :=
  (List.range 5).all fun i => digit x i != digit y i

def cells : List Nat := List.range 243

def prism1 : List Nat := [0,121,242,161,162,40]
def prism2 : List Nat := [0,121,242,134,216,13]

def eligible (X : List Nat) (a : Nat) : Bool :=
  !(X.contains a) && X.all (fun x => !(adj a x))

def bad (X : List Nat) (y : Nat) : Bool :=
  !(X.contains y) && X.any (fun x => X.any (fun z => x != z && !(adj x z) && !(adj x y) && !(adj z y)))

def closedAdj (a y : Nat) : Bool := (a == y) || adj a y

def clause (X : List Nat) (y : Nat) : List Nat :=
  cells.filter fun a => eligible X a && closedAdj a y

def neighbors (X : List Nat) (a : Nat) : List Nat := cells.filter (fun b => eligible X b && adj a b)
def Independent (A : List Nat) : Prop := ∀ x ∈ A, ∀ y ∈ A, adj x y = false
def Fits (X A : List Nat) : Prop := ∀ a ∈ A, a ∈ cells ∧ eligible X a = true
def CoversBad (X A : List Nat) : Prop :=
  ∀ y ∈ cells, bad X y = true → ∃ a, a ∈ A ∧ closedAdj a y = true

def mask : List Nat → BitVec 243
  | [] => 0
  | a::as => BitVec.ofNat 243 (2^a) ||| mask as

theorem mask_bit (as : List Nat) (i : Nat) (hi : i < 243) :
    (mask as).getLsbD i = as.contains i := by
  induction as with
  | nil => simp [mask]
  | cons a as ih =>
    rw [mask, BitVec.getLsbD_or, BitVec.getLsbD_ofNat, Nat.testBit_two_pow, ih]
    simp [hi, eq_comm]

def edgeMasks (X : List Nat) : List (Nat × BitVec 243) :=
  (cells.filter (eligible X)).map fun a => (a, mask (neighbors X a))
def clauseMasks (X ys : List Nat) : List (Nat × BitVec 243) := ys.map fun y => (y, mask (clause X y))

theorem lookup_mem {ps : List (Nat × BitVec 243)} {a : Nat} {m : BitVec 243}
    (h : ps.lookup a = some m) : (a,m) ∈ ps := by
  obtain ⟨l₁,l₂,rfl,_⟩ := List.lookup_eq_some_iff.mp h
  simp

def Allowed (A : List Nat) (m : BitVec 243) : Prop := ∀ a ∈ A, m.getLsbD a = true

def ValidEdges (A : List Nat) (es : List (Nat × BitVec 243)) : Prop :=
  ∀ a e, (a,e) ∈ es → a ∈ A → ∀ b ∈ A, e.getLsbD b = false

def ValidClauses (A : List Nat) (cs : List (Nat × BitVec 243)) : Prop :=
  ∀ y c, (y,c) ∈ cs → ∃ a, a ∈ A ∧ a < 243 ∧ c.getLsbD a = true

theorem validEdges {X A : List Nat} (hi : Independent A) (hf : Fits X A) : ValidEdges A (edgeMasks X) := by
  intro a e h ae b be
  obtain ⟨a', ha', hp⟩ := List.mem_map.mp h
  have ha : a' = a := congrArg Prod.fst hp
  subst a'
  have he : mask (neighbors X a) = e := congrArg Prod.snd hp
  subst e
  have hb : b < 243 := List.mem_range.mp (hf b be).1
  rw [mask_bit _ _ hb]
  apply Bool.eq_false_iff.mpr
  intro hm
  have hbad := (List.mem_filter.mp (List.contains_iff_mem.mp hm)).2
  simp [hi a ae b be] at hbad

theorem validClauses {X A ys : List Nat} (hf : Fits X A) (hb : CoversBad X A)
    (hy : ∀ y ∈ ys, y ∈ cells ∧ bad X y = true) : ValidClauses A (clauseMasks X ys) := by
  intro y c h
  obtain ⟨y', hy', hp⟩ := List.mem_map.mp h
  have hye : y' = y := congrArg Prod.fst hp
  subst y'
  have hc : mask (clause X y) = c := congrArg Prod.snd hp
  subst c
  obtain ⟨a, ha, hay⟩ := hb y (hy y hy').1 (hy y hy').2
  obtain ⟨hac, hae⟩ := hf a ha
  have hal : a < 243 := List.mem_range.mp hac
  have hcl : a ∈ clause X y := List.mem_filter.mpr ⟨hac, by simp [hae, hay]⟩
  refine ⟨a,ha,hal,?_⟩
  rw [mask_bit _ _ hal]
  exact List.contains_iff_mem.mpr hcl

-- Each node branches on every available possible witness to one required clause.
-- No SAT solver or native-computation axiom is used for certificate checking.
inductive Cert where
  | node (y : Nat) (children : List (Nat × Cert))

def check (es cs : List (Nat × BitVec 243)) (avail : BitVec 243) : Nat → Cert → Bool
  | 0, _ => false
  | n+1, .node y children =>
    match cs.lookup y with
    | none => false
    | some cm =>
      (mask (children.map Prod.fst) == avail &&& cm) &&
      (children.all fun (a,sub) =>
        match es.lookup a with
        | none => false
        | some e => check es cs (avail &&& ~~~e) n sub)

theorem check_sound {es cs : List (Nat × BitVec 243)} {A : List Nat}
    (he : ValidEdges A es) (hc : ValidClauses A cs) (hr : ∀ a ∈ A, a < 243)
    (fuel : Nat) (avail : BitVec 243) (cert : Cert)
    (ha : Allowed A avail) (h : check es cs avail fuel cert = true) : False := by
  induction fuel generalizing avail cert with
  | zero => simp [check] at h
  | succ n ih =>
    cases cert with
    | node y children =>
      unfold check at h
      cases hm : cs.lookup y with
      | none => simp [hm] at h
      | some cm =>
        rw [hm] at h
        simp only [Bool.and_eq_true_iff, beq_iff_eq] at h
        obtain ⟨a, hA, hal, hca⟩ := hc y cm (lookup_mem hm)
        have haw := ha a hA
        have hchild := congrArg (fun z : BitVec 243 => z.getLsbD a) h.1
        rw [mask_bit _ _ hal, BitVec.getLsbD_and, haw, hca] at hchild
        have hmchild : a ∈ children.map Prod.fst := List.contains_iff_mem.mp (by simpa using hchild)
        obtain ⟨⟨b,sub⟩, hmem, hb⟩ := List.mem_map.mp hmchild
        simp only at hb
        subst b
        have hs := List.all_eq_true.mp h.2 (a,sub) hmem
        dsimp only at hs
        cases hes : es.lookup a with
        | none => simp [hes] at hs
        | some e =>
          rw [hes] at hs
          apply ih (avail &&& ~~~e) sub ?_ hs
          intro b hb
          rw [BitVec.getLsbD_and, BitVec.getLsbD_not, ha b hb, he a e (lookup_mem hes) hA b hb]
          simp [hr b hb]

theorem no_prism1_residual (A : List Nat) (hf : Fits prism1 A) (hb : CoversBad prism1 A) : False := by
  have hvalid : 80 ∈ cells ∧ bad prism1 80 = true := by decide
  obtain ⟨a, ha, hay⟩ := hb 80 hvalid.1 hvalid.2
  obtain ⟨hac, hae⟩ := hf a ha
  have hmem : a ∈ clause prism1 80 := List.mem_filter.mpr ⟨hac, by simp [hae, hay]⟩
  have hempty : clause prism1 80 = [] := by decide
  rw [hempty] at hmem
  simp at hmem

-- GENERATED DATA HERE

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem es_exact : edgeMasks prism2 = es := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cs_exact : clauseMasks prism2 ys = cs := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ys_valid : ∀ y ∈ ys, y ∈ cells ∧ bad prism2 y = true := by
  have h : ys.all (fun y => (cells.contains y) && bad prism2 y) = true := by decide
  intro y hy
  have h' := List.all_eq_true.mp h y hy
  simp at h'
  exact h'

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem reject : check es cs (~~~(0#243)) 30 tree = true := by decide

theorem no_prism2_residual (A : List Nat) (hi : Independent A) (hf : Fits prism2 A) (hb : CoversBad prism2 A) : False := by
  have he := validEdges hi hf
  have hc := validClauses hf hb ys_valid
  rw [es_exact] at he
  rw [cs_exact] at hc
  have hr : ∀ a ∈ A, a < 243 := fun a ha => List.mem_range.mp (hf a ha).1
  exact check_sound he hc hr 30 (~~~(0#243)) tree (by
    intro a ha
    rw [BitVec.getLsbD_not, BitVec.getLsbD_zero]
    simp [hr a ha]) reject

#print axioms check_sound
#print axioms no_prism1_residual
#print axioms no_prism2_residual

end PrismKernel130
