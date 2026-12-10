import Std

namespace ThetaPath45

/-- The suffix of the vertex-color sequence of a path. The first
    vertex has color a and is not included in the list. -/
def paths (colors : List Nat) (a b : Nat) : Nat → List (List Nat)
  | 0 => if a = b then [[]] else []
  | s+1 => (colors.erase a).flatMap fun c =>
      (paths colors c b s).map (fun p => c :: p)

/-- Actual proper coloring constraints, without any recurrence on counts. -/
def proper (colors : List Nat) (a b : Nat) : List Nat → Prop
  | [] => a = b
  | c :: p => c ∈ colors ∧ c ≠ a ∧ proper colors c b p

theorem mem_paths (colors : List Nat) (hn : colors.Nodup) (a b s : Nat)
    (p : List Nat) : p ∈ paths colors a b s ↔
    p.length = s ∧ proper colors a b p := by
  induction s generalizing a p with
  | zero =>
    cases p <;> simp [paths, proper]
  | succ s ih =>
    cases p with
    | nil => simp [paths, proper]
    | cons c p =>
      simp only [paths, List.mem_flatMap, List.mem_map, List.cons.injEq,
        List.length_cons, Nat.succ.injEq, proper]
      constructor
      · rintro ⟨d, hd, t, ht, e1, e2⟩
        subst d
        subst t
        obtain ⟨hne, hmem⟩ := hn.mem_erase_iff.mp hd
        exact ⟨(ih c p).mp ht |>.1, hmem, hne, (ih c p).mp ht |>.2⟩
      · rintro ⟨hl, hm, hne, hp⟩
        exact ⟨c, hn.mem_erase_iff.mpr ⟨hne,hm⟩, p, (ih c p).mpr ⟨hl,hp⟩, rfl,rfl⟩

theorem nodup_paths (colors : List Nat) (hn : colors.Nodup) (a b s : Nat) :
    (paths colors a b s).Nodup := by
  induction s generalizing a with
  | zero => simp [paths]; split <;> simp
  | succ s ih =>
    simp only [paths, List.Nodup, List.pairwise_flatMap]
    constructor
    · intro c hc
      exact List.Pairwise.map (fun p => c :: p) (fun p q hp h => hp (List.cons.inj h).2) (ih c)
    · apply (hn.erase a).imp
      intro c d hcd x hx y hy he
      rcases List.mem_map.mp hx with ⟨p,hp,rfl⟩
      rcases List.mem_map.mp hy with ⟨r,hr,rfl⟩
      exact hcd (List.cons.inj he).1

/-- A special entry in a duplicate-free list contributes exactly once. -/
theorem sum_special (l : List Nat) (hn : l.Nodup) (b A B : Nat) :
    (l.map fun c => if c=b then A else B).sum =
      if b ∈ l then A + (l.length-1)*B else l.length*B := by
  induction l with
  | nil => simp
  | cons c l ih =>
    have hcl := List.nodup_cons.mp hn
    have he := ih hcl.2
    by_cases h : c=b
    · subst c
      simp [hcl.1, he]
    · by_cases hb : b ∈ l
      · have hp : 0 < l.length := List.length_pos_of_mem hb
        simp [h, Ne.symm h, hb, he]
        have e : l.length - 1 + 1 = l.length := by omega
        rw [← e]
        simp [Nat.add_mul, Nat.add_comm, Nat.add_left_comm]
      · simp [h, Ne.symm h, hb, he, Nat.add_mul, Nat.add_comm]

/- The equal and unequal fixed-endpoint path counts. -/
mutual
  def sameCount (w : Nat) : Nat → Nat
    | 0 => 1
    | s+1 => w * diffCount w s
  def diffCount (w : Nat) : Nat → Nat
    | 0 => 0
    | s+1 => sameCount w s + (w-1) * diffCount w s
end

theorem path_count (colors : List Nat) (hn : colors.Nodup) (s a b : Nat)
    (ha : a ∈ colors) (hb : b ∈ colors) :
    (paths colors a b s).length =
      if a=b then sameCount (colors.length-1) s
      else diffCount (colors.length-1) s := by
  induction s generalizing a with
  | zero => simp [paths, sameCount, diffCount]; split <;> simp
  | succ s ih =>
    rw [paths, List.length_flatMap]
    have he : List.map (fun c => ((paths colors c b s).map (fun p => c :: p)).length)
        (colors.erase a) = List.map (fun c => if c=b then sameCount (colors.length-1) s else diffCount (colors.length-1) s) (colors.erase a) := by
      apply List.map_congr_left
      intro c hc
      rw [List.length_map, ih c (hn.mem_erase_iff.mp hc).2]
    rw [he, sum_special _ (hn.erase a)]
    have hm : b ∈ colors.erase a ↔ a ≠ b := by
      rw [hn.mem_erase_iff]
      simp [hb, ne_comm]
    rw [List.length_erase_of_mem ha]
    by_cases h : a=b
    · have hnot : b ∉ colors.erase a := fun hmem => (hm.mp hmem) h
      simp only [ite_eq_right hnot, ite_eq_left h, sameCount]
    · have hmem : b ∈ colors.erase a := hm.mpr h
      simp only [ite_eq_left hmem, ite_eq_right h, diffCount]

