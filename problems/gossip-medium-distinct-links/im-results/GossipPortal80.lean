import GossipBlock80

/-! Temporal portal-cover inequality, independent of graph representation.
A separator is described by a component label and a fixed list of adjacent
portals for each nonportal vertex. Each round respects this partition.
The graph-theoretic construction of the separator is a separate lemma. -/
namespace GossipPortal80
open GossipBlock80

abbrev Reach (s : Schedule n) (x y : V n) : Prop := y ∈ histories s x

def respects (S : List (V n)) (comp : V n → Nat) (ports : V n → List (V n))
    (s : Schedule n) : Prop :=
  ∀ r ∈ s, ∀ x ∉ S,
    (r x ∈ S ∧ r x ∈ ports x) ∨ (r x ∉ S ∧ comp (r x) = comp x)

def samePorts (S : List (V n)) (comp : V n → Nat) (ports : V n → List (V n)) : Prop :=
  ∀ x ∉ S, ∀ y ∉ S, comp x = comp y → ports x = ports y

theorem prepend_wait (r : Round n) (s : Schedule n) (x y : V n)
    (h : Reach s x y) : Reach (r::s) x y := List.mem_append.mpr (Or.inl h)

theorem prepend_move (r : Round n) (s : Schedule n) (x y : V n)
    (h : Reach s (r x) y) : Reach (r::s) x y := List.mem_append.mpr (Or.inr h)

theorem compose (s t : Schedule n) (x y z : V n)
    (hxy : Reach s x y) (hyz : Reach t y z) : Reach (s++t) x z :=
  (histories_append s t x z).mpr ⟨y,hxy,hyz⟩

theorem respects_reverse (S : List (V n)) (comp : V n → Nat) (ports : V n → List (V n))
    (s : Schedule n) (h : respects S comp ports s) : respects S comp ports s.reverse := by
  intro r hr
  exact h r (List.mem_reverse.mp hr)

theorem valid_reverse (s : Schedule n) (h : valid s) : valid s.reverse := by
  intro r hr
  exact h r (List.mem_reverse.mp hr)

-- If a path leaves its initial nonportal component, its first portal is in
-- that component's portal list. The two reach statements use the same time
-- interval, padded by waiting; their conjunction follows from one path.
theorem component_or_portal (S : List (V n)) (comp : V n → Nat)
    (ports : V n → List (V n)) (s : Schedule n) (hr : respects S comp ports s)
    (hp : samePorts S comp ports) (x y : V n) (hx : x ∉ S) (h : Reach s x y) :
    (y ∉ S ∧ comp y = comp x) ∨
    ∃ u ∈ ports x, u ∈ S ∧ Reach s x u ∧ Reach s u y := by
  induction s generalizing x with
  | nil =>
    have he : y = x := by simpa [Reach,histories] using h
    subst y
    exact Or.inl ⟨hx,rfl⟩
  | cons r s ih =>
    have ht : respects S comp ports s := fun q hq => hr q (List.mem_cons_of_mem _ hq)
    rcases List.mem_append.mp h with hw | hm
    · rcases ih ht x hx hw with hc | ⟨u,hu,hus,hxu,huy⟩
      · exact Or.inl hc
      · exact Or.inr ⟨u,hu,hus,prepend_wait r s x u hxu,prepend_wait r s u y huy⟩
    · rcases hr r (by simp) x hx with ⟨hs,hp'⟩ | ⟨hxs,hc⟩
      · exact Or.inr ⟨r x,hp',hs,prepend_move r s x (r x) (stay_mem s (r x)),prepend_wait r s (r x) y hm⟩
      · rcases ih ht (r x) hxs hm with ⟨hy,hc'⟩ | ⟨u,hu,hus,hxu,huy⟩
        · exact Or.inl ⟨hy,hc'.trans hc⟩
        · have hpe := hp (r x) hxs x hx hc
          rw [hpe] at hu
          exact Or.inr ⟨u,hu,hus,prepend_move r s x u hxu,prepend_wait r s u y huy⟩

