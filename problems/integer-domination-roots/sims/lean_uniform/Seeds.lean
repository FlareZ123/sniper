import Join
namespace DominationGraph

@[reducible] def single : FG where
  V := Unit
  verts := [()]
  complete := by intro v; cases v; simp
  nodup := by simp
  adj := fun _ _ => False
  symm := by simp
  loopless := by simp

theorem D_single (x : Rat) : D single x = x := by
  change ws x [()] (fun S => ind (good single (fun _ => False) S)) = x
  simp [ws,good,domBy,ind]
  grind

theorem T_single (x : Rat) : eval single (fun _ => True) x = 1+x := by
  change ws x [()] (fun S => ind (good single (fun _ => True) S)) = 1+x
  simp [ws,good,ind]

theorem D_empty (x : Rat) : D empty x = 1 := eval_empty _ _

@[reducible] def indep : Nat → FG
  | 0 => empty
  | n+1 => disjoint single (indep n)

theorem indep_len (n : Nat) : (indep n).verts.length = n := by
  induction n with
  | zero => rfl
  | succ n ih => change (single.verts.map Sum.inl ++ (indep n).verts.map Sum.inr).length=n+1
                 simp [ih]

theorem D_indep (n : Nat) (x : Rat) : D (indep n) x = x^n := by
  induction n with
  | zero => rw [Rat.pow_zero]; exact D_empty x
  | succ n ih => change D (disjoint single (indep n)) x = x^(n+1)
                 rw [D_disjoint,D_single,ih,Rat.pow_succ]; grind

theorem indep_nonempty (n : Nat) : Nonempty (indep (n+1)).V := ⟨Sum.inl ()⟩

@[reducible] def pair : FG := indep 2
@[reducible] def triple : FG := indep 3

@[reducible] def markedPart (k : Nat) : FG := disjoint single (indep k)
def partMark (k : Nat) : (markedPart k).V → Prop := markSum (fun _ => True) (fun _ => False)

theorem markedPart_len (k : Nat) : (markedPart k).verts.length = k+1 := indep_len (k+1)
theorem markedPart_D (k : Nat) (x : Rat) : D (markedPart k) x = x^(k+1) := D_indep (k+1) x

theorem markedPart_T (k : Nat) (x : Rat) : eval (markedPart k) (partMark k) x = (1+x)*x^k := by
  unfold partMark
  rw [eval_disjoint,T_single]
  change (1+x)*D (indep k) x = _
  rw [D_indep]

theorem markedPart_has_unmarked (k : Nat) : ∃ v, ¬partMark (k+1) v := by
  exact ⟨Sum.inr (Sum.inl ()),fun h => h⟩
theorem markedPart_has_mark (k : Nat) : ∃ v, partMark k v := ⟨Sum.inl (),trivial⟩

theorem defect_single (x : Rat) : defect single x = 0 := by
  unfold defect
  rw [D_single]
  change (1+x)^1-1-x=0
  rw [Rat.pow_succ,Rat.pow_zero]; grind

theorem defect_pair (x : Rat) : defect pair x = 2*x := by
  unfold defect
  rw [D_indep,indep_len]
  simp only [Rat.pow_succ,Rat.pow_zero]
  grind

theorem defect_triple (x : Rat) : defect triple x = 3*x+3*x*x := by
  unfold defect
  rw [D_indep,indep_len]
  simp only [Rat.pow_succ,Rat.pow_zero]
  grind

@[reducible] def repeatJoin (G H : FG) : Nat → FG
  | 0 => G
  | n+1 => join (repeatJoin G H n) H

theorem repeatJoin_nonempty (G H : FG) (hG : Nonempty G.V) (n : Nat) : Nonempty (repeatJoin G H n).V := by
  induction n with
  | zero => exact hG
  | succ n ih => obtain ⟨a⟩ := ih; exact ⟨Sum.inl a⟩

theorem repeatJoin_len (G H : FG) (n : Nat) : (repeatJoin G H n).verts.length = G.verts.length+n*H.verts.length := by
  induction n with
  | zero => simp [repeatJoin]
  | succ n ih =>
    change ((repeatJoin G H n).verts.map Sum.inl ++ H.verts.map Sum.inr).length = _
    rw [List.length_append,List.length_map,List.length_map,ih,Nat.succ_mul]
    omega

theorem repeatJoin_defect (G H : FG) (hG : Nonempty G.V) (hH : Nonempty H.V) (n : Nat) (x : Rat) :
    defect (repeatJoin G H n) x = defect G x + (n:Rat)*defect H x := by
  induction n with
  | zero => change defect G x = defect G x + (0:Rat)*defect H x; grind
  | succ n ih =>
    change defect (join (repeatJoin G H n) H) x = _
    rw [defect_join _ _ (repeatJoin_nonempty G H hG n) hH,ih]
    rw [Rat.natCast_add]
    grind

