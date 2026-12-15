import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Pt := Int × Int

def plus (p q : Pt) : Pt := (p.1+q.1,p.2+q.2)
def minus (p q : Pt) : Pt := (p.1-q.1,p.2-q.2)
def pairs {α β : Type} (f : α → α → β) (l : List α) : List β :=
  l.flatMap (fun x => l.map (f x))
def card {α : Type} [BEq α] (l : List α) : Nat := l.eraseDups.length

def enc (M : Int) (p : Pt) : Int := p.1 + M*p.2

theorem enc_eq_iff (M B : Int) (p q : Pt) (hM : 2*B < M) (hB : 0 ≤ B)
    (hp : -B ≤ p.1 ∧ p.1 ≤ B) (hq : -B ≤ q.1 ∧ q.1 ≤ B) :
    enc M p = enc M q ↔ p = q := by
  constructor
  · intro h
    have hpos : 0 ≤ M := by omega
    have he : M*(p.2-q.2) = q.1-p.1 := by
      rw [Int.mul_sub]
      unfold enc at h
      omega
    have hy : p.2 = q.2 := by
      by_cases hn : p.2 = q.2
      · exact hn
      · exfalso
        by_cases hlt : p.2 < q.2
        · have hh : p.2-q.2 ≤ -1 := by omega
          have hh' := Int.mul_le_mul_of_nonneg_left hh hpos
          simp at hh'
          omega
        · have hh : 1 ≤ p.2-q.2 := by omega
          have hh' := Int.mul_le_mul_of_nonneg_left hh hpos
          simp at hh'
          omega
    have hx : p.1 = q.1 := by simp [hy] at he; omega
    exact Prod.ext hx hy
  · intro h; rw [h]

def p11 : List Pt := [(1,0),(3,0),(5,0),(0,1),(1,1),(2,1),(6,1),(7,1),(2,2),(4,2),(6,2)]
def p12 : List Pt := [(0,0),(3,0),(6,0),(0,1),(1,1),(4,1),(5,1),(9,1),(10,1),(4,2),(7,2),(10,2)]
def p13 : List Pt := [(4,0),(5,0),(6,0),(3,1),(4,1),(6,1),(1,2),(5,2),(0,3),(3,3),(0,4),(1,4),(2,4)]

theorem witness11 : card p11 = 11 ∧ card (pairs plus p11) = 48 ∧ card (pairs minus p11) = 47 := by decide
theorem witness12 : card p12 = 12 ∧ card (pairs plus p12) = 58 ∧ card (pairs minus p12) = 57 := by decide
theorem witness13 : card p13 = 13 ∧ card (pairs plus p13) = 60 ∧ card (pairs minus p13) = 59 := by decide

#print axioms witness11
#print axioms witness12
#print axioms witness13
#print axioms enc_eq_iff

theorem dedup_map_local {α β : Type} [BEq α] [LawfulBEq α] [BEq β] [LawfulBEq β]
    (f : α → β) (l : List α)
    (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) :
    (l.map f).eraseDups = l.eraseDups.map f := by
  match l with
  | [] => rfl
  | a :: as =>
    simp only [List.map_cons, List.eraseDups_cons]
    rw [List.filter_map]
    have he : as.filter ((fun b => !(b == f a)) ∘ f) = as.filter (fun b => !(b == a)) := by
      apply List.filter_congr
      intro b hb
      have hiff : f b = f a ↔ b = a :=
        ⟨hi b (List.mem_cons.mpr (Or.inr hb)) a (List.mem_cons.mpr (Or.inl rfl)), fun h => congrArg f h⟩
      simp only [Function.comp_apply]
      have hbq : (f b == f a) = (b == a) := by
        cases h1 : (f b == f a) <;> cases h2 : (b == a) <;> simp_all [beq_iff_eq]
      rw [hbq]
    rw [he]
    have hs : ∀ b ∈ as.filter (fun b => !(b == a)), b ∈ a :: as := by
      intro b hb
      exact List.mem_cons.mpr (Or.inr (List.mem_filter.mp hb).1)
    rw [dedup_map_local f (as.filter (fun b => !(b == a))) (fun b hb c hc => hi b (hs b hb) c (hs c hc))]
termination_by l.length
decreasing_by
  have h := List.length_filter_le (fun b => !(b == a)) as
  simp only [List.length_cons]
  omega

theorem card_enc (M B : Int) (l : List Pt) (hM : 2*B < M) (hB : 0 ≤ B)
    (hl : ∀ p ∈ l, -B ≤ p.1 ∧ p.1 ≤ B) : card (l.map (enc M)) = card l := by
  unfold card
  rw [dedup_map_local (enc M) l (fun a ha b hb => (enc_eq_iff M B a b hM hB (hl a ha) (hl b hb)).mp), List.length_map]

theorem pairs_map_enc_plus (M : Int) (l : List Pt) :
    pairs (·+·) (l.map (enc M)) = (pairs plus l).map (enc M) := by
  simp only [pairs, List.flatMap_map, List.map_flatMap, List.map_map]
  apply congrArg (fun f => l.flatMap f)
  funext a
  apply congrArg (fun f => l.map f)
  funext b
  simp only [Function.comp_apply, enc, plus, Int.mul_add]
  omega

theorem pairs_map_enc_minus (M : Int) (l : List Pt) :
    pairs (·-·) (l.map (enc M)) = (pairs minus l).map (enc M) := by
  simp only [pairs, List.flatMap_map, List.map_flatMap, List.map_map]
  apply congrArg (fun f => l.flatMap f)
  funext a
  apply congrArg (fun f => l.map f)
  funext b
  simp only [Function.comp_apply, enc, minus, Int.mul_sub]
  omega

def bounded (B : Int) (l : List Pt) : Bool := l.all (fun p => decide (-B ≤ p.1 ∧ p.1 ≤ B))

theorem bounded_spec (B : Int) (l : List Pt) (h : bounded B l = true) :
    ∀ p ∈ l, -B ≤ p.1 ∧ p.1 ≤ B := by
  intro p hp
  exact of_decide_eq_true (List.all_eq_true.mp h p hp)