/-- The division-free eigenvalue formulas, checked for every color count and length. -/
theorem path_eigenvalue (w : Nat) (hw : 1 ≤ w) (s : Nat) :
    ((w : Int)+1) * (sameCount w s : Int) = (w : Int)^s + (w : Int)*(-1)^s ∧
    ((w : Int)+1) * (diffCount w s : Int) = (w : Int)^s - (-1)^s := by
  induction s with
  | zero => simp [sameCount, diffCount, Int.add_comm]
  | succ s ih =>
    rcases ih with ⟨ha,hb⟩
    simp only [sameCount, diffCount, Int.natCast_mul, Int.natCast_add,
      Int.ofNat_sub hw, Int.pow_succ]
    constructor
    · calc
        _ = (w : Int) * (((w : Int)+1) * (diffCount w s : Int)) := by grind
        _ = _ := by rw [hb]; grind
    · calc
        _ = ((w : Int)+1) * (sameCount w s : Int) + ((w : Int)-1) * (((w : Int)+1) * (diffCount w s : Int)) := by grind
        _ = _ := by rw [ha,hb]; grind

/-- Product of fixed-endpoint path coloring sets for internally disjoint paths. -/
def thetaPaths (colors : List Nat) (a b : Nat) : List Nat → List (List (List Nat))
  | [] => [[]]
  | s :: ss => (paths colors a b s).flatMap fun p =>
      (thetaPaths colors a b ss).map (fun ps => p :: ps)

def thetaProper (colors : List Nat) (a b : Nat) : List Nat → List (List Nat) → Prop
  | [], [] => True
  | s :: ss, p :: ps => p.length = s ∧ proper colors a b p ∧ thetaProper colors a b ss ps
  | _, _ => False

theorem mem_thetaPaths (colors : List Nat) (hn : colors.Nodup) (a b : Nat)
    (ss : List Nat) (ps : List (List Nat)) :
    ps ∈ thetaPaths colors a b ss ↔ thetaProper colors a b ss ps := by
  induction ss generalizing ps with
  | nil => cases ps <;> simp [thetaPaths, thetaProper]
  | cons s ss ih =>
    cases ps with
    | nil => simp [thetaPaths, thetaProper]
    | cons p ps =>
      simp only [thetaPaths, List.mem_flatMap, List.mem_map, List.cons.injEq, thetaProper]
      constructor
      · rintro ⟨x,hx,xs,hxs,e1,e2⟩
        subst x
        subst xs
        exact ⟨(mem_paths colors hn a b s p).mp hx |>.1,
          (mem_paths colors hn a b s p).mp hx |>.2,(ih ps).mp hxs⟩
      · rintro ⟨hl,hp,hs⟩
        exact ⟨p,(mem_paths colors hn a b s p).mpr ⟨hl,hp⟩,ps,(ih ps).mpr hs,rfl,rfl⟩

theorem nodup_thetaPaths (colors : List Nat) (hn : colors.Nodup) (a b : Nat) (ss : List Nat) :
    (thetaPaths colors a b ss).Nodup := by
  induction ss with
  | nil => simp [thetaPaths]
  | cons s ss ih =>
    simp only [thetaPaths, List.Nodup, List.pairwise_flatMap]
    constructor
    · intro p hp
      exact List.Pairwise.map (fun ps => p :: ps) (fun x y hxy h => hxy (List.cons.inj h).2) ih
    · apply (nodup_paths colors hn a b s).imp
      intro p r hpr x hx y hy he
      rcases List.mem_map.mp hx with ⟨ps,hps,rfl⟩
      rcases List.mem_map.mp hy with ⟨rs,hrs,rfl⟩
      exact hpr (List.cons.inj he).1

private theorem sum_const {α : Type} (l : List α) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem thetaPaths_count (colors : List Nat) (hn : colors.Nodup) (a b : Nat)
    (ha : a ∈ colors) (hb : b ∈ colors) (ss : List Nat) :
    (thetaPaths colors a b ss).length =
      (ss.map fun s => if a=b then sameCount (colors.length-1) s else diffCount (colors.length-1) s).prod := by
  induction ss with
  | nil => simp [thetaPaths]
  | cons s ss ih =>
    simp only [thetaPaths, List.length_flatMap, List.length_map, List.map_cons, List.prod_cons]
    rw [sum_const, ih, path_count colors hn s a b ha hb]

