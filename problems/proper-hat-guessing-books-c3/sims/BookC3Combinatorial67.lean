import Std
import BookC3Arithmetic67

namespace BookC3Set67

universe u v w
variable {α : Type u} {β : Type v} {γ : Type w}

def nub [DecidableEq α] : List α → List α
  | [] => []
  | a :: as => if a ∈ as then nub as else a :: nub as

@[simp] theorem mem_nub [DecidableEq α] (a : α) (as : List α) :
    a ∈ nub as ↔ a ∈ as := by
  induction as with
  | nil => simp [nub]
  | cons b bs ih =>
    by_cases h : b ∈ bs
    · simp [nub,h,ih]; intro e; subst b; exact h
    · simp [nub,h,ih]

theorem nodup_nub [DecidableEq α] (as : List α) : (nub as).Nodup := by
  induction as with
  | nil => simp [nub]
  | cons a as ih =>
    by_cases h : a ∈ as <;> simp [nub,h,ih,List.nodup_cons]

structure S (α : Type u) where
  ls : List α
  nd : ls.Nodup

namespace S

instance : Membership α (S α) := ⟨fun s a => a ∈ s.ls⟩
instance [DecidableEq α] (a : α) (s : S α) : Decidable (a ∈ s) :=
  inferInstanceAs (Decidable (a ∈ s.ls))

def card (s : S α) := s.ls.length

def ofList [DecidableEq α] (ls : List α) : S α := ⟨nub ls, nodup_nub ls⟩

@[simp] theorem mem_ofList [DecidableEq α] {a : α} {ls : List α} :
    a ∈ ofList ls ↔ a ∈ ls := mem_nub a ls

def Sub (s t : S α) : Prop := ∀ ⦃a⦄, a ∈ s → a ∈ t
instance : HasSubset (S α) := ⟨Sub⟩

theorem sub_refl (s : S α) : s ⊆ s := by intro a h; exact h