theorem transfer (M : Int) (l : List Pt) (hM : 40 < M)
    (h₁ : bounded 20 l = true) (h₂ : bounded 20 (pairs plus l) = true)
    (h₃ : bounded 20 (pairs minus l) = true) :
    card (l.map (enc M)) = card l ∧
    card (pairs (·+·) (l.map (enc M))) = card (pairs plus l) ∧
    card (pairs (·-·) (l.map (enc M))) = card (pairs minus l) := by
  exact ⟨card_enc M 20 l hM (by decide) (bounded_spec 20 l h₁),
    (pairs_map_enc_plus M l) ▸ card_enc M 20 (pairs plus l) hM (by decide) (bounded_spec 20 _ h₂),
    (pairs_map_enc_minus M l) ▸ card_enc M 20 (pairs minus l) hM (by decide) (bounded_spec 20 _ h₃)⟩

theorem integer11 (M : Int) (hM : 40 < M) :
    card (p11.map (enc M)) = 11 ∧
    card (pairs (·+·) (p11.map (enc M))) = 48 ∧
    card (pairs (·-·) (p11.map (enc M))) = 47 := by
  have h := transfer M p11 hM (by decide) (by decide) (by decide)
  exact ⟨h.1.trans witness11.1, h.2.1.trans witness11.2.1, h.2.2.trans witness11.2.2⟩

theorem integer12 (M : Int) (hM : 40 < M) :
    card (p12.map (enc M)) = 12 ∧
    card (pairs (·+·) (p12.map (enc M))) = 58 ∧
    card (pairs (·-·) (p12.map (enc M))) = 57 := by
  have h := transfer M p12 hM (by decide) (by decide) (by decide)
  exact ⟨h.1.trans witness12.1, h.2.1.trans witness12.2.1, h.2.2.trans witness12.2.2⟩

theorem integer13 (M : Int) (hM : 40 < M) :
    card (p13.map (enc M)) = 13 ∧
    card (pairs (·+·) (p13.map (enc M))) = 60 ∧
    card (pairs (·-·) (p13.map (enc M))) = 59 := by
  have h := transfer M p13 hM (by decide) (by decide) (by decide)
  exact ⟨h.1.trans witness13.1, h.2.1.trans witness13.2.1, h.2.2.trans witness13.2.2⟩

#print axioms dedup_map_local
#print axioms integer11
#print axioms integer12
#print axioms integer13

def H : List Int := [0,2,3,4,7,11,12,14]
def fringes : List (List Int × List Int) :=
  [([0,2,3],[11,12,14]), ([11,12,14],[0,2,3,4]),
   ([0,2,3,7],[7,11,12,14]), ([7,11,12,14],[0,2,3,4,7]),
   ([0,2,3,7,11],[3,7,11,12,14]), ([3,7,11,12,14],[0,2,3,4,7,11]),
   ([0,2,3,7,11,12],[2,3,7,11,12,14]), ([2,3,7,11,12,14],[0,2,3,4,7,11,12])]
def mixed (f : Int → Int → Int) (a b : List Int) : List Int :=
  a.flatMap (fun x => b.map (f x))
def correction (l r : List Int) : Int :=
  (card (mixed (·+·) l l) : Int) + card (mixed (·+·) l H) +
  card (mixed (·+·) H r) + card (mixed (·+·) r r) -
  2 * card (mixed (·-·) H l ++ mixed (·-·) r H) - 2 * card (mixed (·-·) r l)

theorem author_base : card H = 8 ∧ card (pairs (·+·) H) = 26 ∧ card (pairs (·-·) H) = 25 := by decide

theorem author_rows :
  fringes.map (fun p => (card p.1 + card p.2, correction p.1 p.2)) =
  [(6,0),(7,0),(8,0),(9,1),(10,0),(11,1),(12,0),(13,1)] := by decide

theorem author_all_rows_valid :
    fringes.all (fun p => decide (0 < card p.1 ∧ 0 < card p.2) &&
      p.1.all (fun x => H.contains x) && p.2.all (fun x => H.contains x)) = true := by decide

theorem cover_sizes (k : Nat) (hk : 14 ≤ k) :
    ∃ ell q : Nat, 1 ≤ ell ∧ 6 ≤ q ∧ q ≤ 13 ∧ k = 8*ell+q := by
  refine ⟨(k-6)/8, (k-6)%8+6, ?_, ?_, ?_, ?_⟩ <;> omega

#print axioms author_base
#print axioms author_rows
#print axioms author_all_rows_valid
#print axioms cover_sizes

def Adjacent (l : List Int) : Prop := ∃ x : Int, x ∈ l ∧ x+1 ∈ l

def Endpoints (l : List Int) (lo hi : Int) : Prop :=
  lo ∈ l ∧ hi ∈ l ∧ ∀ x ∈ l, lo ≤ x ∧ x ≤ hi

/-- Cross-multiplied rational affine bijection on finite integer sets.
    Any real affine bijection on integer sets of cardinality >=2 has rational slope/intercept. -/
def AffineRel (l r : List Int) : Prop :=
  ∃ p q b : Int, p ≠ 0 ∧ q ≠ 0 ∧
    (∀ x ∈ l, ∃ y ∈ r, p*x+b=q*y) ∧
    (∀ y ∈ r, ∃ x ∈ l, p*x+b=q*y)

