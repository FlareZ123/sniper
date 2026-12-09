import Std

namespace MeteredContent2

-- A threshold list bounds the corresponding preference list, in order.
inductive Fits : List Nat → List Nat → Prop
  | nil : Fits [] []
  | cons {c p cs ps} : 0 < p → p ≤ c → Fits cs ps → Fits (c :: cs) (p :: ps)

def popAt {α : Type} : Nat → List α → Option (α × List α)
  | _, [] => none
  | 0, a :: as => some (a,as)
  | i+1, a :: as => (popAt i as).map (fun (b,bs) => (b,a::bs))

def putAt {α : Type} : Nat → α → List α → List α
  | 0, a, as => a :: as
  | _+1, a, [] => [a]
  | i+1, a, b :: bs => b :: putAt i a bs

theorem pop_put {α : Type} (i : Nat) (xs ys : List α) (a : α)
    (h : popAt i xs = some (a,ys)) : putAt i a ys = xs := by
  induction i generalizing xs ys with
  | zero =>
    cases xs with
    | nil => simp [popAt] at h
    | cons x xs =>
      simp [popAt] at h
      rcases h with ⟨rfl,rfl⟩
      rfl
  | succ i ih =>
    cases xs with
    | nil => simp [popAt] at h
    | cons x xs =>
      cases e : popAt i xs with
      | none => simp [popAt,e] at h
      | some z =>
        rcases z with ⟨b,bs⟩
        simp [popAt,e] at h
        rcases h with ⟨rfl,rfl⟩
        simp [putAt,ih xs bs e]

theorem pop_perm {α : Type} (i : Nat) (xs ys : List α) (a : α)
    (h : popAt i xs = some (a,ys)) : (a :: ys).Perm xs := by
  induction i generalizing xs ys with
  | zero => cases xs <;> simp [popAt] at h; obtain ⟨rfl,rfl⟩ := h; exact List.Perm.refl _
  | succ i ih =>
    cases xs with
    | nil => simp [popAt] at h
    | cons x xs =>
      cases e : popAt i xs with
      | none => simp [popAt,e] at h
      | some z =>
        rcases z with ⟨b,bs⟩
        simp [popAt,e] at h
        rcases h with ⟨rfl,rfl⟩
        exact (List.Perm.swap x b bs).trans ((ih xs bs e).cons x)

theorem pop_fit {cs ps ds : List Nat} (i b : Nat)
    (hf : Fits cs ps) (hc : popAt i cs = some (b,ds)) :
    ∃ p qs, popAt i ps = some (p,qs) ∧ 0 < p ∧ p ≤ b ∧ Fits ds qs := by
  induction hf generalizing i ds with
  | nil => cases i <;> simp [popAt] at hc
  | @cons c p cs ps hp hpc hf ih =>
    cases i with
    | zero =>
      simp [popAt] at hc
      rcases hc with ⟨rfl,rfl⟩
      exact ⟨p,ps,rfl,hp,hpc,hf⟩
    | succ i =>
      cases e : popAt i cs with
      | none => simp [popAt,e] at hc
      | some z =>
        rcases z with ⟨x,ys⟩
        simp [popAt,e] at hc
        rcases hc with ⟨rfl,rfl⟩
        obtain ⟨q,qs,hq,hpos,hqb,hfit⟩ := ih i e
        exact ⟨q,p::qs,by simp [popAt,hq],hpos,hqb,Fits.cons hp hpc hfit⟩

-- Choose an available obligation using only the caps and holes, never preferences.
def pivot (H : List Nat) : List Nat → Nat
  | [] => 0
  | c::cs => if H.contains c then 0 else pivot H cs + 1

theorem pivot_available (H cs : List Nat) (hex : ∃ c ∈ cs, c ∈ H) :
    ∃ b ds, popAt (pivot H cs) cs = some (b,ds) ∧ b ∈ H := by
  induction cs with
  | nil => simp at hex
  | cons c cs ih =>
    by_cases hc : c ∈ H
    · exact ⟨c,cs,by simp [pivot,hc,popAt],hc⟩
    · have htail : ∃ b ∈ cs, b ∈ H := by
        obtain ⟨b,hb,hbh⟩ := hex
        rcases List.mem_cons.mp hb with rfl | hb
        · contradiction
        · exact ⟨b,hb,hbh⟩
      obtain ⟨b,ds,hp,hb⟩ := ih htail
      exact ⟨b,c::ds,by simp [pivot,hc,popAt,hp],hb⟩

