import DirectorCycleUpper

namespace DirectorWheelUpper
open DirectorCycleUpper

abbrev WheelRule (Q : Nat) := Fin Q → Rule Q
abbrev HubRule (Q : Nat) := List (Fin Q) → List (Fin Q)

def TraceColors {q : Nat} (a b : Fin q) : List (Rule q) → List (Fin q) → Fin q → Fin q → Prop
  | [], [], u,v => a=u ∧ b=v
  | G::gs, c::cs, u,v => b≠c ∧ b ∉ G a c ∧ TraceColors b c gs cs u v
  | _,_,_,_ => False

theorem trail_colors {q : Nat} (a b u v : Fin q) (gs : List (Rule q)) (ht : Trail a b gs u v) :
    ∃ cs, TraceColors a b gs cs u v := by
  induction gs generalizing a b with
  | nil => exact ⟨[],ht⟩
  | cons G gs ih =>
    obtain ⟨c,hn,hg,ht⟩ := ht
    obtain ⟨cs,hcs⟩ := ih b c ht
    exact ⟨c::cs,hn,hg,hcs⟩

def rim {m k Q : Nat} (h : m+k ≤ Q) (a : Fin m) : Fin Q := ⟨a.val,by omega⟩
def hub {m k Q : Nat} (h : m+k ≤ Q) (a : Fin k) : Fin Q := ⟨m+a.val,by omega⟩

theorem rim_inj {m k Q : Nat} (h : m+k ≤ Q) {a b : Fin m} (he : rim h a = rim h b) : a=b :=
  Fin.ext (congrArg (fun x : Fin Q => x.val) he)

theorem hub_inj {m k Q : Nat} (h : m+k ≤ Q) {a b : Fin k} (he : hub h a = hub h b) : a=b := by
  apply Fin.ext
  have hh := congrArg Fin.val he
  change m+a.val=m+b.val at hh
  omega

theorem hub_ne_rim {m k Q : Nat} (h : m+k ≤ Q) (a : Fin k) (b : Fin m) : hub h a ≠ rim h b := by
  intro he
  have hh := congrArg Fin.val he
  change m+a.val=b.val at hh
  omega

def project {m Q : Nat} (a : Fin Q) : Option (Fin m) :=
  if h : a.val < m then some ⟨a.val,h⟩ else none

def unite {m k Q : Nat} (h : m+k ≤ Q) (G : WheelRule Q) : Rule m :=
  fun a c => (List.finRange k).flatMap (fun x => (G (hub h x) (rim h a) (rim h c)).filterMap project)

theorem unite_cap {m k Q g : Nat} (h : m+k ≤ Q) (G : WheelRule Q)
    (hc : ∀ x a c, (G x a c).length ≤ g) : ∀ a c, (unite h G a c).length ≤ g*k := by
  intro a c
  have hh := flat_upper (List.finRange k) (fun x => (G (hub h x) (rim h a) (rim h c)).filterMap (project (m:=m))) g (by
    intro x hx
    exact Nat.le_trans (List.length_filterMap_le _ _) (hc _ _ _))
  simpa [unite] using hh

theorem unite_miss {m k Q : Nat} (h : m+k ≤ Q) (G : WheelRule Q) (a b c : Fin m) (x : Fin k)
    (hm : b ∉ unite h G a c) : rim h b ∉ G (hub h x) (rim h a) (rim h c) := by
  intro hb
  apply hm
  apply List.mem_flatMap.mpr
  refine ⟨x,List.mem_finRange x,List.mem_filterMap.mpr ⟨rim h b,hb,?_⟩⟩
  simp [project,rim,b.isLt]

theorem trace_transfer {m k Q : Nat} (h : m+k ≤ Q) (gs : List (WheelRule Q))
    (a b u v : Fin m) (cs : List (Fin m))
    (ht : TraceColors a b (gs.map (unite h)) cs u v) (x : Fin k) :
    TraceColors (rim h a) (rim h b) (gs.map (fun G => G (hub h x))) (cs.map (rim h)) (rim h u) (rim h v) := by
  induction gs generalizing a b cs with
  | nil =>
    cases cs with
    | nil => obtain ⟨rfl,rfl⟩ := ht; exact ⟨rfl,rfl⟩
    | cons c cs => exact False.elim ht
  | cons G gs ih =>
    cases cs with
    | nil => exact False.elim ht
    | cons c cs =>
      obtain ⟨hn,hg,ht⟩ := ht
      exact ⟨fun he => hn (rim_inj h he),unite_miss h G a b c x hg,ih b c cs ht⟩

theorem missed_hub {m k Q : Nat} (h : m+k ≤ Q) (H : HubRule Q) (xs : List (Fin Q))
    (hc : (H xs).length < k) : ∃ x : Fin k, hub h x ∉ H xs := by
  apply Classical.byContradiction
  intro hn
  have sub : (List.finRange k).map (hub h) ⊆ H xs := by
    intro y hy
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hy
    apply Classical.byContradiction
    intro hx
    exact hn ⟨x,hx⟩
  have hd : ((List.finRange k).map (hub h)).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun hn he => hn (hub_inj h he)) (List.nodup_finRange _)
  have hh := hd.length_le_of_subset sub
  simp at hh
  omega

