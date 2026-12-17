import Mathlib

private def erdos901Colorable {v : ℕ} (k : ℕ) (edges : Finset (Finset (Fin v))) : Prop :=
  ∃ color : Fin v → Fin k,
    ∀ edge ∈ edges, ∃ x ∈ edge, ∃ y ∈ edge, color x ≠ color y

private def erdos901UniformObstruction {v : ℕ} (n : ℕ)
    (edges : Finset (Finset (Fin v))) : Prop :=
  (∀ edge ∈ edges, edge.card = n) ∧ ¬ erdos901Colorable 2 edges

def wishpool_target_prop : Prop :=
  ∀ C : ℝ, ∃ N : ℕ, 2 ≤ N ∧
    ∀ n : ℕ, N ≤ n →
      ∀ (v : ℕ) (edges : Finset (Finset (Fin v))),
        erdos901UniformObstruction n edges →
          C < (edges.card : ℝ) / (2 : ℝ) ^ n
