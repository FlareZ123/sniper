import GossipBlock80

/-! Prefix-capacitated labelled seeding: a finite counting lemma for gossip.
Unlike single-label seeds at time zero, the initial relation is any subset of
actual prefix reachability. All counts are of distinct (location, source)
pairs, and the per-site capacity retains the length of the actual prefix. -/
namespace GossipMiddle28
open GossipBlock80

theorem advance_growth (t : Schedule n) (X : Pairs n) :
    (advance t X).length ≤ 2^t.length * X.length :=
  Nat.le_trans (advance_upper t X) (contributions_growth t X)

theorem advance_append_mem (s t : Schedule n) (X : Pairs n) (v u : V n) :
    (v,u) ∈ advance (s++t) X ↔ (v,u) ∈ advance t (advance s X) := by
  simp only [mem_advance,histories_append]
  constructor
  · rintro ⟨z,hz,w,hw,hv⟩
    exact ⟨w,⟨z,hz,hw⟩,hv⟩
  · rintro ⟨w,⟨z,hz,hw⟩,hv⟩
    exact ⟨z,hz,w,hw,hv⟩

theorem advance_append_length (s t : Schedule n) (X : Pairs n) :
    (advance (s++t) X).length = (advance t (advance s X)).length := by
  apply Nat.le_antisymm
  · exact (advance_nodup _ _).length_le_of_subset
      (fun p hp => (advance_append_mem s t X p.1 p.2).mp hp)
  · exact (advance_nodup _ _).length_le_of_subset
      (fun p hp => (advance_append_mem s t X p.1 p.2).mpr hp)

theorem advance_substate (p t : Schedule n) (S : List (V n)) (X : Pairs n)
    (hs : X ⊆ state p S) : advance t X ⊆ state (p++t) S := by
  intro x hx
  obtain ⟨z,hz,hv⟩ := (mem_advance t X x.1 x.2).mp hx
  obtain ⟨hu,hw⟩ := (mem_state p S z x.2).mp (hs hz)
  exact (mem_state (p++t) S x.1 x.2).mpr
    ⟨hu,(histories_append p t x.2 x.1).mpr ⟨z,hw,hv⟩⟩

theorem high_subset_upper (p : Schedule n) (S H : List (V n)) (X : Pairs n)
    (hv : valid p) (hX : X.Nodup) (hs : X ⊆ state p S) :
    (highPairs X H).length ≤ H.length * 2^p.length := by
  have hnd : (highPairs X H).Nodup := (List.filter_sublist).nodup hX
  have hsub : highPairs X H ⊆ highPairs (state p S) H := by
    intro x hx
    have h := List.mem_filter.mp hx
    exact List.mem_filter.mpr ⟨hs h.1,h.2⟩
  exact Nat.le_trans (hnd.length_le_of_subset hsub) (high_state_upper p S H hv)

theorem labelled_block_loss (p t : Schedule n) (S H : List (V n)) (X : Pairs n)
    (hv : valid p) (hX : X.Nodup) (hs : X ⊆ state p S)
    (hN : ∀ v ∉ H, ∃ N : List (V n), N.length < t.length ∧ ∀ r ∈ t, r v = v ∨ r v ∈ N) :
    (advance t X).length + X.length ≤
      2^t.length * X.length + H.length * 2^p.length := by
  have h1 := advance_upper t X
  have h2 := contributions_loss t X H hN
  have h3 := high_low X H
  have h4 := high_subset_upper p S H X hv hX hs
  omega

-- Candidate labels are actual prefix origins that can also be reached from
-- one of their (at most two) portals in a short restricted schedule.
def lateCandidates (tail : Schedule n) (sources : List (V n))
    (ports : V n → List (V n)) : Pairs n :=
  sources.flatMap (fun x => (ports x).flatMap (fun u =>
    (histories tail u).map (fun v => (v,x))))

def lateSeed (p tail : Schedule n) (sources : List (V n))
    (ports : V n → List (V n)) : Pairs n :=
  uniq ((lateCandidates tail sources ports).filter (fun x => decide (x ∈ state p sources)))

