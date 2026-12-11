import Mathlib

open Topology
open scoped BigOperators ContinuousMap

def wishpool_target_prop : Prop :=
  let consecutive (a b : ℕ) : Prop := a + 1 = b ∨ b + 1 = a
  let sphere (d : ℕ) : Type :=
    ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1)
  let markedPoints (J : Type) (d : J → ℕ) (q : ∀ j, sphere (d j)) :
      PUnit.{1} ⊕ (Σ j : J, sphere (d j)) → Prop :=
    fun x => match x with
      | Sum.inl _ => True
      | Sum.inr ⟨j, p⟩ => p = q j
  let identify (J : Type) (d : J → ℕ) (q : ∀ j, sphere (d j)) :
      (PUnit.{1} ⊕ (Σ j : J, sphere (d j))) →
      (PUnit.{1} ⊕ (Σ j : J, sphere (d j))) → Prop :=
    fun a b => markedPoints J d q a ∧ markedPoints J d q b
  let hasSphereType (X : Type) [TopologicalSpace X] : Prop :=
    ContractibleSpace X ∨
      ∃ (J : Type) (d : J → ℕ) (q : ∀ j, sphere (d j)),
        letI : TopologicalSpace (Quot (identify J d q)) :=
          TopologicalSpace.coinduced (Quot.mk (identify J d q)) inferInstance
        Nonempty (X ≃ₕ Quot (identify J d q))
  ∀ (n m : ℕ), 0 < n → 0 < m →
    ∀ S : Set (Fin n × Fin m), S.Nonempty →
      hasSphereType {x : (Fin n × Fin m) → ℝ //
        (∀ v, 0 ≤ x v) ∧
        (∑ v : Fin n × Fin m, x v) = 1 ∧
        (∀ v, x v ≠ 0 → v ∈ S) ∧
        (∀ u v : Fin n × Fin m, x u ≠ 0 → x v ≠ 0 →
          ¬ (consecutive u.1.val v.1.val ∧ consecutive u.2.val v.2.val))}
