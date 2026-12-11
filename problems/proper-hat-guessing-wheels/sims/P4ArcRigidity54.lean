import Std

/- Arithmetic cores for the analytic arbitrary-rule P4 arc theorem.
   The game-to-incidence and graph-cover bridges are in the manuscript. -/
namespace P4ArcRigidity54

theorem safe_split (l r : Nat) (hl : l <= 21) (hr : r <= 21)
    (hc : 42 <= l + r) : l = 21 ∧ r = 21 := by omega

theorem miss_cap (t : Nat) (h : 3*t <= 14) : t <= 4 := by omega

theorem endpoint_regularity (a b c d e f g : Nat)
    (ha : a >= 2) (hb : b >= 2) (hc : c >= 2) (hd : d >= 2)
    (he : e >= 2) (hf : f >= 2) (hg : g >= 2)
    (hs : a+b+c+d+e+f+g <= 14) :
    a=2 ∧ b=2 ∧ c=2 ∧ d=2 ∧ e=2 ∧ f=2 ∧ g=2 := by omega

theorem max_degree (d : Nat) (h : 8 <= 2*(8-d)) : d <= 4 := by omega

theorem triple_frequency (n d : Nat) (h : n >= 3) (hn : d <= n)
    (hmax : n <= 3) : d <= 3 := by omega

theorem common_distance_two (a b u v : Nat) (ha : a >= 2)
    (hb : b >= 2) (hu : u <= 1) (hv : v <= 1)
    (h : a+b=2+u+v) : a=2 ∧ b=2 ∧ u=1 ∧ v=1 := by omega

theorem odd5 (a b c d e : Nat) (h0 : a+b=2) (h1 : b+c=2)
    (h2 : c+d=2) (h3 : d+e=2) (h4 : e+a=2) :
    a=1 ∧ b=1 ∧ c=1 ∧ d=1 ∧ e=1 := by omega

theorem odd7 (a b c d e f g : Nat) (h0 : a+b=2) (h1 : b+c=2)
    (h2 : c+d=2) (h3 : d+e=2) (h4 : e+f=2) (h5 : f+g=2)
    (h6 : g+a=2) : a=1 ∧ b=1 ∧ c=1 ∧ d=1 ∧ e=1 ∧ f=1 ∧ g=1 := by omega

theorem odd9 (a b c d e f g h i : Nat) (h0 : a+b=2) (h1 : b+c=2)
    (h2 : c+d=2) (h3 : d+e=2) (h4 : e+f=2) (h5 : f+g=2)
    (h6 : g+h=2) (h7 : h+i=2) (h8 : i+a=2) :
    a=1 ∧ b=1 ∧ c=1 ∧ d=1 ∧ e=1 ∧ f=1 ∧ g=1 ∧ h=1 ∧ i=1 := by omega

theorem tight_slots (l : Nat) (hl : l <= 9) : l*(l-1)+(9-l)*l=8*l := by
  have h : l=0 ∨ l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 ∨ l=6 ∨ l=7 ∨ l=8 ∨ l=9 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem overlap_corner (inside rowOut colOut corner : Nat)
    (hr : inside+rowOut=12) (hc : inside+colOut=12)
    (h : colOut=0) (he : colOut+corner=2) : rowOut=0 ∧ corner=2 := by omega

theorem active_counts (o b : Nat) (h : o+b<=3) (hc : 8<=2*o+4*b) :
    o<=2 ∧ (o=2 → b=1) ∧ (o=1 → b=2) := by omega

theorem clique_weight (n0 n1 n2 : Nat) (h : n0+n1+n2<=4)
    (h0 : n0>0 → n0+n1+n2<=1)
    (h1 : n1>0 → n0+n1+n2<=3)
    (h2 : n0+n1+n2=3 → n1<=1) : 4*n0+2*n1+n2<=4 := by omega

theorem contribution : ∀ o b : Fin 4, o.val <= 2 → o.val+b.val<=3 →
    4 <= 2^(2-o.val) * 2^(3-b.val) := by decide

theorem cover_contradiction (s : Nat) (hl : 36<=s) (hu : s<=32) : False := by omega

-- Dense bipartite case: at most five edges missing from the full 4-by-5 graph.
theorem three_nonfull_deficits (a b c rest : Nat) (ha : a<=3)
    (h1 : a+b>=4) (h2 : a+c>=4) (ht : a+b+c+rest<=5) :
    a=3 ∧ b=1 ∧ c=1 ∧ rest=0 := by omega

theorem four_nonfull_star (a b c d : Nat) (ha : a<=3)
    (h1 : a+b>=4) (h2 : a+c>=4) (h3 : a+d>=4) : a+b+c+d>=6 := by omega

theorem four_nonfull_matching (a b c d : Nat)
    (h1 : a+b>=4) (h2 : c+d>=4) : a+b+c+d>=8 := by omega

#print axioms safe_split
#print axioms miss_cap
#print axioms endpoint_regularity
#print axioms max_degree
#print axioms triple_frequency
#print axioms common_distance_two
#print axioms odd5
#print axioms odd7
#print axioms odd9
#print axioms tight_slots
#print axioms overlap_corner
#print axioms active_counts
#print axioms clique_weight
#print axioms contribution
#print axioms cover_contradiction
#print axioms three_nonfull_deficits
#print axioms four_nonfull_star
#print axioms four_nonfull_matching
end P4ArcRigidity54
