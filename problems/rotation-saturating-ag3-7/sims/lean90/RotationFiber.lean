import RotationStructure
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RotationSaturation

abbrev Ty := Option I
abbrev B := F × Ty

def projs : Ty → List P
  | none => [zeroP]
  | some i => orb i

def pointBlock (b : B) : List V := (projs b.2).map (fun p => (b.1,p))
def pointsOf (bs : List B) : List V := bs.flatMap pointBlock

def interiorTs : List F := (List.finRange 7).filter fun t => t != 0 && t != 1

def pairTs (q : P) (i j : Ty) : List F := interiorTs.filter fun t =>
  (projs i).any fun p => (projs j).any fun r => p != r && lerpP p r t == q

def hit (q : P) (i : Ty) : Bool := (projs i).contains q || !(pairTs q i i).isEmpty

def intra (q : P) (b : B) : List F := if hit q b.2 then [b.1] else []
def cross (q : P) (b c : B) : List F := (pairTs q b.2 c.2).map (lerpF b.1 c.1)

def heightsAt (q : P) : List B → List F
  | [] => []
  | b::bs => intra q b ++ (bs.flatMap (cross q b) ++ heightsAt q bs)

def cap (q : P) : List Ty → Nat
  | [] => 0
  | i::is => (if hit q i then 1 else 0) + (is.map fun j => (pairTs q i j).length).sum + cap q is

theorem lerp_zero : ∀ a b : F, lerpF a b 0 = a := by decide
theorem lerp_one : ∀ a b : F, lerpF a b 1 = b := by decide
theorem lerp_same : ∀ a t : F, lerpF a a t = a := by decide
theorem lerp_swap : ∀ a b t : F, lerpF b a (1-t) = lerpF a b t := by decide
theorem interior_swap : ∀ t : F, t ≠ 0 → t ≠ 1 → 1-t ≠ 0 ∧ 1-t ≠ 1 := by decide

theorem lerpV_zero (u v : V) : lerpV u v 0 = u := by
  rcases u with ⟨a,b,c⟩; rcases v with ⟨d,e,f⟩
  simp [lerpV,lerpP,lerp_zero]
theorem lerpV_one (u v : V) : lerpV u v 1 = v := by
  rcases u with ⟨a,b,c⟩; rcases v with ⟨d,e,f⟩
  simp [lerpV,lerpP,lerp_one]
theorem lerpP_same (p : P) (t : F) : lerpP p p t = p := by
  rcases p with ⟨a,b⟩
  simp [lerpP,lerp_same]
theorem lerpP_swap (p r : P) (t : F) : lerpP r p (1-t) = lerpP p r t := by
  simp [lerpP,lerp_swap]

theorem block_mem_iff (u : V) (b : B) : u ∈ pointBlock b ↔ u.1 = b.1 ∧ u.2 ∈ projs b.2 := by
  constructor
  · intro hu
    obtain ⟨p,hp,he⟩ := List.mem_map.mp hu
    refine ⟨(congrArg Prod.fst he).symm,?_⟩
    exact (congrArg Prod.snd he) ▸ hp
  · intro h
    apply List.mem_map.mpr
    exact ⟨u.2,h.2,Prod.ext h.1.symm rfl⟩

theorem pairTs_mem {q p r : P} {i j : Ty} {t : F} (hp : p ∈ projs i) (hr : r ∈ projs j) (hn : p ≠ r)
    (h0 : t ≠ 0) (h1 : t ≠ 1) (hq : lerpP p r t = q) : t ∈ pairTs q i j := by
  apply List.mem_filter.mpr
  refine ⟨?_,?_⟩
  · apply List.mem_filter.mpr
    exact ⟨List.mem_finRange _,by simp [h0,h1]⟩
  · apply List.any_eq_true.mpr
    refine ⟨p,hp,?_⟩
    apply List.any_eq_true.mpr
    exact ⟨r,hr,by simp [hn,hq]⟩

theorem intra_vertex {b : B} {u : V} (hu : u ∈ pointBlock b) : u.1 ∈ intra u.2 b := by
  obtain ⟨h, hp⟩ := (block_mem_iff u b).mp hu
  have hh : hit u.2 b.2 = true := by simp [hit,hp]
  simp [intra,hh,h]

