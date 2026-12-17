import Mathlib

open scoped BigOperators Classical

noncomputable def SmallPower.index {n : ℕ} (T : SimpleGraph (Fin n)) (a b : ℝ) : ℝ :=
  ∑ v : Fin n, Real.rpow (T.degree v : ℝ) a * Real.rpow ((T.eccent v).toNat : ℝ) b

def SmallPower.feasible (n delta d : ℕ) : Prop :=
  2 ≤ d ∧ d < n ∧ delta - 2 ≤ n - 1 - d ∧
    n - 1 - d ≤ (delta - 2) * (d - 1)

noncomputable def SmallPower.score (n delta d : ℕ) (a b : ℝ) : ℝ :=
  let c := delta - 2
  let extra := n - 1 - d
  2 * Real.rpow (d : ℝ) b +
    ∑ j ∈ Finset.range (d - 1),
      let e := d - (j / 2 + 1)
      let k := min c (extra - c * j)
      Real.rpow ((k + 2 : ℕ) : ℝ) a * Real.rpow (e : ℝ) b +
        (k : ℝ) * Real.rpow ((e + 1 : ℕ) : ℝ) b

def SmallPower.attachment (d c leaf : ℕ) : ℕ :=
  let j := (leaf - (d + 1)) / c
  let offset := j / 2 + 1
  if j % 2 = 0 then offset else d - offset

def SmallPower.pathOrLeafEdge (d c u v : ℕ) : Prop :=
  (v ≤ d ∧ u + 1 = v) ∨ (d < v ∧ u = SmallPower.attachment d c v)

def SmallPower.matches {n : ℕ} (T : SimpleGraph (Fin n)) (delta d : ℕ) : Prop :=
  ∃ label : Fin n ≃ Fin n, ∀ u v : Fin n,
    T.Adj u v ↔
      SmallPower.pathOrLeafEdge d (delta - 2) (label u).val (label v).val ∨
        SmallPower.pathOrLeafEdge d (delta - 2) (label v).val (label u).val

def wishpool_target_prop : Prop :=
  ∀ (n delta : ℕ) (a b : ℝ), 3 ≤ n → 2 ≤ delta → delta ≤ n - 1 →
    a < 0 → 0 < b → b < 1 →
      (∃ d : ℕ, SmallPower.feasible n delta d) ∧
      (∀ d : ℕ, SmallPower.feasible n delta d →
        ∃ T : SimpleGraph (Fin n), T.IsTree ∧ T.maxDegree = delta ∧ T.diam = d ∧
          SmallPower.matches T delta d ∧
          SmallPower.index T a b = SmallPower.score n delta d a b) ∧
      (∀ T : SimpleGraph (Fin n), T.IsTree → T.maxDegree = delta →
        ∀ d : ℕ, SmallPower.feasible n delta d →
          (∀ e : ℕ, SmallPower.feasible n delta e →
            SmallPower.score n delta e a b ≤ SmallPower.score n delta d a b) →
          SmallPower.index T a b ≤ SmallPower.score n delta d a b ∧
          (SmallPower.index T a b = SmallPower.score n delta d a b ↔
            ∃ e : ℕ, SmallPower.feasible n delta e ∧
              SmallPower.score n delta e a b = SmallPower.score n delta d a b ∧
              SmallPower.matches T delta e))
