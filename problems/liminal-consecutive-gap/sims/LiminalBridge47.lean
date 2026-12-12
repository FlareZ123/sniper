import LiminalChain47

namespace LiminalChain47

variable {m a : Nat}

/-- Row-major enumeration of the same chain vertex set by Fin(m*2a). -/
def encode (v : Vertex m a) : Fin (m*(2*a)) :=
  ⟨(2*a)*v.1.val+v.2.val,by
    have hs := v.2.isLt
    have hi := v.1.isLt
    have hmul := Nat.mul_le_mul_right (2*a) (Nat.succ_le_iff.mpr hi)
    rw [Nat.succ_mul] at hmul
    rw [Nat.mul_comm (2*a) v.1.val]
    omega⟩

def decode (ha : 0<a) (v : Fin (m*(2*a))) : Vertex m a :=
  (⟨v.val/(2*a),(Nat.div_lt_iff_lt_mul (by omega)).mpr v.isLt⟩,
   ⟨v.val%(2*a),Nat.mod_lt _ (by omega)⟩)

theorem decode_encode (ha : 0<a) (v : Vertex m a) : decode ha (encode v)=v := by
  apply Prod.ext <;> apply Fin.ext
  · change ((2*a)*v.1.val+v.2.val)/(2*a)=v.1.val
    rw [Nat.mul_add_div (by omega),Nat.div_eq_of_lt v.2.isLt,Nat.add_zero]
  · change ((2*a)*v.1.val+v.2.val)%(2*a)=v.2.val
    rw [Nat.mul_add_mod,Nat.mod_eq_of_lt v.2.isLt]

theorem encode_decode (ha : 0<a) (v : Fin (m*(2*a))) : encode (decode ha v)=v := by
  apply Fin.ext
  exact Nat.div_add_mod v.val (2*a)

theorem encode_injective {u v : Vertex m a} (ha : 0<a) (h : encode u=encode v) : u=v := by
  have hh := congrArg (decode ha) h
  simpa only [decode_encode] using hh

def zeroSlot (ha : 0<a) : Fin (2*a) := ⟨0,by omega⟩

/-- A star partition of the graph with adjacency exactly Adj, not an
    auxiliary graph with fewer edges or extra permitted propagations. -/
def chainPartition (m a : Nat) (ha : 0<a) : LiminalGame47.StarPartition (m*(2*a)) m where
  cell := fun v => (decode ha v).1
  center := fun i => encode (i,zeroSlot ha)
  own := by intro c; simp only [decode_encode]
  adj := fun u v => Adj (decode ha u) (decode ha v)
  symm := by intro u v h; exact adj_symm h
  bipart := by
    intro u v h
    have center_iff : ∀ w : Fin (m*(2*a)), w=encode ((decode ha w).1,zeroSlot ha) ↔ (decode ha w).2.val=0 := by
      intro w
      constructor
      · intro he
        have hh := congrArg (decode ha) he
        rw [decode_encode] at hh
        exact congrArg (fun x : Vertex m a => x.2.val) hh
      · intro hs
        have hp : decode ha w=((decode ha w).1,zeroSlot ha) := Prod.ext rfl (Fin.ext hs)
        rw [←hp,encode_decode]
    change (u=encode ((decode ha u).1,zeroSlot ha) ∧ v≠encode ((decode ha v).1,zeroSlot ha)) ∨
      (u≠encode ((decode ha u).1,zeroSlot ha) ∧ v=encode ((decode ha v).1,zeroSlot ha))
    rcases h with ⟨h0,h1,_⟩ | ⟨h0,h1,_⟩ | ⟨h0,h1,_⟩ | ⟨h0,h1,_⟩
    · exact Or.inl ⟨(center_iff u).mpr h0,fun h => h1 ((center_iff v).mp h)⟩
    · exact Or.inr ⟨fun h => h1 ((center_iff u).mp h),(center_iff v).mpr h0⟩
    · exact Or.inl ⟨(center_iff u).mpr h0,fun h => by have he := (center_iff v).mp h; omega⟩
    · exact Or.inr ⟨fun h => by have he := (center_iff u).mp h; omega,(center_iff v).mpr h0⟩
  star := by
    intro v h
    change Adj (decode ha (encode ((decode ha v).1,zeroSlot ha))) (decode ha v)
    rw [decode_encode]
    refine Or.inl ⟨rfl,?_,rfl⟩
    intro he
    apply h
    have hp : decode ha v=((decode ha v).1,zeroSlot ha) := Prod.ext rfl (Fin.ext he)
    change v=encode ((decode ha v).1,zeroSlot ha)
    rw [←hp,encode_decode]

