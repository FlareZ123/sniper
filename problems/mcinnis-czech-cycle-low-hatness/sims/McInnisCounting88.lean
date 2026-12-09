import McInnisPath88

/-! Finite profile arithmetic for arbitrary-length low-hatness Czech cycles.
All cardinalities are exact counts of propositions over Fin 4, with a
three-color endpoint represented by the initial segment 0,1,2. -/
namespace McInnisCounting88
open McInnisPath88
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option synthInstance.maxSize 4096
set_option maxSynthPendingDepth 1024

abbrev Valid (n : Nat) (x : C) : Prop := x.val < n

theorem cCases (x : C) : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by
  have h := x.isLt
  have hv : x.val = 0 ∨ x.val = 1 ∨ x.val = 2 ∨ x.val = 3 := by omega
  rcases hv with h|h|h|h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Or.inl (Fin.ext h)))
  · exact Or.inr (Or.inr (Or.inr (Fin.ext h)))

theorem exC (P : C → Prop) : (∃ x, P x) ↔ P 0 ∨ P 1 ∨ P 2 ∨ P 3 := by
  constructor
  · rintro ⟨x,hx⟩; rcases cCases x with h|h|h|h
    · exact Or.inl (h ▸ hx)
    · exact Or.inr (Or.inl (h ▸ hx))
    · exact Or.inr (Or.inr (Or.inl (h ▸ hx)))
    · exact Or.inr (Or.inr (Or.inr (h ▸ hx)))
  · rintro (h|h|h|h)
    · exact ⟨0,h⟩
    · exact ⟨1,h⟩
    · exact ⟨2,h⟩
    · exact ⟨3,h⟩

def sumN (n : Nat) (f : C → Nat) : Nat := f 0 + f 1 + f 2 + (if n=4 then f 3 else 0)
noncomputable def bit (P : Prop) : Nat := @ite Nat P (Classical.propDecidable P) 1 0
noncomputable def countN (n : Nat) (P : C → Prop) : Nat := sumN n (fun x => bit (P x))
noncomputable def mass (n : Nat) (F : C → C → Prop) : Nat := sumN n (fun b => countN 4 (F b))

theorem bitTrue {P : Prop} (h : P) : bit P = 1 := by simp [bit,h]
theorem bitFalse {P : Prop} (h : ¬P) : bit P = 0 := by simp [bit,h]
theorem bitLe (P : Prop) : bit P ≤ 1 := by
  classical
  by_cases h : P <;> simp [bit,h]
theorem bitMono {P Q : Prop} (h : P → Q) : bit P ≤ bit Q := by
  classical
  by_cases hp : P
  · simp [bit,hp,h hp]
  · simp [bit,hp]

theorem bitComp (P : Prop) [Decidable P] : bit P = (if P then 1 else 0) := by
  by_cases h : P <;> simp [bit,h]

theorem sumMono (n : Nat) (hn : n=3 ∨ n=4) (f g : C → Nat)
    (h : ∀ x, Valid n x → f x ≤ g x) : sumN n f ≤ sumN n g := by
  rcases hn with rfl|rfl
  · have h0 := h 0 (by decide); have h1 := h 1 (by decide); have h2 := h 2 (by decide)
    simp [sumN]; omega
  · have h0 := h 0 (by decide); have h1 := h 1 (by decide); have h2 := h 2 (by decide); have h3 := h 3 (by decide)
    simp [sumN]; omega

theorem sumEqPoint (n : Nat) (hn : n=3 ∨ n=4) (f g : C → Nat)
    (h : ∀ x, Valid n x → f x ≤ g x) (he : sumN n f = sumN n g)
    (x : C) (hx : Valid n x) : f x = g x := by
  rcases hn with rfl|rfl
  · have h0 := h 0 (by decide); have h1 := h 1 (by decide); have h2 := h 2 (by decide)
    simp [sumN] at he
    rcases cCases x with rfl|rfl|rfl|rfl
    · omega
    · omega
    · omega
    · contradiction
  · have h0 := h 0 (by decide); have h1 := h 1 (by decide); have h2 := h 2 (by decide); have h3 := h 3 (by decide)
    simp [sumN] at he
    rcases cCases x with rfl|rfl|rfl|rfl <;> omega

theorem sumAdd (n : Nat) (f g : C → Nat) :
    sumN n (fun x => f x + g x) = sumN n f + sumN n g := by
  by_cases h : n=4 <;> simp [sumN,h] <;> omega

theorem sumMul (n : Nat) (f : C → Nat) (k : Nat) :
    sumN n (fun x => f x * k) = sumN n f * k := by
  by_cases h : n=4 <;> simp [sumN,h,Nat.add_mul]

theorem sumConst (n : Nat) (hn : n=3 ∨ n=4) (k : Nat) : sumN n (fun _ => k) = n*k := by
  rcases hn with rfl|rfl <;> simp [sumN,Nat.mul_comm] <;> omega

