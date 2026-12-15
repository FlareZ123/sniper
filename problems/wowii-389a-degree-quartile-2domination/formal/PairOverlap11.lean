import Std
namespace PairOverlap11

abbrev repair (x y : Fin 3) (preferX : Bool) : Bool × Bool :=
  if x = 0 then (true, y == 0)
  else if y = 0 then (false, true)
  else if x = 2 then (false, y != 2)
  else if y = 2 then (true, false)
  else (preferX, !preferX)
abbrev inc (x : Fin 3) : Fin 3 := if x=0 then 1 else 2
abbrev bit (x : Bool) : Nat := if x then 1 else 0
abbrev sel (x y : Fin 3) (b : Bool) : Nat := bit (repair x y b).1

theorem own_decreasing : ∀ (x y : Fin 3) (b : Bool), sel (inc x) y b ≤ sel x y b := by decide
theorem mate_increasing : ∀ (x y : Fin 3) (b : Bool), sel x y b ≤ sel x (inc y) b := by decide
theorem shared_decreasing : ∀ (x y : Fin 3) (b : Bool), sel (inc x) (inc y) b ≤ sel x y b := by decide
theorem both_iff : ∀ (x y : Fin 3) (b : Bool), ((repair x y b).1 = true ∧ (repair x y b).2 = true) ↔ x=0 ∧ y=0 := by decide
theorem none_iff : ∀ (x y : Fin 3) (b : Bool), ((repair x y b).1 = false ∧ (repair x y b).2 = false) ↔ x=2 ∧ y=2 := by decide

theorem histogram (m a b c d e u n : Nat)
    (ha : a ≤ m) (hb : b ≤ m) (hc : c ≤ m) (hd : d ≤ m)
    (he : 2*e = 2*a + 3*b + 4*c + 5*d)
    (hn : n = a+b+c+d+e+u) (hq : n ≤ 4*(a+b+c+d+3*m)) :
    e ≤ 7*m ∧ u ≤ 17*m ∧ e+u ≤ 24*m := by omega

abbrev B : Int := 5000
abbrev pn : Int := 1037
abbrev tn : Int := 3963
abbrev den : Int := 1000000000
abbrev SD : Int := 2*B^10
abbrev RD : Int := B^12*SD^2
abbrev pref (a b : Nat) : Int := if a=b then 1 else if a>b then 2 else 0
abbrev selected2 (a b x y : Nat) : Int :=
  if x=0 then 2 else if x≥2 then 0 else if y=0 then 0 else if y≥2 then 2 else pref a b
abbrev choose (n k : Nat) : Int := (([[1],[1,1],[1,2,1],[1,3,3,1],[1,4,6,4,1],[1,5,10,10,5,1]] : List (List Int))[n]!)[k]!
abbrev weight (n k : Nat) : Int := choose n k*pn^k*tn^(n-k)
abbrev joint (a b j dx dy dj : Nat) (g : Nat → Nat → Int) : Int :=
  let nx := a-1-j-dx
  let ny := b-1-j-dy
  let nz := j-dj
  B^(10-(nx+ny+nz)) * ((List.range (nx+1)).foldl (fun u i => u +
    ((List.range (ny+1)).foldl (fun v k => v +
      ((List.range (nz+1)).foldl (fun w z => w + weight nx i*weight ny k*weight nz z*g (i+z) (k+z)) 0)) 0)) 0)