@[simp] theorem chain_cell (ha : 0<a) (v : Vertex m a) :
    (chainPartition m a ha).cell (encode v)=v.1 := by
  change (decode ha (encode v)).1=v.1
  rw [decode_encode]

@[simp] theorem chain_adj (ha : 0<a) (u v : Vertex m a) :
    (chainPartition m a ha).adj (encode u) (encode v) ↔ Adj u v := by
  change Adj (decode ha (encode u)) (decode ha (encode v)) ↔ Adj u v
  rw [decode_encode,decode_encode]

theorem chain_capacity (ha : 0<a) : LiminalGame47.History.Capacity (P:=chainPartition m a ha) a := by
  intro c
  let ls := (List.finRange (m*(2*a))).filter (fun v => (chainPartition m a ha).cell v == c)
  let whole := (List.finRange (2*a)).map (fun j => encode (c,j))
  have nd : ls.Nodup := (List.nodup_finRange _).filter _
  have hsub : ls⊆whole := by
    intro v hv
    have hc := (List.mem_filter.mp hv).2
    have hc' : (decode ha v).1=c := by simpa [chainPartition] using hc
    apply List.mem_map.mpr
    refine ⟨(decode ha v).2,List.mem_finRange _,?_⟩
    rw [←hc']
    exact encode_decode ha v
  have h := nd.length_le_of_subset hsub
  change ls.length≤2*a
  simpa [whole] using h

/-- Extract the literal state transition from a complete event-time history.
    No reveal legality is assumed by Prefix. Source revelation is the
    same cumulative condition, with round zero excluded by noInitialReveals. -/
def prefixOfHistory {budget : Nat} (ha : 0<a)
    (H : LiminalGame47.History (chainPartition m a ha) budget) : Prefix (Vertex m a) Adj where
  burned := fun t v => H.burn (encode v)≤t
  batch := fun t => (H.batch t).map (decode ha)
  source := fun t => (H.source t).map (decode ha)
  initial := by intro v hv; have h := H.burnPos (encode v); omega
  step := by
    intro t v
    rw [H.endRule]
    unfold LiminalGame47.preBurn
    have hsrc : H.source (t+1)=some (encode v) ↔ (H.source (t+1)).map (decode ha)=some v := by
      cases hs : H.source (t+1) with
      | none => simp
      | some w =>
        simp only [Option.map_some,Option.some.injEq]
        constructor
        · intro h; rw [h,decode_encode]
        · intro h; rw [←h,encode_decode]
    rw [hsrc]
    constructor
    · intro h
      rcases h with (hp | ⟨u,hu,hbu⟩) | hs
      · exact Or.inl (by omega)
      · refine Or.inr (Or.inl ⟨decode ha u,?_,?_⟩)
        · change Adj (decode ha u) (decode ha (encode v)) at hu
          simpa only [decode_encode] using hu
        · rw [encode_decode]; omega
      · exact Or.inr (Or.inr hs)
    · intro h
      rcases h with hp | ⟨u,hu,hbu⟩ | hs
      · exact Or.inl (Or.inl (by omega))
      · exact Or.inl (Or.inr ⟨encode u,(chain_adj ha u v).mpr hu,by omega⟩)
      · exact Or.inr hs
  sourceReveal := by
    intro t v hv
    cases hs : H.source t with
    | none => simp [hs] at hv
    | some w =>
      simp only [hs,Option.map_some,Option.some.injEq] at hv
      obtain ⟨s,hst,hw⟩ := (H.sourceLegal t w hs).2
      have hs0 : 0<s := by
        by_cases h : s=0
        · rw [h,H.noInitialReveals] at hw; simp at hw
        · omega
      exact ⟨s,hs0,hst,List.mem_map.mpr ⟨w,hw,hv⟩⟩

theorem history_reverse_lower (ha : 3≤a) (hm : 0<m)
    (H : LiminalGame47.History (chainPartition m a (by omega)) a)
    (hb : ∀ r,0<r → r≤reverseEnd m →
      H.batch r=(reverseBatch m a r ha).map encode) :
    ∃ v,H.burn v≥m+(m-1)/2+2 := by
  let P := prefixOfHistory (a:=a) (by omega) H
  have hbatch : ∀ r,0<r → r≤reverseEnd m → P.batch r=reverseBatch m a r ha := by
    intro r hr hr'
    change (H.batch r).map (decode (by omega))=reverseBatch m a r ha
    rw [hb r hr hr',List.map_map]
    have he : (decode (m:=m) (a:=a) (by omega)) ∘ encode = id := by
      funext v; exact decode_encode (by omega) v
    rw [he,List.map_id]
  obtain ⟨v,hv⟩ := reverse_lower_exact P ha hm hbatch
  exact ⟨encode v,by change ¬H.burn (encode v)≤_ at hv; omega⟩

theorem history_forward_lower (ha : 3≤a) (hm : 0<m)
    (H : LiminalGame47.History (chainPartition m a (by omega)) (a-1))
    (hb : ∀ r,0<r → r≤2*m →
      H.batch r=(forwardBatch m a r (by omega)).map encode) :
    ∃ v,H.burn v≥2*m+1 := by
  let P := prefixOfHistory (a:=a) (by omega) H
  have hbatch : ∀ r,0<r → r≤2*m → P.batch r=forwardBatch m a r (by omega) := by
    intro r hr hr'
    change (H.batch r).map (decode (by omega))=forwardBatch m a r (by omega)
    rw [hb r hr hr',List.map_map]
    have he : (decode (m:=m) (a:=a) (by omega)) ∘ encode = id := by
      funext v; exact decode_encode (by omega) v
    rw [he,List.map_id]
  obtain ⟨v,hv⟩ := forward_lower_exact P ha hm hbatch
  exact ⟨encode v,by change ¬H.burn (encode v)≤_ at hv; omega⟩

/-- A history that follows the specified arsonist strategy and the
    specified adversarial prefix must have exactly the claimed completion
    round. These theorems use the identical labeled graph for both budgets. -/
theorem reverse_exact_history (ha : 3≤a) (hm : 0<m)
    (H : LiminalGame47.History (chainPartition m a (by omega)) a)
    (hb : ∀ r,0<r → r≤reverseEnd m → H.batch r=(reverseBatch m a r ha).map encode) :
    (∀ v,H.burn v≤m+(m-1)/2+2) ∧ (∃ v,H.burn v=m+(m-1)/2+2) := by
  have up := H.sharp_star_upper ⟨0,hm⟩ (by omega) (chain_capacity (by omega))
  refine ⟨up,?_⟩
  obtain ⟨v,hl⟩ := history_reverse_lower ha hm H hb
  exact ⟨v,by have hu := up v; omega⟩

theorem forward_exact_history (ha : 3≤a) (hm : 0<m)
    (H : LiminalGame47.History (chainPartition m a (by omega)) (a-1))
    (hb : ∀ r,0<r → r≤2*m → H.batch r=(forwardBatch m a r (by omega)).map encode) :
    (∀ v,H.burn v≤2*m+1) ∧ (∃ v,H.burn v=2*m+1) := by
  have up := H.universal_star_upper ⟨0,hm⟩ (by omega)
  refine ⟨up,?_⟩
  obtain ⟨v,hl⟩ := history_forward_lower ha hm H hb
  exact ⟨v,by have hu := up v; omega⟩

#print axioms decode_encode
#print axioms encode_decode
#print axioms chainPartition
#print axioms chain_capacity
#print axioms prefixOfHistory
#print axioms history_reverse_lower
#print axioms history_forward_lower
#print axioms reverse_exact_history
#print axioms forward_exact_history

end LiminalChain47