-- A literal losing proper coloring for the wheel with at least four rim vertices.
-- Rim order: a,b,c,cs...,d. The trail enforces every middle edge and rule.
def WheelLose {Q : Nat} (E F : WheelRule Q) (gs : List (WheelRule Q)) (L D : WheelRule Q) (H : HubRule Q) : Prop :=
  ∃ x a d b c u v : Fin Q, ∃ cs : List (Fin Q),
    let colors := a::b::c::cs++[d]
    x ∉ colors ∧ x ∉ H colors ∧ a ≠ d ∧ b ≠ a ∧ a ∉ E x d b ∧ b ≠ c ∧ b ∉ F x a c ∧
    TraceColors b c (gs.map (fun G => G x)) cs u v ∧ v ≠ d ∧ v ∉ L x u d ∧ d ∉ D x v a

theorem wheel_losing (g h Q : Nat) (hg : 0<g) (hh : 0<h) (hQ : 4*(g*(h+1))+1+(h+1) ≤ Q)
    (E F : WheelRule Q) (gs : List (WheelRule Q)) (L D : WheelRule Q) (H : HubRule Q)
    (hE : ∀ x a c, (E x a c).length ≤ g) (hF : ∀ x a c, (F x a c).length ≤ g)
    (hL : ∀ x a c, (L x a c).length ≤ g) (hD : ∀ x a c, (D x a c).length ≤ g)
    (hgs : ∀ G ∈ gs, ∀ x a c, (G x a c).length ≤ g) (hH : ∀ xs, (H xs).length ≤ h) : WheelLose E F gs L D H := by
  let s := g*(h+1)
  have hs : 2 ≤ s := by
    have hb := Nat.mul_le_mul_right (h+1) (show 1≤g by omega)
    simp at hb
    omega
  obtain ⟨a,d,b,c,u,v,had,hba,he,hbc,hf,ht,hvd,hl,hd⟩ := cycle_losing s hs
    (unite hQ E) (unite hQ F) (gs.map (unite hQ)) (unite hQ L) (unite hQ D)
    (unite_cap hQ E hE) (unite_cap hQ F hF) (unite_cap hQ L hL) (unite_cap hQ D hD)
    (by intro G hm; obtain ⟨G',hg',rfl⟩ := List.mem_map.mp hm; exact unite_cap hQ G' (hgs G' hg'))
  obtain ⟨cs,htc⟩ := trail_colors b c u v _ ht
  let colors := rim hQ a :: rim hQ b :: rim hQ c :: (cs.map (rim hQ)) ++ [rim hQ d]
  obtain ⟨x,hx⟩ := missed_hub hQ H colors (by have hb := hH colors; omega)
  have hnot : hub hQ x ∉ colors := by
    have hc : colors = (a::b::c::cs++[d]).map (rim hQ) := by simp [colors,List.map_append]
    rw [hc]
    intro hm
    obtain ⟨w,_,heq⟩ := List.mem_map.mp hm
    exact hub_ne_rim hQ x w heq.symm
  exact ⟨hub hQ x,rim hQ a,rim hQ d,rim hQ b,rim hQ c,rim hQ u,rim hQ v,cs.map (rim hQ),
    hnot,hx,fun h => had (rim_inj hQ h),fun h => hba (rim_inj hQ h),unite_miss hQ E d a b x he,
    fun h => hbc (rim_inj hQ h),unite_miss hQ F a b c x hf,trace_transfer hQ gs b c u v cs htc x,
    fun h => hvd (rim_inj hQ h),unite_miss hQ L u v d x hl,unite_miss hQ D v d a x hd⟩

-- Three rim vertices, i.e. K4, included separately.
theorem wheel_triangle_losing (g h Q : Nat) (hg : 0<g) (hh : 0<h) (hQ : 4*(g*(h+1))+1+(h+1) ≤ Q)
    (E F D : WheelRule Q) (H : HubRule Q)
    (hE : ∀ x a c, (E x a c).length ≤ g) (hF : ∀ x a c, (F x a c).length ≤ g)
    (hD : ∀ x a c, (D x a c).length ≤ g) (hH : ∀ xs, (H xs).length ≤ h) :
    ∃ x a b d : Fin Q, x ≠ a ∧ x ≠ b ∧ x ≠ d ∧ a ≠ d ∧ b ≠ a ∧ b ≠ d ∧
      x ∉ H [a,b,d] ∧ a ∉ E x d b ∧ b ∉ F x a d ∧ d ∉ D x b a := by
  let s := g*(h+1)
  have hs : 2 ≤ s := by
    have hb := Nat.mul_le_mul_right (h+1) (show 1≤g by omega)
    simp at hb
    omega
  obtain ⟨a,b,d,had,hba,hbd,he,hf,hd⟩ := triangle_losing s hs (unite hQ E) (unite hQ F) (unite hQ D)
    (unite_cap hQ E hE) (unite_cap hQ F hF) (unite_cap hQ D hD)
  obtain ⟨x,hx⟩ := missed_hub hQ H [rim hQ a,rim hQ b,rim hQ d] (by have hb := hH [rim hQ a,rim hQ b,rim hQ d]; omega)
  exact ⟨hub hQ x,rim hQ a,rim hQ b,rim hQ d,hub_ne_rim hQ x a,hub_ne_rim hQ x b,hub_ne_rim hQ x d,
    fun he => had (rim_inj hQ he),fun he => hba (rim_inj hQ he),fun he => hbd (rim_inj hQ he),hx,
    unite_miss hQ E d a b x he,unite_miss hQ F a b d x hf,unite_miss hQ D b d a x hd⟩

#print axioms wheel_losing
#print axioms wheel_triangle_losing
end DirectorWheelUpper
