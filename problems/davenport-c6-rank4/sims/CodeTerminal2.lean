import Mask96
import CountTerminal132

/-! Adapter from the CRT pair-code certificate to the quotient-profile terminal.
The code sum is exactly the vector total, with repetitions retained. -/
namespace DavenportCodeTerminal2
open DavenportCountTerminal132

theorem code_decode_bound (n : Nat) (h : n<625) : Mask96.code (Mask96.decode n)=n := by
  unfold Mask96.code Mask96.decode
  dsimp
  omega

theorem coord_decode (a k : Nat) (hk : k<4) :
    (Quotient96.coord k (Mask96.decode a)).val=digit a k := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases h with rfl|rfl|rfl|rfl <;> simp [Quotient96.coord,Mask96.decode,digit]

theorem coord_total_decode (l : List Nat) (k : Nat) (hk : k<4) :
    (Quotient96.coord k (Quotient96.total (l.map Mask96.decode))).val=digitSum l k := by
  induction l with
  | nil =>
    have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
    rcases h with rfl|rfl|rfl|rfl <;> rfl
  | cons a l ih =>
    simp only [List.map_cons,Quotient96.total,Quotient96.coord_add,Fin.val_add,ih,coord_decode a k hk]
    unfold digitSum
    simp only [List.map_cons,List.sum_cons]
    omega

theorem sumCode_decode (l : List Nat) :
    Mask96.code (Quotient96.total (l.map Mask96.decode))=sumCode l := by
  have h0 := coord_total_decode l 0 (by decide)
  have h1 := coord_total_decode l 1 (by decide)
  have h2 := coord_total_decode l 2 (by decide)
  have h3 := coord_total_decode l 3 (by decide)
  simp only [Quotient96.coord] at h0 h1 h2 h3
  unfold Mask96.code sumCode
  rw [h0,h1,h2,h3]

theorem singleton_code (a : Nat) (ha : a<625) : sumCode [a]=a := by
  rw [←sumCode_decode]
  change Mask96.code (Quotient96.add (Mask96.decode a) Quotient96.zero)=a
  rw [Quotient96.add_zero,code_decode_bound a ha]

/-- The raw alphabet may include forbidden values; singleton safety removes them.
The full selection is treated separately, using the exact nonforbidden total. -/
theorem filtered_to_quotient (l D F : List Nat) (S : Nat)
    (hl : l.length=13) (hraw : ∀ a∈l,a∈D ++ (0::S::F))
    (hbound : ∀ a∈l,a<625) (hFbound : ∀ a∈F,a<625)
    (ht : sumCode l=S) (hs : Safe (0::S::F) l)
    (hS0 : S≠0) (hSF : S∉F)
    (hexclude : ∀ q : List Quotient96.V, q.length=13 →
      (∀ x∈q,x∈D.map Mask96.decode) → Quotient96.total q=Mask96.decode S →
      Quotient96.FullGood (fun x=>x∈F.map Mask96.decode) q → False) : False := by
  apply hexclude (l.map Mask96.decode)
  · simpa using hl
  · intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    apply List.mem_map.mpr
    refine ⟨a,?_,rfl⟩
    have h := hs [a] (List.singleton_sublist.mpr ha) (by simp) (by simp [hl])
    rw [singleton_code a (hbound a ha)] at h
    exact (List.mem_append.mp (hraw a ha)).resolve_right h
  · rw [←Mask96.decode_code (Quotient96.total (l.map Mask96.decode)),sumCode_decode,ht]
  · intro s hsub hne hbad
    obtain ⟨u,hu,rfl⟩ := List.sublist_map_iff.mp hsub
    have hun : u≠[] := by intro he; exact hne (by simp [he])
    have hf : sumCode u=0 ∨ sumCode u∈F := by
      rcases hbad with hz|hf
      · left; rw [←sumCode_decode,hz]; rfl
      · right
        obtain ⟨a,ha,he⟩ := List.mem_map.mp hf
        rw [←sumCode_decode,←he,code_decode_bound a (hFbound a ha)]
        exact ha
    by_cases hp : u.length<l.length
    · apply hs u hu hun hp
      rcases hf with hz|hf
      · simp [hz]
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hf)
    · have he := hu.eq_of_length_le (by omega)
      subst u
      rw [ht] at hf
      exact hf.elim hS0 hSF

#print axioms code_decode_bound
#print axioms sumCode_decode
#print axioms singleton_code
#print axioms filtered_to_quotient
end DavenportCodeTerminal2