/-- The full colorings: the two endpoint colors and each path's suffix. -/
abbrev ThetaColoring := Nat × Nat × List (List Nat)

def thetaColorings (colors : List Nat) (ss : List Nat) : List ThetaColoring :=
    colors.flatMap fun a => colors.flatMap fun b =>
      (thetaPaths colors a b ss).map (fun ps => (a,b,ps))

theorem mem_thetaColorings (colors : List Nat) (hn : colors.Nodup) (ss : List Nat)
    (a b : Nat) (ps : List (List Nat)) :
    (a,b,ps) ∈ thetaColorings colors ss ↔ a ∈ colors ∧ b ∈ colors ∧ thetaProper colors a b ss ps := by
  simp only [thetaColorings, List.mem_flatMap, List.mem_map, Prod.mk.injEq]
  constructor
  · rintro ⟨a',ha,b',hb,ps',hp,e1,e2,e3⟩
    subst a'; subst b'; subst ps'
    exact ⟨ha,hb,(mem_thetaPaths colors hn a b ss ps).mp hp⟩
  · rintro ⟨ha,hb,hp⟩
    exact ⟨a,ha,b,hb,ps,(mem_thetaPaths colors hn a b ss ps).mpr hp,rfl,rfl,rfl⟩

theorem nodup_thetaColorings (colors : List Nat) (hn : colors.Nodup) (ss : List Nat) :
    (thetaColorings colors ss).Nodup := by
  simp only [thetaColorings, List.Nodup, List.pairwise_flatMap]
  constructor
  · intro a ha
    constructor
    · intro b hb
      exact List.Pairwise.map (fun ps => (a,b,ps)) (fun x y hxy h => hxy (Prod.mk.inj (Prod.mk.inj h).2).2) (nodup_thetaPaths colors hn a b ss)
    · apply hn.imp
      intro b c hbc x hx y hy hxy
      rcases List.mem_map.mp hx with ⟨ps,hps,rfl⟩
      rcases List.mem_map.mp hy with ⟨qs,hqs,rfl⟩
      exact hbc (Prod.mk.inj (Prod.mk.inj hxy).2).1
  · apply hn.imp
    intro a b hab x hx y hy hxy
    rcases List.mem_flatMap.mp hx with ⟨c,hc,hx'⟩
    rcases List.mem_flatMap.mp hy with ⟨d,hd,hy'⟩
    rcases List.mem_map.mp hx' with ⟨ps,hps,rfl⟩
    rcases List.mem_map.mp hy' with ⟨qs,hqs,rfl⟩
    exact hab (Prod.mk.inj hxy).1

/-- The exact endpoint-equal/endpoint-unequal chromatic counting identity. -/
theorem theta_count (colors : List Nat) (hn : colors.Nodup) (ss : List Nat) :
    (thetaColorings colors ss).length =
      colors.length * (ss.map (sameCount (colors.length-1))).prod +
      colors.length * (colors.length-1) * (ss.map (diffCount (colors.length-1))).prod := by
  let A := (ss.map (sameCount (colors.length-1))).prod
  let B := (ss.map (diffCount (colors.length-1))).prod
  have h (a : Nat) (ha : a ∈ colors) :
      (colors.flatMap fun b => (thetaPaths colors a b ss).map (fun ps => (a,b,ps))).length = A+(colors.length-1)*B := by
    simp only [List.length_flatMap, List.length_map]
    have he : colors.map (fun b => (thetaPaths colors a b ss).length) = colors.map (fun b => if b=a then A else B) := by
      apply List.map_congr_left
      intro b hb
      rw [thetaPaths_count colors hn a b ha hb]
      by_cases e : b=a
      · simp [A, e]
      · have en : a ≠ b := Ne.symm e
        simp [B, e, en]
    rw [he,sum_special colors hn a A B]
    simp [ha]
  unfold thetaColorings
  rw [List.length_flatMap]
  have he : colors.map (fun a => (colors.flatMap fun b => (thetaPaths colors a b ss).map (fun ps => (a,b,ps))).length) = colors.map (fun _ => A+(colors.length-1)*B) := List.map_congr_left h
  rw [he,sum_const]
  simp [A,B,Nat.mul_add,Nat.mul_assoc]

#print axioms mem_paths
#print axioms nodup_paths
#print axioms sum_special
#print axioms path_count
#print axioms path_eigenvalue
#print axioms mem_thetaPaths
#print axioms nodup_thetaPaths
#print axioms thetaPaths_count
#print axioms mem_thetaColorings
#print axioms nodup_thetaColorings
#print axioms theta_count

end ThetaPath45