theorem affine_adjacent_span {l r : List Int} {a A b B : Int}
    (hL : Endpoints l a A) (hR : Endpoints r b B)
    (hl : Adjacent l) (hr : Adjacent r) (ha : AffineRel l r) : A-a = B-b := by
  obtain ⟨p,q,c,hp,hq,hf,hg⟩ := ha
  obtain ⟨x,hx,hx1⟩ := hl
  obtain ⟨y,hy,hy1⟩ := hr
  obtain ⟨x0,hx0,e0⟩ := hf x hx
  obtain ⟨x1,hx1',e1⟩ := hf (x+1) hx1
  obtain ⟨y0,hy0,f0⟩ := hg y hy
  obtain ⟨y1,hy1',f1⟩ := hg (y+1) hy1
  have hd1 : q ∣ p := by
    refine ⟨x1-x0, ?_⟩
    rw [Int.mul_sub]
    rw [Int.mul_add,Int.mul_one] at e1
    omega
  have hd2 : p ∣ q := by
    refine ⟨y1-y0, ?_⟩
    rw [Int.mul_sub]
    rw [Int.mul_add,Int.mul_one] at f1
    omega
  have hpq := Int.natAbs_eq_of_dvd_dvd hd2 hd1
  have pos : 0 < p.natAbs := by omega
  have sameDist (v w v' w' : Int) (h1 : p*v+c=q*v') (h2 : p*w+c=q*w') :
      (v-w).natAbs = (v'-w').natAbs := by
    have e : p*(v-w)=q*(v'-w') := by
      rw [Int.mul_sub,Int.mul_sub]; omega
    have e' := congrArg Int.natAbs e
    simp only [Int.natAbs_mul, ←hpq] at e'
    exact Nat.eq_of_mul_eq_mul_left pos e'
  obtain ⟨u,hu,eu⟩ := hf A hL.2.1
  obtain ⟨v,hv,ev⟩ := hf a hL.1
  obtain ⟨s,hs,es⟩ := hg B hR.2.1
  obtain ⟨t,ht,et⟩ := hg b hR.1
  have h1 := sameDist A a u v eu ev
  have h2 := sameDist s t B b es et
  have hu' := hR.2.2 u hu
  have hv' := hR.2.2 v hv
  have hs' := hL.2.2 s hs
  have ht' := hL.2.2 t ht
  have hab := hL.2.2 A hL.2.1
  have hbb := hR.2.2 B hR.2.1
  omega

theorem adjacent11 (M : Int) : Adjacent (p11.map (enc M)) := by
  refine ⟨M, ?_, ?_⟩ <;> simp [p11,enc] <;> omega

theorem adjacent12 (M : Int) : Adjacent (p12.map (enc M)) := by
  refine ⟨M, ?_, ?_⟩ <;> simp [p12,enc] <;> omega

theorem adjacent13 (M : Int) : Adjacent (p13.map (enc M)) := by
  refine ⟨4, ?_, ?_⟩ <;> simp [p13,enc] <;> omega

theorem endpoints11 (M : Int) (hM : 40<M) : Endpoints (p11.map (enc M)) 1 (2*M+6) := by
  simp [Endpoints,p11,enc,Int.mul_comm] <;> omega

theorem endpoints12 (M : Int) (hM : 40<M) : Endpoints (p12.map (enc M)) 0 (2*M+10) := by
  simp [Endpoints,p12,enc,Int.mul_comm] <;> omega

theorem endpoints13 (M : Int) (hM : 40<M) : Endpoints (p13.map (enc M)) 4 (4*M+2) := by
  simp [Endpoints,p13,enc,Int.mul_comm] <;> omega

theorem inequivalent11 (M N : Int) (hm : 40<M) (hn : 40<N) (h : M≠N) :
    ¬ AffineRel (p11.map (enc M)) (p11.map (enc N)) := by
  intro ha
  have hh := affine_adjacent_span (endpoints11 M hm) (endpoints11 N hn) (adjacent11 M) (adjacent11 N) ha
  omega

theorem inequivalent12 (M N : Int) (hm : 40<M) (hn : 40<N) (h : M≠N) :
    ¬ AffineRel (p12.map (enc M)) (p12.map (enc N)) := by
  intro ha
  have hh := affine_adjacent_span (endpoints12 M hm) (endpoints12 N hn) (adjacent12 M) (adjacent12 N) ha
  omega

theorem inequivalent13 (M N : Int) (hm : 40<M) (hn : 40<N) (h : M≠N) :
    ¬ AffineRel (p13.map (enc M)) (p13.map (enc N)) := by
  intro ha
  have hh := affine_adjacent_span (endpoints13 M hm) (endpoints13 N hn) (adjacent13 M) (adjacent13 N) ha
  omega

#print axioms affine_adjacent_span
#print axioms inequivalent11
#print axioms inequivalent12
#print axioms inequivalent13

theorem nodup_dedup {α : Type} [BEq α] [LawfulBEq α] (l : List α) : l.eraseDups.Nodup := by
  match l with
  | [] => simp
  | a :: as =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · intro hm
      have hh := List.mem_filter.mp (List.mem_eraseDups.mp hm)
      simp at hh
    · exact nodup_dedup (as.filter (fun b => !(b == a)))
termination_by l.length
decreasing_by
  have h := List.length_filter_le (fun b => !(b == a)) as
  simp only [List.length_cons]; omega

theorem card_congr {α : Type} [BEq α] [LawfulBEq α] {l r : List α}
    (h : ∀ a, a ∈ l ↔ a ∈ r) : card l = card r := by
  unfold card
  apply List.Perm.length_eq
  apply (List.perm_ext_iff_of_nodup (nodup_dedup l) (nodup_dedup r)).mpr
  intro a; simp only [List.mem_eraseDups]; exact h a

theorem card_append_disjoint {α : Type} [BEq α] [LawfulBEq α] {l r : List α}
    (h : ∀ a ∈ l, a ∉ r) : card (l ++ r) = card l + card r := by
  have hnd : (l.eraseDups ++ r.eraseDups).Nodup := by
    rw [List.nodup_append]
    exact ⟨nodup_dedup l, nodup_dedup r, fun a ha b hb he => h a (List.mem_eraseDups.mp ha) (List.mem_eraseDups.mp (he ▸ hb))⟩
  unfold card
  have hp : List.Perm (l++r).eraseDups (l.eraseDups ++ r.eraseDups) := by
    apply (List.perm_ext_iff_of_nodup (nodup_dedup _) hnd).mpr
    intro a; simp only [List.mem_eraseDups,List.mem_append]
  rw [hp.length_eq,List.length_append]

