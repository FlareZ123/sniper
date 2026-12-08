import Std

namespace UniformTernary13

/- A state is encoded by a+14*b+196*o, where a,b are the first
   two counts (third is 13-a-b).  o=0 unless there are two
   singletons, in which case o=1+the first singleton label. -/
abbrev Typ := Nat × Nat × Nat
abbrev Edge := Nat × Nat
abbrev Data := Typ × List Nat

def weights (p : Typ) : List (Nat×Nat) :=
  let (a,j,q) := p
  let r := q+a-j
  let e := 3-a-q
  let u := 2+j-q
  [(2+2*a,2+2*j)] ++ List.replicate q (3,1) ++
    List.replicate r (1,3) ++ List.replicate e (3,3) ++ List.replicate u (1,1)

def letter (z i : Nat) : Nat := z / 3^i % 3

def counts (w : List Nat) (z : Nat) (c : Nat) : Nat :=
  ((List.range w.length).map fun i => if letter z i=c then w[i]! else 0).sum

def code (w : List Nat) (o : List Nat) (z : Nat) : Nat :=
  let a := counts w z 0
  let b := counts w z 1
  let c := counts w z 2
  let ones := (o.map (letter z)).filter fun i => counts w z i == 1
  let ord := if ones.length=2 then ones.head!+1 else 0
  a+14*b+196*ord

def edges (p : Typ) (lo ro : List Nat) (zs : List Nat) : List Edge :=
  let ws := weights p
  zs.map fun z => (code (ws.map Prod.fst) lo z, code (ws.map Prod.snd) ro z)

