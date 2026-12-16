import Std

/-! Exact 40-denominator certificates for the nonplanar-core, common-order
 two-star cut. No floating point arithmetic is used in verification. -/
namespace ArchdeaconFourCoreCritic

def cycle (k : Fin 6) : List Nat :=
  match k.val with
  | 0 => [0,1,2,3] | 1 => [0,1,3,2] | 2 => [0,2,1,3]
  | 3 => [0,2,3,1] | 4 => [0,3,1,2] | _ => [0,3,2,1]

def idx (r : List Nat) (x : Nat) : Nat := r.idxOf x

def rawOrient (k : Fin 6) (om : Fin 4) : Bool :=
  let r := cycle k
  let (a,b,c) := match om.val with
    | 0 => (1,2,3) | 1 => (0,2,3) | 2 => (0,1,3) | _ => (0,1,2)
  decide ((idx r b + 4 - idx r a) % 4 < (idx r c + 4 - idx r a) % 4)

def raw (k r : Nat) : Bool :=
  match k with
  | 0 => true | 1 => r == 2 || r == 3 | 2 => r == 1 || r == 2
  | 3 => r == 0 || r == 1 | 4 => r == 0 || r == 3 | _ => false

theorem raw_literal : ∀ k : Fin 6, ∀ r : Fin 4,
    raw k.val r.val = rawOrient k r := by decide

def sign (b : Bool) : Int := if b then 1 else -1

def l (a b c d : Bool) : Array Int :=
  let A := sign a; let B := -sign b; let C := sign c; let D := -sign d
  #[(A+B-C-D)/2, (A-B+C-D)/2, (A-B-C+D)/2]

def sup (v : Array Int) : Nat := (v.filter (· != 0)).size

def ys (id : Nat) : Array Int :=
  #[2 * Int.ofNat (id/12)-2, 2 * Int.ofNat ((id/4)%3)-2,
    2 * Int.ofNat ((id/2)%2)-1, 2 * Int.ofNat (id%2)-1]

def cost (v : Array Int) (id : Nat) : Nat :=
  ((v.toList.zip (ys id).toList).filter (fun (a,b) => a+b != 0)).length

def coreCost (v : Int) (id : Nat) : Nat :=
  if v + (ys id).foldl (· + ·) 0 == 0 then 0 else 1