theorem sumSwap (n m : Nat) (hn : n=3 ∨ n=4) (hm : m=3 ∨ m=4) (f : C → C → Nat) :
    sumN n (fun x => sumN m (f x)) = sumN m (fun y => sumN n (fun x => f x y)) := by
  rcases hn with rfl|rfl <;> rcases hm with rfl|rfl <;> simp [sumN] <;> omega

theorem countMono (n : Nat) (hn : n=3 ∨ n=4) (P Q : C → Prop)
    (h : ∀ x, Valid n x → P x → Q x) : countN n P ≤ countN n Q :=
  sumMono n hn _ _ (fun x hx => bitMono (h x hx))

theorem countEqPoint (n : Nat) (hn : n=3 ∨ n=4) (P Q : C → Prop)
    (h : ∀ x, Valid n x → P x → Q x) (he : countN n P = countN n Q)
    (x : C) (hx : Valid n x) : P x ↔ Q x := by
  have heq := sumEqPoint n hn (fun x => bit (P x)) (fun x => bit (Q x))
    (fun x hx => bitMono (h x hx)) he x hx
  constructor
  · exact h x hx
  · intro hq
    classical
    by_cases hp : P x
    · exact hp
    · rw [bitFalse hp,bitTrue hq] at heq; contradiction

theorem countLe (n : Nat) (hn : n=3 ∨ n=4) (P : C → Prop) : countN n P ≤ n := by
  have h := sumMono n hn (fun x => bit (P x)) (fun _ => 1) (fun x _ => bitLe (P x))
  rw [sumConst n hn] at h; simpa [countN] using h

theorem twoCount (P : C → Prop) : Two P ↔ 2 ≤ countN 4 P := by
  classical
  by_cases h0 : P 0 <;> by_cases h1 : P 1 <;> by_cases h2 : P 2 <;> by_cases h3 : P 3 <;>
    simp [Two,exC,countN,sumN,bit,h0,h1,h2,h3]

theorem threeCount (P : C → Prop) : Three P ↔ 3 ≤ countN 4 P := by
  classical
  by_cases h0 : P 0 <;> by_cases h1 : P 1 <;> by_cases h2 : P 2 <;> by_cases h3 : P 3 <;>
    simp [Three,exC,countN,sumN,bit,h0,h1,h2,h3]

theorem threeTwo {P : C → Prop} (h : Three P) : Two P := by
  obtain ⟨x,y,z,hxy,_,_,hx,hy,_⟩ := h
  exact ⟨x,y,hxy,hx,hy⟩

theorem twoOther : ∀ e f : C, ∃ x y : C, x≠y ∧ x≠e ∧ x≠f ∧ y≠e ∧ y≠f := by decide

theorem threeOther : ∀ e : C, ∃ x y z : C, x≠y ∧ x≠z ∧ y≠z ∧ x≠e ∧ y≠e ∧ z≠e := by decide

theorem rowTwo (P : C → Prop) (h : ∃ e f : C, ∀ z, z≠e → z≠f → P z) : 2 ≤ countN 4 P := by
  obtain ⟨e,f,h⟩ := h
  obtain ⟨x,y,hxy,hxe,hxf,hye,hyf⟩ := twoOther e f
  exact (twoCount P).mp ⟨x,y,hxy,h x hxe hxf,h y hye hyf⟩

theorem rowThree (P : C → Prop) (h : ∃ e : C, ∀ z, z≠e → P z) : 3 ≤ countN 4 P := by
  obtain ⟨e,h⟩ := h
  obtain ⟨x,y,z,hxy,hxz,hyz,hxe,hye,hze⟩ := threeOther e
  exact (threeCount P).mp ⟨x,y,z,hxy,hxz,hyz,h x hxe,h y hye,h z hze⟩

-- Good/strong endpoint predicates and exact middle (=good but not strong).
def Good (P : C → Prop) (u : C → C) (b : C) : Prop := Two (fun c => u c ≠ b ∧ P c)
def Strong (P : C → Prop) (u : C → C) (b : C) : Prop := Three (fun c => u c ≠ b ∧ P c)
def Mid (G S : C → Prop) (b : C) : Prop := G b ∧ ¬S b

theorem goodOfStrong (P : C → Prop) (u : C → C) (b : C) : Strong P u b → Good P u b := threeTwo

theorem countSplit (n : Nat) (G S : C → Prop) (h : ∀ x, S x → G x) :
    countN n G = countN n S + countN n (Mid G S) := by
  classical
  have he : (fun x => bit (G x)) = (fun x => bit (S x) + bit (Mid G S x)) := by
    funext x
    by_cases hs : S x
    · simp [bit,Mid,hs,h x hs]
    · by_cases hg : G x <;> simp [bit,Mid,hs,hg]
  unfold countN
  rw [← sumAdd,he]

