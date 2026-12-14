import CorralFull3
set_option autoImplicit false
namespace CorralSource3
open CorralPatch3 CorralTiles3 CorralUpper3 CorralFull3

-- The source indexes joints after bricks 1,...,n, rather than before
-- bricks 1,...,n. Offsets are residues represented by naturals below W.
def ends (a : Nat) : List Nat → List Nat
| [] => []
| w::ws => (a+w)::ends (a+w) ws

def endJoints (W : Nat) (r : Nat×List Nat) : List Nat :=
  (ends r.1 r.2).map (·%W)

def SourceCorral (h n : Nat) : Prop :=
  ∃ rows : List (Nat×List Nat), rows.length=h ∧
    (∀ r∈rows, r.1<n*(n+1)/2 ∧ r.2.Perm (List.range' 1 n)) ∧
    (rows.flatMap (endJoints (n*(n+1)/2))).Nodup

theorem ends_starts (a : Nat) (ws : List Nat) : a::ends a ws=starts a ws++[a+ws.sum] := by
  induction ws generalizing a with
  | nil => simp [ends,starts]
  | cons w ws ih =>
    simp only [ends,starts,List.cons_append,List.cons.injEq,true_and,List.sum_cons]
    rw [ih (a+w),Nat.add_assoc]

theorem endJoints_perm (W a : Nat) (ws : List Nat) (H : ws.sum=W) :
    (endJoints W (a,ws)).Perm (rowJoints W (a,ws)) := by
  have E := congrArg (List.map (·%W)) (ends_starts a ws)
  rw [List.map_cons,List.map_append,List.map_singleton,H,Nat.add_mod_right] at E
  have P : (a%W::(endJoints W (a,ws))).Perm (a%W::(rowJoints W (a,ws))) := by
    change (a%W::(ends a ws).map (·%W)).Perm (a%W::(starts a ws).map (·%W))
    rw [E]
    exact List.perm_append_comm
  exact P.cons_inv

theorem row_normalize (W a : Nat) (ws : List Nat) :
    rowJoints W (a%W,ws)=rowJoints W (a,ws) := by
  change (starts (a%W) ws).map (·%W)=(starts a ws).map (·%W)
  rw [show starts (a%W) ws=(starts 0 ws).map (·+a%W) by simpa using starts_shift 0 (a%W) ws,
    show starts a ws=(starts 0 ws).map (·+a) by simpa using starts_shift 0 a ws]
  simp only [List.map_map,Function.comp_def,Nat.add_mod_mod]

theorem source_iff (h n : Nat) (hn : 0<n) : SourceCorral h n ↔ Corral h n := by
  let W := n*(n+1)/2
  have Wpos : 0<W := by
    change 0<n*(n+1)/2
    have Q := Nat.mul_le_mul_right (n+1) (show 1≤n by omega)
    simp at Q
    omega
  constructor
  · rintro ⟨rs,L,P,N⟩
    refine ⟨rs,L,(fun r hr => (P r hr).2),?_⟩
    have I : (rs.flatMap (endJoints W)).Perm (rs.flatMap (rowJoints W)) := by
      apply flatMap_perm_congr
      intro r hr
      rcases r with ⟨a,ws⟩
      exact endJoints_perm W a ws ((sum_perm (P (a,ws) hr).2).trans (sum_triangle n))
    exact I.nodup_iff.mp N
  · rintro ⟨rs,L,P,N⟩
    let rs' := rs.map (fun r => (r.1%W,r.2))
    refine ⟨rs',by simpa [rs'] using L,?_,?_⟩
    · intro r hr
      rcases List.mem_map.mp hr with ⟨a,ha,rfl⟩
      exact ⟨Nat.mod_lt _ Wpos,P a ha⟩
    · have I : (rs'.flatMap (endJoints W)).Perm (rs.flatMap (rowJoints W)) := by
        simp only [rs',List.flatMap_map,Function.comp_def]
        apply flatMap_perm_congr
        intro r hr
        rcases r with ⟨a,ws⟩
        have H := endJoints_perm W (a%W) ws ((sum_perm (P (a,ws) hr)).trans (sum_triangle n))
        rwa [row_normalize] at H
      exact I.nodup_iff.mpr N

theorem source_conjecture1_iff (h n : Nat) (hh : 0<h) (hn : 0<n) :
    SourceCorral h n ↔ 2*h-1≤n :=
  (source_iff h n hn).trans (sharp_corral_iff h n hh hn)

#print axioms source_iff
#print axioms source_conjecture1_iff
end CorralSource3
