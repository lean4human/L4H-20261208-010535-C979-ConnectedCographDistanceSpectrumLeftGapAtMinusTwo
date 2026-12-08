import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-- A uniform open interval below `-2` free of distance eigenvalues of connected cographs. -/
def wishpool_target_prop : Prop :=
  ∃ ε : ℝ, 0 < ε ∧
    ∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.Connected →
      IsEmpty (SimpleGraph.pathGraph 4 ↪g G) →
      ∀ lam : ℝ,
        Module.End.HasEigenvalue (Matrix.mulVecLin (fun x y : V => (G.dist x y : ℝ))) lam →
        ¬ (-2 - ε < lam ∧ lam < -2)