theorem sub_trans {s t v : S α} (h : s ⊆ t) (h' : t ⊆ v) : s ⊆ v :=
  fun {_} ha => h' (h ha)

theorem card_mono {s t : S α} (h : s ⊆ t) : s.card ≤ t.card :=
  s.nd.length_le_of_subset (fun {_} ha => h ha)

theorem card_congr {s t : S α} (h : ∀ a, a ∈ s ↔ a ∈ t) : s.card = t.card :=
  Nat.le_antisymm (card_mono (by intro a ha; exact (h a).mp ha)) (card_mono (by intro a ha; exact (h a).mpr ha))

def image [DecidableEq β] (f : α → β) (s : S α) : S β := ofList (s.ls.map f)

@[simp] theorem mem_image [DecidableEq β] {f : α → β} {s : S α} {b : β} :
    b ∈ image f s ↔ ∃ a, a ∈ s ∧ f a = b := by
  rw [image,mem_ofList,List.mem_map]; rfl

theorem image_sub [DecidableEq β] {f : α → β} {s t : S α} (h : s ⊆ t) :
    image f s ⊆ image f t := by
  intro a ha; obtain ⟨b,hb,he⟩ := mem_image.mp ha
  exact mem_image.mpr ⟨b,h hb,he⟩

theorem card_ofList_le [DecidableEq α] (ls : List α) : (ofList ls).card ≤ ls.length :=
  (nodup_nub ls).length_le_of_subset (by intro a h; exact (mem_nub _ _).mp h)

theorem card_image_le [DecidableEq β] (f : α → β) (s : S α) :
    (image f s).card ≤ s.card := by
  unfold image card; exact Nat.le_trans (card_ofList_le (s.ls.map f)) (by simp [card])

theorem nodup_map_of_inj {f : α → β} {ls : List α} (h : ls.Nodup)
    (hi : ∀ a ∈ ls, ∀ b ∈ ls, f a = f b → a = b) : (ls.map f).Nodup := by
  rw [List.Nodup,List.pairwise_map]
  exact h.imp_of_mem (fun ha hb hn he => hn (hi _ ha _ hb he))

theorem card_image_eq [DecidableEq β] (f : α → β) (s : S α)
    (hi : ∀ a ∈ s, ∀ b ∈ s, f a = f b → a = b) : (image f s).card = s.card := by
  apply Nat.le_antisymm (card_image_le f s)
  have hd := nodup_map_of_inj s.nd hi
  have h := hd.length_le_of_subset (show s.ls.map f ⊆ nub (s.ls.map f) by intro a h; exact (mem_nub _ _).mpr h)
  simpa [image,ofList,card] using h

def filt (p : α → Bool) (s : S α) : S α :=
  ⟨s.ls.filter p,List.Nodup.sublist List.filter_sublist s.nd⟩

@[simp] theorem mem_filt {p : α → Bool} {s : S α} {a : α} :
    a ∈ filt p s ↔ a ∈ s ∧ p a = true := List.mem_filter

theorem filt_sub (p : α → Bool) (s : S α) : filt p s ⊆ s := by intro a h; exact (mem_filt.mp h).1

theorem card_filt_add (p : α → Bool) (s : S α) :
    (filt p s).card + (filt (fun a => !p a) s).card = s.card := by
  change (s.ls.filter p).length + (s.ls.filter (fun a => !p a)).length = s.ls.length
  induction s.ls with
  | nil => simp
  | cons a as ih =>
    cases h : p a <;> simp [List.filter_cons,h] at * <;> omega

def union [DecidableEq α] (s t : S α) : S α := ofList (s.ls ++ t.ls)

@[simp] theorem mem_union [DecidableEq α] {s t : S α} {a : α} :
    a ∈ union s t ↔ a ∈ s ∨ a ∈ t := by
  rw [union, mem_ofList,List.mem_append]; rfl

def diff [DecidableEq α] (s t : S α) : S α := filt (fun a => decide (a ∉ t)) s
@[simp] theorem mem_diff [DecidableEq α] {s t : S α} {a : α} :
    a ∈ diff s t ↔ a ∈ s ∧ a ∉ t := by simp [diff]

def sing (a : α) : S α := ⟨[a],by simp⟩
@[simp] theorem mem_sing {a b : α} : a ∈ sing b ↔ a = b := by
  change a ∈ [b] ↔ a=b; simp
@[simp] theorem card_sing (a : α) : (sing a).card = 1 := rfl

theorem card_union_le [DecidableEq α] (s t : S α) : (union s t).card ≤ s.card + t.card := by
  exact Nat.le_trans (card_ofList_le (s.ls ++ t.ls)) (by simp [card])

theorem card_union_disj [DecidableEq α] (s t : S α)
    (h : ∀ a, a ∈ s → a ∉ t) : (union s t).card = s.card + t.card := by
  apply Nat.le_antisymm (card_union_le s t)
  have nd : (s.ls ++ t.ls).Nodup := List.nodup_append.mpr ⟨s.nd,t.nd,fun a ha b hb he => h a ha (he ▸ hb)⟩
  have hle := nd.length_le_of_subset (show s.ls ++ t.ls ⊆ nub (s.ls ++ t.ls) by intro a ha; exact (mem_nub _ _).mpr ha)
  simpa [union,ofList,card] using hle

theorem card_diff_add [DecidableEq α] (s t : S α) (h : t ⊆ s) : (diff s t).card + t.card = s.card := by
  have he : (filt (fun a => !decide (a ∉ t)) s).card = t.card := by
    apply card_congr; intro a; simp
    exact fun ha => h ha
  rw [← he]; exact card_filt_add _ _

theorem card_diff_le [DecidableEq α] (s t : S α) : (diff s t).card ≤ s.card := card_mono (filt_sub _ _)

theorem card_sub_lt [DecidableEq α] {s t : S α} (h : s ⊆ t) {a : α} (ha : a ∈ t) (han : a ∉ s) : s.card < t.card := by
  have hs : sing a ⊆ t := by intro b hb; have he := mem_sing.mp hb; subst b; exact ha
  have hd : ∀ b, b ∈ s → b ∉ sing a := by intro b hb he; have he' := mem_sing.mp he; subst b; contradiction
  have hu : union s (sing a) ⊆ t := by intro b hb; exact (mem_union.mp hb).elim (fun h' => h h') (fun h' => hs h')
  have hc := card_mono hu; rw [card_union_disj _ _ hd,card_sing] at hc; omega

theorem card_pos {s : S α} {a : α} (ha : a ∈ s) : 0 < s.card := by
  have h := card_mono (show sing a ⊆ s by intro b hb; have he := mem_sing.mp hb; subst b; exact ha)
  rw [card_sing] at h; omega

theorem exists_of_card_pos {s : S α} (h : 0 < s.card) : ∃ a, a ∈ s := by
  cases he : s.ls with
  | nil => simp [card,he] at h
  | cons a as => exact ⟨a,show a ∈ s.ls by simp [he]⟩

def product (s : S α) (t : S β) : S (α × β) :=
  ⟨s.ls.flatMap (fun a => t.ls.map (fun b => (a,b))), by
    have H : ∀ l : List α, l.Nodup → (l.flatMap (fun a => t.ls.map (fun b => (a,b)))).Nodup := by
      intro l; induction l with
      | nil => simp
      | cons a as ih =>
        intro hd; obtain ⟨hn,hd'⟩ := List.nodup_cons.mp hd
        rw [List.flatMap_cons,List.nodup_append]
        refine ⟨nodup_map_of_inj t.nd (by intro x _ y _ h; exact (Prod.mk.inj h).2),ih hd',?_⟩
        intro p hp q hq he; subst q
        obtain ⟨b,_,rfl⟩ := List.mem_map.mp hp
        obtain ⟨a',ha',hpa⟩ := List.mem_flatMap.mp hq
        obtain ⟨b',_,hpair⟩ := List.mem_map.mp hpa
        exact hn ((Prod.mk.inj hpair).1 ▸ ha')
    exact H s.ls s.nd⟩

@[simp] theorem mem_product {s : S α} {t : S β} {a : α} {b : β} :
    (a,b) ∈ product s t ↔ a ∈ s ∧ b ∈ t := by
  change (a,b) ∈ s.ls.flatMap (fun x => t.ls.map (fun y => (x,y))) ↔ _
  simp only [List.mem_flatMap,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨x,hx,y,hy,rfl,rfl⟩; exact ⟨hx,hy⟩
  · rintro ⟨ha,hb⟩; exact ⟨a,ha,b,hb,rfl,rfl⟩

theorem card_product (s : S α) (t : S β) : (product s t).card = s.card*t.card := by
  change (s.ls.flatMap (fun a => t.ls.map (fun b => (a,b)))).length = s.ls.length*t.ls.length
  induction s.ls with
  | nil => simp
  | cons a as ih => simp [List.flatMap_cons,ih,Nat.add_mul,Nat.add_comm]

end S
end BookC3Set67

namespace BookC3Set67
namespace S
variable {α : Type u} {β : Type v} {γ : Type w}

def fiber [DecidableEq β] (f : α → β) (b : β) (s : S α) : S α :=
  filt (fun a => decide (f a = b)) s

@[simp] theorem mem_fiber [DecidableEq β] {f : α → β} {b : β} {s : S α} {a : α} :
    a ∈ fiber f b s ↔ a ∈ s ∧ f a = b := by simp [fiber]

theorem fiber_sub [DecidableEq β] (f : α → β) (b : β) (s : S α) : fiber f b s ⊆ s := by
  intro a ha; exact (mem_fiber.mp ha).1

theorem sum_map_le (l : List α) (f g : α → Nat) (h : ∀ a ∈ l, f a ≤ g a) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a as ih =>
    simp only [List.map_cons,List.sum_cons]
    have h₁ := h a (by simp)
    have h₂ := ih (fun b hb => h b (by simp [hb]))
    omega

theorem sum_map_const (l : List α) (n : Nat) : (l.map (fun _ => n)).sum = l.length*n := by
  induction l with
  | nil => simp
  | cons a as ih => simp [ih,Nat.add_mul,Nat.add_comm]

theorem sum_map_add (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a as ih => simp [ih]; omega

theorem card_partition [DecidableEq β] (f : α → β) (s : S α) (t : S β)
    (ht : image f s ⊆ t) : s.card = (t.ls.map (fun b => (fiber f b s).card)).sum := by
  let l := t.ls.flatMap (fun b => (fiber f b s).ls)
  have nd : l.Nodup := by
    have H : ∀ u : List β, u.Nodup → (u.flatMap (fun b => (fiber f b s).ls)).Nodup := by
      intro u; induction u with
      | nil => simp
      | cons b bs ih =>
        intro hu; obtain ⟨hb,hd⟩ := List.nodup_cons.mp hu
        rw [List.flatMap_cons,List.nodup_append]
        refine ⟨(fiber f b s).nd,ih hd,?_⟩
        intro x hx y hy he; subst y
        obtain ⟨b',hb',hy'⟩ := List.mem_flatMap.mp hy
        have hx' := (mem_fiber.mp (show x ∈ fiber f b s from hx)).2
        have hy'' := (mem_fiber.mp (show x ∈ fiber f b' s from hy')).2
        exact hb ((hx'.symm.trans hy'').symm ▸ hb')
    exact H t.ls t.nd
  have hm : ∀ a, a ∈ l ↔ a ∈ s := by
    intro a; change a ∈ t.ls.flatMap (fun b => (fiber f b s).ls) ↔ a ∈ s
    rw [List.mem_flatMap]
    constructor
    · rintro ⟨b,_,h⟩; exact (mem_fiber.mp (show a ∈ fiber f b s from h)).1
    · intro ha
      have hb : f a ∈ t := ht (mem_image.mpr ⟨a,ha,rfl⟩)
      exact ⟨f a,hb,show a ∈ fiber f (f a) s from mem_fiber.mpr ⟨ha,rfl⟩⟩
  have he := ((List.perm_ext_iff_of_nodup s.nd nd).mpr (fun a => (hm a).symm)).length_eq
  change s.card = l.length at he
  rw [he]; exact List.length_flatMap

theorem card_fiber_bound [DecidableEq β] (f : α → β) (s : S α) (n : Nat)
    (h : ∀ b ∈ image f s, (fiber f b s).card ≤ n) : s.card ≤ (image f s).card*n := by
  rw [card_partition f s (image f s) (sub_refl _)]
  have h' := sum_map_le (image f s).ls (fun b => (fiber f b s).card) (fun _ => n) h
  rw [sum_map_const] at h'; exact h'

theorem card_image_fiber_eq [DecidableEq β] [DecidableEq γ] (f : α → β) (g : α → γ)
    (s : S α) (b : β) (hi : ∀ a ∈ s, ∀ a' ∈ s, f a = f a' → g a = g a' → a=a') :
    (image g (fiber f b s)).card = (fiber f b s).card := by
  apply card_image_eq
  intro a ha a' ha' h
  obtain ⟨ha,he⟩ := mem_fiber.mp ha
  obtain ⟨ha',he'⟩ := mem_fiber.mp ha'
  exact hi a ha a' ha' (he.trans he'.symm) h

theorem card_remove_one [DecidableEq α] (s : S α) (a : α) (ha : a ∈ s) :
    (diff s (sing a)).card + 1 = s.card := by
  have h : sing a ⊆ s := by intro b hb; have he := mem_sing.mp hb; subst b; exact ha
  simpa using card_diff_add s (sing a) h

theorem card_image_diff_add [DecidableEq β] (f : α → β) (s : S α) (t : S β) :
    (image f (filt (fun a => decide (f a ∉ t)) s)).card +
    (image f (filt (fun a => decide (f a ∈ t)) s)).card = (image f s).card := by
  have h₁ : ∀ b, b ∈ image f (filt (fun a => decide (f a ∉ t)) s) ↔ b ∈ image f s ∧ b ∉ t := by
    intro b; simp only [mem_image,mem_filt,decide_eq_true_eq]
    constructor
    · rintro ⟨a,⟨ha,hn⟩,rfl⟩; exact ⟨⟨a,ha,rfl⟩,hn⟩
    · rintro ⟨⟨a,ha,rfl⟩,hn⟩; exact ⟨a,⟨ha,hn⟩,rfl⟩
  have h₂ : ∀ b, b ∈ image f (filt (fun a => decide (f a ∈ t)) s) ↔ b ∈ image f s ∧ b ∈ t := by
    intro b; simp only [mem_image,mem_filt,decide_eq_true_eq]
    constructor
    · rintro ⟨a,⟨ha,hn⟩,rfl⟩; exact ⟨⟨a,ha,rfl⟩,hn⟩
    · rintro ⟨⟨a,ha,rfl⟩,hn⟩; exact ⟨a,⟨ha,hn⟩,rfl⟩
  have e₁ : (image f (filt (fun a => decide (f a ∉ t)) s)).card =
      (filt (fun b => decide (b ∉ t)) (image f s)).card := card_congr (fun b => (h₁ b).trans (by simp))
  have e₂ : (image f (filt (fun a => decide (f a ∈ t)) s)).card =
      (filt (fun b => !decide (b ∉ t)) (image f s)).card := card_congr (fun b => (h₂ b).trans (by simp))
  rw [e₁,e₂]; exact card_filt_add _ _

end S
end BookC3Set67

namespace BookC3Set67
namespace S
variable {α : Type u} {β : Type v}

theorem card_image_filt_add [DecidableEq β] (f : α → β) (p : α → Bool) (s : S α)
    (hf : ∀ a ∈ s, ∀ b ∈ s, f a = f b → p a = p b) :
    (image f (filt p s)).card + (image f (filt (fun a => !p a) s)).card = (image f s).card := by
  have hd : ∀ b, b ∈ image f (filt p s) → b ∉ image f (filt (fun a => !p a) s) := by
    intro b hb hnb
    obtain ⟨a,ha,he⟩ := mem_image.mp hb
    obtain ⟨a',ha',he'⟩ := mem_image.mp hnb
    obtain ⟨ha,hpa⟩ := mem_filt.mp ha
    obtain ⟨ha',hpa'⟩ := mem_filt.mp ha'
    have heq := hf a ha a' ha' (he.trans he'.symm)
    simp [hpa,← heq] at hpa'
  have he : (union (image f (filt p s)) (image f (filt (fun a => !p a) s))).card = (image f s).card := by
    apply card_congr; intro b
    simp only [mem_union,mem_image,mem_filt]
    constructor
    · intro h; rcases h with ⟨a,⟨ha,_⟩,he⟩ | ⟨a,⟨ha,_⟩,he⟩ <;> exact ⟨a,ha,he⟩
    · rintro ⟨a,ha,rfl⟩
      cases hp : p a
      · right; exact ⟨a,⟨ha,by simp [hp]⟩,rfl⟩
      · left; exact ⟨a,⟨ha,hp⟩,rfl⟩
  rw [card_union_disj _ _ hd] at he; exact he

theorem card_image_partition [DecidableEq β] [DecidableEq γ] (f : α → β) (g : β → γ)
    (s : S α) (t : S γ) (ht : image (g ∘ f) s ⊆ t) :
    (image f s).card = (t.ls.map (fun b => (image f (fiber (g ∘ f) b s)).card)).sum := by
  have hh : image g (image f s) ⊆ t := by
    intro c hc
    obtain ⟨b,hb,rfl⟩ := mem_image.mp hc
    obtain ⟨a,ha,rfl⟩ := mem_image.mp hb
    exact ht (mem_image.mpr ⟨a,ha,rfl⟩)
  rw [card_partition g (image f s) t hh]
  have he : ∀ b, (fiber g b (image f s)).card = (image f (fiber (g ∘ f) b s)).card := by
    intro b; apply card_congr; intro c
    simp only [mem_fiber,mem_image,Function.comp_apply]
    constructor
    · rintro ⟨⟨a,ha,rfl⟩,he⟩; exact ⟨a,⟨ha,he⟩,rfl⟩
    · rintro ⟨a,⟨ha,he⟩,rfl⟩; exact ⟨⟨a,ha,rfl⟩,he⟩
  simp [he]

end S
end BookC3Set67

namespace BookC3Combinatorial67
open BookC3Set67
abbrev Triple := Nat × Nat × Nat
abbrev Pair := Nat × Nat

def x (t : Triple) := t.1
def y (t : Triple) := t.2.1
def z (t : Triple) := t.2.2
def xy (t : Triple) : Pair := (x t,y t)
def xz (t : Triple) : Pair := (x t,z t)
def yz (t : Triple) : Pair := (y t,z t)

def proper (t : Triple) := x t ≠ y t ∧ x t ≠ z t ∧ y t ≠ z t
def Proper (s : S Triple) := ∀ t ∈ s, proper t

def support (s : S Triple) := S.union (S.image x s) (S.union (S.image y s) (S.image z s))
def total (s : S Triple) := (S.image xy s).card+(S.image xz s).card+(S.image yz s).card
def cost (s : S Triple) := s.card + (support s).card
def Bad (s : S Triple) := total s < s.card
def MinBad (s : S Triple) := Bad s ∧ ∀ t : S Triple, t ⊆ s → t.card < s.card → ¬ Bad t

theorem support_sub {s t : S Triple} (h : s ⊆ t) : support s ⊆ support t := by
  intro a ha; simp only [support,S.mem_union] at *
  rcases ha with ha | ha | ha
  · exact Or.inl (S.image_sub h ha)
  · exact Or.inr (Or.inl (S.image_sub h ha))
  · exact Or.inr (Or.inr (S.image_sub h ha))

theorem total_mono {s t : S Triple} (h : s ⊆ t) : total s ≤ total t := by
  have h₁ := S.card_mono (S.image_sub (f:=xy) h)
  have h₂ := S.card_mono (S.image_sub (f:=xz) h)
  have h₃ := S.card_mono (S.image_sub (f:=yz) h)
  unfold total; omega

theorem cost_mono {s t : S Triple} (h : s ⊆ t) : cost s ≤ cost t := by
  have h₁ := S.card_mono h
  have h₂ := S.card_mono (support_sub h)
  unfold cost; omega

theorem exists_minimal (s : S Triple) (hb : Bad s) : ∃ t : S Triple, t ⊆ s ∧ MinBad t := by
  have aux : ∀ n : Nat, ∀ s : S Triple, s.card=n → Bad s → ∃ t : S Triple, t ⊆ s ∧ MinBad t := by
    intro n; induction n using Nat.strongRecOn with
    | ind n ih =>
      intro s hs hb
      by_cases h : MinBad s
      · exact ⟨s,S.sub_refl s,h⟩
      · have he : ∃ t : S Triple, t ⊆ s ∧ t.card < s.card ∧ Bad t := by
          apply Classical.byContradiction; intro hn
          apply h; refine ⟨hb,?_⟩
          intro t ht hlt hbad
          exact hn ⟨t,ht,hlt,hbad⟩
        obtain ⟨t,ht,hlt,htb⟩ := he
        obtain ⟨u,hu,hum⟩ := ih t.card (by omega) t rfl htb
        exact ⟨u,S.sub_trans hu ht,hum⟩
  exact aux s.card s rfl hb

theorem minimal_deficit {s : S Triple} (h : MinBad s) : s.card = total s + 1 := by
  have hb : total s < s.card := h.1
  obtain ⟨t,ht⟩ := S.exists_of_card_pos (show 0<s.card by omega)
  let r := S.diff s (S.sing t)
  have hr : r.card+1=s.card := S.card_remove_one s t ht
  have hsub : r ⊆ s := S.filt_sub _ _
  have hmin := h.2 r hsub (by omega)
  have hmono := total_mono hsub
  unfold Bad at hmin; omega

theorem remove_loses_proj {s : S Triple} (t : Triple) (ht : t∈s) (f : Triple → Pair)
    (hf : ∀ u∈s, f u=f t → u=t) :
    (S.image f (S.diff s (S.sing t))).card < (S.image f s).card := by
  apply S.card_sub_lt (S.image_sub (S.filt_sub _ _)) (a:=f t)
  · exact S.mem_image.mpr ⟨t,ht,rfl⟩
  · intro hn
    obtain ⟨u,hu,he⟩ := S.mem_image.mp hn
    obtain ⟨hu,hne⟩ := S.mem_diff.mp hu
    exact hne (S.mem_sing.mpr (hf u hu he))

theorem xy_two_lifts {s : S Triple} (h : MinBad s) (t : Triple) (ht : t∈s) :
    ∃ u∈s, xy u=xy t ∧ u≠t := by
  apply Classical.byContradiction; intro hn
  have huni : ∀ u∈s, xy u=xy t → u=t := by
    intro u hu he; apply Classical.byContradiction; intro hne; exact hn ⟨u,hu,he,hne⟩
  let r := S.diff s (S.sing t)
  have hr : r.card+1=s.card := S.card_remove_one s t ht
  have hsub : r ⊆ s := S.filt_sub _ _
  have hmin := h.2 r hsub (by omega)
  have hxy := remove_loses_proj t ht xy huni
  have hxz := S.card_mono (S.image_sub (f:=xz) hsub)
  have hyz := S.card_mono (S.image_sub (f:=yz) hsub)
  have hd := minimal_deficit h
  change (S.image xy r).card < (S.image xy s).card at hxy
  unfold Bad total at hmin hd; omega

theorem pair_reconstruct {t u : Triple} (h : xy t = xy u) (hz : z t=z u) : t=u := by
  obtain ⟨a,b,c⟩ := t; obtain ⟨a',b',c'⟩ := u
  simp [xy,x,y,z] at h hz; rcases h with ⟨rfl,rfl⟩; subst c'; rfl

theorem xz_reconstruct {t u : Triple} (h : xz t = xz u) (hy : y t=y u) : t=u := by
  obtain ⟨a,b,c⟩ := t; obtain ⟨a',b',c'⟩ := u
  simp [xz,x,y,z] at h hy; rcases h with ⟨rfl,rfl⟩; subst b'; rfl

theorem yz_reconstruct {t u : Triple} (h : yz t = yz u) (hx : x t=x u) : t=u := by
  obtain ⟨a,b,c⟩ := t; obtain ⟨a',b',c'⟩ := u
  simp [yz,x,y,z] at h hx; rcases h with ⟨rfl,rfl⟩; subst a'; rfl

theorem x_mem_support {s : S Triple} {t : Triple} (ht : t∈s) : x t∈support s := by
  exact S.mem_union.mpr (Or.inl (S.mem_image.mpr ⟨t,ht,rfl⟩))
theorem y_mem_support {s : S Triple} {t : Triple} (ht : t∈s) : y t∈support s := by
  exact S.mem_union.mpr (Or.inr (S.mem_union.mpr (Or.inl (S.mem_image.mpr ⟨t,ht,rfl⟩))))
theorem z_mem_support {s : S Triple} {t : Triple} (ht : t∈s) : z t∈support s := by
  exact S.mem_union.mpr (Or.inr (S.mem_union.mpr (Or.inr (S.mem_image.mpr ⟨t,ht,rfl⟩))))

theorem fiber_cap_coord (s : S Triple) (f : Triple→Pair) (g : Triple→Nat)
    (hi : ∀ a∈s, ∀ b∈s, f a=f b → g a=g b → a=b) :
    s.card ≤ (S.image f s).card*(S.image g s).card := by
  apply S.card_fiber_bound
  intro b _
  rw [← S.card_image_fiber_eq f g s b hi]
  exact S.card_mono (S.image_sub (S.fiber_sub _ _ _))

theorem one_large_axis {s : S Triple} (h : Bad s) :
    4 ≤ (S.image x s).card ∨ 4 ≤ (S.image y s).card ∨ 4 ≤ (S.image z s).card := by
  apply Classical.byContradiction; intro hn
  have h₁ := fiber_cap_coord s xy z (fun _ _ _ _ h h' => pair_reconstruct h h')
  have h₂ := fiber_cap_coord s xz y (fun _ _ _ _ h h' => xz_reconstruct h h')
  have h₃ := fiber_cap_coord s yz x (fun _ _ _ _ h h' => yz_reconstruct h h')
  have hx : (S.image x s).card ≤ 3 := by omega
  have hy : (S.image y s).card ≤ 3 := by omega
  have hz : (S.image z s).card ≤ 3 := by omega
  have h₁' := Nat.le_trans h₁ (Nat.mul_le_mul_left _ hz)
  have h₂' := Nat.le_trans h₂ (Nat.mul_le_mul_left _ hy)
  have h₃' := Nat.le_trans h₃ (Nat.mul_le_mul_left _ hx)
  unfold Bad total at h; omega

theorem pair_cap_support (s : S Triple) (f : Triple→Pair) (g : Triple→Nat)
    (hi : ∀ a∈s, ∀ b∈s, f a=f b → g a=g b → a=b)
    (hp : ∀ a∈s, (f a).1∈support s ∧ (f a).2∈support s ∧ g a∈support s ∧
      (f a).1≠(f a).2 ∧ g a≠(f a).1 ∧ g a≠(f a).2) :
    s.card ≤ (S.image f s).card*((support s).card-2) := by
  apply S.card_fiber_bound
  intro b hb
  obtain ⟨t,ht,rfl⟩ := S.mem_image.mp hb
  rw [← S.card_image_fiber_eq f g s (f t) hi]
  let d := S.union (S.sing (f t).1) (S.sing (f t).2)
  have hd : d.card=2 := by
    unfold d; rw [S.card_union_disj]
    · simp
    · intro a ha hb
      have he := S.mem_sing.mp ha; have he' := S.mem_sing.mp hb
      exact (hp t ht).2.2.2.1 (he.symm.trans he')
  have hdsub : d ⊆ support s := by
    intro a ha; simp only [d,S.mem_union,S.mem_sing] at ha
    rcases ha with rfl | rfl
    · exact (hp t ht).1
    · exact (hp t ht).2.1
  have hsub : S.image g (S.fiber f (f t) s) ⊆ S.diff (support s) d := by
    intro a ha
    obtain ⟨u,hu,rfl⟩ := S.mem_image.mp ha
    obtain ⟨hu,he⟩ := S.mem_fiber.mp hu
    have H := hp u hu
    apply S.mem_diff.mpr; refine ⟨H.2.2.1,?_⟩
    simp only [d,S.mem_union,S.mem_sing,← he]
    exact fun h => h.elim H.2.2.2.2.1 H.2.2.2.2.2
  have hc := S.card_mono hsub
  have he := S.card_diff_add (support s) d hdsub
  omega

theorem support_six {s : S Triple} (hb : Bad s) (hp : Proper s) : 6 ≤ (support s).card := by
  apply Classical.byContradiction; intro hn
  have hs : (support s).card-2≤3 := by omega
  have h₁ := pair_cap_support s xy z (fun _ _ _ _ h h' => pair_reconstruct h h') (by
    intro t ht; exact ⟨x_mem_support ht,y_mem_support ht,z_mem_support ht,(hp t ht).1,(hp t ht).2.1.symm,(hp t ht).2.2.symm⟩)
  have h₂ := pair_cap_support s xz y (fun _ _ _ _ h h' => xz_reconstruct h h') (by
    intro t ht; exact ⟨x_mem_support ht,z_mem_support ht,y_mem_support ht,(hp t ht).2.1,(hp t ht).1.symm,(hp t ht).2.2⟩)
  have h₃ := pair_cap_support s yz x (fun _ _ _ _ h h' => yz_reconstruct h h') (by
    intro t ht; exact ⟨y_mem_support ht,z_mem_support ht,x_mem_support ht,(hp t ht).2.2,(hp t ht).1,(hp t ht).2.1⟩)
  have h₁' := Nat.le_trans h₁ (Nat.mul_le_mul_left _ hs)
  have h₂' := Nat.le_trans h₂ (Nat.mul_le_mul_left _ hs)
  have h₃' := Nat.le_trans h₃ (Nat.mul_le_mul_left _ hs)
  unfold Bad total at hb; omega

end BookC3Combinatorial67

namespace BookC3Combinatorial67
open BookC3Set67
open BookC3Arithmetic67

def slice (s : S Triple) (d : Nat) := S.fiber z d s
def row (s : S Triple) (d : Nat) := S.image x (slice s d)
def col (s : S Triple) (d : Nat) := S.image y (slice s d)
def cells (s : S Triple) (d : Nat) := S.image xy (slice s d)
def e (s : S Triple) (d : Nat) := (slice s d).card
def rc (s : S Triple) (d : Nat) := (row s d).card + (col s d).card
def M (s : S Triple) := (S.image xy s).card
def axes (s : S Triple) := S.image z s

theorem cells_card (s : S Triple) (d : Nat) : (cells s d).card=e s d := by
  exact S.card_image_fiber_eq z xy s d (fun _ _ _ _ h h' => pair_reconstruct h' h)

theorem cells_sub_product (s : S Triple) (d : Nat) : cells s d ⊆ S.product (row s d) (col s d) := by
  intro p hp
  obtain ⟨t,ht,rfl⟩ := S.mem_image.mp hp
  exact S.mem_product.mpr ⟨S.mem_image.mpr ⟨t,ht,rfl⟩,S.mem_image.mpr ⟨t,ht,rfl⟩⟩

theorem e_cap (s : S Triple) (d : Nat) : e s d ≤ (row s d).card*(col s d).card := by
  have h := S.card_mono (cells_sub_product s d)
  rw [cells_card,S.card_product] at h; exact h

theorem e_le_M (s : S Triple) (d : Nat) : e s d ≤ M s := by
  rw [← cells_card]; exact S.card_mono (S.image_sub (S.fiber_sub _ _ _))

theorem row_xz_card (s : S Triple) (d : Nat) : (S.image xz (slice s d)).card=(row s d).card := by
  have h : (S.image xz (slice s d)).card=(S.image (fun a => (a,d)) (row s d)).card := by
    apply S.card_congr; intro p
    simp only [S.mem_image,row,slice,S.mem_fiber]
    constructor
    · rintro ⟨t,⟨ht,he⟩,rfl⟩; exact ⟨x t,⟨t,⟨ht,he⟩,rfl⟩,by simp [xz,he]⟩
    · rintro ⟨a,⟨t,⟨ht,he⟩,rfl⟩,rfl⟩; exact ⟨t,⟨ht,he⟩,by simp [xz,he]⟩
  rw [h]; exact S.card_image_eq _ _ (by intro a _ b _ he; exact (Prod.mk.inj he).1)

theorem col_yz_card (s : S Triple) (d : Nat) : (S.image yz (slice s d)).card=(col s d).card := by
  have h : (S.image yz (slice s d)).card=(S.image (fun a => (a,d)) (col s d)).card := by
    apply S.card_congr; intro p
    simp only [S.mem_image,col,slice,S.mem_fiber]
    constructor
    · rintro ⟨t,⟨ht,he⟩,rfl⟩; exact ⟨y t,⟨t,⟨ht,he⟩,rfl⟩,by simp [yz,he]⟩
    · rintro ⟨a,⟨t,⟨ht,he⟩,rfl⟩,rfl⟩; exact ⟨t,⟨ht,he⟩,by simp [yz,he]⟩
  rw [h]; exact S.card_image_eq _ _ (by intro a _ b _ he; exact (Prod.mk.inj he).1)

theorem sum_e (s : S Triple) : ((axes s).ls.map (e s)).sum = s.card := by
  symm; exact S.card_partition z s (axes s) (S.sub_refl _)

theorem sum_rc (s : S Triple) : ((axes s).ls.map (rc s)).sum = (S.image xz s).card+(S.image yz s).card := by
  have hx := S.card_image_partition xz Prod.snd s (axes s) (S.sub_refl _)
  have hy := S.card_image_partition yz Prod.snd s (axes s) (S.sub_refl _)
  change (S.image xz s).card=((axes s).ls.map (fun d => (S.image xz (slice s d)).card)).sum at hx
  change (S.image yz s).card=((axes s).ls.map (fun d => (S.image yz (slice s d)).card)).sum at hy
  rw [hx,hy]; simp only [row_xz_card,col_yz_card]
  exact S.sum_map_add _ _ _

theorem min_eq_M_sum (s : S Triple) (h : MinBad s) :
    s.card=M s+((axes s).ls.map (rc s)).sum+1 := by
  have he := minimal_deficit h
  rw [sum_rc]; unfold M total at *; omega

theorem slice_deficiency {s : S Triple} (h : MinBad s) {d : Nat} (hd : d∈axes s) : rc s d+1 ≤ e s d := by
  let rest := S.filt (fun t => !decide (z t=d)) s
  have hsub : rest ⊆ s := S.filt_sub _ _
  have he := S.card_filt_add (fun t => decide (z t=d)) s
  change e s d+rest.card=s.card at he
  have hpos : 0<e s d := by
    obtain ⟨t,ht,htz⟩ := S.mem_image.mp hd
    exact S.card_pos (show t∈slice s d from S.mem_fiber.mpr ⟨ht,htz⟩)
  have hmin := h.2 rest hsub (by omega)
  have hm : (S.image xy rest).card=M s := by
    apply S.card_congr; intro p
    constructor
    · exact fun hp => S.image_sub hsub hp
    · intro hp
      obtain ⟨t,ht,rfl⟩ := S.mem_image.mp hp
      by_cases htd : z t=d
      · obtain ⟨u,hu,hxy,hne⟩ := xy_two_lifts h t ht
        have huz : z u≠d := by
          intro huz; exact hne (pair_reconstruct hxy (huz.trans htd.symm))
        exact S.mem_image.mpr ⟨u,S.mem_filt.mpr ⟨hu,by simp [huz]⟩,hxy⟩
      · exact S.mem_image.mpr ⟨t,S.mem_filt.mpr ⟨ht,by simp [htd]⟩,rfl⟩
  have hx := S.card_image_filt_add xz (fun t => decide (z t=d)) s (by
    intro a _ b _ h; have hz := congrArg Prod.snd h; change z a=z b at hz; rw [hz])
  have hy := S.card_image_filt_add yz (fun t => decide (z t=d)) s (by
    intro a _ b _ h; have hz := congrArg Prod.snd h; change z a=z b at hz; rw [hz])
  change (S.image xz (slice s d)).card+(S.image xz rest).card=(S.image xz s).card at hx
  change (S.image yz (slice s d)).card+(S.image yz rest).card=(S.image yz s).card at hy
  rw [row_xz_card] at hx; rw [col_yz_card] at hy
  have hdef := minimal_deficit h
  unfold Bad total at hmin hdef
  unfold M at hm
  unfold rc; omega

theorem e_six {s : S Triple} (h : MinBad s) {d : Nat} (hd : d∈axes s) : 6≤e s d :=
  slice_at_least_six _ _ _ (slice_deficiency h hd) (e_cap s d)

theorem rc_five (s : S Triple) (d : Nat) (he : 6≤e s d) : 5≤rc s d := by
  have H := e_cap s d
  unfold rc
  apply Classical.byContradiction; intro hn
  have hr : (row s d).card<5 := by omega
  have hc : (col s d).card<5 := by omega
  have small : ∀ r c : Fin 5, r.val+c.val<5 → r.val*c.val<6 := by decide
  have hh := small ⟨_,hr⟩ ⟨_,hc⟩ (show (row s d).card+(col s d).card<5 by omega)
  change (row s d).card*(col s d).card<6 at hh
  omega

theorem axes_bound {s : S Triple} (h : MinBad s) (hs : s.card≤36) : (axes s).card≤5 := by
  have he := sum_e s
  have hle := S.sum_map_le (axes s).ls (fun _ => 6) (e s) (fun d hd => e_six h hd)
  rw [S.sum_map_const,he] at hle
  change (axes s).card*6≤s.card at hle
  have haxes : (axes s).card≤6 := by omega
  apply Classical.byContradiction; intro hn
  have ha : (axes s).card=6 := by omega
  have hrc := S.sum_map_le (axes s).ls (fun _ => 5) (rc s) (fun d hd => rc_five _ _ (e_six h hd))
  rw [S.sum_map_const] at hrc
  change (axes s).card*5≤((axes s).ls.map (rc s)).sum at hrc
  obtain ⟨d,hd⟩ := S.exists_of_card_pos (show 0<(axes s).card by omega)
  have hm := Nat.le_trans (e_six h hd) (e_le_M s d)
  have hdef := min_eq_M_sum s h
  omega

end BookC3Combinatorial67

namespace BookC3Combinatorial67
open BookC3Set67 BookC3Arithmetic67

theorem list4 {α : Type} (l : List α) (h : l.length=4) : ∃ a b c d, l=[a,b,c,d] := by
  rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d,l⟩⟩⟩⟩ <;> simp at h
  exact ⟨a,b,c,d,by rw [h]⟩

theorem list5 {α : Type} (l : List α) (h : l.length=5) : ∃ a b c d f, l=[a,b,c,d,f] := by
  rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨f,l⟩⟩⟩⟩⟩ <;> simp at h
  exact ⟨a,b,c,d,f,by rw [h]⟩

theorem max_fold_le (l : List Nat) (b m : Nat) (hb : b≤m) (h : ∀ a∈l, a≤m) : l.foldl max b≤m := by
  induction l generalizing b with
  | nil => exact hb
  | cons a as ih =>
    rw [List.foldl_cons]; exact ih _ (Nat.max_le.mpr ⟨hb,h a (by simp)⟩) (fun u hu => h u (by simp [hu]))

theorem max_fold_ge (l : List Nat) (b : Nat) : b≤l.foldl max b := by
  induction l generalizing b with
  | nil => simp
  | cons a as ih => exact Nat.le_trans (Nat.le_max_left b a) (ih _)

theorem max_fold_ge_mem (l : List Nat) (b a : Nat) (ha : a∈l) : a≤l.foldl max b := by
  induction l generalizing b with
  | nil => simp at ha
  | cons c cs ih =>
    rw [List.foldl_cons]
    rcases List.mem_cons.mp ha with rfl | ha
    · exact Nat.le_trans (Nat.le_max_right _ _) (max_fold_ge _ _)
    · exact ih _ ha

theorem sum_ge_member (l : List Nat) (a b : Nat) (ha : a∈l) (h : ∀ u∈l, b≤u) :
    a+b*(l.length-1)≤l.sum := by
  induction l with
  | nil => simp at ha
  | cons c cs ih =>
    have hc := h c (by simp)
    have hs := S.sum_map_le cs (fun _ => b) id (fun u hu => h u (by simp [hu]))
    rw [S.sum_map_const] at hs; simp at hs
    rcases List.mem_cons.mp ha with rfl | ha
    · simp [Nat.mul_comm] at *; omega
    · have h' := ih ha (fun u hu => h u (by simp [hu]))
      have hn : 0<cs.length := List.length_pos_iff.mpr (by intro hn; simp [hn] at ha)
      have he : b*cs.length = b*(cs.length-1)+b := by
        rw [← Nat.mul_succ]; congr 1; omega
      simp; omega

theorem four_list (l : List Nat) (hl : l.length=4) (h6 : ∀ a∈l, 6≤a) (hf : feasible l) : classified4 l := by
  obtain ⟨a,b,c,d,rfl⟩ := list4 l hl
  have hsum : a+b+c+d≤36 := by have := hf.1; simp at this; omega
  have h6a := h6 a (by simp); have h6b := h6 b (by simp)
  have h6c := h6 c (by simp); have h6d := h6 d (by simp)
  let A : Fin 13 := ⟨a-6,by omega⟩
  let B : Fin 13 := ⟨b-6,by omega⟩
  let C : Fin 13 := ⟨c-6,by omega⟩
  let D : Fin 13 := ⟨d-6,by omega⟩
  have he : sizes4 A.val B.val C.val D.val = [a,b,c,d] := by simp [sizes4,A,B,C,D]; omega
  exact he ▸ four_table A B C D (he.symm ▸ hf)

theorem five_list (l : List Nat) (hl : l.length=5) (h6 : ∀ a∈l, 6≤a) : ¬feasible l := by
  intro hf
  obtain ⟨a,b,c,d,f,rfl⟩ := list5 l hl
  have hsum : a+b+c+d+f≤36 := by have := hf.1; simp at this; omega
  have h6a := h6 a (by simp); have h6b := h6 b (by simp)
  have h6c := h6 c (by simp); have h6d := h6 d (by simp); have h6f := h6 f (by simp)
  let A : Fin 7 := ⟨a-6,by omega⟩
  let B : Fin 7 := ⟨b-6,by omega⟩
  let C : Fin 7 := ⟨c-6,by omega⟩
  let D : Fin 7 := ⟨d-6,by omega⟩
  let F : Fin 7 := ⟨f-6,by omega⟩
  have he : sizes5 A.val B.val C.val D.val F.val = [a,b,c,d,f] := by simp [sizes5,A,B,C,D,F]; omega
  exact five_table A B C D F (he.symm ▸ hf)

def sizes (s : S Triple) := (axes s).ls.map (e s)

theorem sizes_six {s : S Triple} (h : MinBad s) : ∀ a∈sizes s, 6≤a := by
  intro a ha; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp ha; exact e_six h hd

theorem lowerRC_bound {s : S Triple} (h : MinBad s) (hcard : s.card≤36) (ha : 4≤(axes s).card) {d : Nat} (hd : d∈axes s) :
    lowerRC (e s d) ≤ rc s d := by
  have he := sum_ge_member (sizes s) (e s d) 6 (List.mem_map.mpr ⟨d,hd,rfl⟩) (sizes_six h)
  have hlen : (sizes s).length=(axes s).card := by simp [sizes,S.card]
  have hsum : (sizes s).sum=s.card := sum_e s
  rw [hlen,hsum] at he
  exact lowerRC_le _ _ _ (e_six h hd) (by omega) (e_cap s d)

theorem sizes_feasible {s : S Triple} (h : MinBad s) (hcard : s.card≤36) (ha : 4≤(axes s).card) : feasible (sizes s) := by
  have hsum : (sizes s).sum=s.card := sum_e s
  have hm : maxE (sizes s)≤M s := max_fold_le _ _ _ (Nat.zero_le _) (by
    intro a ha'; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp ha'; exact e_le_M s d)
  have hl := S.sum_map_le (axes s).ls (fun d => lowerRC (e s d)) (rc s) (fun d hd => lowerRC_bound h hcard ha hd)
  have he : lowerSum (sizes s) = ((axes s).ls.map (fun d => lowerRC (e s d))).sum := by simp [lowerSum,sizes,List.map_map,Function.comp_def]
  rw [← he] at hl
  have hdef := min_eq_M_sum s h
  unfold feasible; omega

theorem size_classification {s : S Triple} (h : MinBad s) (hcard : s.card≤36) (ha : 4≤(axes s).card) :
    (axes s).card=4 ∧ classified4 (sizes s) := by
  have hf := sizes_feasible h hcard ha
  have hl : (sizes s).length=(axes s).card := by simp [sizes,S.card]
  have hn := axes_bound h hcard
  by_cases he : (axes s).card=4
  · exact ⟨he,four_list _ (by omega) (sizes_six h) hf⟩
  · exact False.elim (five_list _ (by omega) (sizes_six h) hf)

def full (s : S Triple) (d : Nat) : Prop := e s d=9 ∧ rc s d≤6
instance (s : S Triple) (d : Nat) : Decidable (full s d) := by unfold full; infer_instance

def fulls (s : S Triple) : S Nat := S.filt (fun d => decide (full s d)) (axes s)

theorem sum_if (l : List α) (p : α → Bool) :
    (l.map (fun a => if p a then 1 else 0)).sum=(l.filter p).length := by
  induction l with
  | nil => simp
  | cons a as ih => cases h : p a <;> simp [h,ih,Nat.add_comm]

theorem fullcount_ineq {s : S Triple} (h : MinBad s) (hcard : s.card≤36) (ha : 4≤(axes s).card) :
    lowerSum (sizes s) + nines (sizes s) ≤ ((axes s).ls.map (rc s)).sum+(fulls s).card := by
  have H := S.sum_map_le (axes s).ls (fun d => lowerRC (e s d)+(if e s d=9 then 1 else 0))
      (fun d => rc s d + (if full s d then 1 else 0)) (by
    intro d hd
    have hl := lowerRC_bound h hcard ha hd
    by_cases hn : e s d=9
    · rw [hn] at hl; change 6≤rc s d at hl
      by_cases hf : full s d
      · simp [hn,hf,lowerRC]; omega
      · have hr : 6<rc s d := by unfold full at hf; omega
        simp [hn,hf,lowerRC]; omega
    · simp [hn]; omega)
  rw [S.sum_map_add,S.sum_map_add] at H
  have hL : lowerSum (sizes s)=((axes s).ls.map (fun d => lowerRC (e s d))).sum := by simp [lowerSum,sizes,List.map_map,Function.comp_def]
  have hN : nines (sizes s)=((axes s).ls.map (fun d => if e s d=9 then 1 else 0)).sum := by
    rw [nines,List.count_eq_length_filter,sizes,List.filter_map,List.length_map]
    have hh := sum_if (axes s).ls (fun d => e s d == 9)
    simpa [Function.comp_def] using hh.symm
  have hF : (fulls s).card=((axes s).ls.map (fun d => if full s d then 1 else 0)).sum := by
    symm; simpa [fulls,S.filt,S.card] using sum_if (axes s).ls (fun d => decide (full s d))
  rw [← hL,← hN,← hF] at H; exact H

theorem maxE_le_M (s : S Triple) : maxE (sizes s)≤M s := max_fold_le _ _ _ (Nat.zero_le _) (by
    intro a ha; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp ha; exact e_le_M s d)

theorem e_le_max (s : S Triple) (d : Nat) (hd : d∈axes s) : e s d≤maxE (sizes s) :=
    max_fold_ge_mem _ _ _ (List.mem_map.mpr ⟨d,hd,rfl⟩)

theorem case_bounds {s : S Triple} (h : MinBad s) (hcard : s.card≤36) (ha : 4≤(axes s).card) :
    (s.card=33 ∧ 3≤(fulls s).card ∧ M s=9) ∨
    (s.card=34 ∧ 2≤(fulls s).card ∧ M s=9 ∧ ∀ d∈axes s, 7≤e s d) ∨
    (s.card=35 ∧ 2≤(fulls s).card ∧ M s≤10) ∨
    (s.card=36 ∧ 1≤(fulls s).card) := by
  obtain ⟨haxes,hclass⟩ := size_classification h hcard ha
  have he : (sizes s).sum=s.card := sum_e s
  have hsum := min_eq_M_sum s h
  have hm := maxE_le_M s
  have hf := fullcount_ineq h hcard ha
  have hl := S.sum_map_le (axes s).ls (fun d => lowerRC (e s d)) (rc s) (fun d hd => lowerRC_bound h hcard ha hd)
  have hL : lowerSum (sizes s)=((axes s).ls.map (fun d => lowerRC (e s d))).sum := by simp [lowerSum,sizes,List.map_map,Function.comp_def]
  rw [← hL] at hl
  unfold classified4 at hclass
  rcases hclass with H | H | H | H | H
  · left; omega
  · right; left
    refine ⟨by omega,by omega,by omega,?_⟩
    intro d hd
    have hu := sum_ge_member (sizes s) (e s d) 6 (List.mem_map.mpr ⟨d,hd,rfl⟩) (sizes_six h)
    -- If one slice has size six, the other three each have at most nine.
    obtain ⟨a,b,c,f,hl⟩ := list4 (sizes s) (by simp [sizes,S.card] at *; exact haxes)
    have Hsum := he; rw [hl] at Hsum; simp at Hsum
    have Hmax := H.2.2.2
    have Hma : ∀ u∈sizes s, u≤9 := by intro u hu; have hh := max_fold_ge_mem (sizes s) 0 u hu; unfold maxE at Hmax; omega
    have hda : e s d ∈ sizes s := List.mem_map.mpr ⟨d,hd,rfl⟩
    have h_a := Hma a (by simp [hl]); have h_b := Hma b (by simp [hl])
    have h_c := Hma c (by simp [hl]); have h_f := Hma f (by simp [hl])
    rw [hl] at hda; simp at hda; omega
  · right; right; left; omega
  · right; right; right; omega
  · right; right; right; omega

end BookC3Combinatorial67

namespace BookC3Set67
namespace S
variable {α : Type u}
theorem mem_of_sub_card_eq [DecidableEq α] {s t : S α} (h : s ⊆ t) (he : s.card=t.card) : ∀ a, a∈s ↔ a∈t := by
  intro a; constructor
  · exact fun ha => h ha
  · intro ht; by_cases hs : a∈s
    · exact hs
    · have hlt := card_sub_lt h ht hs; omega

theorem sum_map_filt_add (p : α → Bool) (f : α → Nat) (s : S α) :
    ((filt p s).ls.map f).sum+((filt (fun a => !p a) s).ls.map f).sum = (s.ls.map f).sum := by
  change ((s.ls.filter p).map f).sum+((s.ls.filter (fun a => !p a)).map f).sum=(s.ls.map f).sum
  induction s.ls with
  | nil => simp
  | cons a as ih => cases h : p a <;> simp [h,ih] <;> omega

theorem sum_map_congr (l : List α) (f g : α → Nat) (h : ∀ a∈l, f a=g a) : (l.map f).sum=(l.map g).sum := by
  rw [List.map_inj_left.mpr h]
end S
end BookC3Set67

namespace BookC3Combinatorial67
open BookC3Set67 BookC3Arithmetic67

theorem full_shape {s : S Triple} {d : Nat} (h : full s d) :
    (row s d).card=3 ∧ (col s d).card=3 := by
  exact full_nine _ _ h.2 (h.1 ▸ e_cap s d)

theorem full_mem_iff {s : S Triple} {d : Nat} (h : full s d) (a b : Nat) :
    (a,b)∈cells s d ↔ a∈row s d ∧ b∈col s d := by
  have hshape := full_shape h
  have he : (cells s d).card=(S.product (row s d) (col s d)).card := by
    rw [cells_card,h.1,S.card_product,hshape.1,hshape.2]
  exact (S.mem_of_sub_card_eq (cells_sub_product s d) he (a,b)).trans S.mem_product

theorem row_mem_support {s : S Triple} {d a : Nat} (h : a∈row s d) : a∈support s := by
  obtain ⟨t,ht,rfl⟩ := S.mem_image.mp h
  exact x_mem_support (S.fiber_sub _ _ _ ht)

theorem col_mem_support {s : S Triple} {d a : Nat} (h : a∈col s d) : a∈support s := by
  obtain ⟨t,ht,rfl⟩ := S.mem_image.mp h
  exact y_mem_support (S.fiber_sub _ _ _ ht)

theorem axis_mem_support {s : S Triple} {d : Nat} (h : d∈axes s) : d∈support s := by
  obtain ⟨t,ht,rfl⟩ := S.mem_image.mp h; exact z_mem_support ht

theorem axis_avoids_row {s : S Triple} (hp : Proper s) (d : Nat) : d∉row s d := by
  intro hd; obtain ⟨t,ht,hx⟩ := S.mem_image.mp hd
  obtain ⟨ht,hz⟩ := S.mem_fiber.mp ht
  exact (hp t ht).2.1 (hx.trans hz.symm)

theorem axis_avoids_col {s : S Triple} (hp : Proper s) (d : Nat) : d∉col s d := by
  intro hd; obtain ⟨t,ht,hy⟩ := S.mem_image.mp hd
  obtain ⟨ht,hz⟩ := S.mem_fiber.mp ht
  exact (hp t ht).2.2 (hy.trans hz.symm)

theorem full_row_disj_col {s : S Triple} {d : Nat} (hp : Proper s) (hf : full s d) :
    ∀ a, a∈row s d → a∉col s d := by
  intro a ha hb
  have h := (full_mem_iff hf a a).mpr ⟨ha,hb⟩
  obtain ⟨t,ht,he⟩ := S.mem_image.mp h
  have hxy : x t=y t := by simp [xy] at he; omega
  exact (hp t (S.fiber_sub _ _ _ ht)).1 hxy

theorem cells_sub_xy (s : S Triple) (d : Nat) : cells s d ⊆ S.image xy s := S.image_sub (S.fiber_sub _ _ _)

theorem full_same_row {s : S Triple} {d f : Nat} (hd : full s d) (hf : full s f) (hm : M s≤11) :
    row s d ⊆ row s f := by
  intro a ha; apply Classical.byContradiction; intro hn
  let line := S.image (fun b => (a,b)) (col s d)
  have hl : line.card=3 := by
    unfold line; rw [S.card_image_eq _ _ (by intro b _ c _ he; exact (Prod.mk.inj he).2)]
    exact (full_shape hd).2
  have hdsub : line ⊆ cells s d := by
    intro p hp; obtain ⟨b,hb,rfl⟩ := S.mem_image.mp hp
    exact (full_mem_iff hd a b).mpr ⟨ha,hb⟩
  have hdis : ∀ p, p∈line → p∉cells s f := by
    intro p hp hpf
    obtain ⟨b,hb,rfl⟩ := S.mem_image.mp hp
    exact hn ((full_mem_iff hf a b).mp hpf).1
  have hsub : S.union line (cells s f) ⊆ S.image xy s := by
    intro p hp; rcases S.mem_union.mp hp with hp | hp
    · exact cells_sub_xy s d (hdsub hp)
    · exact cells_sub_xy s f hp
  have h := S.card_mono hsub
  rw [S.card_union_disj _ _ hdis,hl,cells_card,hf.1] at h
  unfold M at hm; omega

theorem full_same_col {s : S Triple} {d f : Nat} (hd : full s d) (hf : full s f) (hm : M s≤11) :
    col s d ⊆ col s f := by
  intro b hb; apply Classical.byContradiction; intro hn
  let line := S.image (fun a => (a,b)) (row s d)
  have hl : line.card=3 := by
    unfold line; rw [S.card_image_eq _ _ (by intro a _ c _ he; exact (Prod.mk.inj he).1)]
    exact (full_shape hd).1
  have hdsub : line ⊆ cells s d := by
    intro p hp; obtain ⟨a,ha,rfl⟩ := S.mem_image.mp hp
    exact (full_mem_iff hd a b).mpr ⟨ha,hb⟩
  have hdis : ∀ p, p∈line → p∉cells s f := by
    intro p hp hpf
    obtain ⟨a,ha,rfl⟩ := S.mem_image.mp hp
    exact hn ((full_mem_iff hf a b).mp hpf).2
  have hsub : S.union line (cells s f) ⊆ S.image xy s := by
    intro p hp; rcases S.mem_union.mp hp with hp | hp
    · exact cells_sub_xy s d (hdsub hp)
    · exact cells_sub_xy s f hp
  have h := S.card_mono hsub
  rw [S.card_union_disj _ _ hdis,hl,cells_card,hf.1] at h
  unfold M at hm; omega

theorem fulls_mem {s : S Triple} {d : Nat} : d∈fulls s ↔ d∈axes s ∧ full s d := by simp [fulls]

theorem support_full_count {s : S Triple} (hp : Proper s) (hm : M s≤11) (hf : 0<(fulls s).card) :
    6+(fulls s).card ≤ (support s).card := by
  obtain ⟨d,hd⟩ := S.exists_of_card_pos hf
  have hfd := (fulls_mem.mp hd).2
  let rcset := S.union (row s d) (col s d)
  have hrc : rcset.card=6 := by
    unfold rcset; rw [S.card_union_disj _ _ (full_row_disj_col hp hfd),(full_shape hfd).1,(full_shape hfd).2]
  have hdis : ∀ a, a∈rcset → a∉fulls s := by
    intro a ha haf
    have hfa := (fulls_mem.mp haf).2
    rcases S.mem_union.mp ha with hr | hc
    · exact axis_avoids_row hp a (full_same_row hfd hfa hm hr)
    · exact axis_avoids_col hp a (full_same_col hfd hfa hm hc)
  have hsub : S.union rcset (fulls s) ⊆ support s := by
    intro a ha; rcases S.mem_union.mp ha with hr | hf
    · exact (S.mem_union.mp hr).elim row_mem_support col_mem_support
    · exact axis_mem_support (fulls_mem.mp hf).1
  have h := S.card_mono hsub
  rw [S.card_union_disj _ _ hdis,hrc] at h; exact h

theorem support_one_full {s : S Triple} (hp : Proper s) (hf : 0<(fulls s).card) :
    7≤(support s).card := by
  obtain ⟨d,hd⟩ := S.exists_of_card_pos hf
  have hfd := (fulls_mem.mp hd).2
  let rcset := S.union (row s d) (col s d)
  have hrc : rcset.card=6 := by
    unfold rcset; rw [S.card_union_disj _ _ (full_row_disj_col hp hfd),(full_shape hfd).1,(full_shape hfd).2]
  have hdis : ∀ a, a∈rcset → a∉S.sing d := by
    intro a ha h; have he := S.mem_sing.mp h; subst a
    exact (S.mem_union.mp ha).elim (axis_avoids_row hp d) (axis_avoids_col hp d)
  have hsub : S.union rcset (S.sing d) ⊆ support s := by
    intro a ha; rcases S.mem_union.mp ha with hr | hf
    · exact (S.mem_union.mp hr).elim row_mem_support col_mem_support
    · have he := S.mem_sing.mp hf; subst a; exact axis_mem_support (fulls_mem.mp hd).1
  have h := S.card_mono hsub
  rw [S.card_union_disj _ _ hdis,hrc,S.card_sing] at h; omega

theorem cells_inside_full {s : S Triple} {d f : Nat} (hd : full s d) (hm : M s=9) : cells s f ⊆ cells s d := by
  have he : (cells s d).card=(S.image xy s).card := by rw [cells_card,hd.1]; exact hm.symm
  intro p hp; exact (S.mem_of_sub_card_eq (cells_sub_xy s d) he p).mpr (cells_sub_xy s f hp)

theorem large_axis_avoids_full_row {s : S Triple} (hp : Proper s) {d f : Nat} (hd : full s d) (hm : M s=9) (he : 7≤e s f) :
    f∉row s d := by
  intro hfr
  have hsub : cells s f ⊆ S.product (S.diff (row s d) (S.sing f)) (col s d) := by
    intro p h; obtain ⟨a,b⟩ := p
    have hr := (full_mem_iff hd a b).mp (cells_inside_full hd hm h)
    have hn : a≠f := by
      obtain ⟨t,ht,hxy⟩ := S.mem_image.mp h
      obtain ⟨ht,hz⟩ := S.mem_fiber.mp ht
      have hx := congrArg Prod.fst hxy
      change x t=a at hx
      exact fun he => (hp t ht).2.1 (hx.trans (he.trans hz.symm))
    exact S.mem_product.mpr ⟨S.mem_diff.mpr ⟨hr.1,by simpa using hn⟩,hr.2⟩
  have h := S.card_mono hsub
  have hcard := S.card_remove_one (row s d) f hfr
  have hshape := full_shape hd
  rw [cells_card,S.card_product,hshape.2] at h
  omega

theorem large_axis_avoids_full_col {s : S Triple} (hp : Proper s) {d f : Nat} (hd : full s d) (hm : M s=9) (he : 7≤e s f) :
    f∉col s d := by
  intro hfr
  have hsub : cells s f ⊆ S.product (row s d) (S.diff (col s d) (S.sing f)) := by
    intro p h; obtain ⟨a,b⟩ := p
    have hr := (full_mem_iff hd a b).mp (cells_inside_full hd hm h)
    have hn : b≠f := by
      obtain ⟨t,ht,hxy⟩ := S.mem_image.mp h
      obtain ⟨ht,hz⟩ := S.mem_fiber.mp ht
      have hy := congrArg Prod.snd hxy
      change y t=b at hy
      exact fun he => (hp t ht).2.2 (hy.trans (he.trans hz.symm))
    exact S.mem_product.mpr ⟨hr.1,S.mem_diff.mpr ⟨hr.2,by simpa using hn⟩⟩
  have h := S.card_mono hsub
  have hcard := S.card_remove_one (col s d) f hfr
  have hshape := full_shape hd
  rw [cells_card,S.card_product,hshape.1] at h
  omega

theorem support_all_axes {s : S Triple} (hp : Proper s) (hm : M s=9) (hf : 0<(fulls s).card)
    (he : ∀ d∈axes s, 7≤e s d) : 6+(axes s).card≤(support s).card := by
  obtain ⟨d,hd⟩ := S.exists_of_card_pos hf
  have hfd := (fulls_mem.mp hd).2
  let rcset := S.union (row s d) (col s d)
  have hrc : rcset.card=6 := by
    unfold rcset; rw [S.card_union_disj _ _ (full_row_disj_col hp hfd),(full_shape hfd).1,(full_shape hfd).2]
  have hdis : ∀ a, a∈rcset → a∉axes s := by
    intro a ha haf
    rcases S.mem_union.mp ha with hr | hc
    · exact large_axis_avoids_full_row hp hfd hm (he a haf) hr
    · exact large_axis_avoids_full_col hp hfd hm (he a haf) hc
  have hsub : S.union rcset (axes s) ⊆ support s := by
    intro a ha; rcases S.mem_union.mp ha with hr | hf
    · exact (S.mem_union.mp hr).elim row_mem_support col_mem_support
    · exact axis_mem_support hf
  have h := S.card_mono hsub
  rw [S.card_union_disj _ _ hdis,hrc] at h; exact h

theorem min_bad_large_axis {s : S Triple} (h : MinBad s) (hp : Proper s) (ha : 4≤(axes s).card) (hc : cost s≤42) :
    s.card=33 ∧ (support s).card=9 ∧ (fulls s).card=3 ∧ M s=9 ∧ (axes s).card=4 := by
  have hs := support_six h.1 hp
  have hcard : s.card≤36 := by unfold cost at hc; omega
  obtain ⟨haxes,_⟩ := size_classification h hcard ha
  have H := case_bounds h hcard ha
  rcases H with ⟨he,hf,hm⟩ | ⟨he,hf,hm,hl⟩ | ⟨he,hf,hm⟩ | ⟨he,hf⟩
  · have H := support_full_count hp (by omega) (by omega)
    unfold cost at hc; omega
  · have H := support_all_axes hp hm (by omega) hl
    unfold cost at hc; omega
  · have H := support_full_count hp (by omega) (by omega)
    unfold cost at hc; omega
  · have H := support_one_full hp (by omega)
    unfold cost at hc; omega

end BookC3Combinatorial67

namespace BookC3Set67
namespace S
variable {α : Type u} {β : Type v} {γ : Type w}

theorem card_image_comp [DecidableEq β] [DecidableEq γ] (f : α → β) (g : β → γ) (s : S α) :
    (image g (image f s)).card=(image (g ∘ f) s).card := by
  apply card_congr; intro c; simp only [mem_image,Function.comp_apply]
  constructor
  · rintro ⟨b,⟨a,ha,rfl⟩,he⟩; exact ⟨a,ha,he⟩
  · rintro ⟨a,ha,he⟩; exact ⟨f a,⟨a,ha,rfl⟩,he⟩

theorem card_image_congr [DecidableEq β] {s t : S α} (h : ∀ a, a∈s ↔ a∈t) (f : α→β) :
    (image f s).card=(image f t).card := by
  apply card_congr; intro b
  simp only [mem_image]
  constructor
  · rintro ⟨a,ha,he⟩; exact ⟨a,(h a).mp ha,he⟩
  · rintro ⟨a,ha,he⟩; exact ⟨a,(h a).mpr ha,he⟩

theorem card_diff_sing_not_mem [DecidableEq α] (s : S α) (a : α) (ha : a∉s) :
    (diff s (sing a)).card=s.card := by
  apply card_congr; intro b; simp
  intro hb he; subst b; exact ha hb

theorem card_one_mem_eq [DecidableEq α] (s : S α) (h : s.card=1) {a b : α} (ha : a∈s) (hb : b∈s) : a=b := by
  have hsub : sing a ⊆ s := by intro c hc; have he := mem_sing.mp hc; subst c; exact ha
  have he : (sing a).card=s.card := by simp [h]
  exact mem_sing.mp ((mem_of_sub_card_eq hsub he b).mpr hb) |>.symm
end S
end BookC3Set67

namespace BookC3Combinatorial67
open BookC3Set67

theorem triple_mem_cells (s : S Triple) (t : Triple) : t∈s ↔ xy t∈cells s (z t) := by
  constructor
  · intro ht; exact S.mem_image.mpr ⟨t,S.mem_fiber.mpr ⟨ht,rfl⟩,rfl⟩
  · intro h; obtain ⟨u,hu,he⟩ := S.mem_image.mp h
    obtain ⟨hu,hz⟩ := S.mem_fiber.mp hu
    have he' := pair_reconstruct he hz; subst u; exact hu

def SingleOverlap (s : S Triple) : Prop :=
  ∃ A B D : S Nat, ∃ d : Nat,
    A.card=3 ∧ B.card=3 ∧ D.card=4 ∧
    (∀ a, a∈A → a∉B) ∧
    (∀ a, a∈D ∧ (a∈A ∨ a∈B) ↔ a=d) ∧
    (∀ t, t∈s ↔ x t∈A ∧ y t∈B ∧ z t∈D ∧ proper t)

theorem min_bad_shape {s : S Triple} (h : MinBad s) (hp : Proper s) (ha : 4≤(axes s).card) (hc : cost s≤42) : SingleOverlap s := by
  obtain ⟨hcard,hsupp,hfull,hm,haxes⟩ := min_bad_large_axis h hp ha hc
  obtain ⟨d,hd⟩ := S.exists_of_card_pos (show 0<(fulls s).card by omega)
  have hfd := (fulls_mem.mp hd).2
  let A := row s d
  let B := col s d
  let D := axes s
  let F := fulls s
  let RC := S.union A B
  have hA : A.card=3 := (full_shape hfd).1
  have hB : B.card=3 := (full_shape hfd).2
  have hAB : ∀ a, a∈A → a∉B := full_row_disj_col hp hfd
  have hRC : RC.card=6 := by unfold RC; rw [S.card_union_disj _ _ hAB,hA,hB]
  have hFdis : ∀ a, a∈RC → a∉F := by
    intro a ha hf; have hfa := (fulls_mem.mp hf).2
    rcases S.mem_union.mp ha with hr | hc
    · exact axis_avoids_row hp a (full_same_row hfd hfa (by omega) hr)
    · exact axis_avoids_col hp a (full_same_col hfd hfa (by omega) hc)
  have hsub : S.union RC F ⊆ support s := by
    intro a ha; rcases S.mem_union.mp ha with hr | hf
    · exact (S.mem_union.mp hr).elim row_mem_support col_mem_support
    · exact axis_mem_support (fulls_mem.mp hf).1
  have hUnion : (S.union RC F).card=(support s).card := by
    rw [S.card_union_disj _ _ hFdis,hRC]; change 6+(fulls s).card=(support s).card; omega
  let rest := S.diff D F
  have hFsub : F ⊆ D := S.filt_sub _ _
  have hrest := S.card_diff_add D F hFsub
  change rest.card+F.card=D.card at hrest
  have hrest1 : rest.card=1 := by change (fulls s).card=3 at hfull; change D.card=4 at haxes; change F.card=3 at hfull; omega
  obtain ⟨f,hf⟩ := S.exists_of_card_pos (show 0<rest.card by omega)
  have hfd' : f∈D := (S.mem_diff.mp hf).1
  have hfn : f∉F := (S.mem_diff.mp hf).2
  have hfRC : f∈RC := by
    have he := (S.mem_of_sub_card_eq hsub hUnion f).mpr (axis_mem_support hfd')
    exact (S.mem_union.mp he).resolve_right hfn
  have hspecial : ∀ a, a∈D ∧ (a∈A ∨ a∈B) ↔ a=f := by
    intro a; constructor
    · rintro ⟨ha,hRC'⟩
      have hn := hFdis a (S.mem_union.mpr hRC')
      exact S.card_one_mem_eq rest hrest1 (S.mem_diff.mpr ⟨ha,hn⟩) hf
    · intro he; subst a; exact ⟨hfd',S.mem_union.mp hfRC⟩
  have hrestmem : ∀ a, a∈rest ↔ a=f := by
    intro a; constructor
    · exact fun ha => S.card_one_mem_eq rest hrest1 ha hf
    · intro he; subst a; exact hf
  have hefull : (F.ls.map (e s)).sum=27 := by
    have he := S.sum_map_congr F.ls (e s) (fun _ => 9) (by intro a ha; exact (fulls_mem.mp ha).2.1)
    rw [he,S.sum_map_const]
    change (fulls s).card*9=27; omega
  let rest' := S.filt (fun a => !decide (full s a)) D
  have hrest'eq : ∀ a, a∈rest' ↔ a∈rest := by
    intro a; simp only [rest',rest,S.mem_filt,S.mem_diff,fulls_mem]
    simp [D,F,fulls_mem]
    intro ha; exact Or.inl ha
  have hrest' : rest'.card=1 := by rw [S.card_congr hrest'eq,hrest1]
  have hsumrest : (rest'.ls.map (e s)).sum=e s f := by
    have h := S.sum_map_congr rest'.ls (e s) (fun _ => e s f) (by
      intro a ha; have he := (hrestmem a).mp ((hrest'eq a).mp ha); subst a; rfl)
    rw [h,S.sum_map_const]; change rest'.card*e s f=e s f; rw [hrest',Nat.one_mul]
  have hpart := S.sum_map_filt_add (fun a => decide (full s a)) (e s) D
  change (F.ls.map (e s)).sum+(rest'.ls.map (e s)).sum=(D.ls.map (e s)).sum at hpart
  rw [hefull,hsumrest] at hpart
  have hsum := sum_e s; change (D.ls.map (e s)).sum=s.card at hsum
  have hef : e s f=6 := by omega
  have hcellIn : ∀ g a b, (a,b)∈cells s g → a∈A ∧ b∈B := by
    intro g a b h; exact (full_mem_iff hfd a b).mp (cells_inside_full hfd hm h)
  let target := S.product (S.diff A (S.sing f)) (S.diff B (S.sing f))
  have htarget6 : target.card=6 := by
    unfold target; rw [S.card_product]
    rcases S.mem_union.mp hfRC with hra | hrb
    · have hnotb := hAB f hra
      have he := S.card_remove_one A f hra
      rw [S.card_diff_sing_not_mem B f hnotb,hB]
      omega
    · have hnota : f∉A := fun ha => hAB f ha hrb
      have he := S.card_remove_one B f hrb
      rw [S.card_diff_sing_not_mem A f hnota,hA]
      omega
  have hsubtarget : cells s f ⊆ target := by
    intro p hp'; obtain ⟨a,b⟩ := p
    have hab := hcellIn f a b hp'
    obtain ⟨t,ht,he⟩ := S.mem_image.mp hp'
    obtain ⟨ht,hz⟩ := S.mem_fiber.mp ht
    have hxy₁ := congrArg Prod.fst he; have hxy₂ := congrArg Prod.snd he
    change x t=a at hxy₁; change y t=b at hxy₂
    have hna : a≠f := fun he => (hp t ht).2.1 (hxy₁.trans (he.trans hz.symm))
    have hnb : b≠f := fun he => (hp t ht).2.2 (hxy₂.trans (he.trans hz.symm))
    exact S.mem_product.mpr ⟨S.mem_diff.mpr ⟨hab.1,by simpa using hna⟩,S.mem_diff.mpr ⟨hab.2,by simpa using hnb⟩⟩
  have htarget : ∀ p, p∈cells s f ↔ p∈target := S.mem_of_sub_card_eq hsubtarget (by rw [cells_card,hef,htarget6])
  refine ⟨A,B,D,f,hA,hB,haxes,hAB,hspecial,?_⟩
  intro t; constructor
  · intro ht
    have hcell := (triple_mem_cells s t).mp ht
    have hab := hcellIn (z t) (x t) (y t) hcell
    exact ⟨hab.1,hab.2,S.mem_image.mpr ⟨t,ht,rfl⟩,hp t ht⟩
  · rintro ⟨hx,hy,hz,hp'⟩
    apply (triple_mem_cells s t).mpr
    by_cases hfull' : full s (z t)
    · exact (full_mem_iff hfull' (x t) (y t)).mpr ⟨full_same_row hfd hfull' (by omega) hx,full_same_col hfd hfull' (by omega) hy⟩
    · have hnot : z t∉F := fun h => hfull' (fulls_mem.mp h).2
      have hzf := (hrestmem (z t)).mp (S.mem_diff.mpr ⟨hz,hnot⟩)
      rw [hzf]
      apply (htarget (xy t)).mpr
      change (x t,y t)∈target
      exact S.mem_product.mpr ⟨S.mem_diff.mpr ⟨hx,by simpa [← hzf] using hp'.2.1⟩,S.mem_diff.mpr ⟨hy,by simpa [← hzf] using hp'.2.2⟩⟩

end BookC3Combinatorial67

namespace BookC3Combinatorial67
open BookC3Set67

def rot (t : Triple) : Triple := (y t,z t,x t)
def rotate (s : S Triple) := S.image rot s

theorem rot_three (t : Triple) : rot (rot (rot t))=t := by rcases t with ⟨a,b,c⟩; rfl

theorem rot_inj {a b : Triple} (h : rot a=rot b) : a=b := by
  have he := congrArg (fun t => rot (rot t)) h
  simpa only [rot_three] using he

theorem rotate_card (s : S Triple) : (rotate s).card=s.card :=
  S.card_image_eq _ _ (by intro a _ b _ he; exact rot_inj he)

theorem rotate_mem_iff (s : S Triple) (t : Triple) : t∈rotate s ↔ rot (rot t)∈s := by
  constructor
  · intro ht; obtain ⟨u,hu,rfl⟩ := S.mem_image.mp ht; rwa [rot_three]
  · intro ht; exact S.mem_image.mpr ⟨rot (rot t),ht,rot_three t⟩

theorem rotate_proper {s : S Triple} (hp : Proper s) : Proper (rotate s) := by
  intro t ht; obtain ⟨u,hu,rfl⟩ := S.mem_image.mp ht
  exact ⟨(hp u hu).2.2,(hp u hu).1.symm,(hp u hu).2.1.symm⟩

theorem rotate_support (s : S Triple) : (support (rotate s)).card=(support s).card := by
  apply S.card_congr; intro a
  simp only [support,S.mem_union,S.mem_image,rotate]
  constructor
  · intro h
    rcases h with ⟨t,⟨u,hu,rfl⟩,he⟩ | ⟨t,⟨u,hu,rfl⟩,he⟩ | ⟨t,⟨u,hu,rfl⟩,he⟩
    · exact Or.inr (Or.inl ⟨u,hu,he⟩)
    · exact Or.inr (Or.inr ⟨u,hu,he⟩)
    · exact Or.inl ⟨u,hu,he⟩
  · intro h; rcases h with ⟨u,hu,he⟩ | ⟨u,hu,he⟩ | ⟨u,hu,he⟩
    · exact Or.inr (Or.inr ⟨rot u,⟨u,hu,rfl⟩,he⟩)
    · exact Or.inl ⟨rot u,⟨u,hu,rfl⟩,he⟩
    · exact Or.inr (Or.inl ⟨rot u,⟨u,hu,rfl⟩,he⟩)

theorem swap_card (s : S Pair) : (S.image Prod.swap s).card=s.card := by
  apply S.card_image_eq
  intro a _ b _ he; exact (congrArg Prod.swap he)

theorem rotate_total (s : S Triple) : total (rotate s)=total s := by
  have hxy := S.card_image_comp rot xy s
  change (S.image xy (rotate s)).card=(S.image yz s).card at hxy
  have hxz := S.card_image_comp rot xz s
  change (S.image xz (rotate s)).card=(S.image (Prod.swap ∘ xy) s).card at hxz
  have hyz := S.card_image_comp rot yz s
  change (S.image yz (rotate s)).card=(S.image (Prod.swap ∘ xz) s).card at hyz
  rw [← S.card_image_comp,swap_card] at hxz
  rw [← S.card_image_comp,swap_card] at hyz
  unfold total; omega

theorem rotate_cost (s : S Triple) : cost (rotate s)=cost s := by
  unfold cost; rw [rotate_card,rotate_support]

theorem rotate_bad (s : S Triple) : Bad (rotate s) ↔ Bad s := by
  unfold Bad; rw [rotate_card,rotate_total]

theorem rotate_minbad {s : S Triple} (h : MinBad s) : MinBad (rotate s) := by
  refine ⟨(rotate_bad s).mpr h.1,?_⟩
  intro t ht hlt hb
  let u := rotate (rotate t)
  have hus : u ⊆ s := by
    intro a ha
    obtain ⟨b,hb,rfl⟩ := S.mem_image.mp ha
    obtain ⟨c,hc,rfl⟩ := S.mem_image.mp hb
    exact (rotate_mem_iff s c).mp (ht hc)
  have hcard : u.card=t.card := by unfold u; rw [rotate_card,rotate_card]
  have hbc : Bad u := (rotate_bad _).mpr ((rotate_bad _).mpr hb)
  have hs := rotate_card s
  exact h.2 u hus (by omega) hbc

theorem rotate_axes (s : S Triple) : (axes (rotate s)).card=(S.image x s).card :=
  S.card_image_comp rot z s

theorem rotate2_axes (s : S Triple) : (axes (rotate (rotate s))).card=(S.image y s).card := by
  rw [rotate_axes]; exact S.card_image_comp rot x s

theorem min_bad_cost {s : S Triple} (h : MinBad s) (hp : Proper s) : 42≤cost s := by
  apply Classical.byContradiction; intro hn
  have hc : cost s≤42 := by omega
  rcases one_large_axis h.1 with hx | hy | hz
  · have hh := min_bad_large_axis (rotate_minbad h) (rotate_proper hp) (by rwa [rotate_axes]) (by rwa [rotate_cost])
    have he := rotate_cost s
    unfold cost at he hn; omega
  · have hh := min_bad_large_axis (rotate_minbad (rotate_minbad h)) (rotate_proper (rotate_proper hp)) (by rwa [rotate2_axes]) (by rw [rotate_cost,rotate_cost]; exact hc)
    have he : cost (rotate (rotate s))=cost s := by rw [rotate_cost,rotate_cost]
    unfold cost at he hn; omega
  · have hh := min_bad_large_axis h hp hz hc
    unfold cost at hn; omega

theorem bad_cost {s : S Triple} (hb : Bad s) (hp : Proper s) : 42≤cost s := by
  obtain ⟨t,ht,hm⟩ := exists_minimal s hb
  exact Nat.le_trans (min_bad_cost hm (fun a ha => hp a (ht ha))) (cost_mono ht)

theorem equal_bad_is_minimal {s : S Triple} (hb : Bad s) (hp : Proper s) (hc : cost s≤42) : MinBad s := by
  refine ⟨hb,?_⟩
  intro t ht hlt hbad
  have hcost := bad_cost hbad (fun a ha => hp a (ht ha))
  have hs := S.card_mono (support_sub ht)
  unfold cost at *; omega

theorem equal_bad_shape {s : S Triple} (hb : Bad s) (hp : Proper s) (hc : cost s≤42) :
    SingleOverlap s ∨ SingleOverlap (rotate s) ∨ SingleOverlap (rotate (rotate s)) := by
  have h := equal_bad_is_minimal hb hp hc
  rcases one_large_axis hb with hx | hy | hz
  · exact Or.inr (Or.inl (min_bad_shape (rotate_minbad h) (rotate_proper hp) (by rwa [rotate_axes]) (by rwa [rotate_cost])))
  · exact Or.inr (Or.inr (min_bad_shape (rotate_minbad (rotate_minbad h)) (rotate_proper (rotate_proper hp)) (by rwa [rotate2_axes]) (by rw [rotate_cost,rotate_cost]; exact hc)))
  · exact Or.inl (min_bad_shape h hp hz hc)

#print axioms min_bad_cost
#print axioms bad_cost
#print axioms equal_bad_shape
end BookC3Combinatorial67

namespace BookC3Hall67
open BookC3Set67
universe u v
variable {α : Type u} {β : Type v}

def neigh (r : α → β → Bool) (L : S α) (R : S β) : S β :=
  S.filt (fun b => L.ls.any (fun a => r a b)) R

theorem mem_neigh {r : α → β → Bool} {L : S α} {R : S β} {b : β} :
    b∈neigh r L R ↔ b∈R ∧ ∃ a∈L, r a b=true := by
  simp only [neigh,S.mem_filt,List.any_eq_true]
  rfl

theorem neigh_sub (r : α→β→Bool) (L : S α) (R : S β) : neigh r L R ⊆ R := S.filt_sub _ _

def Hall (r : α→β→Bool) (L : S α) (R : S β) : Prop :=
  ∀ U : S α, U⊆L → U.card≤(neigh r U R).card

def Good (r : α→β→Bool) (L : S α) (R : S β) (f : α→β) : Prop :=
  (∀ a∈L, f a∈R ∧ r a (f a)=true) ∧
  (∀ a∈L, ∀ b∈L, f a=f b → a=b)

def Match (r : α→β→Bool) (L : S α) (R : S β) : Prop := ∃ f : α→β, Good r L R f

theorem hall_of_match [DecidableEq β] {r : α→β→Bool} {L : S α} {R : S β} (hm : Match r L R) : Hall r L R := by
  obtain ⟨f,hf,hi⟩ := hm
  intro U hU
  have hsub : S.image f U ⊆ neigh r U R := by
    intro b hb; obtain ⟨a,ha,rfl⟩ := S.mem_image.mp hb
    have H := hf a (hU ha)
    exact mem_neigh.mpr ⟨H.1,a,ha,H.2⟩
  have he := S.card_image_eq f U (by intro a ha b hb he; exact hi a (hU ha) b (hU hb) he)
  have hc := S.card_mono hsub; omega

theorem combine [DecidableEq α] [DecidableEq β] {r : α→β→Bool} {L U : S α} {R V : S β}
    (hU : U⊆L) (hV : V⊆R) (m1 : Match r U V) (m2 : Match r (S.diff L U) (S.diff R V)) : Match r L R := by
  obtain ⟨f,hf,hfi⟩ := m1
  obtain ⟨g,hg,hgi⟩ := m2
  let h := fun a => if a∈U then f a else g a
  refine ⟨h,?_,?_⟩
  · intro a ha
    by_cases hmem : a∈U
    · have H := hf a hmem; simp [h,hmem,H.2,hV H.1]
    · have H := hg a (S.mem_diff.mpr ⟨ha,hmem⟩)
      simp [h,hmem,H.2,(S.mem_diff.mp H.1).1]
  · intro a ha b hb he
    by_cases hma : a∈U <;> by_cases hmb : b∈U
    · exact hfi a hma b hmb (by simpa [h,hma,hmb] using he)
    · have hn := (S.mem_diff.mp (hg b (S.mem_diff.mpr ⟨hb,hmb⟩)).1).2
      have hfmem := (hf a hma).1
      have eq : f a=g b := by simpa [h,hma,hmb] using he
      exact False.elim (hn (eq ▸ hfmem))
    · have hn := (S.mem_diff.mp (hg a (S.mem_diff.mpr ⟨ha,hma⟩)).1).2
      have hfmem := (hf b hmb).1
      have eq : g a=f b := by simpa [h,hma,hmb] using he
      exact False.elim (hn (eq.symm ▸ hfmem))
    · exact hgi a (S.mem_diff.mpr ⟨ha,hma⟩) b (S.mem_diff.mpr ⟨hb,hmb⟩) (by simpa [h,hma,hmb] using he)

theorem hall_tight_left {r : α→β→Bool} {L U : S α} {R : S β}
    (h : Hall r L R) (hU : U⊆L) : Hall r U (neigh r U R) := by
  intro T hT
  have he : (neigh r T (neigh r U R)).card=(neigh r T R).card := by
    apply S.card_congr; intro b
    simp only [mem_neigh]
    constructor
    · intro H; exact ⟨H.1.1,H.2⟩
    · rintro ⟨hb,⟨a,ha,hr⟩⟩; exact ⟨⟨hb,a,hT ha,hr⟩,a,ha,hr⟩
  rw [he]; exact h T (S.sub_trans hT hU)

theorem hall_tight_right [DecidableEq α] [DecidableEq β] {r : α→β→Bool} {L U : S α} {R : S β}
    (h : Hall r L R) (hU : U⊆L) (htight : (neigh r U R).card=U.card) :
    Hall r (S.diff L U) (S.diff R (neigh r U R)) := by
  intro T hT
  have hTU : ∀ a, a∈U → a∉T := by
    intro a ha ht; exact (S.mem_diff.mp (hT ht)).2 ha
  have hsub : S.union U T ⊆ L := by
    intro a ha; exact (S.mem_union.mp ha).elim (fun ha => hU ha) (fun ha => (S.mem_diff.mp (hT ha)).1)
  have hcard := h (S.union U T) hsub
  rw [S.card_union_disj _ _ hTU] at hcard
  let NR := neigh r T (S.diff R (neigh r U R))
  have hneigh : neigh r (S.union U T) R ⊆ S.union (neigh r U R) NR := by
    intro b hb; obtain ⟨hb,a,ha,hr⟩ := mem_neigh.mp hb
    by_cases hm : b∈neigh r U R
    · exact S.mem_union.mpr (Or.inl hm)
    · have hnot : a∉U := fun h => hm (mem_neigh.mpr ⟨hb,a,h,hr⟩)
      have ht := (S.mem_union.mp ha).resolve_left hnot
      exact S.mem_union.mpr (Or.inr (mem_neigh.mpr ⟨S.mem_diff.mpr ⟨hb,hm⟩,a,ht,hr⟩))
  have hmono := S.card_mono hneigh
  have hbound := S.card_union_le (neigh r U R) NR
  change T.card≤NR.card
  omega

theorem neigh_remove_bound [DecidableEq β] (r : α→β→Bool) (T : S α) (R : S β) (b : β) :
    (neigh r T R).card ≤ (neigh r T (S.diff R (S.sing b))).card+1 := by
  have he : (neigh r T (S.diff R (S.sing b))).card=(S.diff (neigh r T R) (S.sing b)).card := by
    apply S.card_congr; intro a; simp only [mem_neigh,S.mem_diff,S.mem_sing]
    constructor
    · rintro ⟨⟨ha,hn⟩,H⟩; exact ⟨⟨ha,H⟩,hn⟩
    · rintro ⟨⟨ha,H⟩,hn⟩; exact ⟨⟨ha,hn⟩,H⟩
  rw [he]
  by_cases hb : b∈neigh r T R
  · have H := S.card_remove_one (neigh r T R) b hb; omega
  · rw [S.card_diff_sing_not_mem _ _ hb]; omega

theorem match_of_hall [DecidableEq α] [DecidableEq β] [Inhabited β]
    (r : α→β→Bool) (L : S α) (R : S β) (h : Hall r L R) : Match r L R := by
  have H : ∀ n : Nat, ∀ L : S α, ∀ R : S β, L.card=n → Hall r L R → Match r L R := by
    intro n; induction n using Nat.strongRecOn with
    | ind n ih =>
      intro L R hn h
      by_cases hz : L.card=0
      · refine ⟨fun _ => default,?_,?_⟩
        · intro a ha; have H := S.card_pos ha; omega
        · intro a ha; have H := S.card_pos ha; omega
      · by_cases ht : ∃ U : S α, U⊆L ∧ 0<U.card ∧ U.card<L.card ∧ (neigh r U R).card=U.card
        · obtain ⟨U,hU,hUp,hUl,hUt⟩ := ht
          have hleft := hall_tight_left h hU
          have hright := hall_tight_right h hU hUt
          have hc := S.card_diff_add L U hU
          exact combine hU (neigh_sub r U R) (ih U.card (by omega) U (neigh r U R) rfl hleft)
            (ih (S.diff L U).card (by omega) (S.diff L U) (S.diff R (neigh r U R)) rfl hright)
        · obtain ⟨a,ha⟩ := S.exists_of_card_pos (show 0<L.card by omega)
          let U := S.sing a
          have hU : U⊆L := by intro b hb; have he := S.mem_sing.mp hb; subst b; exact ha
          have hu := h U hU
          change 1≤(neigh r U R).card at hu
          obtain ⟨b,hb⟩ := S.exists_of_card_pos (show 0<(neigh r U R).card by omega)
          have hb' := mem_neigh.mp hb
          obtain ⟨a',ha',hr⟩ := hb'.2
          have hsame := S.mem_sing.mp ha'; subst a'
          have hbmem := hb'.1
          let V := S.sing b
          have hV : V⊆R := by intro c hc; have he := S.mem_sing.mp hc; subst c; exact hbmem
          have hsingle : Match r U V := by
            refine ⟨fun _ => b,?_,?_⟩
            · intro c hc; have he := S.mem_sing.mp hc; subst c; exact ⟨S.mem_sing.mpr rfl,hr⟩
            · intro c hc d hd _; exact (S.mem_sing.mp hc).trans (S.mem_sing.mp hd).symm
          have hc := S.card_diff_add L U hU
          change (S.diff L U).card+1=L.card at hc
          have hright : Hall r (S.diff L U) (S.diff R V) := by
            intro T hT
            by_cases hzero : T.card=0
            · omega
            · have hTL : T⊆L := S.sub_trans hT (S.filt_sub _ _)
              have H := h T hTL
              have hTl := S.card_mono hT
              have hgt : T.card<(neigh r T R).card := by
                apply Classical.byContradiction; intro hn'
                exact ht ⟨T,hTL,by omega,by omega,by omega⟩
              have hbound := neigh_remove_bound r T R b
              change T.card≤(neigh r T (S.diff R (S.sing b))).card
              omega
          exact combine hU hV hsingle (ih (S.diff L U).card (by omega) (S.diff L U) (S.diff R V) rfl hright)
  exact H L.card L R rfl h

theorem hall_iff_match [DecidableEq α] [DecidableEq β] [Inhabited β]
    (r : α→β→Bool) (L : S α) (R : S β) : Hall r L R ↔ Match r L R :=
  ⟨match_of_hall r L R,hall_of_match⟩

#print axioms hall_iff_match
end BookC3Hall67

namespace BookC3Coverability67
open BookC3Set67 BookC3Combinatorial67 BookC3Hall67

abbrev Slot := Sum Pair (Sum Pair Pair)
instance : Inhabited Slot := { default := Sum.inl (0,0) }
def s1 (t : Triple) : Slot := Sum.inl (xy t)
def s2 (t : Triple) : Slot := Sum.inr (Sum.inl (xz t))
def s3 (t : Triple) : Slot := Sum.inr (Sum.inr (yz t))
def allowed (t : Triple) (b : Slot) : Bool := decide (b=s1 t ∨ b=s2 t ∨ b=s3 t)
def slots (s : S Triple) := S.union (S.image s1 s) (S.union (S.image s2 s) (S.image s3 s))

theorem mem_slots {s : S Triple} {b : Slot} : b∈slots s ↔ ∃ t∈s, allowed t b=true := by
  simp only [slots,S.mem_union,S.mem_image,allowed,decide_eq_true_eq]
  constructor
  · intro h; rcases h with ⟨t,ht,he⟩ | ⟨t,ht,he⟩ | ⟨t,ht,he⟩
    · exact ⟨t,ht,Or.inl he.symm⟩
    · exact ⟨t,ht,Or.inr (Or.inl he.symm)⟩
    · exact ⟨t,ht,Or.inr (Or.inr he.symm)⟩
  · rintro ⟨t,ht,he | he | he⟩
    · exact Or.inl ⟨t,ht,he.symm⟩
    · exact Or.inr (Or.inl ⟨t,ht,he.symm⟩)
    · exact Or.inr (Or.inr ⟨t,ht,he.symm⟩)

theorem card_slots (s : S Triple) : (slots s).card=total s := by
  have h1 := S.card_image_comp xy (fun a => Sum.inl a : Pair → Slot) s
  have h2 := S.card_image_comp xz (fun a => Sum.inr (Sum.inl a) : Pair → Slot) s
  have h3 := S.card_image_comp yz (fun a => Sum.inr (Sum.inr a) : Pair → Slot) s
  rw [S.card_image_eq _ _ (by intro a _ b _ he; exact Sum.inl.inj he)] at h1
  rw [S.card_image_eq _ _ (by intro a _ b _ he; exact Sum.inl.inj (Sum.inr.inj he))] at h2
  rw [S.card_image_eq _ _ (by intro a _ b _ he; exact Sum.inr.inj (Sum.inr.inj he))] at h3
  change (S.image xy s).card=(S.image s1 s).card at h1
  change (S.image xz s).card=(S.image s2 s).card at h2
  change (S.image yz s).card=(S.image s3 s).card at h3
  have h12 : ∀ b, b∈S.image s1 s → b∉S.union (S.image s2 s) (S.image s3 s) := by
    intro b hb he
    obtain ⟨t,ht,rfl⟩ := S.mem_image.mp hb
    rcases S.mem_union.mp he with he | he
    · obtain ⟨u,hu,he⟩ := S.mem_image.mp he; simp [s1,s2] at he
    · obtain ⟨u,hu,he⟩ := S.mem_image.mp he; simp [s1,s3] at he
  have h23 : ∀ b, b∈S.image s2 s → b∉S.image s3 s := by
    intro b hb he
    obtain ⟨t,ht,rfl⟩ := S.mem_image.mp hb
    obtain ⟨u,hu,he⟩ := S.mem_image.mp he; simp [s2,s3] at he
  unfold slots total; rw [S.card_union_disj _ _ h12,S.card_union_disj _ _ h23]; omega

theorem neigh_slots_card {s t : S Triple} (h : t⊆s) : (neigh allowed t (slots s)).card=total t := by
  rw [← card_slots t]
  apply S.card_congr; intro b
  simp only [mem_neigh,mem_slots]
  constructor
  · exact And.right
  · rintro ⟨a,ha,hr⟩; exact ⟨⟨a,h ha,hr⟩,a,ha,hr⟩

-- A cover is exactly a partition of the input set into three parts with
-- injective complementary-pair projections. The parts may be empty.
def Coverable (s : S Triple) : Prop :=
  ∃ A B C : S Triple,
    (∀ t, t∈s ↔ t∈A ∨ t∈B ∨ t∈C) ∧
    (∀ t, t∈A → t∉B ∧ t∉C) ∧
    (∀ t, t∈B → t∉C) ∧
    (∀ t∈A, ∀ u∈A, xy t=xy u → t=u) ∧
    (∀ t∈B, ∀ u∈B, xz t=xz u → t=u) ∧
    (∀ t∈C, ∀ u∈C, yz t=yz u → t=u)

theorem cover_of_match {s : S Triple} (hm : Match allowed s (slots s)) : Coverable s := by
  obtain ⟨f,hf,hi⟩ := hm
  let A := S.filt (fun t => decide (f t=s1 t)) s
  let B := S.filt (fun t => decide (f t=s2 t)) s
  let C := S.filt (fun t => decide (f t=s3 t)) s
  have hA : ∀ t, t∈A ↔ t∈s ∧ f t=s1 t := by intro t; simp [A]
  have hB : ∀ t, t∈B ↔ t∈s ∧ f t=s2 t := by intro t; simp [B]
  have hC : ∀ t, t∈C ↔ t∈s ∧ f t=s3 t := by intro t; simp [C]
  refine ⟨A,B,C,?_,?_,?_,?_,?_,?_⟩
  · intro t; simp only [hA,hB,hC]
    constructor
    · intro ht; have he := (hf t ht).2; simp only [allowed,decide_eq_true_eq] at he
      rcases he with he | he | he
      · exact Or.inl ⟨ht,he⟩
      · exact Or.inr (Or.inl ⟨ht,he⟩)
      · exact Or.inr (Or.inr ⟨ht,he⟩)
    · intro h; rcases h with h | h | h <;> exact h.1
  · intro t ht; constructor
    · intro hb; have he := ((hA t).mp ht).2.symm.trans ((hB t).mp hb).2; simp [s1,s2] at he
    · intro hc; have he := ((hA t).mp ht).2.symm.trans ((hC t).mp hc).2; simp [s1,s3] at he
  · intro t ht hc; have he := ((hB t).mp ht).2.symm.trans ((hC t).mp hc).2; simp [s2,s3] at he
  · intro t ht u hu he; obtain ⟨ht,ht'⟩ := (hA t).mp ht; obtain ⟨hu,hu'⟩ := (hA u).mp hu
    exact hi t ht u hu (ht'.trans ((congrArg Sum.inl he).trans hu'.symm))
  · intro t ht u hu he; obtain ⟨ht,ht'⟩ := (hB t).mp ht; obtain ⟨hu,hu'⟩ := (hB u).mp hu
    exact hi t ht u hu (ht'.trans ((congrArg (fun a => Sum.inr (Sum.inl a)) he).trans hu'.symm))
  · intro t ht u hu he; obtain ⟨ht,ht'⟩ := (hC t).mp ht; obtain ⟨hu,hu'⟩ := (hC u).mp hu
    exact hi t ht u hu (ht'.trans ((congrArg (fun a => Sum.inr (Sum.inr a)) he).trans hu'.symm))

theorem match_of_cover {s : S Triple} (hc : Coverable s) : Match allowed s (slots s) := by
  obtain ⟨A,B,C,hmem,hAB,hBC,h1,h2,h3⟩ := hc
  let f := fun t => if t∈A then s1 t else if t∈B then s2 t else s3 t
  have ha : ∀ t, allowed t (f t)=true := by
    intro t; by_cases h : t∈A <;> by_cases h' : t∈B <;> simp [allowed,f,h,h']
  refine ⟨f,?_,?_⟩
  · intro t ht; exact ⟨mem_slots.mpr ⟨t,ht,ha t⟩,ha t⟩
  · intro t ht u hu he
    have Ht : t∈A ∨ t∈B ∨ t∈C := (hmem t).mp ht
    have Hu : u∈A ∨ u∈B ∨ u∈C := (hmem u).mp hu
    rcases Ht with htA | htB | htC <;> rcases Hu with huA | huB | huC
    · apply h1 t htA u huA; simpa [f,htA,huA,s1] using he
    · have hnu : u∉A := fun h => (hAB u h).1 huB
      simp [f,htA,hnu,huB,s1,s2] at he
    · have hnA : u∉A := fun h => (hAB u h).2 huC
      have hnB : u∉B := fun h => hBC u h huC
      simp [f,htA,hnA,hnB,s1,s3] at he
    · have hnt : t∉A := fun h => (hAB t h).1 htB
      simp [f,hnt,htB,huA,s1,s2] at he
    · have hnt : t∉A := fun h => (hAB t h).1 htB
      have hnu : u∉A := fun h => (hAB u h).1 huB
      apply h2 t htB u huB; simpa [f,hnt,hnu,htB,huB,s2] using he
    · have hnt : t∉A := fun h => (hAB t h).1 htB
      have hnA : u∉A := fun h => (hAB u h).2 huC
      have hnB : u∉B := fun h => hBC u h huC
      simp [f,hnt,htB,hnA,hnB,s2,s3] at he
    · have hnA : t∉A := fun h => (hAB t h).2 htC
      have hnB : t∉B := fun h => hBC t h htC
      simp [f,hnA,hnB,huA,s1,s3] at he
    · have hnA : t∉A := fun h => (hAB t h).2 htC
      have hnB : t∉B := fun h => hBC t h htC
      have hnu : u∉A := fun h => (hAB u h).1 huB
      simp [f,hnA,hnB,hnu,huB,s2,s3] at he
    · have hnA : t∉A := fun h => (hAB t h).2 htC
      have hnB : t∉B := fun h => hBC t h htC
      have hnA' : u∉A := fun h => (hAB u h).2 huC
      have hnB' : u∉B := fun h => hBC u h huC
      apply h3 t htC u huC; simpa [f,hnA,hnB,hnA',hnB',s3] using he

theorem coverable_iff_hall (s : S Triple) : Coverable s ↔ ∀ t : S Triple, t⊆s → t.card≤total t := by
  constructor
  · intro h t ht
    have H := hall_of_match (match_of_cover h) t ht
    rwa [neigh_slots_card ht] at H
  · intro h; apply cover_of_match; apply match_of_hall
    intro t ht; rw [neigh_slots_card ht]; exact h t ht

theorem noncoverable_witness {s : S Triple} (h : ¬ Coverable s) : ∃ t : S Triple, t⊆s ∧ Bad t := by
  apply Classical.byContradiction; intro hn
  apply h; apply (coverable_iff_hall s).mpr
  intro t ht; have H : ¬Bad t := fun hb => hn ⟨t,ht,hb⟩
  unfold Bad at H; omega

theorem cost_noncoverable {s : S Triple} (hp : Proper s) (hn : ¬ Coverable s) : 42≤cost s := by
  obtain ⟨t,ht,hb⟩ := noncoverable_witness hn
  exact Nat.le_trans (bad_cost hb (fun a ha => hp a (ht ha))) (cost_mono ht)

theorem minimizer_shape {s : S Triple} (hp : Proper s) (hn : ¬ Coverable s) (hc : cost s≤42) :
    SingleOverlap s ∨ SingleOverlap (rotate s) ∨ SingleOverlap (rotate (rotate s)) := by
  obtain ⟨t,ht,hb⟩ := noncoverable_witness hn
  have ht' := bad_cost hb (fun a ha => hp a (ht ha))
  have he : t.card=s.card := by
    have hmono := S.card_mono ht
    have hsup := S.card_mono (support_sub ht)
    unfold cost at *; omega
  have hmem := S.mem_of_sub_card_eq ht he
  have htotal : total t=total s := by
    have h1 := S.card_image_congr hmem xy
    have h2 := S.card_image_congr hmem xz
    have h3 := S.card_image_congr hmem yz
    unfold total; omega
  have hbad : Bad s := by unfold Bad at *; omega
  exact equal_bad_shape hbad hp hc

def witness : S Triple := S.ofList BookC3Witness67.witness

theorem witness_proper : Proper witness := by
  intro t ht
  exact BookC3Witness67.witness_proper t (S.mem_ofList.mp ht)

theorem witness_exact : cost witness=42 ∧ Bad witness := by unfold Bad; decide

theorem witness_noncoverable : ¬Coverable witness := by
  intro h; have H := (coverable_iff_hall _).mp h witness (S.sub_refl _)
  have he := witness_exact.2; unfold Bad at he; omega

-- Exact minimum over the literal finite proper triple sets and the literal
-- partition definition of coverability from Zhai's paper.
theorem exact_C3 :
    (∃ s : S Triple, Proper s ∧ ¬Coverable s ∧ cost s=42) ∧
    (∀ s : S Triple, Proper s → ¬Coverable s → 42≤cost s) :=
  ⟨⟨witness,witness_proper,witness_noncoverable,witness_exact.1⟩,fun _ hp hn => cost_noncoverable hp hn⟩

#print axioms coverable_iff_hall
#print axioms cost_noncoverable
#print axioms minimizer_shape
#print axioms witness_exact
#print axioms exact_C3
end BookC3Coverability67

namespace BookC3Set67
namespace S
variable {α : Type u}
theorem exists_avoid_two [DecidableEq α] (s : S α) (a b : α) (hs : 2<s.card) : ∃ c∈s, c≠a ∧ c≠b := by
  apply Classical.byContradiction; intro hn
  have hsub : s⊆union (sing a) (sing b) := by
    intro c hc
    apply mem_union.mpr
    by_cases h : c=a
    · exact Or.inl (mem_sing.mpr h)
    · by_cases h' : c=b
      · exact Or.inr (mem_sing.mpr h')
      · exact False.elim (hn ⟨c,hc,h,h'⟩)
  have he := card_mono hsub
  have hb := card_union_le (sing a) (sing b)
  rw [card_sing,card_sing] at hb; omega
end S
end BookC3Set67

namespace BookC3Coverability67
open BookC3Set67 BookC3Combinatorial67

def FullBox (s : S Triple) : Prop := ∃ A B D : S Nat, ∀ t, t∈s ↔ x t∈A ∧ y t∈B ∧ z t∈D

theorem fullbox_closure {s : S Triple} (h : FullBox s) (t : Triple)
    (hx : x t∈S.image x s) (hy : y t∈S.image y s) (hz : z t∈S.image z s) : t∈s := by
  obtain ⟨A,B,D,H⟩ := h
  obtain ⟨a,ha,he⟩ := S.mem_image.mp hx
  obtain ⟨b,hb,hf⟩ := S.mem_image.mp hy
  obtain ⟨d,hd,hg⟩ := S.mem_image.mp hz
  exact (H t).mpr ⟨he ▸ ((H a).mp ha).1,hf ▸ ((H b).mp hb).2.1,hg ▸ ((H d).mp hd).2.2⟩

theorem overlap_not_box {s : S Triple} (h : SingleOverlap s) : ¬FullBox s := by
  obtain ⟨A,B,D,f,hA,hB,hD,hAB,hO,hS⟩ := h
  have hx : ∀ a∈A, a∈S.image x s := by
    intro a ha
    obtain ⟨b,hb⟩ := S.exists_of_card_pos (show 0<B.card by omega)
    obtain ⟨d,hd,hda,hdb⟩ := S.exists_avoid_two D a b (by omega)
    have hab : a≠b := fun he => hAB a ha (he.symm ▸ hb)
    exact S.mem_image.mpr ⟨(a,b,d),(hS (a,b,d)).mpr ⟨ha,hb,hd,hab,hda.symm,hdb.symm⟩,rfl⟩
  have hy : ∀ b∈B, b∈S.image y s := by
    intro b hb
    obtain ⟨a,ha⟩ := S.exists_of_card_pos (show 0<A.card by omega)
    obtain ⟨d,hd,hda,hdb⟩ := S.exists_avoid_two D a b (by omega)
    have hab : a≠b := fun he => hAB a ha (he.symm ▸ hb)
    exact S.mem_image.mpr ⟨(a,b,d),(hS (a,b,d)).mpr ⟨ha,hb,hd,hab,hda.symm,hdb.symm⟩,rfl⟩
  have hz : ∀ d∈D, d∈S.image z s := by
    intro d hd
    obtain ⟨a,ha,had,_⟩ := S.exists_avoid_two A d d (by omega)
    obtain ⟨b,hb,hbd,_⟩ := S.exists_avoid_two B d d (by omega)
    have hab : a≠b := fun he => hAB a ha (he.symm ▸ hb)
    exact S.mem_image.mpr ⟨(a,b,d),(hS (a,b,d)).mpr ⟨ha,hb,hd,hab,had,hbd⟩,rfl⟩
  intro hbox
  have ho := (hO f).mpr rfl
  rcases ho.2 with hf | hf
  · obtain ⟨b,hb⟩ := S.exists_of_card_pos (show 0<B.card by omega)
    have ht := fullbox_closure hbox (f,b,f) (hx f hf) (hy b hb) (hz f ho.1)
    exact ((hS (f,b,f)).mp ht).2.2.2.2.1 rfl
  · obtain ⟨a,ha⟩ := S.exists_of_card_pos (show 0<A.card by omega)
    have ht := fullbox_closure hbox (a,f,f) (hx a ha) (hy f hf) (hz f ho.1)
    exact ((hS (a,f,f)).mp ht).2.2.2.2.2 rfl

theorem rotate_box {s : S Triple} (h : FullBox s) : FullBox (rotate s) := by
  obtain ⟨A,B,D,H⟩ := h
  refine ⟨B,D,A,?_⟩
  intro t; rw [rotate_mem_iff,H]
  change z t∈A ∧ x t∈B ∧ y t∈D ↔ x t∈B ∧ y t∈D ∧ z t∈A
  constructor
  · rintro ⟨a,b,c⟩; exact ⟨b,c,a⟩
  · rintro ⟨a,b,c⟩; exact ⟨c,a,b⟩

theorem no_minimizing_box {s : S Triple} (hp : Proper s) (hn : ¬Coverable s) (hc : cost s≤42) : ¬ FullBox s := by
  intro hbox
  rcases minimizer_shape hp hn hc with h | h | h
  · exact overlap_not_box h hbox
  · exact overlap_not_box h (rotate_box hbox)
  · exact overlap_not_box h (rotate_box (rotate_box hbox))

-- Universal source full-box claim already fails at three coordinates.
theorem box_counterexample :
    ∃ s : S Triple, Proper s ∧ ¬ Coverable s ∧ cost s=42 ∧
      (∀ t : S Triple, Proper t → ¬Coverable t → FullBox t → 42<cost t) := by
  refine ⟨witness,witness_proper,witness_noncoverable,witness_exact.1,?_⟩
  intro t hp hn hb
  apply Classical.byContradiction; intro hc
  exact no_minimizing_box hp hn (by omega) hb

#print axioms no_minimizing_box
#print axioms box_counterexample
end BookC3Coverability67
