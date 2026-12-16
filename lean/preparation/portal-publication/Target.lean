import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    ∃ color : V ⊕ G.edgeSet → Fin (G.maxDegree + 2),
      (∀ u v, G.Adj u v → color (Sum.inl u) ≠ color (Sum.inl v)) ∧
      (∀ e f : G.edgeSet, e ≠ f →
        (∃ v : V, v ∈ (e : Sym2 V) ∧ v ∈ (f : Sym2 V)) →
        color (Sum.inr e) ≠ color (Sum.inr f)) ∧
      (∀ (v : V) (e : G.edgeSet), v ∈ (e : Sym2 V) →
        color (Sum.inl v) ≠ color (Sum.inr e))