def tag (y : Int) (xs : List Int) : List Pt := xs.map (fun x => (x,y))
def stack (start : Int) (n : Nat) (xs : List Int) : List Pt :=
  (List.range n).flatMap (fun i : Nat => tag (start+(i:Int)) xs)

theorem mem_tag (p : Pt) (y : Int) (xs : List Int) :
    p ∈ tag y xs ↔ p.2 = y ∧ p.1 ∈ xs := by
  rcases p with ⟨a,b⟩
  simp [tag, List.mem_map, Prod.mk.injEq]
  constructor
  · rintro ⟨x,hx,rfl,rfl⟩; exact ⟨rfl,hx⟩
  · rintro ⟨rfl,hx⟩; exact ⟨a,hx,rfl,rfl⟩

theorem mem_stack (p : Pt) (start : Int) (n : Nat) (xs : List Int) :
    p ∈ stack start n xs ↔ start ≤ p.2 ∧ p.2 < start+(n:Int) ∧ p.1 ∈ xs := by
  simp only [stack,List.mem_flatMap,List.mem_range,mem_tag]
  constructor
  · rintro ⟨i,hi,he,hx⟩; exact ⟨by omega,by omega,hx⟩
  · rintro ⟨hlo,hhi,hx⟩
    refine ⟨(p.2-start).toNat, ?_, ?_, hx⟩ <;> omega

theorem card_tag (y : Int) (xs : List Int) : card (tag y xs) = card xs := by
  unfold tag card
  rw [dedup_map_local (fun x : Int => (x,y)) xs (fun a _ b _ he => congrArg Prod.fst he), List.length_map]

theorem card_stack (start : Int) (n : Nat) (xs : List Int) : card (stack start n xs) = n*card xs := by
  induction n with
  | zero => simp [stack,card]
  | succ n ih =>
    have he : stack start (n+1) xs = stack start n xs ++ tag (start+(n:Int)) xs := by
      simp [stack,List.range_succ]
    rw [he,card_append_disjoint,ih,card_tag,Nat.succ_mul]
    intro p hp hq
    have a := (mem_stack p start n xs).mp hp
    have b := (mem_tag p (start+(n:Int)) xs).mp hq
    omega

def block (n : Nat) (L R : List Int) : List Pt := tag 0 L ++ stack 1 n H ++ tag ((n:Int)+1) R

theorem mem_block (p : Pt) (n : Nat) (L R : List Int) : p ∈ block n L R ↔
    (p.2=0 ∧ p.1∈L) ∨ (1≤p.2 ∧ p.2≤(n:Int) ∧ p.1∈H) ∨ (p.2=(n:Int)+1 ∧ p.1∈R) := by
  simp only [block,List.mem_append,mem_tag,mem_stack]
  constructor
  · intro h; rcases h with (h|h)|h <;> simp_all <;> omega
  · intro h; rcases h with h|h|h <;> simp_all <;> omega

theorem card_block (n : Nat) (L R : List Int) : card (block n L R) = card L+n*card H+card R := by
  unfold block
  rw [card_append_disjoint,card_append_disjoint,card_tag,card_stack,card_tag]
  · intro p hp hq
    have a := (mem_tag p 0 L).mp hp
    have b := (mem_stack p 1 n H).mp hq
    omega
  · intro p hp hq
    have b := (mem_tag p ((n:Int)+1) R).mp hq
    rcases List.mem_append.mp hp with h|h
    · have a := (mem_tag p 0 L).mp h; omega
    · have a := (mem_stack p 1 n H).mp h; omega

theorem mem_mixed (f : Int → Int → Int) (l r : List Int) (z : Int) :
    z ∈ mixed f l r ↔ ∃ x ∈ l, ∃ y ∈ r, f x y = z := by
  simp [mixed,List.mem_flatMap,List.mem_map]

theorem mem_pairs2 {α β : Type} (f : α → α → β) (l : List α) (z : β) :
    z ∈ pairs f l ↔ ∃ x ∈ l, ∃ y ∈ l, f x y = z := by
  simp [pairs,List.mem_flatMap,List.mem_map]

theorem block_height (p : Pt) (n : Nat) (L R : List Int) (h : p∈block n L R) :
    0≤p.2 ∧ p.2≤(n:Int)+1 := by
  rcases (mem_block p n L R).mp h with h|h|h <;> omega

theorem block_H (p : Pt) (n : Nat) (L R : List Int) (h : p∈block n L R)
    (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H) : p.1∈H := by
  rcases (mem_block p n L R).mp h with h|h|h
  · exact hL _ h.2
  · exact h.2.2
  · exact hR _ h.2

theorem block_left (p : Pt) (n : Nat) (L R : List Int) (h : p∈block n L R) (hy:p.2=0) : p.1∈L := by
  rcases (mem_block p n L R).mp h with h|h|h
  · exact h.2
  · omega
  · omega

theorem block_right (p : Pt) (n : Nat) (L R : List Int) (h : p∈block n L R) (hy:p.2=(n:Int)+1) : p.1∈R := by
  rcases (mem_block p n L R).mp h with h|h|h
  · omega
  · omega
  · exact h.2

def sumLayers (n : Nat) (L R : List Int) : List Pt :=
  tag 0 (mixed (·+·) L L) ++ tag 1 (mixed (·+·) L H) ++
  stack 2 (2*n-1) (mixed (·+·) H H) ++
  tag (2*(n:Int)+1) (mixed (·+·) H R) ++ tag (2*(n:Int)+2) (mixed (·+·) R R)

theorem mem_sumLayers (p : Pt) (n : Nat) (L R : List Int) (hn:1≤n) :
    p∈sumLayers n L R ↔
    (p.2=0 ∧ p.1∈mixed (·+·) L L) ∨ (p.2=1 ∧ p.1∈mixed (·+·) L H) ∨
    (2≤p.2 ∧ p.2≤2*(n:Int) ∧ p.1∈mixed (·+·) H H) ∨
    (p.2=2*(n:Int)+1 ∧ p.1∈mixed (·+·) H R) ∨
    (p.2=2*(n:Int)+2 ∧ p.1∈mixed (·+·) R R) := by
  simp only [sumLayers,List.mem_append,mem_tag,mem_stack,or_assoc]
  have he : (2 ≤ p.2 ∧ p.2 < 2+((2*n-1:Nat):Int) ∧ p.1 ∈ mixed (·+·) H H) ↔
      (2 ≤ p.2 ∧ p.2 ≤ 2*(n:Int) ∧ p.1 ∈ mixed (·+·) H H) := by
    constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h1,by omega,h3⟩
  rw [he]

