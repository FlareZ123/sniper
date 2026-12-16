import Lean

/- Arithmetic for exact odd transition values. Graph incidence and the
   simple bipartite stub-pairing constructions are proved separately. -/
namespace RankTwoTransition80

theorem adjusted_slack_identity (e b l h q H delta m : Int)
    (hb : b=l+h) (hl : e=2*l+delta+q)
    (hs : 2*e-m=2*l+3*h+H) :
    5*e-6*b=2*m+delta+q+2*H := by omega

theorem odd_slack_no_tie (e b l q H : Int)
    (he : e%2=1) (hq : 0<=q) (_hH : 0<=H)
    (hp : e=2*l+q) (hs : 5*e-6*b=q+2*H)
    (hpos : 0<q -> 1<=H) : 3<=5*e-6*b := by
  have h : 0<q := by omega
  have := hpos h
  omega

theorem odd_monotone_free_slack (e b l h L H : Int)
    (he : e%2=1) (hb : b=l+h) (hl : e=2*l+L)
    (hh : e=3*h+H) (hL : 0<=L) (hpos : 0<L -> 3<=H) :
    9<=5*e-6*b := by
  have hp : 0<L := by omega
  have := hpos hp
  omega

theorem preceding_residues (k : Int) :
    let b := (5*k+3)/6
    let s := 5*k-6*b
    (k%6=0 -> s=0) ∧ (k%6=1 -> s= -1) ∧
    (k%6=2 -> s= -2) ∧ (k%6=3 -> s= -3) ∧
    (k%6=4 -> s=2) ∧ (k%6=5 -> s=1) := by dsimp; omega

theorem earlier_residues (k b : Int) (hb : b < (5*k+3)/6) :
    (k%2=0 -> 0<=5*k-6*b) ∧
    (k%2=1 -> 5*k-6*b=3 ∨ 5*k-6*b=5 ∨ 5*k-6*b=7 ∨ 9<=5*k-6*b) := by omega

theorem odd_small_deletion_slack (e l S delta q H : Int)
    (he : e%2=0) (hd : delta=0 ∨ delta=1) (hq : 0<=q) (hH : 0<=H)
    (hp : e=2*l+delta+q) (hs : S=delta+q+2*H)
    (hpos : 0<q -> 1<=H) (hS : S=0 ∨ S=2) :
    delta=0 ∧ q=0 ∧ 2*H=S := by
  by_cases h : 0<q
  · have := hpos h; omega
  · omega

theorem odd_four_deletion_slack (e l delta q H : Int)
    (he : e%2=0) (hd : delta=0 ∨ delta=1) (hq : 0<=q) (hH : 0<=H)
    (hp : e=2*l+delta+q) (hs : 4=delta+q+2*H)
    (hpos : 0<q -> 1<=H) :
    (delta=0 ∧ q=0 ∧ H=2) ∨ (delta=0 ∧ q=2 ∧ H=1) ∨
    (delta=1 ∧ q=1 ∧ H=1) := by
  by_cases h : 0<q
  · have := hpos h; omega
  · omega

theorem even_one_deletion_slack (e l delta q H : Int)
    (he : e%2=1) (hd : delta=0 ∨ delta=1) (hq : 0<=q) (hH : 0<=H)
    (hp : e=2*l+delta+q) (hs : 1=delta+q+2*H)
    (hpos : 0<q -> 1<=H) : delta=1 ∧ q=0 ∧ H=0 := by
  by_cases h : 0<q
  · have := hpos h; omega
  · omega

theorem reverse_allocation (k a b tA tB m E UA l : Int)
    (hk : 100<=k) (ha : 4*k<=5*a) (hb : b=a+1)
    (hm : 0<=m) (hm1 : m<=1) (hE : E<=1) (hTA : 0<=tA)
    (ht : tA+tB=k+m) (hd : 6*b+2*m-E<=5*tB)
    (hu : a-2*tA-m<=UA) (hl : 3*b-2*tB+m<=l) :
    7*k<=10*UA ∧ 3*k<=10*l := by omega

theorem many_open_paths (k UA l : Int) (hk : 100<=k)
    (hu : 7*k<=10*UA) (hl : 3*k<=10*l) : 2*k+1<UA*l := by
  have hl10 : 10<=l := by omega
  have hu0 : 0<=UA := by omega
  have h := Int.mul_le_mul_of_nonneg_left hl10 hu0
  have he : UA*10=10*UA := by grind
  omega

theorem mixed_cost (k a tA u : Int) (hk : 1000<=k)
    (ha : 4*k<=5*a) (hu : u<=24) (hd : 6*(a-u)<=5*tA) : a<tA := by omega

theorem negative_deleted_cost (d r P : Int) (hr : 0<=r) (hd : r<=d)
    (hp : r*(d-r)<=P) (hn : P-r<0) : r=d := by
  by_cases h : r=d
  · exact h
  · have h1 : 1<=d-r := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 hr
    omega

theorem deletion_cannot_beat_two (k a r : Int) (hk : 100<=k)
    (ha : 4*k<=5*a) (hs : r*r<=2*(k+1)) : r+2<a := by
  by_cases h : r+2<a
  · exact h
  · have hr : 10<=r := by omega
    have h0 : 0<=r := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right hr h0
    omega

theorem pure_even_parameters (k b : Int) (hk : 30<=k) (hb : 4*k<=5*(b-1))
    (he : k%2=0) (hs : 0<=5*k-6*b) :
    let l := k/2
    let h := b-l
    let H := (5*k-6*b)/2
    3<=h ∧ 3+H<=l ∧ 0<=H ∧ 3*h+H=k := by dsimp; omega

theorem pure_odd_small_parameters (k b : Int) (hk : 30<=k) (hb : 4*k<=5*(b-1))
    (he : k%2=1) (hs : 5*k-6*b=3 ∨ 5*k-6*b=5 ∨ 5*k-6*b=7) :
    let l := (k-1)/2
    let h := b-l
    let H := (5*k-6*b-1)/2
    3<=h ∧ 1<=H ∧ H<=3 ∧ 3+H<=l ∧ 3*h+H=k+1 := by dsimp; omega

theorem pure_odd_large_parameters (k b : Int) (hk : 30<=k) (hb : 4*k<=5*(b-1))
    (he : k%2=1) (hs : 9<=5*k-6*b) :
    let l := (k-1)/2
    let h := b-l
    let H := (5*k-6*b-3)/2
    3<=h ∧ 3<=H ∧ 3+H<=l-1 ∧ 3*h+H=k := by dsimp; omega

#print axioms adjusted_slack_identity
#print axioms odd_slack_no_tie
#print axioms odd_monotone_free_slack
#print axioms preceding_residues
#print axioms earlier_residues
#print axioms odd_small_deletion_slack
#print axioms odd_four_deletion_slack
#print axioms even_one_deletion_slack
#print axioms reverse_allocation
#print axioms many_open_paths
#print axioms mixed_cost
#print axioms negative_deleted_cost
#print axioms deletion_cannot_beat_two
#print axioms pure_even_parameters
#print axioms pure_odd_small_parameters
#print axioms pure_odd_large_parameters
end RankTwoTransition80