theorem mem_lateSeed (p tail : Schedule n) (sources : List (V n))
    (ports : V n → List (V n)) (v x : V n) :
    (v,x) ∈ lateSeed p tail sources ports ↔
      (v,x) ∈ state p sources ∧ ∃ u ∈ ports x, v ∈ histories tail u := by
  simp only [lateSeed,mem_uniq,List.mem_filter,decide_eq_true_eq,lateCandidates,
    List.mem_flatMap,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨⟨y,hy,u,hu,w,hw,hv,hx⟩,hp⟩
    subst y; subst w
    exact ⟨hp,u,hu,hw⟩
  · rintro ⟨hp,u,hu,hv⟩
    exact ⟨⟨x,((mem_state p sources v x).mp hp).1,u,hu,v,hv,rfl,rfl⟩,hp⟩

theorem lateSeed_nodup (p tail : Schedule n) (S : List (V n)) (ports : V n → List (V n)) :
    (lateSeed p tail S ports).Nodup := uniq_nodup _

theorem lateSeed_substate (p tail : Schedule n) (S : List (V n)) (ports : V n → List (V n)) :
    lateSeed p tail S ports ⊆ state p S := by
  intro x hx
  exact ((mem_lateSeed p tail S ports x.1 x.2).mp hx).1

theorem portal_histories_count (tail : Schedule n) (ports : List (V n)) (x : V n) :
    (ports.flatMap (fun u => (histories tail u).map (fun v => (v,x)))).length =
      ports.length * 2^tail.length := by
  induction ports with
  | nil => simp
  | cons u us ih => simp [ih,histories_length,Nat.succ_mul,Nat.add_comm]

theorem candidate_count (tail : Schedule n) (sources : List (V n)) (ports : V n → List (V n))
    (hp : ∀ x ∈ sources, (ports x).length ≤ 2) :
    (lateCandidates tail sources ports).length ≤ sources.length * 2 * 2^tail.length := by
  induction sources with
  | nil => simp [lateCandidates]
  | cons x xs ih =>
    have hx := Nat.mul_le_mul_right (2^tail.length) (hp x (by simp))
    have ht := ih (fun y hy => hp y (List.mem_cons_of_mem _ hy))
    simp only [lateCandidates,List.flatMap_cons,List.length_append,portal_histories_count,List.length_cons,
      Nat.add_mul,Nat.one_mul] at ht ⊢
    omega

theorem late_seed_count (p tail : Schedule n) (sources : List (V n)) (ports : V n → List (V n))
    (hp : ∀ x ∈ sources, (ports x).length ≤ 2) :
    (lateSeed p tail sources ports).length ≤ sources.length * 2 * 2^tail.length := by
  exact Nat.le_trans (uniq_length _) (Nat.le_trans (List.length_filter_le _ _) (candidate_count tail sources ports hp))

theorem covered_pair_bound (t suffix : Schedule n) (X G : Pairs n)
    (hG : G.Nodup) (hcov : G ⊆ advance suffix (advance t X)) :
    G.length ≤ 2^suffix.length * (advance t X).length :=
  Nat.le_trans (hG.length_le_of_subset hcov) (advance_growth suffix (advance t X))

-- Exact telescoping over arbitrary disjoint k-round blocks, plus a remainder.
-- Every quantity is an integer; multiplying normalized masses by the final
-- power of two avoids any real-arithmetic or floor hypotheses.
theorem block_list_loss (p : Schedule n) (S H : List (V n)) (X : Pairs n)
    (blocks : List (Schedule n)) (rem : Schedule n) (k : Nat)
    (hv : valid (p ++ (blocks.flatten ++ rem)))
    (hX : X.Nodup) (hs : X ⊆ state p S)
    (hlen : ∀ b ∈ blocks, b.length = k)
    (hN : ∀ b ∈ blocks, ∀ v ∉ H, ∃ N : List (V n),
      N.length < k ∧ ∀ r ∈ b, r v = v ∨ r v ∈ N) :
    let t := blocks.flatten ++ rem
    let f := (advance t X).length
    blocks.length * f + 2^k * f ≤
      2^k * 2^t.length * X.length + blocks.length * (H.length * 2^(p.length+t.length)) := by
  induction blocks generalizing p X with
  | nil =>
    simp only [List.flatten_nil,List.nil_append,List.length_nil,Nat.zero_mul,Nat.zero_add,Nat.add_zero]
    simpa only [Nat.mul_assoc] using Nat.mul_le_mul_left (2^k) (advance_growth rem X)
  | cons b bs ih =>
    have hb : b.length = k := hlen b (by simp)
    let t := bs.flatten ++ rem
    have hv' : valid ((p++b)++t) := by
      simpa only [List.flatten_cons,List.append_assoc,t] using hv
    have hp : valid p := fun r hr => hv' r (List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl hr))))
    have hl := labelled_block_loss p b S H X hp hX hs (by
      intro v hvv
      obtain ⟨N,hn,hm⟩ := hN b (by simp) v hvv
      exact ⟨N,by rwa [hb],hm⟩)
    rw [hb] at hl
    have hi := ih (p++b) (advance b X) hv' (advance_nodup _ _) (advance_substate p b S X hs)
      (fun c hc => hlen c (List.mem_cons_of_mem _ hc))
      (fun c hc => hN c (List.mem_cons_of_mem _ hc))
    change bs.length * (advance t (advance b X)).length + 2^k * (advance t (advance b X)).length ≤
      2^k * 2^t.length * (advance b X).length + bs.length * (H.length * 2^((p++b).length+t.length)) at hi
    rw [← advance_append_length b t X] at hi
    have hplen : (p++b).length = p.length+k := by simp [hb]
    rw [hplen] at hi
    have hg := advance_growth (b++t) X
    have hbtlen : (b++t).length = k+t.length := by simp [hb]
    rw [hbtlen,Nat.pow_add] at hg
    have hl' := Nat.mul_le_mul_left (2^k * 2^t.length) hl
    simp only [Nat.mul_add] at hl'
    have hprod : (2^k * 2^t.length) * (H.length * 2^p.length) = H.length * 2^(p.length+k+t.length) := by
      rw [Nat.pow_add,Nat.pow_add]
      ac_rfl
    rw [hprod] at hl'
    simp only [List.flatten_cons,List.append_assoc,List.length_cons]
    change (bs.length+1) * (advance (b++t) X).length + 2^k * (advance (b++t) X).length ≤
      2^k * 2^(b++t).length * X.length + (bs.length+1) * (H.length * 2^(p.length+(b++t).length))
    rw [hbtlen,← Nat.add_assoc]
    rw [Nat.pow_add]
    simp only [Nat.add_mul,Nat.one_mul]
    have he : 2^k * (2^k * 2^t.length) * X.length = (2^k * 2^t.length) * (2^k * X.length) := by ac_rfl
    rw [he]
    omega

#print axioms advance_append_mem
#print axioms advance_append_length
#print axioms advance_substate
#print axioms labelled_block_loss
#print axioms mem_lateSeed
#print axioms late_seed_count
#print axioms covered_pair_bound
#print axioms block_list_loss
end GossipMiddle28