theorem sum_block_eq (n : Nat) (L R : List Int) (hn:1≤n)
    (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H) (p:Pt) :
    p∈pairs plus (block n L R) ↔ p∈sumLayers n L R := by
  rw [mem_pairs2,mem_sumLayers p n L R hn]
  constructor
  · rintro ⟨a,ha,b,hb,rfl⟩
    have ya := block_height a n L R ha
    have yb := block_height b n L R hb
    have xa := block_H a n L R ha hL hR
    have xb := block_H b n L R hb hL hR
    have la := block_left a n L R ha
    have lb := block_left b n L R hb
    have ra := block_right a n L R ha
    have rb := block_right b n L R hb
    simp only [plus]
    by_cases h0:a.2+b.2=0
    · left; exact ⟨h0,(mem_mixed _ _ _ _).mpr ⟨a.1,la (by omega),b.1,lb (by omega),rfl⟩⟩
    by_cases h1:a.2+b.2=1
    · right; left
      refine ⟨h1,(mem_mixed _ _ _ _).mpr ?_⟩
      by_cases ha0:a.2=0
      · exact ⟨a.1,la ha0,b.1,xb,rfl⟩
      · exact ⟨b.1,lb (by omega),a.1,xa,by omega⟩
    by_cases htop:a.2+b.2=2*(n:Int)+2
    · right; right; right; right
      exact ⟨htop,(mem_mixed _ _ _ _).mpr ⟨a.1,ra (by omega),b.1,rb (by omega),rfl⟩⟩
    by_cases hnext:a.2+b.2=2*(n:Int)+1
    · right; right; right; left
      refine ⟨hnext,(mem_mixed _ _ _ _).mpr ?_⟩
      by_cases hat:a.2=(n:Int)+1
      · exact ⟨b.1,xb,a.1,ra hat,by omega⟩
      · exact ⟨a.1,xa,b.1,rb (by omega),rfl⟩
    · right; right; left
      exact ⟨by omega,by omega,(mem_mixed _ _ _ _).mpr ⟨a.1,xa,b.1,xb,rfl⟩⟩
  · intro h
    rcases h with h|h|h|h|h
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2
      refine ⟨(x,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hx⟩), (y,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hy⟩),?_⟩
      exact Prod.ext he (by simp [plus]; omega)
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2
      refine ⟨(x,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hx⟩), (y,1),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by simp,by omega,hy⟩)),?_⟩
      exact Prod.ext he (by simp [plus]; omega)
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2.2
      let a : Int := max 1 (p.2-(n:Int))
      let b : Int := p.2-a
      have ha:1≤a ∧ a≤(n:Int) := by dsimp [a]; omega
      have hb:1≤b ∧ b≤(n:Int) := by dsimp [a,b]; omega
      refine ⟨(x,a),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨ha.1,ha.2,hx⟩)), (y,b),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨hb.1,hb.2,hy⟩)),?_⟩
      exact Prod.ext he (by simp [plus,b]; omega)
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2
      refine ⟨(x,(n:Int)),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by omega,by simp,hx⟩)), (y,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hy⟩)),?_⟩
      exact Prod.ext he (by simp [plus]; omega)
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2
      refine ⟨(x,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hx⟩)), (y,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hy⟩)),?_⟩
      exact Prod.ext he (by simp [plus]; omega)

def diffLayers (n : Nat) (L R : List Int) : List Pt :=
  tag (-(n:Int)-1) (mixed (·-·) L R) ++
  tag (-(n:Int)) (mixed (·-·) L H ++ mixed (·-·) H R) ++
  stack (1-(n:Int)) (2*n-1) (mixed (·-·) H H) ++
  tag (n:Int) (mixed (·-·) H L ++ mixed (·-·) R H) ++
  tag ((n:Int)+1) (mixed (·-·) R L)

theorem mem_diffLayers (p : Pt) (n : Nat) (L R : List Int) (hn:1≤n) :
    p∈diffLayers n L R ↔
    (p.2=-(n:Int)-1 ∧ p.1∈mixed (·-·) L R) ∨
    (p.2=-(n:Int) ∧ p.1∈(mixed (·-·) L H ++ mixed (·-·) H R)) ∨
    (1-(n:Int)≤p.2 ∧ p.2≤(n:Int)-1 ∧ p.1∈mixed (·-·) H H) ∨
    (p.2=(n:Int) ∧ p.1∈(mixed (·-·) H L ++ mixed (·-·) R H)) ∨
    (p.2=(n:Int)+1 ∧ p.1∈mixed (·-·) R L) := by
  simp only [diffLayers,List.mem_append,mem_tag,mem_stack,or_assoc]
  have he : (1-(n:Int) ≤ p.2 ∧ p.2 < 1-(n:Int)+((2*n-1:Nat):Int) ∧ p.1 ∈ mixed (·-·) H H) ↔
      (1-(n:Int) ≤ p.2 ∧ p.2 ≤ (n:Int)-1 ∧ p.1 ∈ mixed (·-·) H H) := by
    constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h1,by omega,h3⟩
  rw [he]

