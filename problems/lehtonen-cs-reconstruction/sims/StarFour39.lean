import Lean

/- Arithmetic cores of center4-stars-agent39.md.
   No claim of end-to-end formalization of the content-graph induction. -/

theorem star_floor_deficit (s C Q R L : Nat)
    (hL : L >= 3*s) (hQ : Q < C) (hR : R <= 3*s)
    (hMass : 4*Q+R+4 = 4*C+L) : L = 3*s ∧ R = 3*s ∧ Q+1=C := by
  omega

theorem star_partner_interval (m t q : Nat)
    (hm : m>0) (ht : t>0) (hq : q>0) (hc : q<m+t) :
    max 0 (q-m) < min t q := by
  omega

theorem star_descent_large (q r y off : Nat)
    (hq : q>=7) (hr : r<=3) (ho : off<=4 ∨ (off=8 ∧ r>=2))
    (hl : y>=q) (hu : y<=3*q+off) : 5<=y ∧ y<4*q+r := by
  omega

def fourTable123 : List (Nat × Nat × Nat) := [
 (1,1,5),(1,2,5),(1,3,5),(2,0,5),(2,1,6),(2,2,6),(2,3,6),
 (3,0,5),(3,1,7),(3,2,7),(3,3,7),(4,0,5),(4,1,8),(4,2,8),(4,3,8),
 (5,0,5),(5,1,9),(5,2,9),(5,3,9),(6,0,6),(6,1,10),(6,2,10),(6,3,10)]

def fourTable12 (a : Nat) (common3 : Bool) : List (Nat × Nat × Nat) :=
  [(1,1,5),(1,2,5),(1,3,if common3 then 5 else 9),
   (2,1,6),(2,2,6),(2,3,if common3 then 5 else 10),
   (3,1,7),(3,2,7),(3,3,if common3 then 6 else 11),
   (4,0,5),(4,1,9),(4,2,9),(4,3,if common3 then 7 else 13),
   (5,0,5),(5,1,9),(5,2,9),(5,3,if common3 then 9 else 13),
   (6,0,6),(6,1,10),(6,2,10),(6,3,if common3 then 9 else 14)] ++
   (if a>=2 then [(3,0,5)] else [])

def fourTable13 (b : Nat) (common2 : Bool) : List (Nat × Nat × Nat) :=
  [(1,1,5),(1,2,if common2 then 5 else 9),(1,3,5),
   (2,1,if common2 then 6 else if b>=2 then 10 else 8),
   (2,2,if common2 then 6 else 12),
   (2,3,if common2 then 6 else if b>=2 then 10 else 8),
   (3,0,5),(3,1,7),(3,2,if common2 then 5 else 13),(3,3,7),
   (4,0,6),(4,1,10),(4,2,if common2 then 6 else 12),(4,3,10),
   (5,0,5),(5,1,9),(5,2,if common2 then 7 else 13),(5,3,9),
   (6,0,6),(6,1,10),(6,2,if common2 then 10 else 14),(6,3,10)] ++
   (if b>=2 then [(2,0,6)] else [])

def feasible (a b : Nat) (q y : Nat) : Bool :=
  (List.range (a+1)).any (fun j => (List.range (b+1)).any (fun l =>
    j+l<=q && q<=6+j+l && y==q+j+2*l))

def checkTable (a b : Nat) (offset : Nat → Nat) (T : List (Nat × Nat × Nat)) : Bool :=
  T.all (fun (q,r,y) => y>=offset r && feasible a b q (y-offset r))

theorem star_small_123 : checkTable 1 1 (fun r => if r==0 then 0 else 4) fourTable123 = true := by decide

theorem star_small_12 :
    ([1,2] : List Nat).all (fun a => [true,false].all (fun c =>
    checkTable a 0 (fun r => if r==0 then 0 else if r==3 then if c then 3 else 8 else 4) (fourTable12 a c))) = true := by decide

theorem star_small_13 :
    ([1,2] : List Nat).all (fun b => [true,false].all (fun c =>
    checkTable 0 b (fun r => if r==0 then 0 else if r==2 then if c then 2 else 8 else 4) (fourTable13 b c))) = true := by decide

#print axioms star_floor_deficit
#print axioms star_partner_interval
#print axioms star_descent_large
#print axioms star_small_123
#print axioms star_small_12
#print axioms star_small_13
