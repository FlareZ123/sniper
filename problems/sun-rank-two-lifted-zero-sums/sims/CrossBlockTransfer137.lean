import Std

namespace CrossBlockTransfer137

def total (f : α → Int) (xs : List α) : Int := (xs.map f).sum

@[simp] theorem total_append (f : α → Int) (xs ys : List α) :
    total f (xs ++ ys) = total f xs + total f ys := by
  simp [total, List.map_append, List.sum_append]

theorem transfer
    {α : Type} (res lift : α → Int)
    (a c d : List α) (p : Nat)
    (hcard : a.length = c.length)
    (hresBlock : total res (c ++ d) = 0)
    (hliftBlock : total lift (c ++ d) = 0)
    (hresMatch : total res a = total res c)
    (hshort : ∀ xs, xs.Nodup → xs.length = p → total res xs = 0 → total lift xs = 0)
    (hnd : (a ++ d).Nodup)
    (hsize : (c ++ d).length = p) :
    total lift a = total lift c := by
  have hlen : (a ++ d).length = p := by
    simp only [List.length_append] at hsize ⊢
    omega
  have hresAD : total res (a ++ d) = 0 := by
    simp only [total_append] at hresBlock ⊢
    omega
  have hliftAD : total lift (a ++ d) = 0 := hshort (a ++ d) hnd hlen hresAD
  have hA : total lift a + total lift d = 0 := by simpa using hliftAD
  have hC : total lift c + total lift d = 0 := by simpa using hliftBlock
  omega

theorem replace_one
    {α : Type} (res lift : α → Int)
    (a b : α) (d : List α) (p : Nat)
    (hsize : (b :: d).length = p)
    (hres : total res (b :: d) = 0)
    (hlift : total lift (b :: d) = 0)
    (hsame : res a = res b)
    (hshort : ∀ xs, xs.Nodup → xs.length = p → total res xs = 0 → total lift xs = 0)
    (hnd : (a :: d).Nodup) :
    lift a = lift b := by
  have hlen : (a :: d).length = p := by simp at hsize ⊢; omega
  have hres' : total res (a :: d) = 0 := by simpa [total, hsame] using hres
  have hlift' : total lift (a :: d) = 0 := hshort (a :: d) hnd hlen hres'
  simp only [total] at hlift hlift'
  simp only [List.map_cons, List.sum_cons] at hlift hlift'
  omega

end CrossBlockTransfer137