theorem diff_block_eq (n : Nat) (L R : List Int) (hn:1≤n)
    (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H) (p:Pt) :
    p∈pairs minus (block n L R) ↔ p∈diffLayers n L R := by
  rw [mem_pairs2,mem_diffLayers p n L R hn]
  constructor
  · rintro ⟨a,ha,b,hb,rfl⟩
    have ya := block_height a n L R ha
    have yb := block_height b n L R hb
    have xa := block_H a n L R ha hL hR
    have xb := block_H b n L R hb hL hR
    have la := block_left a n L R ha
    have lb := block_left b n L R hb
    have ra := block_right a n L R ha
    have rb := block_right b n L R hb
    simp only [minus]
    by_cases h0:a.2-b.2=-(n:Int)-1
    · left; exact ⟨h0,(mem_mixed _ _ _ _).mpr ⟨a.1,la (by omega),b.1,rb (by omega),rfl⟩⟩
    by_cases h1:a.2-b.2=-(n:Int)
    · right; left
      refine ⟨h1,List.mem_append.mpr ?_⟩
      by_cases ha0:a.2=0
      · left; exact (mem_mixed _ _ _ _).mpr ⟨a.1,la ha0,b.1,xb,rfl⟩
      · right; exact (mem_mixed _ _ _ _).mpr ⟨a.1,xa,b.1,rb (by omega),rfl⟩
    by_cases htop:a.2-b.2=(n:Int)+1
    · right; right; right; right
      exact ⟨htop,(mem_mixed _ _ _ _).mpr ⟨a.1,ra (by omega),b.1,lb (by omega),rfl⟩⟩
    by_cases hnext:a.2-b.2=(n:Int)
    · right; right; right; left
      refine ⟨hnext,List.mem_append.mpr ?_⟩
      by_cases hb0:b.2=0
      · left; exact (mem_mixed _ _ _ _).mpr ⟨a.1,xa,b.1,lb hb0,rfl⟩
      · right; exact (mem_mixed _ _ _ _).mpr ⟨a.1,ra (by omega),b.1,xb,rfl⟩
    · right; right; left
      exact ⟨by omega,by omega,(mem_mixed _ _ _ _).mpr ⟨a.1,xa,b.1,xb,rfl⟩⟩
  · intro h
    rcases h with h|h|h|h|h
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2
      refine ⟨(x,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hx⟩), (y,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hy⟩)),?_⟩
      exact Prod.ext he (by simp [minus]; omega)
    · rcases List.mem_append.mp h.2 with hm|hm
      · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp hm
        refine ⟨(x,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hx⟩), (y,(n:Int)),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by omega,by simp,hy⟩)),?_⟩
        exact Prod.ext he (by simp [minus]; omega)
      · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp hm
        refine ⟨(x,1),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by simp,by omega,hx⟩)), (y,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hy⟩)),?_⟩
        exact Prod.ext he (by simp [minus]; omega)
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2.2
      let a : Int := max 1 (p.2+1)
      let b : Int := a-p.2
      have ha:1≤a ∧ a≤(n:Int) := by dsimp [a]; omega
      have hb:1≤b ∧ b≤(n:Int) := by dsimp [a,b]; omega
      refine ⟨(x,a),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨ha.1,ha.2,hx⟩)), (y,b),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨hb.1,hb.2,hy⟩)),?_⟩
      exact Prod.ext he (by simp [minus,b]; omega)
    · rcases List.mem_append.mp h.2 with hm|hm
      · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp hm
        refine ⟨(x,(n:Int)),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by omega,by simp,hx⟩)), (y,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hy⟩),?_⟩
        exact Prod.ext he (by simp [minus]; omega)
      · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp hm
        refine ⟨(x,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hx⟩)), (y,1),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by simp,by omega,hy⟩)),?_⟩
        exact Prod.ext he (by simp [minus]; omega)
    · obtain ⟨x,hx,y,hy,he⟩ := (mem_mixed _ _ _ _).mp h.2
      refine ⟨(x,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hx⟩)), (y,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hy⟩),?_⟩
      exact Prod.ext he (by simp [minus]; omega)

theorem card_sumLayers (n : Nat) (L R : List Int) (hn:1≤n) :
    card (sumLayers n L R) = card (mixed (·+·) L L) + card (mixed (·+·) L H) +
      (2*n-1)*card (mixed (·+·) H H) + card (mixed (·+·) H R) + card (mixed (·+·) R R) := by
  unfold sumLayers
  rw [card_append_disjoint,card_append_disjoint,card_append_disjoint,card_append_disjoint,
      card_tag,card_tag,card_stack,card_tag,card_tag]
  all_goals
    intro p hp hq
    simp only [List.mem_append,mem_tag,mem_stack] at hp hq
    omega

theorem card_diffLayers (n : Nat) (L R : List Int) (hn:1≤n) :
    card (diffLayers n L R) = card (mixed (·-·) L R) + card (mixed (·-·) L H ++ mixed (·-·) H R) +
      (2*n-1)*card (mixed (·-·) H H) + card (mixed (·-·) H L ++ mixed (·-·) R H) + card (mixed (·-·) R L) := by
  unfold diffLayers
  rw [card_append_disjoint,card_append_disjoint,card_append_disjoint,card_append_disjoint,
      card_tag,card_tag,card_stack,card_tag,card_tag]
  all_goals
    intro p hp hq
    simp only [List.mem_append,mem_tag,mem_stack] at hp hq
    omega

theorem card_neg (l : List Int) : card (l.map (fun x => -x)) = card l := by
  unfold card
  rw [dedup_map_local (fun x : Int => -x) l (fun a _ b _ he => by omega),List.length_map]

theorem mem_diff_reverse (L R : List Int) (z : Int) :
    z∈mixed (·-·) L R ↔ -z∈mixed (·-·) R L := by
  rw [mem_mixed,mem_mixed]
  constructor <;> rintro ⟨x,hx,y,hy,he⟩ <;> exact ⟨y,hy,x,hx,by omega⟩

theorem card_diff_reverse (L R : List Int) : card (mixed (·-·) L R) = card (mixed (·-·) R L) := by
  rw [←card_neg (mixed (·-·) R L)]
  apply card_congr
  intro z
  rw [mem_diff_reverse,List.mem_map]
  constructor
  · intro h; exact ⟨-z,h,by omega⟩
  · rintro ⟨x,hx,he⟩
    have h : x = -z := by omega
    rwa [←h]

