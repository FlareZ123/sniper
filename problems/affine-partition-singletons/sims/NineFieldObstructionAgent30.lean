import Std
namespace NineFieldObstruction
set_option maxHeartbeats 4000000

theorem saturated_profile (a b c x : Nat)
    (hp : 9*a+7*b+4*c=117)
    (ht : 3*x+702=81*a+77*b+52*c)
    (hx : 3*x<=351) :
    a=13 ∧ b=0 ∧ c=0 ∧ x=117 := by omega

theorem parallel_triples (t n : Nat) (h : 3*t=36) (hn : n=10) : t>n := by omega

theorem slice_profiles (t s : Nat) (ht : 2<=t) (h : 3*t+s=9) :
    (t=2 ∧ s=3) ∨ (t=3 ∧ s=0) := by omega

theorem separator_degree (outer inner : Nat) (ho : outer<=2)
    (hi : inner<=4) : outer+inner<8 := by omega

theorem raw_moments (a b c d x : Nat)
    (hclasses : a+b+c+d=91)
    (hpairs : 108*a+90*b+63*c+27*d=3510)
    (htriples : 252*a+240*b+165*c+9*d=2925+9*x)
    (hx : 3*x<=351) :
    a=13 ∧ b=0 ∧ c=0 ∧ d=78 ∧ x=117 := by
  have h1 : 9*a+7*b+4*c=117 := by omega
  have h2 : 3*x+702=81*a+77*b+52*c := by omega
  obtain ⟨ha,hb,hc,he⟩ := saturated_profile a b c x h1 h2 hx
  omega

#print axioms saturated_profile
#print axioms parallel_triples
#print axioms slice_profiles
#print axioms separator_degree
#print axioms raw_moments
end NineFieldObstruction