@[reducible] def core (s e c : Nat) : FG := repeatJoin (repeatJoin (repeatJoin single single s) pair e) triple c

theorem core_nonempty (s e c : Nat) : Nonempty (core s e c).V :=
  repeatJoin_nonempty _ _ (repeatJoin_nonempty _ _ (repeatJoin_nonempty _ _ ⟨()⟩ _) _) _

theorem core_len (s e c : Nat) : (core s e c).verts.length = s+1+2*e+3*c := by
  change (repeatJoin (repeatJoin (repeatJoin single single s) pair e) triple c).verts.length = _
  rw [repeatJoin_len,repeatJoin_len,repeatJoin_len]
  have hs : single.verts.length = 1 := rfl
  have hp : pair.verts.length = 2 := indep_len 2
  have ht : triple.verts.length = 3 := indep_len 3
  rw [hs,hp,ht]; omega

theorem core_defect (s e c : Nat) (x : Rat) : defect (core s e c) x = (e:Rat)*(2*x)+(c:Rat)*(3*x+3*x*x) := by
  change defect (repeatJoin (repeatJoin (repeatJoin single single s) pair e) triple c) x = _
  rw [repeatJoin_defect _ _ (repeatJoin_nonempty _ _ (repeatJoin_nonempty _ _ ⟨()⟩ _) _) (indep_nonempty 2),
    repeatJoin_defect _ _ (repeatJoin_nonempty _ _ ⟨()⟩ _) (indep_nonempty 1),
    repeatJoin_defect _ _ ⟨()⟩ ⟨()⟩,defect_single,defect_pair,defect_triple]
  grind

@[reducible] def seed (s e c k : Nat) : FG := join (core s e c) (markedPart k)
def seedMark (s e c k : Nat) : (seed s e c k).V → Prop := markSum (fun _ => False) (partMark k)

theorem seed_connected (s e c k : Nat) : Connected (seed s e c k) := connected_join _ _ (core_nonempty s e c) (indep_nonempty k)

theorem seed_accessible (s e c k : Nat) : MarkAccessible (seed s e c k) (seedMark s e c k) := by
  obtain ⟨v,hv⟩ := markedPart_has_mark k
  intro u
  exact ⟨Sum.inr v,hv,(seed_connected s e c k).2 u _⟩

theorem seed_len (s e c k : Nat) : (seed s e c k).verts.length = s+1+2*e+3*c+(k+1) := by
  change ((core s e c).verts.map Sum.inl ++ (markedPart k).verts.map Sum.inr).length = _
  rw [List.length_append,List.length_map,List.length_map,core_len,markedPart_len]

theorem seed_T (s e c k : Nat) (x : Rat) :
    eval (seed s e c (k+1)) (seedMark s e c (k+1)) x = D (seed s e c (k+1)) x + x^(k+1) := by
  unfold seedMark
  change eval (join (core s e c) (markedPart (k+1))) _ x = _
  obtain ⟨a⟩ := core_nonempty s e c
  rw [eval_join _ _ _ _ ⟨a,False.elim⟩ (markedPart_has_unmarked k),D_join _ _ (core_nonempty s e c) (indep_nonempty (k+1)),
    markedPart_T,markedPart_D,Rat.pow_succ]
  simp only [Rat.pow_succ]
  unfold D
  grind

theorem seed_pair_D (s e c : Nat) (x : Rat) :
    D (seed s e c 1) x = (1+x)^(s+1+2*e+3*c+2)-1-(((e:Rat)+1)*(2*x)+(c:Rat)*(3*x+3*x*x)) := by
  have he := defect_join (core s e c) (markedPart 1) (core_nonempty s e c) (indep_nonempty 1) x
  change defect (seed s e c 1) x = defect (core s e c) x+defect pair x at he
  rw [core_defect,defect_pair] at he
  unfold defect at he
  rw [seed_len] at he
  change (1+x)^(s+1+2*e+3*c+2)-1-D (seed s e c 1) x = _ at he
  grind

theorem seed_triple_D (s e c : Nat) (x : Rat) :
    D (seed s e c 2) x = (1+x)^(s+1+2*e+3*c+3)-1-((e:Rat)*(2*x)+((c:Rat)+1)*(3*x+3*x*x)) := by
  have he := defect_join (core s e c) (markedPart 2) (core_nonempty s e c) (indep_nonempty 2) x
  change defect (seed s e c 2) x = defect (core s e c) x+defect triple x at he
  rw [core_defect,defect_triple] at he
  unfold defect at he
  rw [seed_len] at he
  change (1+x)^(s+1+2*e+3*c+3)-1-D (seed s e c 2) x = _ at he
  grind

#print axioms seed_T
#print axioms seed_pair_D
#print axioms seed_triple_D
end DominationGraph