theorem card_union_diff_reverse (L R : List Int) :
    card (mixed (·-·) L H ++ mixed (·-·) H R) = card (mixed (·-·) H L ++ mixed (·-·) R H) := by
  rw [←card_neg (mixed (·-·) H L ++ mixed (·-·) R H)]
  apply card_congr
  intro z
  rw [List.mem_append,mem_diff_reverse L H z,mem_diff_reverse H R z,List.mem_map]
  constructor
  · intro h; exact ⟨-z,List.mem_append.mpr h,by omega⟩
  · rintro ⟨x,hx,he⟩
    have h : x = -z := by omega
    rw [←h]; exact List.mem_append.mp hx

theorem block_excess (n : Nat) (L R : List Int) (hn:1≤n)
    (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H) :
    (card (pairs plus (block n L R)) : Int) - card (pairs minus (block n L R)) =
      (2*(n:Int)-1) + correction L R := by
  rw [card_congr (sum_block_eq n L R hn hL hR),card_congr (diff_block_eq n L R hn hL hR),
      card_sumLayers n L R hn,card_diffLayers n L R hn,card_diff_reverse L R,card_union_diff_reverse]
  have hs : card (mixed (·+·) H H) = 26 := author_base.2.1
  have hd : card (mixed (·-·) H H) = 25 := author_base.2.2
  rw [hs,hd]
  unfold correction
  omega

def FringeOK (q : Nat) (L R : List Int) (lo hi : Int) : Prop :=
  card L+card R=q ∧ 0≤correction L R ∧ lo∈L ∧ hi∈R ∧
  L.all (fun a => H.contains a && decide (lo≤a)) = true ∧
  R.all (fun a => H.contains a && decide (a≤hi)) = true

theorem fringe_exists (q : Nat) (hq1:6≤q) (hq2:q≤13) :
    ∃ L R lo hi, FringeOK q L R lo hi := by
  have h : q=6 ∨ q=7 ∨ q=8 ∨ q=9 ∨ q=10 ∨ q=11 ∨ q=12 ∨ q=13 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨[0,2,3],[11,12,14],0,14,by unfold FringeOK; decide⟩
  · exact ⟨[11,12,14],[0,2,3,4],11,4,by unfold FringeOK; decide⟩
  · exact ⟨[0,2,3,7],[7,11,12,14],0,14,by unfold FringeOK; decide⟩
  · exact ⟨[7,11,12,14],[0,2,3,4,7],7,7,by unfold FringeOK; decide⟩
  · exact ⟨[0,2,3,7,11],[3,7,11,12,14],0,14,by unfold FringeOK; decide⟩
  · exact ⟨[3,7,11,12,14],[0,2,3,4,7,11],3,11,by unfold FringeOK; decide⟩
  · exact ⟨[0,2,3,7,11,12],[2,3,7,11,12,14],0,14,by unfold FringeOK; decide⟩
  · exact ⟨[2,3,7,11,12,14],[0,2,3,4,7,11,12],2,12,by unfold FringeOK; decide⟩

theorem H_range (a : Int) (ha:a∈H) : 0≤a ∧ a≤14 := by
  simp [H] at ha; omega

theorem block_transfer (M : Int) (n : Nat) (L R : List Int) (hM:56<M)
    (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H) :
    card ((block n L R).map (enc M)) = card (block n L R) ∧
    card (pairs (·+·) ((block n L R).map (enc M))) = card (pairs plus (block n L R)) ∧
    card (pairs (·-·) ((block n L R).map (enc M))) = card (pairs minus (block n L R)) := by
  have hb (p : Pt) (hp:p∈block n L R) : 0≤p.1 ∧ p.1≤14 := H_range _ (block_H p n L R hp hL hR)
  have hs : ∀ p∈pairs plus (block n L R), -28≤p.1 ∧ p.1≤28 := by
    intro p hp
    obtain ⟨a,ha,b,hb',rfl⟩ := (mem_pairs2 _ _ _).mp hp
    have ha' := hb a ha; have hb'' := hb b hb'
    simp [plus]; omega
  have hd : ∀ p∈pairs minus (block n L R), -28≤p.1 ∧ p.1≤28 := by
    intro p hp
    obtain ⟨a,ha,b,hb',rfl⟩ := (mem_pairs2 _ _ _).mp hp
    have ha' := hb a ha; have hb'' := hb b hb'
    simp [minus]; omega
  exact ⟨card_enc M 28 _ (by omega) (by decide) (fun p hp=>by have h:=hb p hp; omega),
    (pairs_map_enc_plus M _) ▸ card_enc M 28 _ (by omega) (by decide) hs,
    (pairs_map_enc_minus M _) ▸ card_enc M 28 _ (by omega) (by decide) hd⟩

theorem block_adjacent (M : Int) (n : Nat) (L R : List Int) (hn:1≤n) :
    Adjacent ((block n L R).map (enc M)) := by
  refine ⟨M+2, ?_, ?_⟩
  · refine List.mem_map.mpr ⟨(2,1),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by simp,by omega,by decide⟩)),?_⟩
    simp [enc]; omega
  · refine List.mem_map.mpr ⟨(3,1),(mem_block _ _ _ _).mpr (Or.inr (Or.inl ⟨by simp,by omega,by decide⟩)),?_⟩
    simp [enc]; omega

theorem block_endpoints (M : Int) (n : Nat) (L R : List Int) (lo hi : Int) (hM:56<M)
    (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H)
    (hlo : lo∈L) (hhi : hi∈R) (hlomin : ∀ a∈L,lo≤a) (hhimax : ∀ a∈R,a≤hi) :
    Endpoints ((block n L R).map (enc M)) lo (M*((n:Int)+1)+hi) := by
  refine ⟨?_,?_,?_⟩
  · exact List.mem_map.mpr ⟨(lo,0),(mem_block _ _ _ _).mpr (Or.inl ⟨rfl,hlo⟩),by simp [enc]⟩
  · refine List.mem_map.mpr ⟨(hi,(n:Int)+1),(mem_block _ _ _ _).mpr (Or.inr (Or.inr ⟨rfl,hhi⟩)),?_⟩
    simp [enc]; omega
  · intro z hz
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hz
    have hx := H_range _ (block_H p n L R hp hL hR)
    have hlor := H_range _ (hL _ hlo)
    have hhir := H_range _ (hR _ hhi)
    have hy := block_height p n L R hp
    constructor
    · by_cases h0:p.2=0
      · have hb := hlomin _ (block_left p n L R hp h0)
        simp [enc,h0]; exact hb
      · have hmul := Int.mul_le_mul_of_nonneg_left (by omega : 1≤p.2) (by omega : 0≤M)
        simp at hmul
        unfold enc; omega
    · by_cases ht:p.2=(n:Int)+1
      · have hb := hhimax _ (block_right p n L R hp ht)
        simp [enc,ht]; omega
      · have hmul := Int.mul_le_mul_of_nonneg_left (by omega : p.2≤(n:Int)) (by omega : 0≤M)
        rw [Int.mul_add,Int.mul_one]
        unfold enc; omega