theorem intra_segment {b : B} {u v : V} {q : P} {t : F} (hu : u ∈ pointBlock b) (hv : v ∈ pointBlock b)
    (hne : u.2 ≠ v.2) (h0 : t ≠ 0) (h1 : t ≠ 1) (hq : lerpP u.2 v.2 t = q) : lerpF u.1 v.1 t ∈ intra q b := by
  obtain ⟨hu1,hu2⟩ := (block_mem_iff u b).mp hu
  obtain ⟨hv1,hv2⟩ := (block_mem_iff v b).mp hv
  have ht := pairTs_mem hu2 hv2 hne h0 h1 hq
  have hh : hit q b.2 = true := by
    have hn : (pairTs q b.2 b.2).isEmpty = false := by
      cases h : pairTs q b.2 b.2 with
      | nil => simp [h] at ht
      | cons x xs => rfl
    simp [hit,hn]
  simp [intra,hh,hu1,hv1,lerp_same]

theorem cross_segment {b c : B} {u v : V} {q : P} {t : F} (hu : u ∈ pointBlock b) (hv : v ∈ pointBlock c)
    (hne : u.2 ≠ v.2) (h0 : t ≠ 0) (h1 : t ≠ 1) (hq : lerpP u.2 v.2 t = q) : lerpF u.1 v.1 t ∈ cross q b c := by
  obtain ⟨hu1,hu2⟩ := (block_mem_iff u b).mp hu
  obtain ⟨hv1,hv2⟩ := (block_mem_iff v c).mp hv
  exact List.mem_map.mpr ⟨t,pairTs_mem hu2 hv2 hne h0 h1 hq,by rw [hu1,hv1]⟩

theorem vertex_height_mem (bs : List B) (u : V) (hu : u ∈ pointsOf bs) : u.1 ∈ heightsAt u.2 bs := by
  induction bs with
  | nil => simp [pointsOf] at hu
  | cons b bs ih =>
    simp only [pointsOf,List.flatMap_cons,List.mem_append] at hu
    simp only [heightsAt,List.mem_append]
    rcases hu with hu|hu
    · exact Or.inl (intra_vertex hu)
    · exact Or.inr (Or.inr (ih hu))