noncomputable def weight (G S : C → Prop) (r k : Nat) (b : C) : Nat :=
  @ite Nat (S b) (Classical.propDecidable _) r (@ite Nat (G b) (Classical.propDecidable _) k 0)

theorem weightSum (n : Nat) (G S : C → Prop) (r k : Nat) :
    sumN n (weight G S r k) = countN n S * r + countN n (Mid G S) * k := by
  classical
  have h : weight G S r k = (fun b => bit (S b)*r + bit (Mid G S b)*k) := by
    funext b
    by_cases hs : S b
    · simp [weight,bit,Mid,hs]
    · by_cases hg : G b <;> simp [weight,bit,Mid,hs,hg]
  rw [h,sumAdd,sumMul,sumMul]
  rfl

-- The profile bound is row-by-row, which makes the equality case exact.
theorem profileRows (F : C → C → Prop) (G S G' S' : C → Prop)
    (_hS : ∀ b, S b → G b) (hrect : ∀ b z, (S b ∧ G' z) ∨ (G b ∧ S' z) → F b z)
    (hrow : ∀ b, G b → 2 ≤ countN 4 (F b)) :
    ∀ b, weight G S (countN 4 G') (max 2 (countN 4 S')) b ≤ countN 4 (F b) := by
  classical
  intro b
  by_cases hs : S b
  · have hb := countMono 4 (Or.inr rfl) G' (F b) (fun z _ hz => hrect b z (Or.inl ⟨hs,hz⟩))
    simpa [weight,hs] using hb
  · by_cases hg : G b
    · have h1 := countMono 4 (Or.inr rfl) S' (F b) (fun z _ hz => hrect b z (Or.inr ⟨hg,hz⟩))
      have h2 := hrow b hg
      simpa [weight,hs,hg] using (Nat.max_le.mpr ⟨h2,h1⟩)
    · simp [weight,hs,hg]

theorem profileMass (n : Nat) (hn : n=3 ∨ n=4) (F : C → C → Prop) (G S G' S' : C → Prop)
    (hS : ∀ b, S b → G b) (hrect : ∀ b z, (S b ∧ G' z) ∨ (G b ∧ S' z) → F b z)
    (hrow : ∀ b, G b → 2 ≤ countN 4 (F b)) :
    countN n S * countN 4 G' + countN n (Mid G S) * max 2 (countN 4 S') ≤ mass n F := by
  have h := sumMono n hn _ _ (fun b _ => profileRows F G S G' S' hS hrect hrow b)
  rw [weightSum] at h; exact h

-- Summing central capacity by rows or by fixed central colors is exact.
def Budget (n : Nat) (F : C → C → C → Prop) : Prop :=
  ∀ b z, Valid n b → countN 4 (fun a => F a b z) ≤ 2

theorem massSwap (n : Nat) (hn : n=3 ∨ n=4) (F : C → C → C → Prop) :
    sumN 4 (fun a => mass n (F a)) = sumN n (fun b => sumN 4 (fun z => countN 4 (fun a => F a b z))) := by
  unfold mass countN
  rw [sumSwap 4 n (Or.inr rfl) hn]
  congr 1; funext b
  exact sumSwap 4 4 (Or.inr rfl) (Or.inr rfl) _

theorem budgetMass (n : Nat) (hn : n=3 ∨ n=4) (F : C → C → C → Prop) (h : Budget n F) :
    sumN 4 (fun a => mass n (F a)) ≤ 8*n := by
  rw [massSwap n hn]
  have hb : ∀ b, Valid n b → sumN 4 (fun z => countN 4 (fun a => F a b z)) ≤ 8 := by
    intro b hb
    have he := sumMono 4 (Or.inr rfl) _ (fun _ => 2) (fun z _ => h b z hb)
    rw [sumConst 4 (Or.inr rfl)] at he; exact he
  have hc := sumMono n hn _ (fun _ => 8) hb
  rw [sumConst n hn,Nat.mul_comm] at hc; exact hc

