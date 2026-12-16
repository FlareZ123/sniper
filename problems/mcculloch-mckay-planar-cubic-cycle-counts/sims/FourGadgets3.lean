import LadderTail3
import LadderBridgeChunks3
import FourGadgetsSharp3
namespace FourGadgets3
-- Literal multiplicities of direct, diamond, prism-triangle, prism-
-- matching, cube connections.  This predicate includes enough rungs
-- to assign two endpoint columns, with one network at each endpoint.
def Realizes (C u a b c t : Nat) : Prop :=
  2≤a+b+c+t ∧ 4≤u+a+b+c+t ∧
  2*C+2*(3*a+14*b+22*c+77*t)=
    (u+4*a+7*b+8*c+14*t)*(u+4*a+7*b+8*c+14*t-1)

theorem all_large (C : Nat) (hC : 685≤C) : ∃ u a b c t, Realizes C u a b c t := by
  by_cases h : C≤2498
  · obtain ⟨u,a,b,c,t,hw⟩ := LadderBridgeChunks3.all_bridge C hC h
    exact ⟨u,a,b,c,t,hw⟩
  · obtain ⟨S,a,b,c,t,u,hS,ha,hb,hc,ht,hu,hbud,hcount⟩ := LadderTail3.all_tail (C:Int) (by omega)
    let A : Nat := a.toNat+2
    let B : Nat := b.toNat
    let D : Nat := c.toNat
    let T : Nat := t.toNat
    let U : Nat := u.toNat+2
    have hb' : (U+4*A+7*B+8*D+14*T:Int)=S := by dsimp [U,A,B,D,T];omega
    have hd' : (3*A+14*B+22*D+77*T:Int)=6+3*a+14*b+22*c+77*t := by dsimp [A,B,D,T];omega
    have hsNat : U+4*A+7*B+8*D+14*T = S.toNat := by omega
    have hsNat1 : ((U+4*A+7*B+8*D+14*T-1:Nat):Int)=S-1 := by omega
    refine ⟨U,A,B,D,T,?_,?_,?_⟩
    · dsimp [A,B,D,T];omega
    · dsimp [U,A,B,D,T];omega
    · have hcast : ((2*C+2*(3*A+14*B+22*D+77*T):Nat):Int) =
          ((U+4*A+7*B+8*D+14*T:Nat):Int)*((U+4*A+7*B+8*D+14*T-1:Nat):Int) := by
        push_cast
        rw [hb',hsNat1,hd']
        exact hcount
      omega

theorem gap684 : ¬∃ u a b c t, Realizes 684 u a b c t := by
  rintro ⟨u,a,b,c,t,h⟩
  exact FourGadgetsSharp3.no684 u a b c t _ _ rfl rfl h.2.2

#print axioms all_large
#print axioms gap684
end FourGadgets3
