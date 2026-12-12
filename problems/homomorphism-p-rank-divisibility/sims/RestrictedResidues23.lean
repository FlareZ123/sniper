import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ternaryGauss : ∀ a : Fin 3,
    ((List.range 3).foldl (fun n x => (n + 3 ^ ((a.val * x*x)%3))%13) 0) ≠ 0 := by decide

theorem order7 : (7^6 : Nat)%13 = 12 ∧ 7^4%13=9 ∧ 7^12%169=118 := by decide

theorem order3 : (3^3 : Nat)%169 = 27 ∧ 3%13 ≠ 1 := by decide

theorem exactLift : (1+6*3^4+20*3^6 : Nat)%169=26 := by decide

def heis (a b : Fin 3 × Fin 3 × Fin 3) : Fin 3 × Fin 3 × Fin 3 :=
  (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2+a.1*b.2.1)

def countCodim (g : Fin 3 × Fin 3 × Fin 3) : Nat :=
  if g.1=0 ∧ g.2.1=0 ∧ g.2.2=0 then 0
  else if g.1=0 ∧ g.2.1≠0 then 4 else 6

def triples : List (Fin 3 × Fin 3 × Fin 3) :=
  (List.finRange 3).flatMap fun a => (List.finRange 3).flatMap fun b => (List.finRange 3).map fun c => (a,b,c)

theorem assocHeis : triples.all (fun a => triples.all (fun b => triples.all (fun c => heis (heis a b) c == heis a (heis b c)))) = true := by decide

theorem exponentHeis : triples.all (fun a => heis (heis a a) a == (0,0,0)) = true := by decide

theorem histogram : (triples.filter (fun g => countCodim g == 0)).length = 1 ∧
  (triples.filter (fun g => countCodim g == 4)).length = 6 ∧
  (triples.filter (fun g => countCodim g == 6)).length = 20 := by decide

#print axioms ternaryGauss
#print axioms order7
#print axioms order3
#print axioms exactLift
#print axioms assocHeis
#print axioms exponentHeis
#print axioms histogram