theorem block_inequivalent (M N : Int) (n : Nat) (L R : List Int) (lo hi : Int) (hM:56<M) (hN:56<N)
    (hn:1≤n) (hne:M≠N) (hL : ∀ a∈L, a∈H) (hR : ∀ a∈R, a∈H)
    (hlo : lo∈L) (hhi : hi∈R) (hlomin : ∀ a∈L,lo≤a) (hhimax : ∀ a∈R,a≤hi) :
    ¬ AffineRel ((block n L R).map (enc M)) ((block n L R).map (enc N)) := by
  intro ha
  have hm := block_endpoints M n L R lo hi hM hL hR hlo hhi hlomin hhimax
  have hn' := block_endpoints N n L R lo hi hN hL hR hlo hhi hlomin hhimax
  have hh := affine_adjacent_span hm hn' (block_adjacent M n L R hn) (block_adjacent N n L R hn) ha
  exact hne (Int.eq_of_mul_eq_mul_right (by omega : (n:Int)+1≠0) (by omega))

def MSTDCard (k : Nat) (l : List Int) : Prop :=
  card l = k ∧ card (pairs (·-·) l) < card (pairs (·+·) l)

/-- Explicit countably infinite pairwise affinely inequivalent k-element MSTD sets for every k >= 11. -/
theorem infinite_mstd_each_cardinality (k : Nat) (hk:11≤k) :
    ∃ F : Nat → List Int, (∀ t, MSTDCard k (F t)) ∧
      ∀ s t, s≠t → ¬ AffineRel (F s) (F t) := by
  by_cases h14:14≤k
  · obtain ⟨n,q,hn,hq1,hq2,hk'⟩ := cover_sizes k h14
    obtain ⟨L,R,lo,hi,hfr⟩ := fringe_exists q hq1 hq2
    obtain ⟨hcard,hcorr,hlo,hhi,hallL,hallR⟩ := hfr
    have hL (a:Int) (ha:a∈L) : a∈H := by
      have hh := List.all_eq_true.mp hallL a ha
      simp at hh; exact hh.1
    have hR (a:Int) (ha:a∈R) : a∈H := by
      have hh := List.all_eq_true.mp hallR a ha
      simp at hh; exact hh.1
    have hlomin (a:Int) (ha:a∈L) : lo≤a := by
      have hh := List.all_eq_true.mp hallL a ha
      simp at hh; exact hh.2
    have hhimax (a:Int) (ha:a∈R) : a≤hi := by
      have hh := List.all_eq_true.mp hallR a ha
      simp at hh; exact hh.2
    refine ⟨fun t => (block n L R).map (enc ((t:Int)+57)),?_,?_⟩
    · intro t
      have ht := block_transfer ((t:Int)+57) n L R (by omega) hL hR
      unfold MSTDCard
      rw [ht.1,ht.2.1,ht.2.2,card_block,author_base.1]
      have he := block_excess n L R hn hL hR
      constructor <;> omega
    · intro s t hst
      exact block_inequivalent ((s:Int)+57) ((t:Int)+57) n L R lo hi (by omega) (by omega) hn (by omega) hL hR hlo hhi hlomin hhimax
  · have h : k=11 ∨ k=12 ∨ k=13 := by omega
    rcases h with rfl|rfl|rfl
    · refine ⟨fun t=>p11.map (enc ((t:Int)+57)),?_,?_⟩
      · intro t
        have h := integer11 ((t:Int)+57) (by omega)
        change card (p11.map (enc ((t:Int)+57))) = 11 ∧ card (pairs (·-·) (p11.map (enc ((t:Int)+57)))) < card (pairs (·+·) (p11.map (enc ((t:Int)+57))))
        exact ⟨h.1,by rw [h.2.1,h.2.2]; decide⟩
      · intro s t h; exact inequivalent11 _ _ (by omega) (by omega) (by omega)
    · refine ⟨fun t=>p12.map (enc ((t:Int)+57)),?_,?_⟩
      · intro t
        have h := integer12 ((t:Int)+57) (by omega)
        change card (p12.map (enc ((t:Int)+57))) = 12 ∧ card (pairs (·-·) (p12.map (enc ((t:Int)+57)))) < card (pairs (·+·) (p12.map (enc ((t:Int)+57))))
        exact ⟨h.1,by rw [h.2.1,h.2.2]; decide⟩
      · intro s t h; exact inequivalent12 _ _ (by omega) (by omega) (by omega)
    · refine ⟨fun t=>p13.map (enc ((t:Int)+57)),?_,?_⟩
      · intro t
        have h := integer13 ((t:Int)+57) (by omega)
        change card (p13.map (enc ((t:Int)+57))) = 13 ∧ card (pairs (·-·) (p13.map (enc ((t:Int)+57)))) < card (pairs (·+·) (p13.map (enc ((t:Int)+57))))
        exact ⟨h.1,by rw [h.2.1,h.2.2]; decide⟩
      · intro s t h; exact inequivalent13 _ _ (by omega) (by omega) (by omega)

#print axioms sum_block_eq
#print axioms diff_block_eq
#print axioms block_excess
#print axioms block_inequivalent
#print axioms infinite_mstd_each_cardinality