def inserts (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | x::xs => (a::x::xs)::((inserts a xs).map (x::·))

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::xs => (perms xs).flatMap (inserts a)

def slots (p : Typ) : List Nat × List Nat × List Nat :=
  let (a,j,q) := p
  let r := q+a-j
  let e := 3-a-q
  let u := 2+j-q
  ((List.range r).map (·+1+q), (List.range q).map (·+1),
    (List.range u).map (·+1+q+r+e))

def leftOrders (p : Typ) : List (List Nat) :=
  let (l,_,u) := slots p
  (perms (l++u)).filter fun x => decide (x.filter (fun i => l.contains i)=l ∧ x.filter (fun i => u.contains i)=u)

def rightOrders (p : Typ) : List (List Nat) :=
  let (_,r,u) := slots p
  (perms (r++u)).filter fun x => decide (x.filter (fun i => r.contains i)=r)

def states (ooo : Bool) (exc : Bool) : List Nat :=
  (List.range 13).flatMap fun a => (List.range 13).flatMap fun b =>
    let c := 13-a-b
    if a≥1 ∧ b≥1 ∧ c≥1 ∧ a+b+c=13 ∧ a%2=1 ∧
       (if ooo then b%2=1 ∧ c%2=1 else b%2=0 ∧ c%2=0) ∧
       (¬exc ∨ a≠9 ∨ b≠2) then
      let ones := ([a,b,c].zipIdx.filter fun u => u.1==1).map Prod.snd
      if ones.length=2 then ones.map fun i => a+14*b+196*(i+1) else [a+14*b]
    else []

def addEdge (R : List Nat) (e : Edge) : List Nat :=
  if e.1∈R then if e.2∈R then R else e.2::R
  else if e.2∈R then e.1::R else R

theorem addEdgeSound {B : Type} (F : Nat→B) (root : Nat)
    (R : List Nat) (e : Edge) (hR : ∀ x∈R, F x=F root)
    (he : F e.1=F e.2) : ∀ x∈addEdge R e, F x=F root := by
  intro x hx
  unfold addEdge at hx
  split at hx
  next h1 =>
    split at hx
    next h2 => exact hR x hx
    next h2 =>
      rcases List.mem_cons.mp hx with h|h
      · subst x; exact he.symm.trans (hR _ h1)
      · exact hR x h
  next h1 =>
    split at hx
    next h2 =>
      rcases List.mem_cons.mp hx with h|h
      · subst x; exact he.trans (hR _ h2)
      · exact hR x h
    next h2 => exact hR x hx

def sweep (E : List Edge) (R : List Nat) : List Nat := E.foldl addEdge R

theorem sweepSound {B : Type} (F : Nat→B) (root : Nat)
    (E : List Edge) (R : List Nat) (hR : ∀ x∈R, F x=F root)
    (hE : ∀ e∈E, F e.1=F e.2) : ∀ x∈sweep E R, F x=F root := by
  induction E generalizing R with
  | nil => exact hR
  | cons e es ih =>
    change ∀ x∈sweep es (addEdge R e), F x=F root
    exact ih _ (addEdgeSound F root R e hR (hE e (by simp))) (fun e he => hE e (by simp [he]))

def flood (E : List Edge) (R : List Nat) : Nat→List Nat
  | 0 => R
  | i+1 => sweep E (flood E R i)

theorem floodSound {B : Type} (F : Nat→B) (root : Nat) (E : List Edge)
    (hE : ∀ e∈E, F e.1=F e.2) (i : Nat) : ∀ x∈flood E [root] i, F x=F root := by
  induction i with
  | zero => intro x hx; simp [flood] at hx; subst x; rfl
  | succ i ih => exact sweepSound F root E _ ih hE

def checkPair (d : Data) (lo ro : List Nat) : Bool :=
  let E := edges d.1 lo ro d.2
  let exc := decide (d.1.1=1 ∧ d.1.2.1=1)
  let R1 := flood E [73] 12
  let R2 := flood E [31] 12
  (states true exc).all (fun x => decide (x∈R1)) &&
    (states false exc).all (fun x => decide (x∈R2))

def check (d : Data) : Bool :=
  (leftOrders d.1).all fun lo => (rightOrders d.1).all fun ro => checkPair d lo ro

theorem pairSound {B : Type} (F : Nat→B) (d : Data) (lo ro : List Nat)
    (hc : checkPair d lo ro=true) (hE : ∀ e∈edges d.1 lo ro d.2, F e.1=F e.2) :
    (∀ x∈states true (decide (d.1.1=1 ∧ d.1.2.1=1)), F x=F 73) ∧
    (∀ x∈states false (decide (d.1.1=1 ∧ d.1.2.1=1)), F x=F 31) := by
  have hh := (Bool.and_eq_true _ _).mp hc
  constructor
  · intro x hx
    exact floodSound F 73 _ hE 12 x (of_decide_eq_true (List.all_eq_true.mp hh.1 x hx))
  · intro x hx
    exact floodSound F 31 _ hE 12 x (of_decide_eq_true (List.all_eq_true.mp hh.2 x hx))

theorem checkSound {B : Type} (F : Nat→B) (d : Data) (lo ro : List Nat)
    (hc : check d=true) (hl : lo∈leftOrders d.1) (hr : ro∈rightOrders d.1)
    (hE : ∀ e∈edges d.1 lo ro d.2, F e.1=F e.2) :
    (∀ x∈states true (decide (d.1.1=1 ∧ d.1.2.1=1)), F x=F 73) ∧
    (∀ x∈states false (decide (d.1.1=1 ∧ d.1.2.1=1)), F x=F 31) :=
  pairSound F d lo ro (List.all_eq_true.mp (List.all_eq_true.mp hc lo hl) ro hr) hE

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def d0 : Data := ((0,0,1), [15, 16, 17, 32, 33, 34, 35, 61, 123, 124, 125, 130, 150, 151, 152, 231, 232, 233, 248, 249, 285, 287, 312, 314, 356, 357, 358, 384, 385, 465, 466, 467, 489, 493, 529, 555, 598, 709])
theorem c0 : check d0=true := by decide

def d1 : Data := ((0,0,2), [14, 15, 16, 17, 21, 25, 33, 34, 35, 123, 124, 125, 133, 134, 159, 160, 161, 248, 249, 284, 285, 286, 287, 294, 295, 296, 310, 312, 313, 322, 323, 370, 493, 528, 539, 565, 593])
theorem c1 : check d1=true := by decide

def d2 : Data := ((1,0,0), [14, 15, 16, 21, 23, 25, 38, 46, 47, 73, 86, 87, 88, 92, 100, 101, 122, 124, 131, 133, 158, 159, 160, 165, 167, 201, 203, 212, 239, 286, 326, 338, 347, 362, 370, 398, 442, 479])
theorem c2 : check d2=true := by decide

def d3 : Data := ((1,0,1), [14, 15, 16, 17, 22, 23, 25, 38, 45, 63, 73, 86, 87, 88, 89, 100, 122, 123, 124, 125, 130, 134, 156, 157, 159, 160, 206, 215, 237, 238, 248, 284, 296, 322, 338, 340, 346, 382, 431])
theorem c3 : check d3=true := by decide

def d4 : Data := ((1,0,2), [14, 15, 16, 17, 21, 25, 32, 33, 34, 35, 58, 59, 61, 110, 122, 123, 124, 125, 132, 133, 134, 148, 149, 151, 152, 159, 160, 161, 229, 230, 233, 323, 357, 359, 370, 384, 705])
theorem c4 : check d4=true := by decide

def d5 : Data := ((1,1,1), [15, 16, 17, 32, 33, 34, 35, 61, 86, 87, 88, 89, 124, 125, 130, 150, 151, 152, 165, 169, 204, 205, 206, 233, 292, 339, 340, 341, 356, 358, 359, 386, 421, 436, 467, 663, 665, 683])
theorem c5 : check d5=true := by decide

def d6 : Data := ((1,1,2), [14, 15, 16, 17, 21, 25, 33, 34, 35, 124, 125, 132, 133, 134, 161, 248, 249, 250, 251, 284, 286, 287, 294, 295, 296, 309, 310, 311, 314, 323, 370, 493, 530, 537, 539, 557])
theorem c6 : check d6=true := by decide

def d7 : Data := ((2,0,0), [14, 15, 16, 17, 21, 32, 33, 34, 35, 57, 58, 59, 61, 86, 88, 89, 122, 123, 124, 125, 149, 150, 151, 152, 167, 203, 206, 233, 326, 338, 341, 356, 358, 370, 386, 420, 467])
theorem c7 : check d7=true := by decide

def d8 : Data := ((2,0,1), [14, 15, 16, 17, 22, 23, 25, 38, 45, 46, 47, 63, 122, 124, 125, 130, 131, 134, 161, 248, 249, 250, 254, 262, 263, 284, 286, 292, 293, 294, 295, 296, 320, 322, 323, 382, 491, 493, 536])
theorem c8 : check d8=true := by decide

def d9 : Data := ((2,1,0), [14, 15, 16, 21, 23, 32, 33, 34, 38, 46, 47, 57, 59, 61, 110, 122, 123, 124, 129, 131, 137, 149, 150, 151, 158, 230, 231, 232, 239, 340, 362, 370, 383, 384, 385, 388, 398, 479])
theorem c9 : check d9=true := by decide

def d10 : Data := ((2,1,1), [14, 15, 16, 17, 22, 23, 25, 38, 45, 63, 73, 86, 87, 88, 89, 100, 122, 123, 124, 125, 130, 134, 156, 157, 159, 160, 206, 215, 237, 238, 338, 340, 341, 346, 350, 382, 396, 397, 431])
theorem c10 : check d10=true := by decide

def certificates : List Data := [d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10]
theorem allChecked : certificates.all check=true := by simp [certificates, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10]

#print axioms addEdgeSound
#print axioms sweepSound
#print axioms floodSound
#print axioms pairSound
#print axioms checkSound
#print axioms allChecked
end UniformTernary13
