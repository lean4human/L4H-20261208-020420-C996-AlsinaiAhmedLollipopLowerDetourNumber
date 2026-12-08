import Mathlib

/-- The clique occupies labels 0 through d, and the tail occupies d through d + n. -/
abbrev LollipopVertex (d n : ℕ) := Fin (d + n + 1)

/-- Attach the n-edge path at the clique vertex with label d. -/
def lollipopGraph (d n : ℕ) : SimpleGraph (LollipopVertex d n) where
  Adj x y :=
    x ≠ y ∧ ((x.val ≤ d ∧ y.val ≤ d) ∨
      (d ≤ x.val ∧ d ≤ y.val ∧ (x.val + 1 = y.val ∨ y.val + 1 = x.val)))
  symm.symm := by
    rintro x y ⟨hne, hc | ht⟩
    · exact ⟨hne.symm, Or.inl ⟨hc.2, hc.1⟩⟩
    · exact ⟨hne.symm, Or.inr ⟨ht.2.1, ht.1, ht.2.2.symm⟩⟩
  loopless.irrefl := by
    intro x h
    exact h.1 rfl

/-- The supremum of native simple-walk edge lengths between two vertices. -/
noncomputable def lollipopDetourDistance {d n : ℕ} (x y : LollipopVertex d n) : ℕ :=
  sSup {k | ∃ p : (lollipopGraph d n).Walk x y, p.IsPath ∧ p.length = k}

/-- Every outside vertex sees distinct detour distances to the members. -/
def lollipopIsDDD {d n : ℕ} (S : Finset (LollipopVertex d n)) : Prop :=
  S.Nonempty ∧ S ≠ Finset.univ ∧
    ∀ w ∉ S, ∀ x ∈ S, ∀ y ∈ S, x ≠ y →
      lollipopDetourDistance w x ≠ lollipopDetourDistance w y

/-- The orders of sets that are maximal by inclusion among detour different-distance sets. -/
def lollipopMaximalOrders (d n : ℕ) : Set ℕ :=
  {r | ∃ S : Finset (LollipopVertex d n), Maximal lollipopIsDDD S ∧ S.card = r}

/-- Alsinai and Ahmed, Problem 4.3, for the lower number of lollipops with clique order d + 1. -/
def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ), 2 ≤ d → 1 ≤ n →
    IsLeast (lollipopMaximalOrders d n)
      (if d = 2 then 2 else if n < d then n + 1 else if n = d then d else 3)
