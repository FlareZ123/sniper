import Std

/-! Arithmetic and ordered-forcing kernels for the thin shared-port theorem.
Graph construction, parity response and lifting are analytic in the manuscript. -/

theorem thin_deficiency (k D s a bad both good : Nat)
    (hk : k % 2 = 1)
    (h : good + s + a + 2*bad = k-1+D)
    (hc : good = k+both) :
    D = 1+both+s+a+2*bad := by omega

theorem good_double_majority (D L debt : Nat)
    (hL : L <= D) (h : D = 1+debt+2*(D-L)) :
    D+1 <= 2*L := by omega

theorem one_double_saturation (s a bad both : Nat)
    (h : 1 = 1+both+s+a+2*bad) :
    s=0 ∧ a=0 ∧ bad=0 ∧ both=0 := by omega

theorem alternating_count (c d m k : Nat)
    (hm : m%2=1) (h : m=c+d) (hk : k=m+2)
    (hd : 2*d+1 <= m) (hc : 2*c+1 <= k) :
    2*d+1=m ∧ 2*c=m+1 := by omega

theorem thin_chain_force (h : Nat) (C U : Nat → Prop)
    (c0 : C 0) (u0 : U 0) (u1 : U 1)
    (s : ∀ i, i+1<h → C i → C (i+1) → U (i+2))
    (t : ∀ i, i+1<h → U i → U (i+1) → C (i+1)) :
    ∀ i, i<h → C i ∧ U i ∧ U (i+1) := by
  intro i
  induction i with
  | zero => intro hi; exact ⟨c0,u0,u1⟩
  | succ i ih =>
    intro hi
    have prev := ih (by omega)
    have nextC := t i hi prev.2.1 prev.2.2
    exact ⟨nextC,prev.2.2,s i hi prev.1 nextC⟩

theorem two_group_flip (k a b : Nat)
    (hk : k%2=1) (h : a+b+1=k) : a%2=b%2 := by omega

theorem chain_block_residue (m n e q : Nat)
    (hn : n=4*m+q) (he : 2*e+q=3*n) :
    e%2=q%2 := by omega

#print axioms thin_deficiency
#print axioms good_double_majority
#print axioms one_double_saturation
#print axioms alternating_count
#print axioms thin_chain_force
#print axioms two_group_flip
#print axioms chain_block_residue