-- Five consecutive blocks A B C D E. Every source-target pair is either
-- bad (early entry, late exit, same component, late entry, early exit),
-- or factors through an ordered portal pair reachable in B C D.
theorem five_block_cover (S : List (V n)) (comp : V n → Nat)
    (ports : V n → List (V n)) (A B C D E : Schedule n)
    (hr : respects S comp ports (A++B++C++D++E))
    (hv : valid (A++B++C++D++E))
    (hp : samePorts S comp ports) (x y : V n)
    (hxy : Reach (A++B++C++D++E) x y) :
    (∃ u ∈ S, Reach A x u) ∨
    (∃ v ∈ S, Reach E v y) ∨
    (x ∉ S ∧ y ∉ S ∧ comp x = comp y) ∨
    (∃ u ∈ ports x, Reach (C++D++E) u y) ∨
    (∃ v ∈ ports y, Reach (A++B++C) x v) ∨
    ∃ u ∈ S, ∃ v ∈ S, Reach (A++B) x u ∧ Reach (B++C++D) u v ∧ Reach (D++E) v y := by
  classical
  by_cases h1 : ∃ u ∈ S, Reach A x u
  · exact Or.inl h1
  by_cases h2 : ∃ v ∈ S, Reach E v y
  · exact Or.inr (Or.inl h2)
  have hx : x ∉ S := fun hs => h1 ⟨x,hs,stay_mem A x⟩
  have hy : y ∉ S := fun hs => h2 ⟨y,hs,stay_mem E y⟩
  by_cases h3 : comp x = comp y
  · exact Or.inr (Or.inr (Or.inl ⟨hx,hy,h3⟩))
  by_cases h4 : ∃ u ∈ ports x, Reach (C++D++E) u y
  · exact Or.inr (Or.inr (Or.inr (Or.inl h4)))
  by_cases h5 : ∃ v ∈ ports y, Reach (A++B++C) x v
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h5))))
  have ha : respects S comp ports A := fun r h => hr r (by simp [h])
  have hb : respects S comp ports B := fun r h => hr r (by simp [h])
  have hd : respects S comp ports D := fun r h => hr r (by simp [h])
  have he : respects S comp ports E := fun r h => hr r (by simp [h])
  have hcde : respects S comp ports (C++D++E) := fun r h => hr r (by simp_all)
  have habc : respects S comp ports (A++B++C) := fun r h => hr r (List.mem_append_left E (List.mem_append_left D h))
  have vd : valid D := fun r h => hv r (by simp [h])
  have ve : valid E := fun r h => hv r (by simp [h])
  have vabc : valid (A++B++C) := fun r h => hv r (List.mem_append_left E (List.mem_append_left D h))
  have hs : Reach (A++(B++(C++(D++E)))) x y := by simpa [List.append_assoc] using hxy
  obtain ⟨xA,hxA,hrest⟩ := (histories_append A (B++(C++(D++E))) x y).mp hs
  obtain ⟨xB,hxB,hrest⟩ := (histories_append B (C++(D++E)) xA y).mp hrest
  obtain ⟨xC,hxC,hrest⟩ := (histories_append C (D++E) xB y).mp hrest
  obtain ⟨xD,hxD,hyE⟩ := (histories_append D E xC y).mp hrest
  have hAx : xA ∉ S ∧ comp xA = comp x := by
    rcases component_or_portal S comp ports A ha hp x xA hx hxA with h | ⟨u,_,hus,hu,_⟩
    · exact h
    · exact False.elim (h1 ⟨u,hus,hu⟩)
  have hEy : xD ∉ S ∧ comp xD = comp y := by
    have hh := (histories_reverse E ve xD y).mp hyE
    rcases component_or_portal S comp ports E.reverse (respects_reverse S comp ports E he) hp y xD hy hh with h | ⟨v,_,hvs,hv',_⟩
    · exact h
    · exact False.elim (h2 ⟨v,hvs,(histories_reverse E ve v y).mpr hv'⟩)
  have hu : ∃ u ∈ S, Reach B xA u ∧ Reach B u xB := by
    rcases component_or_portal S comp ports B hb hp xA xB hAx.1 hxB with h | ⟨u,_,hus,hu1,hu2⟩
    · have hBcomp := h.2.trans hAx.2
      have hh : Reach (C++D++E) xB y := by
        simpa [List.append_assoc] using compose C (D++E) xB xC y hxC (compose D E xC xD y hxD hyE)
      rcases component_or_portal S comp ports (C++D++E) hcde hp xB y h.1 hh with h' | ⟨u,hup,_,_,huy⟩
      · exact False.elim (h3 (h'.2.trans hBcomp).symm)
      · rw [hp xB h.1 x hx hBcomp] at hup
        exact False.elim (h4 ⟨u,hup,huy⟩)
    · exact ⟨u,hus,hu1,hu2⟩
  have hv' : ∃ v ∈ S, Reach D xC v ∧ Reach D v xD := by
    have hh := (histories_reverse D vd xC xD).mp hxD
    rcases component_or_portal S comp ports D.reverse (respects_reverse S comp ports D hd) hp xD xC hEy.1 hh with h | ⟨v,_,hvs,hv1,hv2⟩
    · have hCcomp := h.2.trans hEy.2
      have hh' : Reach (A++B++C) x xC := compose (A++B) C x xB xC (compose A B x xA xB hxA hxB) hxC
      have hh'' := (histories_reverse (A++B++C) vabc x xC).mp hh'
      rcases component_or_portal S comp ports (A++B++C).reverse (respects_reverse S comp ports (A++B++C) habc) hp xC x h.1 hh'' with h' | ⟨v,hvp,_,_,hvx⟩
      · exact False.elim (h3 (h'.2.trans hCcomp))
      · rw [hp xC h.1 y hy hCcomp] at hvp
        exact False.elim (h5 ⟨v,hvp,(histories_reverse (A++B++C) vabc x v).mpr hvx⟩)
    · exact ⟨v,hvs,(histories_reverse D vd xC v).mpr hv2,(histories_reverse D vd v xD).mpr hv1⟩
  obtain ⟨u,hus,hu1,hu2⟩ := hu
  obtain ⟨v,hvs,hv1,hv2⟩ := hv'
  refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ?_))))
  exact ⟨u,hus,v,hvs,compose A B x xA u hxA hu1,
    compose (B++C) D u xC v (compose B C u xB xC hu2 hxC) hv1,
    compose D E v xD y hv2 hyE⟩

-- Cartesian products as explicit lists: duplicates in an upper cover are
-- harmless. The all-pairs list is duplication-free.
def cart (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))