abbrev c (a b j : Nat) : Int := joint a b j 0 0 0 (fun x y => selected2 a b x y+selected2 b a y x)
abbrev s (a b j : Nat) : Int := joint a b j 1 0 0 (selected2 a b)
abbrev both (a b : Nat) : Int := joint a b 1 0 0 1 (fun x y => if x=0 ∧ y=0 then 2 else 0)
abbrev none (a b : Nat) : Int := joint a b 1 0 0 1 (fun x y => if x≥2 ∧ y≥2 then 2 else 0)
abbrev R (d : Nat) (x y : Int) : Int := (tn^(d-1)*(SD^2-x*y)+(d-2 : Nat)*pn*tn^(d-2)*(SD-x)*(SD-y))*B^(13-d)
abbrev RS (d : Nat) (x y : Int) : Int := SD*(tn^(d-1)*(SD-x)+(d-2 : Nat)*pn*tn^(d-2)*y)*B^(13-d)
abbrev L (a : Nat) : Int := ([664571817,553482400,502122394,499861981] : List Int)[a-3]!
abbrev P (a b j : Nat) : Int := ([-15915021,-42956694,-3597919,-39410121,-36481453,-41435497,-37899095,-42980914,-27589806,-36012184,-21432817,-30772168,-13158303,-24755085,-17563803,-28747802,0,-18353710,-20011755,-18901217,-14317443,-17430173,-1397607,-8872434,11136033,6826960,-3761688,-870047,-12486905,-8803712,-2087026,-2703834] : List Int)[8*(a-3)+2*(b-3)+j]!
abbrev Q (a b : Nat) : Int :=
  let u := min a b - 3
  let v := max a b - 3
  ([-73944937,-63145865,-53041440,-44968006,-52615083,-43603377,-28954904,-25598758,-11953790,3206622] : List Int)[if u=0 then v else if u=1 then v+3 else if u=2 then v+5 else 9]!
abbrev H (d : Nat) : Int := ([218097003,182205602,152000110,130285647,112271820,102777743,96797819] : List Int)[d-7]!
abbrev F (d : Nat) : Int := (tn^(d+1)+(d:Int)*pn*tn^d)*B^(30-d)
abbrev bound_num : Int := den*(24*pn*B^30 + ((List.range 17).map (fun i => F (i+14))).foldl (·+·) 0) + B^31*(((List.range 4).map (fun i => L (i+3))).foldl (·+·) 0 + ((List.range 7).map (fun i => H (i+7))).foldl (·+·) 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem low_dual : ∀ (a b : Fin 4) (j : Fin 2), c (a.val+3) (b.val+3) j.val*den ≤ (L (a.val+3)+L (b.val+3) - (a.val+2-j.val : Nat)*P (a.val+3) (b.val+3) j.val - (b.val+2-j.val : Nat)*P (b.val+3) (a.val+3) j.val - (if j=1 then Q (a.val+3) (b.val+3) else 0))*SD := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high_diagonal_dual : ∀ (d : Fin 7) (a b : Fin 4) (j : Fin 2), R (d.val+7) (s (a.val+3) (b.val+3) j.val) (s (a.val+3) (b.val+3) j.val)*den ≤ (H (d.val+7)+2*P (a.val+3) (b.val+3) j.val)*RD := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high_full_dual : ∀ (d : Fin 7) (a b : Fin 4) (j : Fin 2) (c' e : Fin 4) (k : Fin 2), R (d.val+7) (s (a.val+3) (b.val+3) j.val) (s (c'.val+3) (e.val+3) k.val)*den ≤ (H (d.val+7)+P (a.val+3) (b.val+3) j.val+P (c'.val+3) (e.val+3) k.val)*RD := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high_same_dual : ∀ (d : Fin 7) (a b : Fin 4), RS (d.val+7) (both (a.val+3) (b.val+3)) (none (a.val+3) (b.val+3))*den ≤ (H (d.val+7)+Q (a.val+3) (b.val+3))*RD := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prices_nonnegative : (∀ a : Fin 4, L (a.val+3) ≥ 0) ∧ (∀ d : Fin 7, H (d.val+7) ≥ 0) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bound_lt_nine : bound_num < 9*B^31*den := by decide

abbrev cap (d : Nat) : Nat := ([1,3,4,6,7,8,9] : List Nat)[d-7]!
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allowed_overlap : ∀ (d : Fin 7) (m : Fin 12), m.val ≤ d.val+5 → ((m.val:Int)*B^m.val ≤ (d.val+5 : Nat)*(B^m.val-tn^m.val) ↔ m.val ≤ cap (d.val+7)) := by decide

#print axioms own_decreasing
#print axioms mate_increasing
#print axioms shared_decreasing
#print axioms both_iff
#print axioms none_iff
#print axioms histogram
#print axioms low_dual
#print axioms high_diagonal_dual
#print axioms high_full_dual
#print axioms high_same_dual
#print axioms prices_nonnegative
#print axioms bound_lt_nine
#print axioms allowed_overlap
end PairOverlap11
