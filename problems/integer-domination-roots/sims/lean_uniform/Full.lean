import Seeds
namespace DominationGraph
open DominationRatios

def zrec (t : Nat) : Nat → Nat
  | 0 => 0
  | l+1 => t*t*zrec t l + (t-1)

def Z (t : Nat) : Nat := zrec t (4*(t+1))

theorem zrec_pos (t l : Nat) (ht : 2≤t) : 0 < zrec t (l+1) := by
  unfold zrec
  omega

theorem Z_pos (t : Nat) (ht : 2≤t) : 0 < Z t := by
  have h : 4*(t+1)=4*t+3+1 := by omega
  unfold Z; rw [h]; exact zrec_pos t _ ht

theorem natCast_pred (t : Nat) (ht : 1≤t) : ((t-1:Nat):Rat) = (t:Rat)-1 := by
  have h : t-1+1=t := by omega
  have he := congrArg (fun a : Nat => (a:Rat)) h
  simp only [Rat.natCast_add,Rat.natCast_ofNat] at he
  grind

theorem zrec_identity (t l : Nat) (ht : 1≤t) :
    (-(t:Rat))^(2*l)-1 = ((t:Rat)+1)*(zrec t l:Rat) := by
  induction l with
  | zero => change (-(t:Rat))^0-1=((t:Rat)+1)*(0:Rat); rw [Rat.pow_zero]; grind
  | succ l ih =>
    have he : 2*(l+1)=2*l+1+1 := by omega
    rw [he,Rat.pow_succ,Rat.pow_succ,zrec,Rat.natCast_add,Rat.natCast_mul,Rat.natCast_mul,natCast_pred t ht]
    grind

theorem Z_identity (t : Nat) (ht : 1≤t) :
    (1+ -((t:Rat)+1))^(8*(t+1))-1 = ((t:Rat)+1)*(Z t:Rat) := by
  have he : (1+ -((t:Rat)+1)) = -(t:Rat) := by grind
  rw [he,show 8*(t+1)=2*(4*(t+1)) by omega]
  exact zrec_identity t _ ht

/-- The nonnegative part counts, including at least one pair, triple, and singleton. -/
theorem seed_parameters (t j : Nat) (ht : 3≤t) (ho : t%2=1) (hj : j≤t+1) :
    ∃ s e c : Nat, 1≤e ∧ 1≤c ∧ 2*e=j+3*t*c ∧ s+1+2*e+3*c=8*(t+1) := by
  by_cases h : j%2=0
  · let e := (j+6*t)/2
    let s := 8*(t+1)-1-2*e-6
    refine ⟨s,e,2,?_,by decide,?_,?_⟩ <;> dsimp [s,e] <;> omega
  · let e := (j+3*t)/2
    let s := 8*(t+1)-1-2*e-3
    refine ⟨s,e,1,?_,by decide,?_,?_⟩ <;> dsimp [s,e] <;> omega

theorem parameter_cast (t j e c : Nat) (h : 2*e=j+3*t*c) :
    2*(e:Rat)=(j:Rat)+3*(t:Rat)*(c:Rat) := by
  have he := congrArg (fun a : Nat => (a:Rat)) h
  simp only [Rat.natCast_add,Rat.natCast_mul,Rat.natCast_ofNat] at he
  exact he

theorem positive_q (t j : Nat) (ht : 3≤t) : 0 < q (Z t) j := by
  have hz : 0 < (Z t:Rat) := Rat.natCast_pos.mpr (Z_pos t (by omega))
  have hj : 0 ≤ (j:Rat) := Rat.natCast_nonneg
  unfold q
  grind