theorem mem_cart (xs : List α) (ys : List β) (x : α) (y : β) :
    (x,y) ∈ cart xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp only [cart,List.mem_flatMap,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨a,ha,b,hb,hax,hby⟩
    subst a; subst b; exact ⟨ha,hb⟩
  · rintro ⟨hx,hy⟩
    exact ⟨x,hx,y,hy,rfl,rfl⟩

theorem length_cart (xs : List α) (ys : List β) :
    (cart xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [cart]
  | cons x xs ih =>
    simp [cart,List.flatMap_cons] at ih ⊢
    rw [ih,Nat.succ_mul,Nat.add_comm]

theorem nodup_cart (xs : List α) (ys : List β) (hx : xs.Nodup) (hy : ys.Nodup) :
    (cart xs ys).Nodup := by
  induction xs with
  | nil => simp [cart]
  | cons x xs ih =>
    have hx' := List.nodup_cons.mp hx
    change (ys.map (fun y => (x,y)) ++ cart xs ys).Nodup
    apply List.nodup_append.mpr
    refine ⟨?_,ih hx'.2,?_⟩
    · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      simpa using List.nodup_iff_pairwise_ne.mp hy
    · intro a ha b hb he
      subst b
      obtain ⟨y,hy',hay⟩ := List.mem_map.mp ha
      subst a
      exact hx'.1 ((mem_cart xs ys x y).mp hb).1

theorem flatMap_upper (xs : List α) (f : α → List β) (K : Nat)
    (h : ∀ x ∈ xs, (f x).length ≤ K) : (xs.flatMap f).length ≤ xs.length * K := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h1 := h x (by simp)
    have h2 := ih (fun y hy => h y (by simp [hy]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.succ_mul]
    omega

theorem allOrigins_upper (S : List (V n)) (s : Schedule n) :
    (S.flatMap (histories s)).length ≤ S.length * 2^s.length :=
  flatMap_upper S (histories s) _ (fun x _ => by rw [histories_length]; exact Nat.le_refl _)

-- A list of every source-target pair, covered by five bad lists and the
-- reachable-portal rectangles. Each summand is bounded individually.
theorem portal_count (S : List (V n)) (comp : V n → Nat)
    (ports members : V n → List (V n)) (A B C D E : Schedule n)
    (hr : respects S comp ports (A++B++C++D++E))
    (hv : valid (A++B++C++D++E))
    (hp : samePorts S comp ports)
    (hports : ∀ x, (ports x).length ≤ 2)
    (hmembers : ∀ x, (members x).length ≤ n/2)
    (hmem : ∀ x ∉ S, ∀ y ∉ S, comp x = comp y → y ∈ members x)
    (hcomplete : ∀ x y, Reach (A++B++C++D++E) x y) :
    n*n ≤ S.length * 2^A.length * n + n * (S.length * 2^E.length) + n*(n/2)
       + n*(2*2^(C++D++E).length) + n*(2*2^(A++B++C).length)
       + (highPairs (state (B++C++D) S) S).length * (2^(A++B).length * 2^(D++E).length) := by
  let vs := List.finRange n
  let L1 := cart (S.flatMap (histories A.reverse)) vs
  let L2 := cart vs (S.flatMap (histories E))
  let L3 := vs.flatMap (fun x => (members x).map (fun y => (x,y)))
  let L4 := vs.flatMap (fun x => ((ports x).flatMap (histories (C++D++E))).map (fun y => (x,y)))
  let L5 := vs.flatMap (fun y => ((ports y).flatMap (histories (A++B++C).reverse)).map (fun x => (x,y)))
  let P := highPairs (state (B++C++D) S) S
  let L6 := P.flatMap (fun p => cart (histories (A++B).reverse p.2) (histories (D++E) p.1))
  have va : valid A := fun r h => hv r (by simp [h])
  have vab : valid (A++B) := fun r h => hv r (List.mem_append_left E (List.mem_append_left D (List.mem_append_left C h)))
  have vabc : valid (A++B++C) := fun r h => hv r (List.mem_append_left E (List.mem_append_left D h))
  have sub : cart vs vs ⊆ L1++L2++L3++L4++L5++L6 := by
    intro p _
    rcases p with ⟨x,y⟩
    have hx : x ∈ vs := List.mem_finRange x
    have hy : y ∈ vs := List.mem_finRange y
    rcases five_block_cover S comp ports A B C D E hr hv hp x y (hcomplete x y) with h1 | h2 | h3 | h4 | h5 | h6
    · obtain ⟨u,hu,hxu⟩ := h1
      have hh := (histories_reverse A va x u).mp hxu
      have h : (x,y) ∈ L1 := (mem_cart _ _ x y).mpr ⟨List.mem_flatMap.mpr ⟨u,hu,hh⟩,hy⟩
      simp [h]
    · obtain ⟨v,hv',hvy⟩ := h2
      have h : (x,y) ∈ L2 := (mem_cart _ _ x y).mpr ⟨hx,List.mem_flatMap.mpr ⟨v,hv',hvy⟩⟩
      simp [h]
    · obtain ⟨hx',hy',hc⟩ := h3
      have h : (x,y) ∈ L3 := List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hmem x hx' y hy' hc,rfl⟩⟩
      simp [h]
    · obtain ⟨u,hu,huy⟩ := h4
      have h : (x,y) ∈ L4 := List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,List.mem_flatMap.mpr ⟨u,hu,huy⟩,rfl⟩⟩
      simp [h]
    · obtain ⟨v,hv',hxv⟩ := h5
      have h : (x,y) ∈ L5 := List.mem_flatMap.mpr ⟨y,hy,List.mem_map.mpr ⟨x,List.mem_flatMap.mpr ⟨v,hv',(histories_reverse _ vabc x v).mp hxv⟩,rfl⟩⟩
      simp [h]
    · obtain ⟨u,hu,v,hv',hxu,huv,hvy⟩ := h6
      have hP : (v,u) ∈ P := by
        apply List.mem_filter.mpr
        exact ⟨(mem_state _ S v u).mpr ⟨hu,huv⟩,decide_eq_true hv'⟩
      have h : (x,y) ∈ L6 := List.mem_flatMap.mpr ⟨(v,u),hP,(mem_cart _ _ x y).mpr ⟨(histories_reverse _ vab x u).mp hxu,hvy⟩⟩
      simp [h]
  have nd : (cart vs vs).Nodup := nodup_cart vs vs (List.nodup_finRange n) (List.nodup_finRange n)
  have total := nd.length_le_of_subset sub
  rw [length_cart] at total
  change vs.length * vs.length ≤ _ at total
  have hvs : vs.length = n := List.length_finRange
  rw [hvs] at total
  have b1 : L1.length ≤ S.length * 2^A.length * n := by
    dsimp [L1]
    rw [length_cart,hvs]
    apply Nat.mul_le_mul_right
    simpa using allOrigins_upper S A.reverse
  have b2 : L2.length ≤ n * (S.length * 2^E.length) := by
    dsimp [L2]
    rw [length_cart,hvs]
    exact Nat.mul_le_mul_left n (allOrigins_upper S E)
  have b3 : L3.length ≤ n*(n/2) := by
    have hb' := flatMap_upper vs (fun x => (members x).map (fun y => (x,y))) (n/2) (fun x _ => by simpa using hmembers x)
    simpa only [L3,hvs] using hb'
  have b4 : L4.length ≤ n*(2*2^(C++D++E).length) := by
    have hb' := flatMap_upper vs (fun x => ((ports x).flatMap (histories (C++D++E))).map (fun y => (x,y))) (2*2^(C++D++E).length) (fun x _ => by
      simp only [List.length_map]
      exact Nat.le_trans (allOrigins_upper (ports x) _) (Nat.mul_le_mul_right _ (hports x)))
    simpa only [L4,hvs] using hb'
  have b5 : L5.length ≤ n*(2*2^(A++B++C).length) := by
    have hb' := flatMap_upper vs (fun y => ((ports y).flatMap (histories (A++B++C).reverse)).map (fun x => (x,y))) (2*2^(A++B++C).length) (fun y _ => by
      simp only [List.length_map]
      simpa only [List.length_reverse] using Nat.le_trans (allOrigins_upper (ports y) (A++B++C).reverse) (Nat.mul_le_mul_right _ (hports y)))
    simpa only [L5,hvs] using hb'
  have b6 : L6.length ≤ P.length * (2^(A++B).length * 2^(D++E).length) := by
    dsimp [L6]
    apply flatMap_upper
    intro p _
    simp [length_cart,histories_length,Nat.add_comm]
  simp only [List.length_append] at total
  change n*n ≤ S.length * 2^A.length * n + n * (S.length * 2^E.length) + n*(n/2) + n*(2*2^(C++D++E).length) + n*(2*2^(A++B++C).length) + P.length * (2^(A++B).length * 2^(D++E).length)
  omega

#print axioms component_or_portal
#print axioms five_block_cover
#print axioms portal_count
end GossipPortal80
