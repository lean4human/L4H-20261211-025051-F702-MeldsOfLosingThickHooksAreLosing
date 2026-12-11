import Mathlib

def wishpool_target_prop : Prop :=
  let isThickHook : List ℕ → Prop := fun rows =>
    ∃ r a c b : ℕ,
      a < r ∧ 2 ≤ a ∧ b < c ∧ 2 ≤ b ∧
        rows = List.replicate a c ++ List.replicate (r - a) b
  let meld : List ℕ → List ℕ → List ℕ := fun left right =>
    let offset := left.headD 0
    right.map (fun width => offset + width) ++ left
  let moves : List ℕ → List (List ℕ) := fun rows =>
    let rowMoves := (List.range rows.length).map fun index =>
      rows.take index ++ rows.drop (index + 1)
    let columnMoves := (List.range (rows.headD 0)).map fun index =>
      (rows.map fun width => if index < width then width - 1 else width).filter
        (fun width => decide (0 < width))
    rowMoves ++ columnMoves
  let losingWithFuel : ℕ → List ℕ → Bool := fun fuel =>
    Nat.rec (motive := fun _ => List ℕ → Bool)
      (fun _ => true)
      (fun _ losingSmaller rows => Bool.not ((moves rows).any losingSmaller)) fuel
  let isLosing : List ℕ → Prop := fun rows => losingWithFuel rows.sum rows = true
  ∀ hooks : List (List ℕ),
    (∀ hook ∈ hooks, isThickHook hook ∧ isLosing hook) →
      isLosing (hooks.foldr meld [])