theorem some_cap_available (cs H B U : List Nat) (hn : cs.Nodup)
    (hs : cs ⊆ U) (hu : U ⊆ H ++ B) (hsize : B.length < cs.length) :
    ∃ c ∈ cs, c ∈ H := by
  classical
  by_cases he : ∃ c ∈ cs, c ∈ H
  · exact he
  · exfalso
    have hsub : cs ⊆ B := by
      intro c hc
      rcases List.mem_append.mp (hu (hs hc)) with hh | hb
      · exact False.elim (he ⟨c,hc,hh⟩)
      · exact hb
    have := hn.length_le_of_subset hsub
    omega

-- If the arrival consumes another obligation h, move that obligation to b.
def exchange (h b : Nat) (cs : List Nat) : List Nat :=
  cs.map (fun x => if x = h then b else x)

theorem exchange_fit (h b : Nat) (hle : h ≤ b) {cs ps : List Nat}
    (hf : Fits cs ps) : Fits (exchange h b cs) ps := by
  induction hf with
  | nil => exact Fits.nil
  | @cons c p cs ps hp hpc hf ih =>
    simp only [exchange,List.map_cons]
    apply Fits.cons hp _ ih
    by_cases e : c = h
    · simp [e]; omega
    · simp [e,hpc]

theorem exchange_inj (h b x y : Nat) (hx : x ≠ b) (hy : y ≠ b)
    (he : (if x=h then b else x) = (if y=h then b else y)) : x=y := by
  by_cases ex : x=h <;> by_cases ey : y=h <;> simp_all