def cert : Array (Array (List (Nat × Nat))) := #[
  #[[(19,20), (22,20)], [(16,20), (18,20)], [(17,20), (19,20)]], -- (0, 0)
  #[[(19,20), (30,20)], [(16,20), (18,20)], [(17,20), (19,20)]], -- (0, 1)
  #[[(19,20), (23,10), (31,10)], [(17,30), (18,10)], [(18,20), (19,20)]], -- (0, 2)
  #[[(19,20), (21,20)], [(18,20), (19,20)], [(16,20), (17,20)]], -- (0, 3)
  #[[(17,20), (18,20)], [(18,40)], [(17,40)]], -- (0, 4)
  #[[(19,20), (29,20)], [(18,20), (19,20)], [(16,20), (17,20)]], -- (0, 5)
  #[[(6,20), (16,20)], [(16,20), (17,20)], [(18,20), (19,20)]], -- (1, 0)
  #[[(14,20), (16,20)], [(16,20), (17,20)], [(18,20), (19,20)]], -- (1, 1)
  #[[(17,20), (18,20)], [(17,40)], [(18,40)]], -- (1, 2)
  #[[(5,20), (16,20)], [(17,20), (19,20)], [(16,20), (18,20)]], -- (1, 3)
  #[[(4,20), (12,20)], [(17,20), (18,20)], [(17,20), (18,20)]], -- (1, 4)
  #[[(13,20), (16,20)], [(17,20), (19,20)], [(16,20), (18,20)]], -- (1, 5)
  #[[(18,40)], [(19,40)], [(19,40)]], -- (2, 0)
  #[[(18,40)], [(19,20), (32,20)], [(19,40)]], -- (2, 1)
  #[[(19,40)], [(19,20), (29,20)], [(18,40)]], -- (2, 2)
  #[[(17,20), (18,20)], [(19,40)], [(3,10), (16,30)]], -- (2, 3)
  #[[(16,30), (18,10)], [(19,25), (22,15)], [(17,30), (18,10)]], -- (2, 4)
  #[[(17,20), (18,20)], [(23,20), (31,20)], [(17,20), (18,20)]], -- (2, 5)
  #[[(17,20), (18,20)], [(4,20), (12,20)], [(17,20), (18,20)]], -- (3, 0)
  #[[(17,20), (18,20)], [(16,40)], [(19,24), (21,4), (22,4), (28,8)]], -- (3, 1)
  #[[(17,10), (19,30)], [(13,10), (16,20), (17,10)], [(17,10), (18,30)]], -- (3, 2)
  #[[(17,40)], [(3,20), (16,20)], [(16,40)]], -- (3, 3)
  #[[(16,30), (17,10)], [(6,15), (16,25)], [(17,30), (18,10)]], -- (3, 4)
  #[[(17,40)], [(16,40)], [(16,40)]], -- (3, 5)
  #[[(17,20), (18,20)], [(1,8), (6,4), (14,4), (16,24)], [(19,40)]], -- (4, 0)
  #[[(17,20), (18,20)], [(17,20), (18,20)], [(23,20), (31,20)]], -- (4, 1)
  #[[(17,10), (19,30)], [(17,30), (18,10)], [(18,10), (19,20), (30,10)]], -- (4, 2)
  #[[(17,40)], [(19,40)], [(19,40)]], -- (4, 3)
  #[[(16,30), (17,10)], [(17,10), (18,30)], [(19,20), (21,10), (23,10)]], -- (4, 4)
  #[[(17,40)], [(19,40)], [(19,20), (32,20)]], -- (4, 5)
  #[[(18,40)], [(16,40)], [(5,20), (14,20)]], -- (5, 0)
  #[[(18,40)], [(16,40)], [(16,40)]], -- (5, 1)
  #[[(19,40)], [(17,40)], [(14,20), (16,20)]], -- (5, 2)
  #[[(17,20), (18,20)], [(17,20), (18,20)], [(4,20), (12,20)]], -- (5, 3)
  #[[(16,30), (18,10)], [(17,10), (18,30)], [(5,10), (16,20), (17,10)]], -- (5, 4)
  #[[(17,20), (18,20)], [(19,24), (21,4), (22,4), (28,8)], [(16,40)] ] -- (5, 5)
]

def validWeights (g i : Nat) : Bool :=
  let a := cert[g]![i]!
  a.all (fun (id, _) => id < 36) && a.foldl (fun s (_,w) => s+w) 0 == 40

theorem weights : ∀ g : Fin 36, ∀ i : Fin 3, validWeights g.val i.val = true := by decide

def weighted (w : List (Nat × Nat)) (f : Nat → Nat) : Nat :=
  w.foldl (fun s (id,n) => s+n*f id) 0

def code (v : Array Int) : Nat :=
  if v[0]! != 0 then (if v[0]! > 0 then 1 else 0)
  else if v[1]! != 0 then (if v[1]! > 0 then 3 else 2)
  else (if v[2]! > 0 then 5 else 4)

def check (a b c d e : Nat) : Bool :=
  let h := l (raw a 3) (raw b 3) (raw c 3) (raw d 3)
  let t := l (raw a 2) (raw b 2) (raw c 2) (raw e 3)
  let u := l (raw a 1) (raw b 1) (raw d 2) (raw e 2)
  let v := l (raw a 0) (raw c 1) (raw d 1) (raw e 1)
  let w := l (raw b 0) (raw c 0) (raw d 0) (raw e 0)
  if sup h != 1 || sup t != 3 || sup u != 3 || sup v > 1 || sup w > 1 then true
  else
    let C := #[#[-w[2]!,v[2]!,-u[0]!,t[0]!],
      #[w[1]!,v[0]!,-u[2]!,t[1]!], #[w[0]!,v[1]!,-u[1]!,t[2]!]]
    let g := cert[6*code h+e]!
    let x := (List.range 3).foldl (fun s i => s + weighted g[i]! (cost C[i]!)) 0
    let y := (List.range 3).foldl (fun s i => s + weighted g[i]! (coreCost h[i]!)) 0
    x <= 40*(2+sup v+sup w) && y <= 40

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_five_rows : ∀ a b c d e : Fin 6,
    check a.val b.val c.val d.val e.val = true := by decide

#print axioms raw_literal
#print axioms weights
#print axioms literal_five_rows
end ArchdeaconFourCoreCritic