theorem seed_pair_value (t j s e c : Nat) (ht : 3≤t) (he : 1≤e)
    (hpar : 2*e=j+3*t*c) (hlen : s+1+2*e+3*c=8*(t+1)) :
    D (seed s (e-1) c 1) (-((t:Rat)+1)) = ((t:Rat)+1)*q (Z t) j := by
  have hlen' : s+1+2*(e-1)+3*c+2=8*(t+1) := by omega
  have hpar' := parameter_cast t j e c hpar
  rw [seed_pair_D,hlen',Z_identity t (by omega),natCast_pred e he]
  unfold q
  grind

theorem seed_triple_value (t j s e c : Nat) (ht : 3≤t) (hc : 1≤c)
    (hpar : 2*e=j+3*t*c) (hlen : s+1+2*e+3*c=8*(t+1)) :
    D (seed s e (c-1) 2) (-((t:Rat)+1)) = ((t:Rat)+1)*q (Z t) j := by
  have hlen' : s+1+2*e+3*(c-1)+3=8*(t+1) := by omega
  have hpar' := parameter_cast t j e c hpar
  rw [seed_triple_D,hlen',Z_identity t (by omega),natCast_pred c hc]
  unfold q
  grind

theorem positive_product_nonzero (a b : Rat) (ha : 0 < a) (hb : 0 < b) : a*b ≠ 0 := by
  have ha0 : a ≠ 0 := by grind
  have hb0 : b ≠ 0 := by grind
  grind

theorem rat_pos_succ (a : Rat) (ha : 0 < a) : 0 < a+1 := by grind

theorem positive_cancel (a b c : Rat) (ha : 0 < a) (hc : 0 < c) : (a*b)/(a*c)=b/c := by
  have ha0 : a ≠ 0 := by grind
  have hc0 : c ≠ 0 := by grind
  grind

theorem forward_seed (t j : Nat) (ht : 3≤t) (ho : t%2=1) (hj : j<t+1) :
    ratios (-((t:Rat)+1)) (q (Z t) (j+1)/q (Z t) j) := by
  obtain ⟨s,e,c,he,hc,hpar,hlen⟩ := seed_parameters t (j+1) ht ho (by omega)
  let G := seed s (e-1) c 1
  let R := seedMark s (e-1) c 1
  let x := -((t:Rat)+1)
  have hD : D G x = ((t:Rat)+1)*q (Z t) (j+1) := seed_pair_value t (j+1) s e c ht he hpar hlen
  have hT : eval G R x = ((t:Rat)+1)*q (Z t) j := by
    change eval (seed s (e-1) c (0+1)) (seedMark s (e-1) c (0+1)) x = _
    rw [seed_T,hD,Rat.pow_succ,Rat.pow_zero]
    unfold q x
    rw [Rat.natCast_add]
    grind
  have htpos : 0 < (t:Rat) := Rat.natCast_pos.mpr (by omega)
  have hmp : 0 < (t:Rat)+1 := rat_pos_succ _ htpos
  have h1 := positive_q t j ht
  have h2 := positive_q t (j+1) ht
  refine ⟨G,R,seed_accessible s (e-1) c 1,?_,?_,?_⟩
  · rw [hT]; exact positive_product_nonzero _ _ hmp h1
  · rw [hD]; exact positive_product_nonzero _ _ hmp h2
  · rw [hD,hT]; exact positive_cancel _ _ _ hmp h1

theorem reverse_seed (t : Nat) (ht : 3≤t) (ho : t%2=1) :
    ratios (-((t:Rat)+1)) (q (Z t) 0/q (Z t) (t+1)) := by
  obtain ⟨s,e,c,he,hc,hpar,hlen⟩ := seed_parameters t 0 ht ho (by omega)
  let G := seed s e (c-1) 2
  let R := seedMark s e (c-1) 2
  let x := -((t:Rat)+1)
  have hD : D G x = ((t:Rat)+1)*q (Z t) 0 := seed_triple_value t 0 s e c ht hc hpar hlen
  have hT : eval G R x = ((t:Rat)+1)*q (Z t) (t+1) := by
    change eval (seed s e (c-1) (1+1)) (seedMark s e (c-1) (1+1)) x = _
    rw [seed_T,hD]
    simp only [Rat.pow_succ,Rat.pow_zero]
    unfold q x
    rw [Rat.natCast_add]
    grind
  have htpos : 0 < (t:Rat) := Rat.natCast_pos.mpr (by omega)
  have hmp : 0 < (t:Rat)+1 := rat_pos_succ _ htpos
  have h1 := positive_q t 0 ht
  have h2 := positive_q t (t+1) ht
  refine ⟨G,R,seed_accessible s e (c-1) 2,?_,?_,?_⟩
  · rw [hT]; exact positive_product_nonzero _ _ hmp h2
  · rw [hD]; exact positive_product_nonzero _ _ hmp h1
  · rw [hD,hT]; exact positive_cancel _ _ _ hmp h2

/-- Uniform existence for every odd t >= 3, at x = -(t+1). -/
theorem all_even_roots_ge4 (t : Nat) (ht : 3≤t) (ho : t%2=1) :
    ∃ G : FG, Connected G ∧ D G (-((t:Rat)+1)) = 0 := by
  classical
  by_cases h : ∃ G : FG, Connected G ∧ D G (-((t:Rat)+1)) = 0
  · exact h
  · exfalso
    have hno : ∀ G, Connected G → D G (-((t:Rat)+1)) ≠ 0 := fun G hc he => h ⟨G,hc,he⟩
    have htnz : (t:Rat) ≠ -1 := by
      have hp : 0 < (t:Rat) := Rat.natCast_pos.mpr (by omega)
      grind
    exact raw_window_impossible (ratios (-((t:Rat)+1))) t (Z t) (by omega) (Z_pos t (by omega))
      (graph_laws htnz hno) (fun j hj => forward_seed t j ht ho hj) (reverse_seed t ht ho)

theorem edge_connected : Connected edge := by
  refine ⟨⟨true⟩,?_⟩
  intro a b
  by_cases h : a=b
  · exact h ▸ Reach.refl a
  · exact @Reach.step edge a b b h (.refl _)

theorem edge_root : D edge (-2) = 0 := by
  change ws (-2) [true,false] (fun S => ind (good edge (fun _ => False) S)) = 0
  have h0 : ¬good edge (fun _ => False) [] := not_good_nil edge _ ⟨true,False.elim⟩
  have hF : good edge (fun _ => False) [false] := by
    intro v; cases v
    · exact Or.inr (Or.inl (by simp))
    · exact Or.inr (Or.inr ⟨false,by simp,by decide⟩)
  have hT : good edge (fun _ => False) [true] := by
    intro v; cases v
    · exact Or.inr (Or.inr ⟨true,by simp,by decide⟩)
    · exact Or.inr (Or.inl (by simp))
  have hB : good edge (fun _ => False) [true,false] := by
    intro v; cases v <;> exact Or.inr (Or.inl (by simp))
  simp [ws,ind,h0,hF,hT,hB]
  grind

/-- End-to-end theorem for finite simple graphs: every positive even m occurs at -m. -/
theorem all_negative_even_domination_roots (m : Nat) (hm : 0<m) (he : m%2=0) :
    ∃ G : FG, Connected G ∧ D G (-(m:Rat))=0 := by
  by_cases h : m=2
  · subst m; exact ⟨edge,edge_connected,edge_root⟩
  · have ht : 3≤m-1 := by omega
    have ho : (m-1)%2=1 := by omega
    obtain ⟨G,hG,hD⟩ := all_even_roots_ge4 (m-1) ht ho
    rw [natCast_pred m (by omega)] at hD
    have harg : -((m:Rat)-1+1) = -(m:Rat) := by grind
    rw [harg] at hD
    exact ⟨G,hG,hD⟩

#print axioms all_negative_even_domination_roots
end DominationGraph
