import Std.Tactic

namespace PaletteDisjointPocket36

theorem pocket_capacity (n k l : Nat) (hs : k + l = 2)
    (hk : (n+k)%2 = 1) (hl : (n+l)%2 = 1)
    (dk : n+k >= 3) (dl : n+l >= 3)
    (hle : k <= l) (hsmall : ¬ (n = 2 ∧ k = 1 ∧ l = 1)) :
    n >= 3+k ∧ (n-(3+k))%2 = 0 := by omega

theorem pocket_spins (k l : Int) (h : k+l=2) :
    -k+(3+k)=3 ∧ -l-(3+k) = -5 := by omega

theorem pocket_residues (t : Bool) :
    let x : Int := if t then 1 else -1
    (x+3*x)%8=4 ∧ (x-5*x)%8=4 := by
  cases t <;> decide

theorem pocket_positive (t : Bool) :
    let x : Int := if t then 1 else -1
    (x+x+x+x)%8=4 := by cases t <;> decide

theorem small_pocket (n k l : Nat) (hn : n=2)
    (hs : k+l=2) (hk : (n+k)%2=1) (hl : (n+l)%2=1) :
    k=1 ∧ l=1 := by omega

theorem bound_charge (d k : Nat) (hd : d=2) (h : d+k>=4) : k>=2 := by omega

theorem only_supply (k l : Nat) (h : k+l<=2) (hk : k>=2) : l=0 := by omega

theorem three_crossings (d x y : Nat) (h : d>=x+y) (hx : x>=2) (hy : y>=1) : d>=3 := by omega

theorem deficit_equality (eta b slack : Int) (hb : b<=4) (hs : slack>=0)
    (he : eta%2=0) (hn : eta<0) (h : 2*eta>=slack-b) :
    eta = -2 ∧ b=4 ∧ slack=0 := by omega

#print axioms pocket_capacity
#print axioms pocket_spins
#print axioms pocket_residues
#print axioms pocket_positive
#print axioms small_pocket
#print axioms bound_charge
#print axioms only_supply
#print axioms three_crossings
#print axioms deficit_equality

end PaletteDisjointPocket36