theorem exchange_nodup (h b : Nat) (cs : List Nat) (hn : cs.Nodup) (hb : b ∉ cs) :
    (exchange h b cs).Nodup := by
  induction cs with
  | nil => exact List.nodup_nil
  | cons c cs ih =>
    obtain ⟨hc,hn'⟩ := List.nodup_cons.mp hn
    have hbc : c ≠ b := by intro e; exact hb (by simp [e])
    have hb' : b ∉ cs := by intro e; exact hb (by simp [e])
    simp only [exchange,List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn' hb'⟩
    intro hm
    obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    have hxb : x ≠ b := by intro e; exact hb' (e ▸ hx)
    have heq := exchange_inj h b x c hxb hbc he
    exact hc (heq ▸ hx)

theorem exchange_subset (h b : Nat) (cs U : List Nat) (hc : cs ⊆ U)
    (hb : b ∈ U) (hbc : b ∉ cs) : exchange h b cs ⊆ U.erase h := by
  intro x hx
  obtain ⟨c,hcm,he⟩ := List.mem_map.mp hx
  by_cases e : c = h
  · have hx' : x=b := by simpa [e] using he.symm
    subst x
    have hbne : b ≠ h := by intro heq; exact hbc (by simpa [e,heq] using hcm)
    simpa [e] using (List.mem_erase_of_ne hbne).mpr hb
  · have hx' : x=c := by simpa [e] using he.symm
    subst x
    simpa [e] using (List.mem_erase_of_ne e).mpr (hc hcm)

-- At depth k the universe contains the current holes plus sites still blocked.
-- A successful arrival chooses the least free site >= preference (the concrete
-- instance supplies this property), deletes the chosen site from the universe,
-- and may release a blocked site.  The newly occupied site is never re-released.
structure ReleaseTree (S : Type) where
  sites : S → List Nat
  holes : S → List Nat
  blocked : S → List Nat
  park : S → Nat → Nat
  next : S → Nat → S
  valid : Nat → S → Prop
  cover : ∀ k s, valid (k+1) s → sites s ⊆ holes s ++ blocked s
  fewBlocked : ∀ k s, valid (k+1) s → (blocked s).length < k+1
  parkHole : ∀ k s p b, valid (k+1) s → b ∈ holes s → 0 < p → p ≤ b →
    park s p ∈ holes s
  parkBelow : ∀ k s p b, valid (k+1) s → b ∈ holes s → 0 < p → p ≤ b →
    park s p ≤ b
  nextValid : ∀ k s p b, valid (k+1) s → b ∈ holes s → 0 < p → p ≤ b →
    valid k (next s p)
  nextSites : ∀ k s p b, valid (k+1) s → b ∈ holes s → 0 < p → p ≤ b →
    sites (next s p) = (sites s).erase (park s p)

def succeeds {S : Type} (T : ReleaseTree S) : S → List Nat → Prop
  | _, [] => True
  | s, p::ps => 0 < p ∧ (∃ b ∈ T.holes s, p ≤ b) ∧ succeeds T (T.next s p) ps

def encode {S : Type} (T : ReleaseTree S) : Nat → S → List Nat → List Nat → List Nat
  | 0, _, _, _ => []
  | k+1, s, cs, ps =>
    let i := pivot (T.holes s) cs
    match popAt i cs, popAt i ps with
    | some (b,ds), some (p,qs) =>
      p :: encode T k (T.next s p) (exchange (T.park s p) b ds) qs
    | _,_ => []

def decode {S : Type} (T : ReleaseTree S) : Nat → S → List Nat → List Nat → List Nat
  | 0, _, _, _ => []
  | k+1, s, cs, ws =>
    let i := pivot (T.holes s) cs
    match popAt i cs, ws with
    | some (b,ds), p::qs =>
      putAt i p (decode T k (T.next s p) (exchange (T.park s p) b ds) qs)
    | _,_ => []

theorem encode_correct {S : Type} (T : ReleaseTree S) (k : Nat) (s : S)
    (cs ps : List Nat) (hv : T.valid k s) (hsize : cs.length=k)
    (hn : cs.Nodup) (hsub : cs ⊆ T.sites s) (hf : Fits cs ps) :
    succeeds T s (encode T k s cs ps) ∧
      (encode T k s cs ps).Perm ps ∧ decode T k s cs (encode T k s cs ps) = ps := by
  induction k generalizing s cs ps with
  | zero =>
    have hnil : cs=[] := List.length_eq_zero_iff.mp hsize
    subst cs
    cases hf
    simp [encode,decode,succeeds]
  | succ k ih =>
    have hex := some_cap_available cs (T.holes s) (T.blocked s) (T.sites s) hn hsub
      (T.cover k s hv) (by rw [hsize]; exact T.fewBlocked k s hv)
    obtain ⟨b,ds,hc,hbh⟩ := pivot_available (T.holes s) cs hex
    obtain ⟨p,qs,hp,hpos,hpb,hfit⟩ := pop_fit (pivot (T.holes s) cs) b hf hc
    have hperm := pop_perm (pivot (T.holes s) cs) cs ds b hc
    have hnd := List.nodup_cons.mp (hperm.nodup_iff.mpr hn)
    have hb : b ∈ T.sites s := hsub (hperm.mem_iff.mp (by simp))
    have hdsub : ds ⊆ T.sites s := by
      intro x hx
      exact hsub (hperm.mem_iff.mp (by simp [hx]))
    have hlen : ds.length=k := by
      have he := hperm.length_eq
      simp at he
      omega
    let h := T.park s p
    have hhb : h ≤ b := T.parkBelow k s p b hv hbh hpos hpb
    have hnewValid := T.nextValid k s p b hv hbh hpos hpb
    have hnewSub : exchange h b ds ⊆ T.sites (T.next s p) := by
      rw [T.nextSites k s p b hv hbh hpos hpb]
      exact exchange_subset h b ds _ hdsub hb hnd.1
    have hnewSize : (exchange h b ds).length=k := by simp [exchange,hlen]
    have hnewNodup := exchange_nodup h b ds hnd.2 hnd.1
    have hnewFits := exchange_fit h b hhb hfit
    obtain ⟨hsucc,hpp,hdec⟩ := ih (T.next s p) (exchange h b ds) qs hnewValid hnewSize
      hnewNodup hnewSub hnewFits
    have heq : encode T (k+1) s cs ps = p :: encode T k (T.next s p) (exchange h b ds) qs := by
      simp [encode,hc,hp,h]
    rw [heq]
    refine ⟨⟨hpos,⟨b,hbh,hpb⟩,hsucc⟩, ?_, ?_⟩
    · exact (hpp.cons p).trans (pop_perm (pivot (T.holes s) cs) ps qs p hp)
    · simp [decode,hc,show T.park s p = h from rfl,hdec,pop_put _ _ _ _ hp]

theorem encode_injective {S : Type} (T : ReleaseTree S) (k : Nat) (s : S) (cs ps qs : List Nat)
    (hv : T.valid k s) (hsize : cs.length=k) (hn : cs.Nodup) (hsub : cs ⊆ T.sites s)
    (hp : Fits cs ps) (hq : Fits cs qs) (he : encode T k s cs ps = encode T k s cs qs) : ps=qs := by
  have h1 := (encode_correct T k s cs ps hv hsize hn hsub hp).2.2
  have h2 := (encode_correct T k s cs qs hv hsize hn hsub hq).2.2
  rw [he,h2] at h1
  exact h1.symm

theorem preserves_content {S : Type} (T : ReleaseTree S) (k : Nat) (s : S) (cs ps : List Nat)
    (hv : T.valid k s) (hsize : cs.length=k) (hn : cs.Nodup) (hsub : cs ⊆ T.sites s)
    (hf : Fits cs ps) (p : Nat) : (encode T k s cs ps).count p = ps.count p :=
  (encode_correct T k s cs ps hv hsize hn hsub hf).2.1.count_eq p

#print axioms pop_put
#print axioms pop_perm
#print axioms pop_fit
#print axioms pivot_available
#print axioms some_cap_available
#print axioms exchange_fit
#print axioms exchange_nodup
#print axioms exchange_subset
#print axioms encode_correct
#print axioms encode_injective
#print axioms preserves_content
end MeteredContent2
