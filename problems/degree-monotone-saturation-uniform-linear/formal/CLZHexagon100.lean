import CLZGirth100

/-! Opposite-vertex obstruction on a hexagon. All four reroutings act on
arbitrary lists of vertices, with no bound on graph order. -/
namespace CLZGirth100
variable {V : Type} {E : V → V → Prop}

theorem from_join {a b : V} {p q : List V}
    (h : From E a (p ++ [b])) (h' : From E b q) :
    From E a (p ++ b :: q) := by
  have h'' : From E a ((p ++ [b]) ++ q) :=
    (from_append a (p ++ [b]) q).2 ⟨h, by simpa [List.getLast?_concat] using h'⟩
  simpa [List.append_assoc] using h''

theorem path_sections {u a b c d : V} {x y z : List V}
    (h : Walk E (u :: (x ++ a :: b :: (y ++ c :: d :: z)))) :
    From E u (x ++ [a]) ∧ E a b ∧ From E b (y ++ [c]) ∧ E c d ∧ From E d z := by
  change From E u (x ++ a :: b :: (y ++ c :: d :: z)) at h
  have h1 : From E u (x ++ [a]) ∧ From E a (b :: (y ++ c :: d :: z)) := by
    have hh := (from_append u (x ++ [a]) (b :: (y ++ c :: d :: z))).1
      (by simpa [List.append_assoc] using h : From E u ((x ++ [a]) ++ b :: (y ++ c :: d :: z)))
    simpa [List.getLast?_concat] using hh
  have h2 : From E b (y ++ [c]) ∧ From E c (d :: z) := by
    have hh := (from_append b (y ++ [c]) (d :: z)).1
      (by simpa [List.append_assoc] using h1.2.2 : From E b ((y ++ [c]) ++ d :: z))
    simpa [List.getLast?_concat] using hh
  exact ⟨h1.1, h1.2.1, h2.1, h2.2.1, h2.2.2⟩

-- The two pairs may be oriented in either direction, and their intervening
-- paths may be empty. Every displayed path is a permutation of v :: P.
theorem hex_reroute_1 (sym : ∀ {a b}, E a b → E b a)
    {u a b c d v : V} {x y z : List V}
    (h : Deleted E v (u :: (x ++ a :: b :: (y ++ c :: d :: z))))
    (hub : E u b) (hav : E a v) (hvd : E v d) : Traceable E := by
  obtain ⟨hx, _, hy, _, hz⟩ := path_sections h.1
  apply deleted_perm_trace h (q := c :: (y.reverse ++ b :: u :: (x ++ a :: v :: d :: z)))
  · classical
    apply List.perm_iff_count.mpr
    intro j
    simp only [List.count_cons, List.count_append, List.count_reverse]
    omega
  · exact from_join (from_reverse sym b c y hy) ⟨sym hub, from_join hx ⟨hav, hvd, hz⟩⟩

theorem hex_reroute_2 (sym : ∀ {a b}, E a b → E b a)
    {u a b c d v : V} {x y z : List V}
    (h : Deleted E v (u :: (x ++ a :: b :: (y ++ d :: c :: z))))
    (huc : E u c) (hva : E v a) (hdv : E d v) : Traceable E := by
  obtain ⟨hx, _, hy, _, hz⟩ := path_sections h.1
  apply deleted_perm_trace h (q := b :: (y ++ d :: v :: a :: (x.reverse ++ u :: c :: z)))
  · classical
    apply List.perm_iff_count.mpr
    intro j
    simp only [List.count_cons, List.count_append, List.count_reverse]
    omega
  · exact from_join hy ⟨hdv, hva, from_join (from_reverse sym u a x hx) ⟨huc,hz⟩⟩

theorem hex_reroute_3 (sym : ∀ {a b}, E a b → E b a)
    {u a b c d v : V} {x y z : List V}
    (h : Deleted E v (u :: (x ++ b :: a :: (y ++ c :: d :: z))))
    (huc : E u c) (hav : E a v) (hvd : E v d) : Traceable E := by
  obtain ⟨hx, _, hy, _, hz⟩ := path_sections h.1
  apply deleted_perm_trace h (q := b :: (x.reverse ++ u :: c :: (y.reverse ++ a :: v :: d :: z)))
  · classical
    apply List.perm_iff_count.mpr
    intro j
    simp only [List.count_cons, List.count_append, List.count_reverse]
    omega
  · exact from_join (from_reverse sym u b x hx)
      ⟨huc, from_join (from_reverse sym a c y hy) ⟨hav,hvd,hz⟩⟩

theorem hex_reroute_4 (sym : ∀ {a b}, E a b → E b a)
    {u a b c d v : V} {x y z : List V}
    (h : Deleted E v (u :: (x ++ b :: a :: (y ++ d :: c :: z))))
    (huc : E u c) (hvd : E v d) : Traceable E := by
  obtain ⟨hx, hba, hy, _, hz⟩ := path_sections h.1
  apply deleted_perm_trace h (q := v :: d :: (y.reverse ++ a :: b :: (x.reverse ++ u :: c :: z)))
  · classical
    apply List.perm_iff_count.mpr
    intro j
    simp only [List.count_cons, List.count_append, List.count_reverse]
    omega
  · exact ⟨hvd, from_join (from_reverse sym a d y hy)
      ⟨sym hba, from_join (from_reverse sym u b x hx) ⟨huc,hz⟩⟩⟩

theorem pair_tail {u a b : V} {t p s : List V}
    (he : u :: t = p ++ a :: b :: s) (hua : u ≠ a) :
    ∃ r, t = r ++ a :: b :: s := by
  cases p with
  | nil => exact False.elim (hua (List.cons.inj he).1)
  | cons q p => exact ⟨p, (List.cons.inj he).2⟩

theorem disjoint_pair_order {a b c d : V} {l p s q t : List V}
    (hp : l = p ++ a :: b :: s) (hq : l = q ++ c :: d :: t)
    (hac : a ≠ c) (hbd : b ≠ c) (_hca : c ≠ a) (hda : d ≠ a) :
    (∃ x y z, l = x ++ a :: b :: (y ++ c :: d :: z)) ∨
    (∃ x y z, l = x ++ c :: d :: (y ++ a :: b :: z)) := by
  induction p generalizing l q with
  | nil =>
    cases q with
    | nil => exact False.elim (hac (List.cons.inj (hp.symm.trans hq)).1)
    | cons h q =>
      have he := (List.cons.inj (hp.symm.trans hq)).2
      cases q with
      | nil => exact False.elim (hbd (List.cons.inj he).1)
      | cons h' q => exact Or.inl ⟨[],q,t,by exact hp.trans (congrArg (fun r => a :: b :: r) (List.cons.inj he).2)⟩
  | cons h p ih =>
    cases q with
    | nil =>
      have he := (List.cons.inj (hq.symm.trans hp)).2
      cases p with
      | nil => exact False.elim (hda (List.cons.inj he).1)
      | cons h' p => exact Or.inr ⟨[],p,s,by exact hq.trans (congrArg (fun r => c :: d :: r) (List.cons.inj he).2)⟩
    | cons h' q =>
      have he := (List.cons.inj (hp.symm.trans hq)).2
      rcases ih (l := p ++ a :: b :: s) (q := q) rfl he with ⟨x,y,z,hh⟩ | ⟨x,y,z,hh⟩
      · exact Or.inl ⟨h :: x,y,z,by simpa only [List.cons_append] using hp.trans (congrArg (fun r => h :: r) hh)⟩
      · exact Or.inr ⟨h :: x,y,z,by simpa only [List.cons_append] using hp.trans (congrArg (fun r => h :: r) hh)⟩

theorem forced_pair (sym : ∀ {a b}, E a b → E b a) (nt : ¬ Traceable E)
    {v a b z : V} {l : List V}
    (h : Deleted E v l) (hav' : a ≠ v) (hav : E a v)
    (hna : ∀ y, E a y → y = v ∨ y = b ∨ y = z) :
    ∃ p s, l = p ++ a :: b :: s ∨ l = p ++ b :: a :: s := by
  obtain ⟨p,s,he | he⟩ := forced_neighbors sym nt h hav' hav hna
  · exact ⟨p,z :: s,Or.inr he⟩
  · exact ⟨p ++ [z],s,Or.inl (by simpa [List.append_assoc] using he)⟩

-- Obtain one of the four orders, then apply the corresponding rerouting.
-- The first/second pair can exchange roles by reflection of the hexagon.
theorem hexagon_no_endpoint (sym : ∀ {a b}, E a b → E b a) (nt : ¬ Traceable E)
    {u a b c d v z₁ z₂ : V}
    (hub : E u b) (huc : E u c) (hav : E a v) (hdv : E d v)
    (hau : u ≠ a) (hbu : u ≠ b) (hcu : u ≠ c) (hdu : u ≠ d)
    (hav' : a ≠ v) (hdv' : d ≠ v)
    (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (hna : ∀ y, E a y → y = v ∨ y = b ∨ y = z₁)
    (hnd : ∀ y, E d y → y = v ∨ y = c ∨ y = z₂) : ¬ Endpoint E v u := by
  rintro ⟨t,h⟩
  obtain ⟨p,s,hp⟩ := forced_pair sym nt h hav' hav hna
  obtain ⟨q,r,hq⟩ := forced_pair sym nt h hdv' hdv hnd
  rcases hp with hp | hp <;> rcases hq with hq | hq
  · obtain ⟨p',hp'⟩ := pair_tail hp hau
    obtain ⟨q',hq'⟩ := pair_tail hq hdu
    rcases disjoint_pair_order hp' hq' had hbd (Ne.symm had) (Ne.symm hac) with ⟨x,y,z,he⟩ | ⟨x,y,z,he⟩
    · exact nt (hex_reroute_2 sym (by simpa only [he] using h) huc (sym hav) hdv)
    · exact nt (hex_reroute_2 sym (by simpa only [he] using h) hub (sym hdv) hav)
  · obtain ⟨p',hp'⟩ := pair_tail hp hau
    obtain ⟨q',hq'⟩ := pair_tail hq hcu
    rcases disjoint_pair_order hp' hq' hac hbc (Ne.symm hac) (Ne.symm had) with ⟨x,y,z,he⟩ | ⟨x,y,z,he⟩
    · exact nt (hex_reroute_1 sym (by simpa only [he] using h) hub hav (sym hdv))
    · exact nt (hex_reroute_4 sym (by simpa only [he] using h) hub (sym hav))
  · obtain ⟨p',hp'⟩ := pair_tail hp hbu
    obtain ⟨q',hq'⟩ := pair_tail hq hdu
    rcases disjoint_pair_order hp' hq' hbd had (Ne.symm hbd) (Ne.symm hbc) with ⟨x,y,z,he⟩ | ⟨x,y,z,he⟩
    · exact nt (hex_reroute_4 sym (by simpa only [he] using h) huc (sym hdv))
    · exact nt (hex_reroute_1 sym (by simpa only [he] using h) huc hdv (sym hav))
  · obtain ⟨p',hp'⟩ := pair_tail hp hbu
    obtain ⟨q',hq'⟩ := pair_tail hq hcu
    rcases disjoint_pair_order hp' hq' hbc hac (Ne.symm hbc) (Ne.symm hbd) with ⟨x,y,z,he⟩ | ⟨x,y,z,he⟩
    · exact nt (hex_reroute_3 sym (by simpa only [he] using h) huc hav (sym hdv))
    · exact nt (hex_reroute_3 sym (by simpa only [he] using h) hub hdv (sym hav))


theorem hexagon_forbidden (sym : ∀ {a b}, E a b → E b a) (hs : EndSat E)
    {u a b c d v za zb zc zd : V}
    (hub : E u b) (huc : E u c) (hav : E a v) (hdv : E d v)
    (huv : u ≠ v) (hnuv : ¬ E u v)
    (hau : u ≠ a) (hbu : u ≠ b) (hcu : u ≠ c) (hdu : u ≠ d)
    (hav' : a ≠ v) (hbv' : b ≠ v) (hcv' : c ≠ v) (hdv' : d ≠ v)
    (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (hna : ∀ y, E a y → y = v ∨ y = b ∨ y = za)
    (hnd : ∀ y, E d y → y = v ∨ y = c ∨ y = zd)
    (hnb : ∀ y, E b y → y = u ∨ y = a ∨ y = zb)
    (hnc : ∀ y, E c y → y = u ∨ y = d ∨ y = zc) : False := by
  rcases hs.2 u v huv hnuv with he | he
  · exact hexagon_no_endpoint sym hs.1 hub huc hav hdv hau hbu hcu hdu hav' hdv' hac had hbc hbd hna hnd he
  · exact hexagon_no_endpoint sym hs.1 (sym hav) (sym hdv) (sym hub) (sym huc)
      (Ne.symm hbv') (Ne.symm hav') (Ne.symm hdv') (Ne.symm hcv')
      (Ne.symm hbu) (Ne.symm hcu) hbd hbc had hac hnb hnc he

#print axioms hexagon_forbidden
end CLZGirth100
