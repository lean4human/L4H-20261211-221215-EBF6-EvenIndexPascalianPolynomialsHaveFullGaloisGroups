import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Even n →
    let polynomial : Polynomial ℚ :=
      Finset.sum (Finset.range (n + 1)) (fun k =>
        Polynomial.C (Nat.choose n ((n - k) / 2) : ℚ) * Polynomial.X ^ (n - k))
    Nonempty (Polynomial.Gal polynomial ≃* Equiv.Perm (Fin n))
