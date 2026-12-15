import BlockVD43
import BlockVD43Cyclic

namespace BlockVD43Cyclic

def cyclicRow {q : Nat} (hq : 0 < q) (u v : Fin q) : Fin q :=
  ⟨(u.val + v.val) % q, Nat.mod_lt _ hq⟩

def cyclicMissing {q : Nat} (hq : 0 < q) (u : Fin q) : Fin q :=
  ⟨(2 * u.val) % q, Nat.mod_lt _ hq⟩

theorem odd_complete_clique_LocalVD {q : Nat} (hq : 0 < q) (hqOdd : q % 2 = 1) :
    BlockVD.LocalVD (fun _ : Fin q => True) (fun u v => u ≠ v)
      (cyclicRow hq) (cyclicMissing hq) := by
  refine {
    direct_inside := ?_
    direct_symm := ?_
    miss_mem := ?_
    miss_inj := ?_
    row_mem := ?_
    row_avoid := ?_
    row_inj := ?_
    row_cover := ?_
    direct_ok := ?_
    red_ok := ?_
    red_unique := ?_
  }
  · intro u v huv
    exact ⟨trivial, trivial, huv⟩
  · intro u v huv
    exact huv.symm
  · intro u hu
    trivial
  · intro u v hu hv he
    apply Fin.ext
    exact double_mod_injective hqOdd u.isLt v.isLt (congrArg Fin.val he)
  · intro u v huv
    trivial
  · intro u v huv he
    have hrow : (u.val + v.val) % q = (u.val + u.val) % q := by
      simpa [cyclicRow, cyclicMissing, Nat.two_mul] using congrArg Fin.val he
    have hvEq : v.val = u.val := add_mod_injective_right hq v.isLt u.isLt hrow
    exact huv.2.2 (Fin.ext hvEq.symm)
  · intro u v w huv huw he
    apply Fin.ext
    exact add_mod_injective_right hq v.isLt w.isLt (by simpa [cyclicRow] using congrArg Fin.val he)
  · intro u c hu hc hne
    have hneNat : c.val ≠ (2 * u.val) % q := by
      intro he
      apply hne
      exact Fin.ext he
    obtain ⟨v, hv, hne', hrow⟩ := full_row_cover u.isLt c.isLt hneNat
    have hneFin : u ≠ (⟨v, hv⟩ : Fin q) := by
      intro he
      exact hne' (congrArg Fin.val he).symm
    refine ⟨⟨v, hv⟩, ⟨trivial, trivial, hneFin⟩, ?_⟩
    apply Fin.ext
    exact hrow
  · intro u v huv
    apply Fin.ext
    simp [cyclicRow, Nat.add_comm]
  · intro u v hred
    exact False.elim (hred.2 hred.1.2.2)
  · intro u v x y hred hred' hpal
    exact False.elim (hred'.2 hred'.1.2.2)

end BlockVD43Cyclic

#print axioms BlockVD43Cyclic.odd_complete_clique_LocalVD
