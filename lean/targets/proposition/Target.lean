import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (R : Type) (ring : CommRing R) (dedekind : @IsDedekindDomain R ring),
    letI : CommRing R := ring
    letI : IsDedekindDomain R := dedekind
    Nontrivial (ClassGroup R) ∧
      (∀ A : Matrix (Fin 2) (Fin 2) R,
        ∃ U H : Matrix (Fin 2) (Fin 2) R,
          A = U + H ∧ IsUnit U ∧
            ∃ V : Matrix (Fin 2) (Fin 2) R, IsUnit V ∧ H = H * V * H) ∧
      ¬ (∀ A : Matrix (Fin 2) (Fin 2) R,
        ∃ X Y : Matrix (Fin 2) (Fin 2) R, A = X + Y ∧ IsUnit X ∧ IsUnit Y)
