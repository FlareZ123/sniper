import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace LocalAreaMap44

def l : Nat → Int
 | 0 => 3 | 1 => 4 | 2 => 5 | 3 => -1 | _ => -2

def ids : List Nat := [0,1,2,3,4]
def pos : List Nat := [0,1,2]
def others (i : Nat) := ids.filter (· != i)
def L : Int := 420
def T : Int := 840
def D (i : Nat) : Int := (others i).foldl (fun x j => x*(l i-l j)) 1
def term (k i : Nat) : Int := (T / D i)*(l i)^k
def dlog (k i j : Nat) : Int :=
 if i=j then (k:Int)*(L/l i) - (others i).foldl (fun x t => x+L/(l i-l t)) 0 else L/(l i-l j)
def d2log (k i j m : Nat) : Int :=
 if j=i then
   if m=i then -(k:Int)*(L/l i)^2 + (others i).foldl (fun x t => x+(L/(l i-l t))^2) 0 else -(L/(l i-l m))^2
 else if m=i then -(L/(l i-l j))^2 else if m=j then (L/(l i-l j))^2 else 0

def s (k : Nat) : Int := pos.foldl (fun x i => x+term k i) 0
def d (k j : Nat) : Int := pos.foldl (fun x i => x+term k i*dlog k i j) 0
def d2 (k j m : Nat) : Int := pos.foldl (fun x i => x+term k i*(dlog k i j*dlog k i m+d2log k i j m)) 0

def scale : Int := 5*T*L^2
def P := 5*L^2*s 4
def H := L^2*s 5
def p1 (j : Nat) := 5*L*d 4 j
def h1 (j : Nat) := L*d 5 j
def p2 (j m : Nat) := 5*d2 4 j m
def h2 (j m : Nat) := d2 5 j m
-- G / P^2 is the gradient of H/P; A / P^3 is its Hessian.
def G (j : Nat) : Int := P*h1 j-H*p1 j
def A (j m : Nat) : Int := P^2*h2 j m-P*H*p2 j m-G j*p1 m-p1 j*G m
def S := ids.foldl (fun x i => x+G i) 0
def N (j m : Nat) : Int := S*A j m-G j*(ids.foldl (fun x i => x+A i m) 0)

def det3 (f : Nat → Nat → Int) : Int :=
 f 0 0*(f 1 1*f 2 2-f 1 2*f 2 1)-f 0 1*(f 1 0*f 2 2-f 1 2*f 2 0)+f 0 2*(f 1 0*f 2 1-f 1 1*f 2 0)
def det4 (f : Nat → Nat → Int) : Int :=
 f 0 0*det3 (fun i j => f (i+1) (j+1)) -
 f 0 1*det3 (fun i j => f (i+1) (if j=0 then 0 else j+1)) +
 f 0 2*det3 (fun i j => f (i+1) (if j=2 then 3 else j)) -
 f 0 3*det3 (fun i j => f (i+1) j)

theorem exactDivision : (pos.all (fun i => T % D i == 0 && L % l i == 0 && (others i).all (fun j => L % (l i-l j) == 0))) = true := by decide
theorem mass : 280*P = 261*scale := by decide
theorem firstMoment : 4200*H = 7681*scale := by decide
theorem hessianDet : det4 A ≠ 0 := by decide
theorem normalizedDet : det4 N ≠ 0 := by decide
#print axioms exactDivision
#print axioms mass
#print axioms firstMoment
#print axioms hessianDet
#print axioms normalizedDet
end LocalAreaMap44
