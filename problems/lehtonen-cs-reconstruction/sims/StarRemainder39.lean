import Lean

/- Arithmetic cores of remaining-stars-agent39.md. -/

theorem three_bad_sum (k T B R Q : Nat)
    (hT : T=2*k-4 ∨ T=2*k-3) (hk : k>=8)
    (hQ : Q<B) (hR : R<=2*k) (hMass : 3*Q+R=3*B+T) :
    R=T+3 ∧ Q+1=B := by omega

theorem four_transfer_repairs_three (u v : Nat) (hv : v>=4)
    (hu : u%3=2) (hvr : v%3=1 ∨ v%3=2) :
    (u+4)%3+(v-4)%3+3=u%3+v%3 := by omega

theorem four_transfer_moves_unique_one (u v : Nat) (hv : v>=4)
    (hu : u%3=1) (hvr : v%3=2) :
    (u+4)%3=2 ∧ (v-4)%3=1 := by omega

theorem two_bin_interval (C1 C2 n : Nat) (hn : n<=C1+C2) :
    min C1 n-(n-C2)=min (min C1 C2) (min n (C1+C2-n)) := by omega

theorem single_slack_two_bin_impossible (k b : Nat) (hk : k>=8) (hb : b>=3)
    (hMass : 3*b+(2*k-4)=2*k+2) : False := by omega

theorem tight_star_large (k m a c T b : Nat) (hk : k>=8)
    (hm : m>=k-1) (hmc : m=a+c) (hT : T=m+2*a)
    (ht : T=2*k-2 ∨ T=2*k-1) (hl : T+3*b>=3*(k-1)) :
    c>=3 ∧ b>=2 ∧ 4*c+T+3*b>4*k ∧ (T=2*k-2 → b>=3) := by omega

theorem center_one_anchor (k m a b c : Nat) (hk : k>=8)
    (hm : m>=k-1) (ha : a>=1) (hb : b>=1) (hc : c=1)
    (h : m=a+b+c) (hL : m+2*a+3*b>=3*(k-1)) :
    (b>=2 ∧ m+2*a+3*b>=3*(k-1)+1) ∨ (a>=2 ∧ m+2*a>=2*(k-1)+1) := by omega

theorem center_three_descent (m c h j r off : Nat)
    (hm : m>=7) (hc : c>=1) (hh : h>=1) (hmax : h<=m+c)
    (hj : j=h-m) (hr : r<=2)
    (hoff : (r=0 ∧ off=0) ∨ (r=1 ∧ off=3) ∨
             (r=2 ∧ off=2) ∨ (r=2 ∧ off=6 ∧ c+2*h>=5)) :
    3*c+h+3*j+off>=4 ∧ 3*c+h+3*j+off<4*c+3*h+r := by omega

#print axioms three_bad_sum
#print axioms four_transfer_repairs_three
#print axioms four_transfer_moves_unique_one
#print axioms two_bin_interval
#print axioms single_slack_two_bin_impossible
#print axioms tight_star_large
#print axioms center_one_anchor
#print axioms center_three_descent
