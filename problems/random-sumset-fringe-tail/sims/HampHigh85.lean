import Std
namespace HampHigh85

/- The filter never understates loss: any map of exact classes can only
   reduce the number of distinct labels. Independent of hash randomness. -/
def uniq [DecidableEq α] : List α → List α
  | [] => []
  | a::as => if a ∈ as then uniq as else a :: uniq as

theorem mem_uniq [DecidableEq α] (x : α) (l : List α) : x ∈ uniq l ↔ x ∈ l := by
  induction l with
  | nil => simp [uniq]
  | cons a as ih =>
    unfold uniq
    split <;> rename_i h
    · simp [ih]
      intro e
      simpa [e] using h
    · simp [ih]

theorem uniq_nodup [DecidableEq α] (l : List α) : (uniq l).Nodup := by
  induction l with
  | nil => simp [uniq]
  | cons a as ih =>
    unfold uniq
    split <;> rename_i h
    · exact ih
    · simp [List.nodup_cons, mem_uniq, h, ih]

theorem scalar_image_bound [DecidableEq α] [DecidableEq β] (l : List α) (f : α → β) :
    (uniq (l.map f)).length ≤ (uniq l).length := by
  have sub : uniq (l.map f) ⊆ (uniq l).map f := by
    intro b hb
    have hb' := (mem_uniq b (l.map f)).mp hb
    obtain ⟨a, ha, e⟩ := List.mem_map.mp hb'
    exact List.mem_map.mpr ⟨a, (mem_uniq a l).mpr ha, e⟩
  simpa using (uniq_nodup (l.map f)).length_le_of_subset sub

theorem scalar_loss_upper [DecidableEq α] [DecidableEq β] (l : List α) (f : α → β) :
    l.length - (uniq l).length ≤ l.length - (uniq (l.map f)).length := by
  have h := scalar_image_bound l f
  omega

/- Rank-five deletion averaging, in the exact incidence data of repeated
   difference classes. Each edge has one or two removed-basis-extra endpoints;
   all-extra edges are charged once more. -/
structure Class where
  m : Nat
  a0 : Nat
  a1 : Nat
  a2 : Nat
  a3 : Nat
  a4 : Nat
  bb : Nat
  hm : 2 ≤ m
  hinc : a0+a1+a2+a3+a4 ≤ m+bb

def Class.loss (c : Class) : Nat := c.m-1
def Class.inc (c : Class) (i : Nat) : Nat :=
  match i with
  | 0 => c.a0
  | 1 => c.a1
  | 2 => c.a2
  | 3 => c.a3
  | _ => c.a4

def Class.drop (c : Class) (i : Nat) : Nat := min (c.inc i) c.loss

theorem class_drop_bound (c : Class) :
    c.drop 0+c.drop 1+c.drop 2+c.drop 3+c.drop 4 ≤ 2*c.loss+c.bb := by
  have h0 := Nat.min_le_left c.a0 c.loss
  have h1 := Nat.min_le_left c.a1 c.loss
  have h2 := Nat.min_le_left c.a2 c.loss
  have h3 := Nat.min_le_left c.a3 c.loss
  have h4 := Nat.min_le_left c.a4 c.loss
  have hm := c.hm
  have hi := c.hinc
  simp only [Class.drop, Class.inc, Class.loss] at *
  omega

def totalLoss (cs : List Class) := (cs.map Class.loss).sum
def totalBB (cs : List Class) := (cs.map Class.bb).sum
def totalDrop (cs : List Class) (i : Nat) := (cs.map (fun c => c.drop i)).sum

theorem all_drop_bound (cs : List Class) :
    totalDrop cs 0 + totalDrop cs 1 + totalDrop cs 2 + totalDrop cs 3 + totalDrop cs 4
    ≤ 2*totalLoss cs+totalBB cs := by
  induction cs with
  | nil => simp [totalDrop,totalLoss,totalBB]
  | cons c cs ih =>
    have h := class_drop_bound c
    simp only [totalDrop,totalLoss,totalBB,List.map_cons,List.sum_cons] at *
    omega

theorem rank_five_incidence_bound (cs : List Class) (l0 l1 l2 l3 l4 : Nat)
    (hb : totalBB cs ≤ 10)
    (h0 : totalLoss cs = l0 + totalDrop cs 0)
    (h1 : totalLoss cs = l1 + totalDrop cs 1)
    (h2 : totalLoss cs = l2 + totalDrop cs 2)
    (h3 : totalLoss cs = l3 + totalDrop cs 3)
    (h4 : totalLoss cs = l4 + totalDrop cs 4)
    (b0 : l0 ≤ 20) (b1 : l1 ≤ 20) (b2 : l2 ≤ 20) (b3 : l3 ≤ 20) (b4 : l4 ≤ 20) :
    totalLoss cs ≤ 36 := by
  have h := all_drop_bound cs
  omega

/- Exact finite witnesses for the two positive existence cases. Integer
   base 16 embeds the separate coordinate blocks without new relations. -/
def central (p : Nat) : List Int := (List.range p).flatMap fun i => [16^i,-(16^i)]
def ap (p : Nat) : List Int := [16^p, 16^p+16^(p+1), 16^p+2*16^(p+1)]
def extras (p n : Nat) : List Int := (List.range n).map fun i => 16^(p+i)
def witness (p n : Nat) := central p ++ ap p ++ extras (p+2) n

def diffset (s : List Int) : List Int := uniq (s.flatMap fun a => s.map fun b => a-b)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness185 : (uniq (witness 4 4)).length = 15 ∧ (diffset (witness 4 4)).length = 185 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness465 : (uniq (witness 5 10)).length = 23 ∧ (diffset (witness 5 10)).length = 465 := by decide +kernel

-- Literal right-neighbor witnesses for the two negative existence cases.
def witnessR161 : List Int := [0,1,2,3,4,6,13,256,272,304,320,4096,65536,1048576]
def witnessR425 : List Int := central 4 ++ (central 3).map (fun x => 16^7+16^4*x) ++ ap 8 ++ extras 10 5

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness161 : (uniq witnessR161).length = 14 ∧ (diffset witnessR161).length = 161 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness425 : (uniq witnessR425).length = 22 ∧ (diffset witnessR425).length = 425 := by decide +kernel

-- Exact bin arithmetic and high-dimensional exclusions for the four k values.
def T (s : Nat) := s*(s-1)/2

theorem bin_arithmetic :
    T 14-(T 13+1)=12 ∧ T 14-(T 13+2)=11 ∧ T 15-20>T 13+2 ∧
    T 15-(T 14+1)=13 ∧ T 15-(T 14+2)=12 ∧ T 16-20>T 14+2 ∧
    T 22-(T 21+1)=20 ∧ T 22-(T 21+2)=19 ∧ T 23-36>T 21+2 ∧
    T 23-(T 22+1)=21 ∧ T 23-(T 22+2)=20 ∧ T 24-36>T 22+2 := by decide

#print axioms scalar_image_bound
#print axioms scalar_loss_upper
#print axioms all_drop_bound
#print axioms rank_five_incidence_bound
#print axioms witness185
#print axioms witness465
#print axioms witness161
#print axioms witness425
#print axioms bin_arithmetic
end HampHigh85
