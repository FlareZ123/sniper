import CarouselTerminalFull34

namespace CarouselTerminalExact34
open CarouselStarter33 CarouselTerminalFull34

/-- Filtering blocks cannot introduce repeated differences. -/
theorem filter_flatten_sublist {α : Type} (p : List α → Bool) (bs : List (List α)) :
    (bs.filter p).flatten.Sublist bs.flatten := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    by_cases h : p b = true
    · simp [List.filter_cons,h,List.flatten_cons]
      exact ih
    · simp [List.filter_cons,h,List.flatten_cons]
      exact ih.trans (List.sublist_append_right _ _)

/-- A held singleton cannot also occur in any other nonsingleton block. -/
theorem held_not_nonsingleton {bs : List (List Nat)} {d : Nat}
    (hn : bs.flatten.Nodup) (hs : [d]∈bs) :
    d∉(bs.filter (fun b => 1<b.length)).flatten := by
  intro hd
  obtain ⟨b,hb,hm⟩ := List.mem_flatten.mp hd
  have hb' := List.mem_filter.mp hb
  have hlen : 1<b.length := by simpa using hb'.2
  have hne : b≠[d] := by intro he; simp [he] at hlen
  have hp := (List.perm_cons_erase hs).flatten
  have hn' := hp.nodup_iff.mp hn
  change (d::(bs.erase [d]).flatten).Nodup at hn'
  exact (List.nodup_cons.mp hn').1 (List.mem_flatten.mpr
    ⟨b,(List.mem_erase_of_ne hne).mpr hb'.1,hm⟩)

/-- The terminal-three result on the actual repository starter predicate,
    with a proper nonunit divisor ensuring a nonsingleton input block. -/
theorem terminal_three_from_partition {h a z : Nat} {bs : List (List Nat)}
    (hh : 2≤h) (hm3 : (2*h+1)%3≠0)
    (H : StarterPartition (2*h+1) bs)
    (hcomposite : ∃ p, 1<p ∧ p<2*h+1 ∧ p∣2*h+1)
    (hholdN : (holdRows (2*h+1) a z).Nodup)
    (hhold : ∀ d∈holdRows (2*h+1) a z, [d]∈bs)
    (ha3 : a%3≠(2*h+1)%3) (hz3 : z%3=0) :
    ∃ out, StarterPartition (3*(2*h+1)) out := by
  let m := 2*h+1
  let ns := bs.filter (fun b => 1<b.length)
  have hnd : bs.flatten.Nodup := H.1.nodup_iff.mpr List.nodup_range'
  have hns : ns.flatten.Nodup := hnd.sublist (filter_flatten_sublist _ _)
  have hbs : ∀ b∈ns, Starter m b ∧ 1<b.length := by
    intro b hb
    have hb' := List.mem_filter.mp hb
    exact ⟨H.2 b hb'.1,by simpa using hb'.2⟩
  have hf : ∀ d∈D h, d∉ns.flatten → d.gcd m=1 := by
    intro d hd hne
    have hd' := mem_D.mp hd
    obtain ⟨b,hb,hdb⟩ := covered H (by omega : 1≤d) (by omega : d≤(m-1)/2)
    have hbpos := (H.2 b hb).1
    by_cases ht : 1<b.length
    · exact False.elim (hne (List.mem_flatten.mpr ⟨b,List.mem_filter.mpr ⟨hb,by simpa using ht⟩,hdb⟩))
    · exact singletonCoprime (H.2 b hb) (by omega) hdb
  have hnpos : 0<ns.length := by
    obtain ⟨p,hp,hpm,hpd⟩ := hcomposite
    obtain ⟨q,hq⟩ := hpd
    have hq2 : 2≤q := by
      apply Classical.byContradiction; intro hn
      have he : q=0 ∨ q=1 := by omega
      rcases he with he | he <;> simp [he] at hq <;> omega
    have hm : 2*p≤m := by
      have := Nat.mul_le_mul_left p hq2
      omega
    apply Classical.byContradiction; intro hn
    have he : ns=[] := List.eq_nil_of_length_eq_zero (by omega)
    have hu := hf p (mem_D.mpr (by omega)) (by simp [he])
    have hg : p.gcd m=p := Nat.gcd_eq_left_iff_dvd.mpr ⟨q,hq⟩
    omega
  have hh' : ∀ d∈holdRows m a z, d∈D h ∧ d∉ns.flatten := by
    intro d hd
    have hs := H.2 [d] (hhold d hd)
    have hb := hs.2.2.1 d (by simp)
    exact ⟨mem_D.mpr (by omega),held_not_nonsingleton hnd (hhold d hd)⟩
  exact terminal_three hh hm3 hbs hnpos hns hf hholdN hh' ha3 hz3

#print axioms terminal_three_from_partition
end CarouselTerminalExact34
