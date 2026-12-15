import DiamondFull32
namespace DiamondLocal32

theorem checked_pair {α β : Type} (ls : List α) (rs : List β)
    (f : α × β → Bool) (hlen : ls.length = rs.length)
    (h : (ls.zip rs).all f = true) (a : α) (ha : a ∈ ls) :
    ∃ b : β, f (a,b) = true := by
  obtain ⟨i,hi,hea⟩ := List.mem_iff_getElem.mp ha
  have hir : i < rs.length := by omega
  have hiz : i < (ls.zip rs).length := by simp [List.length_zip, hlen, hir]
  let b := rs[i]
  have hz : (ls.zip rs)[i] = (a,b) := by rw [List.getElem_zip, hea]
  exact ⟨b, List.all_eq_true.mp h _ (List.mem_of_getElem hz)⟩

theorem casesAt_length (i : Nat) : (casesAt i).length = 12 := by
  unfold casesAt
  simp [List.length_flatMap, List.length_map] <;> decide

theorem capped_witness_exists (i : Nat) (hi : i < 125) (c : Params)
    (hc : c ∈ casesAt i) (hv : valid c (build c) = true) :
    ∃ xs : List Nat, witness (build c) xs = true := by
  have hall := Bool.and_eq_true_iff.mp finite_certificate
  have hlen : table.length = 125 := beq_iff_eq.mp hall.1
  have hp := checked_pair (List.range 125) table
    (fun (j,xs) => checkBlock j xs) (by simp [hlen]) hall.2 i (List.mem_range.mpr hi)
  obtain ⟨rs,hrs⟩ := hp
  have hb := Bool.and_eq_true_iff.mp hrs
  have hrl : rs.length = 12 := beq_iff_eq.mp hb.1
  obtain ⟨xs,hxs⟩ := checked_pair (casesAt i) rs
    (fun (p,ys) => checkCase p ys) (by rw [casesAt_length,hrl]) hb.2 c hc
  exact ⟨xs, by simpa [checkCase,hv] using hxs⟩

theorem capped_all_parameters (shape : Bool) (l m k p q : Nat)
    (hl : l < 5) (hm : m < 5) (hk : k < 5)
    (hp : p < (if shape then 3 else 1)) (hq : q < 3)
    (hv : valid ⟨shape,l,m,k,p,q⟩ (build ⟨shape,l,m,k,p,q⟩) = true) :
    ∃ xs : List Nat, witness (build ⟨shape,l,m,k,p,q⟩) xs = true := by
  obtain ⟨hi,hli,hmi,hki⟩ := cap_index l m k hl hm hk
  apply capped_witness_exists (25*l+5*m+k) hi ⟨shape,l,m,k,p,q⟩ _ hv
  unfold casesAt
  rw [hli,hmi,hki]
  refine List.mem_flatMap.mpr ⟨shape, by cases shape <;> simp, ?_⟩
  refine List.mem_flatMap.mpr ⟨p,List.mem_range.mpr hp,?_⟩
  exact List.mem_map.mpr ⟨q,List.mem_range.mpr hq,rfl⟩

#print axioms capped_witness_exists
#print axioms capped_all_parameters
end DiamondLocal32