theorem budgetSaturation (n : Nat) (hn : n=3 ∨ n=4) (F : C → C → C → Prop) (h : Budget n F)
    (hl : ∀ a, 2*n ≤ mass n (F a)) :
    (∀ a, mass n (F a) = 2*n) ∧ (∀ b z, Valid n b → countN 4 (fun a => F a b z) = 2) := by
  have hupper := budgetMass n hn F h
  have hlower := sumMono 4 (Or.inr rfl) (fun _ => 2*n) (fun a => mass n (F a)) (fun a _ => hl a)
  rw [sumConst 4 (Or.inr rfl)] at hlower
  have hsum : sumN 4 (fun a => mass n (F a)) = 8*n := by omega
  constructor
  · intro a
    have he : sumN 4 (fun _ => 2*n) = sumN 4 (fun a => mass n (F a)) := by rw [sumConst 4 (Or.inr rfl),hsum]; omega
    exact (sumEqPoint 4 (Or.inr rfl) _ _ (fun a _ => hl a) he a a.isLt).symm
  · intro b z hb
    have hsum' := (massSwap n hn F).symm.trans hsum
    have hrow : ∀ b, Valid n b → sumN 4 (fun z => countN 4 (fun a => F a b z)) ≤ 8 := by
      intro b hb
      have he := sumMono 4 (Or.inr rfl) _ (fun _ => 2) (fun z _ => h b z hb)
      rw [sumConst 4 (Or.inr rfl)] at he; exact he
    have he : sumN n (fun b => sumN 4 (fun z => countN 4 (fun a => F a b z))) = sumN n (fun _ => 8) := by
      rw [hsum',sumConst n hn,Nat.mul_comm]
    have he' := sumEqPoint n hn _ _ hrow he b hb
    have he'' : sumN 4 (fun z => countN 4 (fun a => F a b z)) = sumN 4 (fun _ => 2) := by
      rw [he',sumConst 4 (Or.inr rfl)]
    exact sumEqPoint 4 (Or.inr rfl) _ _ (fun z _ => h b z hb) he'' z z.isLt

-- Computable palette profile classification. A triple is the complement
-- of one color, not only the initial three-color palette; this is needed
-- for the four-triple obstruction at a quaternary inward vertex.
def palB (o : Option C) (c : C) : Bool := match o with
  | none => true
  | some x => c != x
abbrev Pal (o : Option C) (c : C) : Prop := palB o c = true

def allowedCount (o : Option C) (u : C → C) (b : C) : Nat :=
  sumN 4 (fun c => if u c ≠ b ∧ Pal o c then 1 else 0)
def occCount (o : Option C) (u : C → C) (b : C) : Nat :=
  sumN 4 (fun c => if u c = b ∧ Pal o c then 1 else 0)
def cg (n : Nat) (o : Option C) (u : C → C) : Nat :=
  sumN n (fun b => if 2 ≤ allowedCount o u b then 1 else 0)
def cs (n : Nat) (o : Option C) (u : C → C) : Nat :=
  sumN n (fun b => if 3 ≤ allowedCount o u b then 1 else 0)

theorem allowedComp (o : Option C) (u : C → C) (b : C) :
    countN 4 (fun c => u c ≠ b ∧ Pal o c) = allowedCount o u b := by
  unfold countN allowedCount; congr 1; funext c; exact bitComp _

theorem goodComp (o : Option C) (u : C → C) (b : C) :
    Good (Pal o) u b ↔ 2 ≤ allowedCount o u b := by
  unfold Good; rw [twoCount,allowedComp]

theorem strongComp (o : Option C) (u : C → C) (b : C) :
    Strong (Pal o) u b ↔ 3 ≤ allowedCount o u b := by
  unfold Strong; rw [threeCount,allowedComp]

theorem cgComp (n : Nat) (o : Option C) (u : C → C) :
    countN n (Good (Pal o) u) = cg n o u := by
  unfold countN cg; congr 1; funext b
  rw [propext (goodComp o u b)]; exact bitComp _

theorem csComp (n : Nat) (o : Option C) (u : C → C) :
    countN n (Strong (Pal o) u) = cs n o u := by
  unfold countN cs; congr 1; funext b
  rw [propext (strongComp o u b)]; exact bitComp _

def mkFun (a b c d : C) (x : C) : C := if x=0 then a else if x=1 then b else if x=2 then c else d

theorem funExpand (u : C → C) : u = mkFun (u 0) (u 1) (u 2) (u 3) := by
  funext x; rcases cCases x with rfl|rfl|rfl|rfl <;> simp [mkFun]

abbrev Ord (g s : Nat) : Prop := (g=3 ∧ s=3) ∨ (g=3 ∧ s=2) ∨ (g=4 ∧ s=1)
abbrev Asym (g s : Nat) : Prop := (g=2 ∧ s=2) ∨ (g=3 ∧ s=1) ∨ (g=3 ∧ s=2)

theorem ordTable : ∀ o a b c d : C, Ord (cg 4 (some o) (mkFun a b c d)) (cs 4 (some o) (mkFun a b c d)) := by decide

theorem asymTable : ∀ a b c d : C, a.val<3 → b.val<3 → c.val<3 → d.val<3 →
    Asym (cg 3 none (mkFun a b c d)) (cs 3 none (mkFun a b c d)) := by decide

theorem ordProfile (o : C) (u : C → C) :
    Ord (countN 4 (Good (Pal (some o)) u)) (countN 4 (Strong (Pal (some o)) u)) := by
  rw [cgComp,csComp]
  rw [funExpand u]
  exact ordTable o (u 0) (u 1) (u 2) (u 3)

theorem asymProfile (u : C → C) (hu : ∀ c, (u c).val<3) :
    Asym (countN 3 (Good (Pal none) u)) (countN 3 (Strong (Pal none) u)) := by
  rw [cgComp,csComp]
  rw [funExpand u]
  exact asymTable (u 0) (u 1) (u 2) (u 3) (hu 0) (hu 1) (hu 2) (hu 3)

theorem lowTable : ∀ o a b c d x : C,
    cg 4 (some o) (mkFun a b c d) = 3 → cs 4 (some o) (mkFun a b c d) = 2 →
    allowedCount (some o) (mkFun a b c d) x < 2 → occCount (some o) (mkFun a b c d) x = 2 := by decide

theorem ordLow (o : C) (u : C → C) (x : C)
    (hg : countN 4 (Good (Pal (some o)) u)=3) (hs : countN 4 (Strong (Pal (some o)) u)=2)
    (hl : ¬Good (Pal (some o)) u x) : occCount (some o) u x = 2 := by
  rw [cgComp] at hg; rw [csComp] at hs; rw [goodComp] at hl
  rw [funExpand u] at hg hs hl ⊢
  exact lowTable o (u 0) (u 1) (u 2) (u 3) x hg hs (by omega)

theorem noUniformLowTable : ∀ a b c d x : C,
    ¬(∀ o : C, occCount (some o) (mkFun a b c d) x = 2) := by decide

theorem noUniformLow (u : C → C) (x : C) : ¬(∀ o : C, occCount (some o) u x = 2) := by
  rw [funExpand u]; exact noUniformLowTable (u 0) (u 1) (u 2) (u 3) x

theorem palTriple : ∀ o : C, Three (Pal (some o)) := by
  intro o; obtain ⟨x,y,z,hxy,hxz,hyz,hxo,hyo,hzo⟩ := threeOther o
  exact ⟨x,y,z,hxy,hxz,hyz,by simpa [Pal,palB] using hxo,by simpa [Pal,palB] using hyo,by simpa [Pal,palB] using hzo⟩

theorem palFull : Three (Pal none) := ⟨0,1,2,by decide,by decide,by decide,rfl,rfl,rfl⟩

theorem tripleCount (o : C) : countN 4 (Pal (some o))=3 := by
  unfold countN; congr 1
  -- The four bit values can be evaluated after deciding the omitted color.
  rcases cCases o with rfl|rfl|rfl|rfl <;> simp [sumN,bit,Pal,palB]

theorem ordArithmetic (g s g' s' : Nat) (h : Ord g s) (h' : Ord g' s') :
    8 ≤ s*g'+(g-s)*max 2 s' ∧
    (s*g'+(g-s)*max 2 s'=8 → g=3 ∧ s=2 ∧ g'=3 ∧ s'=2) := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    rcases h' with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

theorem asymArithmetic (g s g' s' : Nat) (h : Asym g s) (h' : Ord g' s') :
    6 ≤ s*g'+(g-s)*max 2 s' ∧
    (s*g'+(g-s)*max 2 s'=6 → g=2 ∧ s=2 ∧ g'=3) := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    rcases h' with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

theorem asymSharedArithmetic (g s : Nat) (h : Asym g s) :
    6 ≤ s*3+(g-s)*2 ∧ (s*3+(g-s)*2=6 → g=2 ∧ s=2) := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

-- Path-to-profile bridge, covering distinct inward vertices.
theorem longConditions (q : Vertex) (vs : List Vertex) (v : Vertex) (u w : C → C)
    (hpal : ∀ a ∈ (q::vs) ++ [v], Three a.pal) :
    (∀ b z, (Strong q.pal u b ∧ Good v.pal w z) ∨ (Good q.pal u b ∧ Strong v.pal w z) →
      Fails ((q::vs) ++ [v]) u w b z) ∧
    (∀ b, Good q.pal u b → 2 ≤ countN 4 (Fails ((q::vs) ++ [v]) u w b)) := by
  have hleft : ∀ a ∈ q::vs, Three a.pal := fun a ha => hpal a (List.mem_append_left _ ha)
  have hright : ∀ a ∈ vs ++ [v], Three a.pal := by
    intro a ha; exact hpal a (by simpa using List.mem_cons_of_mem q ha)
  constructor
  · intro b z h
    rcases h with ⟨hs,hg⟩|⟨hg,hs⟩
    · apply strongGood q vs v u w b z hright _ hg
      obtain ⟨x,y,d,hxy,hxd,hyd,hx,hy,hd⟩ := hs
      exact ⟨x,y,d,hxy,hxd,hyd,⟨hx.2,hx.1⟩,⟨hy.2,hy.1⟩,⟨hd.2,hd.1⟩⟩
    · apply goodStrong q vs v u w b z hleft hg
      obtain ⟨x,y,d,hxy,hxd,hyd,hx,hy,hd⟩ := hs
      exact ⟨x,y,d,hxy,hxd,hyd,⟨hx.2,hx.1⟩,⟨hy.2,hy.1⟩,⟨hd.2,hd.1⟩⟩
  · intro b hg
    exact rowTwo _ (rowBound (q::vs) v u w b hleft (hpal v (by simp)) hg)

-- If the shared interior is ternary, a strong endpoint allows all three
-- colors; thus the same rectangle and row bound still hold at m=1.
theorem strongAll (P : C → Prop) (u : C → C) (b : C)
    (hp : countN 4 P = 3) (hs : Strong P u b) : ∀ c, P c → u c ≠ b := by
  have hge := (threeCount (fun c => u c ≠ b ∧ P c)).mp hs
  have hle := countMono 4 (Or.inr rfl) (fun c => u c ≠ b ∧ P c) P (fun _ _ h => h.2)
  have he : countN 4 (fun c => u c ≠ b ∧ P c) = countN 4 P := by omega
  intro c hc
  exact ((countEqPoint 4 (Or.inr rfl) (fun c => u c ≠ b ∧ P c) P (fun _ _ h => h.2) he c c.isLt).mpr hc).1

theorem sharedTripleConditions (v : Vertex) (u w : C → C) (hp : countN 4 v.pal=3) :
    (∀ b z, (Strong v.pal u b ∧ Good v.pal w z) ∨ (Good v.pal u b ∧ Strong v.pal w z) → Fails [v] u w b z) ∧
    (∀ b, Good v.pal u b → 2 ≤ countN 4 (Fails [v] u w b)) := by
  constructor
  · intro b z h; apply sharedInterior
    rcases h with ⟨hs,hg⟩|⟨hg,hs⟩
    · obtain ⟨x,y,hxy,hx,hy⟩ := hg
      exact ⟨x,y,hxy,⟨hx.2,strongAll _ _ _ hp hs x hx.2,hx.1⟩,⟨hy.2,strongAll _ _ _ hp hs y hy.2,hy.1⟩⟩
    · obtain ⟨x,y,hxy,hx,hy⟩ := hg
      exact ⟨x,y,hxy,⟨hx.2,hx.1,strongAll _ _ _ hp hs x hx.2⟩,⟨hy.2,hy.1,strongAll _ _ _ hp hs y hy.2⟩⟩
  · intro b hg
    exact rowTwo _ (rowBound [] v u w b (by simp) ((threeCount _).mpr (by omega)) hg)

-- A shared quaternary interior has a better strong-row bound: among
-- three allowed colors, at most one right guess can occur twice.
theorem sharedStrongRow (v : Vertex) (u w : C → C) (b : C) (hs : Strong v.pal u b) :
    3 ≤ countN 4 (Fails [v] u w b) := by
  obtain ⟨x,y,d,hxy,hxd,hyd,hx,hy,hd⟩ := hs
  apply rowThree
  by_cases h1 : w x = w y
  · refine ⟨w x,?_⟩; intro z hz; apply sharedInterior
    exact ⟨x,y,hxy,⟨hx.2,hx.1,Ne.symm hz⟩,⟨hy.2,hy.1,by rw [← h1]; exact Ne.symm hz⟩⟩
  · by_cases h2 : w x = w d
    · refine ⟨w x,?_⟩; intro z hz; apply sharedInterior
      exact ⟨x,d,hxd,⟨hx.2,hx.1,Ne.symm hz⟩,⟨hd.2,hd.1,by rw [← h2]; exact Ne.symm hz⟩⟩
    · by_cases h3 : w y = w d
      · refine ⟨w y,?_⟩; intro z hz; apply sharedInterior
        exact ⟨y,d,hyd,⟨hy.2,hy.1,Ne.symm hz⟩,⟨hd.2,hd.1,by rw [← h3]; exact Ne.symm hz⟩⟩
      · refine ⟨w x,?_⟩; intro z hz; apply sharedInterior
        by_cases hyz : w y = z
        · exact ⟨x,d,hxd,⟨hx.2,hx.1,Ne.symm hz⟩,⟨hd.2,hd.1,by intro h; exact h3 (hyz.trans h.symm)⟩⟩
        · exact ⟨x,y,hxy,⟨hx.2,hx.1,Ne.symm hz⟩,⟨hy.2,hy.1,hyz⟩⟩

-- Exact profile equality, stated in a form that exposes the row sizes.
theorem ordBound (F : C → C → Prop) (o p : C) (u w : C → C)
    (hrect : ∀ b z, (Strong (Pal (some o)) u b ∧ Good (Pal (some p)) w z) ∨
      (Good (Pal (some o)) u b ∧ Strong (Pal (some p)) w z) → F b z)
    (hrow : ∀ b, Good (Pal (some o)) u b → 2 ≤ countN 4 (F b)) :
    8 ≤ mass 4 F ∧ (mass 4 F = 8 →
      countN 4 (Good (Pal (some o)) u)=3 ∧ countN 4 (Strong (Pal (some o)) u)=2 ∧
      countN 4 (Good (Pal (some p)) w)=3 ∧ countN 4 (Strong (Pal (some p)) w)=2 ∧
      ∀ b, countN 4 (F b) = weight (Good (Pal (some o)) u) (Strong (Pal (some o)) u) 3 2 b) := by
  let G := Good (Pal (some o)) u
  let S := Strong (Pal (some o)) u
  let G' := Good (Pal (some p)) w
  let S' := Strong (Pal (some p)) w
  have hS : ∀ b, S b → G b := goodOfStrong _ _
  have hs := countSplit 4 G S hS
  have hm := profileMass 4 (Or.inr rfl) F G S G' S' hS hrect hrow
  have ha := ordArithmetic (countN 4 G) (countN 4 S) (countN 4 G') (countN 4 S') (ordProfile o u) (ordProfile p w)
  have hd : countN 4 G - countN 4 S = countN 4 (Mid G S) := by omega
  rw [hd] at ha
  refine ⟨by omega,?_⟩
  intro he
  obtain ⟨hg,hs',hg',hs''⟩ := ha.2 (by omega)
  refine ⟨hg,hs',hg',hs'',?_⟩
  have hmid : countN 4 (Mid G S)=1 := by omega
  have hw := weightSum 4 G S 3 2
  rw [hs',hmid] at hw
  have hw' : sumN 4 (weight G S 3 2) = mass 4 F := by omega
  intro b
  have hr := profileRows F G S G' S' hS hrect hrow
  rw [hg',hs''] at hr
  exact (sumEqPoint 4 (Or.inr rfl) _ _ (fun x _ => hr x) hw' b b.isLt).symm

theorem asymBound (F : C → C → Prop) (p : C) (u w : C → C)
    (hu : ∀ c, (u c).val<3)
    (hrect : ∀ b z, (Strong (Pal none) u b ∧ Good (Pal (some p)) w z) ∨
      (Good (Pal none) u b ∧ Strong (Pal (some p)) w z) → F b z)
    (hrow : ∀ b, Good (Pal none) u b → 2 ≤ countN 4 (F b)) :
    6 ≤ mass 3 F ∧ (mass 3 F=6 → ∀ b, b.val<3 → countN 4 (F b)=0 ∨ countN 4 (F b)=3) := by
  let G := Good (Pal none) u
  let S := Strong (Pal none) u
  let G' := Good (Pal (some p)) w
  let S' := Strong (Pal (some p)) w
  have hS : ∀ b, S b → G b := goodOfStrong _ _
  have hs := countSplit 3 G S hS
  have hm := profileMass 3 (Or.inl rfl) F G S G' S' hS hrect hrow
  have ha := asymArithmetic (countN 3 G) (countN 3 S) (countN 4 G') (countN 4 S') (asymProfile u hu) (ordProfile p w)
  have hd : countN 3 G-countN 3 S = countN 3 (Mid G S) := by omega
  rw [hd] at ha
  refine ⟨by omega,?_⟩
  intro he b hb
  obtain ⟨hg,hs',hg'⟩ := ha.2 (by omega)
  have hmid : countN 3 (Mid G S)=0 := by omega
  have hw := weightSum 3 G S 3 (max 2 (countN 4 S'))
  rw [hs',hmid] at hw
  have hw' : sumN 3 (weight G S 3 (max 2 (countN 4 S'))) = mass 3 F := by omega
  have hr := profileRows F G S G' S' hS hrect hrow
  rw [hg'] at hr
  have eq := (sumEqPoint 3 (Or.inl rfl) _ _ (fun x _ => hr x) hw' b hb).symm
  have hzero : ¬Mid G S b := by
    intro h
    have hl := countMono 3 (Or.inl rfl) (fun x => x=b) (Mid G S) (fun x _ hx => hx.symm ▸ h)
    have heq : countN 3 (fun x => x=b)=1 := by
      rcases cCases b with rfl|rfl|rfl|rfl
      · simp [countN,sumN,bit]
      · simp [countN,sumN,bit]
      · simp [countN,sumN,bit]
      · exact False.elim ((by decide : ¬Valid 3 (3:C)) hb)
    omega
  classical
  by_cases hsb : S b
  · right; simpa [weight,hsb] using eq
  · have hgb : ¬G b := fun h => hzero ⟨h,hsb⟩
    left; simpa [weight,hsb,hgb] using eq

theorem asymSharedBound (F : C → C → Prop) (u : C → C) (hu : ∀ c, (u c).val<3)
    (hstrong : ∀ b, Strong (Pal none) u b → 3 ≤ countN 4 (F b))
    (hgood : ∀ b, Good (Pal none) u b → 2 ≤ countN 4 (F b)) :
    6 ≤ mass 3 F ∧ (mass 3 F=6 → ∀ b, b.val<3 → countN 4 (F b)=0 ∨ countN 4 (F b)=3) := by
  let G := Good (Pal none) u
  let S := Strong (Pal none) u
  have hS : ∀ b, S b → G b := goodOfStrong _ _
  have hs := countSplit 3 G S hS
  have hw := weightSum 3 G S 3 2
  have hr : ∀ b, weight G S 3 2 b ≤ countN 4 (F b) := by
    classical
    intro b
    by_cases hsb : S b
    · simpa [weight,hsb] using hstrong b hsb
    · by_cases hgb : G b
      · simpa [weight,hsb,hgb] using hgood b hgb
      · simp [weight,hsb,hgb]
  have hm := sumMono 3 (Or.inl rfl) _ _ (fun b _ => hr b)
  rw [hw] at hm
  change countN 3 S * 3 + countN 3 (Mid G S) * 2 ≤ mass 3 F at hm
  have ha := asymSharedArithmetic (countN 3 G) (countN 3 S) (asymProfile u hu)
  have hd : countN 3 G-countN 3 S = countN 3 (Mid G S) := by omega
  rw [hd] at ha
  refine ⟨by omega,?_⟩
  intro he b hb
  obtain ⟨hg,hs'⟩ := ha.2 (by omega)
  have hmid : countN 3 (Mid G S)=0 := by omega
  rw [hs',hmid] at hw
  have hw' : sumN 3 (weight G S 3 2) = mass 3 F := by omega
  have eq := (sumEqPoint 3 (Or.inl rfl) _ _ (fun x _ => hr x) hw' b hb).symm
  have hzero : ¬Mid G S b := by
    intro h
    have hl := countMono 3 (Or.inl rfl) (fun x => x=b) (Mid G S) (fun x _ hx => hx.symm ▸ h)
    have heq : countN 3 (fun x => x=b)=1 := by
      rcases cCases b with rfl|rfl|rfl|rfl
      · simp [countN,sumN,bit]
      · simp [countN,sumN,bit]
      · simp [countN,sumN,bit]
      · exact False.elim ((by decide : ¬Valid 3 (3:C)) hb)
    omega
  classical
  by_cases hsb : S b
  · right; simpa [weight,hsb] using eq
  · have hgb : ¬G b := fun h => hzero ⟨h,hsb⟩
    left; simpa [weight,hsb,hgb] using eq

-- A two-guess rule covering every failure imposes the exact central budget.
theorem budgetOfTwo (n : Nat) (F : C → C → C → Prop) (g h : C → C → C)
    (cover : ∀ a b z, Valid n b → F a b z → a=g b z ∨ a=h b z) : Budget n F := by
  intro b z hb
  apply Nat.le_of_not_gt
  intro ht
  have ht' : 3 ≤ countN 4 (fun a => F a b z) := by omega
  obtain ⟨x,y,d,hxy,hxd,hyd,hx,hy,hd⟩ := (threeCount _).mpr ht'
  rcases cover x b z hb hx with h1|h1 <;>
    rcases cover y b z hb hy with h2|h2 <;>
    rcases cover d b z hb hd with h3|h3 <;> simp_all

theorem asymContradiction (F : C → C → C → Prop) (hb : Budget 3 F)
    (hp : ∀ a, 6 ≤ mass 3 (F a) ∧ (mass 3 (F a)=6 →
      ∀ b, b.val<3 → countN 4 (F a b)=0 ∨ countN 4 (F a b)=3)) : False := by
  obtain ⟨hm,hc⟩ := budgetSaturation 3 (Or.inl rfl) F hb (fun a => (hp a).1)
  have hr (a : C) : countN 4 (F a 0)=0 ∨ countN 4 (F a 0)=3 := (hp a).2 (hm a) 0 (by decide)
  have hsum : sumN 4 (fun a => countN 4 (F a 0)) = 8 := by
    unfold countN
    rw [sumSwap 4 4 (Or.inr rfl) (Or.inr rfl)]
    have he : (fun z => sumN 4 (fun a => bit (F a 0 z))) = (fun _ => 2) := by
      funext z; exact hc 0 z (by decide)
    rw [he,sumConst 4 (Or.inr rfl)]
  simp [sumN] at hsum
  rcases hr 0 with h0|h0 <;> rcases hr 1 with h1|h1 <;>
    rcases hr 2 with h2|h2 <;> rcases hr 3 with h3|h3 <;> omega

end McInnisCounting88