theorem segment_height_mem (bs : List B) (u v : V) (t : F) (q : P) (hu : u ∈ pointsOf bs) (hv : v ∈ pointsOf bs)
    (hne : u.2 ≠ v.2) (h0 : t ≠ 0) (h1 : t ≠ 1) (hq : lerpP u.2 v.2 t = q) : lerpF u.1 v.1 t ∈ heightsAt q bs := by
  induction bs with
  | nil => simp [pointsOf] at hu
  | cons b bs ih =>
    simp only [pointsOf,List.flatMap_cons,List.mem_append] at hu hv
    simp only [heightsAt,List.mem_append]
    rcases hu with hu|hu <;> rcases hv with hv|hv
    · exact Or.inl (intra_segment hu hv hne h0 h1 hq)
    · obtain ⟨c,hc,hv'⟩ := List.mem_flatMap.mp hv
      exact Or.inr (Or.inl (List.mem_flatMap.mpr ⟨c,hc,cross_segment hu hv' hne h0 h1 hq⟩))
    · obtain ⟨c,hc,hu'⟩ := List.mem_flatMap.mp hu
      obtain ⟨ht0,ht1⟩ := interior_swap t h0 h1
      have hq' : lerpP v.2 u.2 (1-t) = q := (lerpP_swap _ _ _).trans hq
      have hh := cross_segment hv hu' (Ne.symm hne) ht0 ht1 hq'
      rw [lerp_swap] at hh
      exact Or.inr (Or.inl (List.mem_flatMap.mpr ⟨c,hc,hh⟩))
    · exact Or.inr (Or.inr (ih hu hv))

theorem heights_length (q : P) (bs : List B) : (heightsAt q bs).length = cap q (bs.map Prod.snd) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [heightsAt,List.length_append,List.length_flatMap,cross,List.length_map,ih,List.map_cons,cap,List.map_map,Function.comp_def]
    unfold intra
    split <;> simp [Nat.add_assoc]

def NoVerticalAt (q : P) (bs : List B) : Prop := ∀ u v : V, u ∈ pointsOf bs → v ∈ pointsOf bs → u.2 = q → v.2 = q → u = v

theorem fiber_cap (q : P) (bs : List B) (hs : Saturates (pointsOf bs)) (hnv : NoVerticalAt q bs) : 7 ≤ cap q (bs.map Prod.snd) := by
  have hall (h : F) : h ∈ heightsAt q bs := by
    obtain ⟨u,hu,v,hv,hn,t,ht⟩ := hs (h,q)
    by_cases h0 : t = 0
    · subst t
      rw [lerpV_zero] at ht
      subst u; exact vertex_height_mem bs (h,q) hu
    by_cases h1 : t = 1
    · subst t
      rw [lerpV_one] at ht
      subst v; exact vertex_height_mem bs (h,q) hv
    have hp : lerpP u.2 v.2 t = q := congrArg Prod.snd ht
    have hh : lerpF u.1 v.1 t = h := congrArg Prod.fst ht
    have hd : u.2 ≠ v.2 := by
      intro he
      rw [he,lerpP_same] at hp
      exact hn (hnv u v hu hv (he.trans hp) hp)
    rw [← hh]
    exact segment_height_mem bs u v t q hu hv hd h0 h1 hp
  have hsub : List.finRange 7 ⊆ heightsAt q bs := fun {_} _ => hall _
  have hlen := (List.nodup_finRange 7).length_le_of_subset hsub
  rwa [List.length_finRange,heights_length] at hlen

def blocks (fs : List F) (os : List Key) : List B := fs.map (fun h => (h,none)) ++ os.map (fun k => (k.1,some k.2))
def types (f : Nat) (ids : List I) : List Ty := List.replicate f none ++ ids.map some

theorem points_blocks (fs : List F) (os : List Key) : pointsOf (blocks fs os) = build fs os := by
  have hf : fs.flatMap (fun a => [(a,zeroP)]) = fs.map fixed := by
    induction fs with
    | nil => rfl
    | cons a fs ih => simp [fixed,ih]
  simp only [pointsOf,blocks,build,List.flatMap_append,List.flatMap_map,pointBlock,projs,List.map_cons,List.map_nil]
  rw [hf]
  rfl

theorem types_blocks (fs : List F) (os : List Key) : (blocks fs os).map Prod.snd = types fs.length (os.map Prod.snd) := by
  simp [blocks,types,List.map_append,List.map_map,Function.comp_def,List.map_const']

theorem orb_nonzero (i : I) : zeroP ∉ orb i := by
  revert i; decide

def validFiber (f : Nat) (ids : List I) (q : P) : Bool :=
  if q == zeroP then f == 1 else !(ids.any fun i => (orb i).contains q)

theorem valid_noVertical (fs : List F) (os : List Key) (q : P) (hv : validFiber fs.length (os.map Prod.snd) q = true) : NoVerticalAt q (blocks fs os) := by
  intro u v hu hv' hqu hqv
  rw [points_blocks] at hu hv'
  unfold validFiber at hv
  by_cases hq : q = zeroP
  · have hf : fs.length = 1 := by simpa [hq] using hv
    have fixed_eq (x : V) (hx : x ∈ build fs os) (hqx : x.2 = q) : ∃ a ∈ fs, x = fixed a := by
      simp only [build,List.mem_append,List.mem_map,List.mem_flatMap,block] at hx
      rcases hx with ⟨a,ha,hr⟩ | ⟨k,hk,p,hp,hr⟩
      · exact ⟨a,ha,hr.symm⟩
      · have he : p = zeroP := ((congrArg Prod.snd hr).trans hqx).trans hq
        exact False.elim (orb_nonzero k.2 (he ▸ hp))
    obtain ⟨a,ha,hu'⟩ := fixed_eq u hu hqu
    obtain ⟨b,hb,hv''⟩ := fixed_eq v hv' hqv
    cases fs with
    | nil => simp at hf
    | cons c cs =>
      have hn : cs = [] := by simpa using hf
      subst cs
      simp at ha hb
      rw [hu',hv'',ha,hb]
  · have hn : (os.map Prod.snd).any (fun i => (orb i).contains q) = false := by simpa [hq] using hv
    have absent (x : V) (hx : x ∈ build fs os) (hqx : x.2 = q) : False := by
      simp only [build,List.mem_append,List.mem_map,List.mem_flatMap,block] at hx
      rcases hx with ⟨a,ha,hr⟩ | ⟨k,hk,p,hp,hr⟩
      · exact hq ((congrArg Prod.snd hr).trans hqx).symm
      · have hqp : p = q := (congrArg Prod.snd hr).trans hqx
        have hm : k.2 ∈ os.map Prod.snd := List.mem_map.mpr ⟨k,hk,rfl⟩
        have ht : (os.map Prod.snd).any (fun i => (orb i).contains q) = true := List.any_eq_true.mpr ⟨k.2,hm,List.contains_iff_mem.mpr (hqp ▸ hp)⟩
        rw [hn] at ht; contradiction
    exact False.elim (absent u hu hqu)

theorem exclude_by_cap (fs : List F) (os : List Key) (q : P) (hv : validFiber fs.length (os.map Prod.snd) q = true)
    (hc : cap q (types fs.length (os.map Prod.snd)) < 7) : ¬ Saturates (build fs os) := by
  intro hs
  have he := fiber_cap q (blocks fs os) (by rwa [points_blocks]) (valid_noVertical fs os q hv)
  rw [types_blocks] at he
  omega

end RotationSaturation
