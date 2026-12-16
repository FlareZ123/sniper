import Std
def lift2 (x : Nat) : Int := if 15 ≤ x then (x:Int)-17 else x
def row (c l a : Nat) : List Int := (List.range 17).map (fun x => lift2 ((c+l*x+a*(x^8%17))%17))
def valid (xs : List Int) : Bool := xs.all (fun x => decide (x≤13)) && decide (xs.sum=34) && decide ((xs.map (fun x => max (-x) 0)).sum≤2)
def cost (xs : List Int) : Int := (xs.map (fun x => x*(x-1)/2)).sum
def costs (a : Nat) : List Int := ((((List.range 17).flatMap fun l => (List.range 17).map (fun c => row c l a)).filter valid).map cost).eraseDups
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem heavy34Costs : costs 0 = [17] ∧ costs 1 = [25] ∧ costs 9 = [53] ∧ costs 8 = [53] ∧ costs 4 = [] ∧ costs 13 = [] := by decide
theorem splitHeavy34 : ∀ c : Nat, 8*17+8*25+2*53 ≠ 561+17*c := by omega
theorem fiveZeroDirections (e w : Nat) (he : e≤2) (hw : w=11) : 5≤18-(e+w) := by omega
theorem residueTwoSupports (b h l : Nat) (hb : b=h+l) (hm : 2*h+l=11) : 6≤b ∧ b≤11 ∧ 1≤l := by omega
theorem lightIsolation (b : Nat) (hb : b≤10) : 6+(b-1)≤15 := by omega
theorem heavyDegree (b h : Nat) (hb : b=9) (hh : h=2) : ∀ d : Fin 8, 2≤d.val → b-1-d.val < b-h := by intro d hd; omega
#print axioms heavy34Costs
#print axioms splitHeavy34
#print axioms fiveZeroDirections
#print axioms residueTwoSupports
#print axioms lightIsolation
#print axioms heavyDegree
