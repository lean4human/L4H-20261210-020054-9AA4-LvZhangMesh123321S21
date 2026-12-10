import Mathlib.Data.Set.Card

/-- S21 shades the lower left 3 by 3 block and cell (3, 3). -/
def lvZhangS21Shaded (col row : ℕ) : Prop :=
  (col ≤ 2 ∧ row ≤ 2) ∨ (col = 3 ∧ row = 3)

/-- Count chosen positions strictly to the left of the other position. -/
def lvZhangS21Column (i j k l : ℕ) : ℕ :=
  (if i < l then 1 else 0) + (if j < l then 1 else 0) + (if k < l then 1 else 0)

/-- Count chosen values strictly below the other value. -/
def lvZhangS21Row (a b c x : ℕ) : ℕ :=
  (if a < x then 1 else 0) + (if b < x then 1 else 0) + (if c < x then 1 else 0)

/-- True selects pattern 123 and false selects pattern 321. -/
def lvZhangS21IsOccurrence (inc : Bool) (p : List ℕ) (t : ℕ × ℕ × ℕ) : Prop :=
  t.1 < t.2.1 ∧ t.2.1 < t.2.2 ∧ t.2.2 < p.length ∧
    (if inc then p.getD t.1 0 < p.getD t.2.1 0 ∧ p.getD t.2.1 0 < p.getD t.2.2 0
      else p.getD t.2.2 0 < p.getD t.2.1 0 ∧ p.getD t.2.1 0 < p.getD t.1 0) ∧
    ∀ l < p.length, l ≠ t.1 → l ≠ t.2.1 → l ≠ t.2.2 →
      ¬ lvZhangS21Shaded (lvZhangS21Column t.1 t.2.1 t.2.2 l)
        (lvZhangS21Row (p.getD t.1 0) (p.getD t.2.1 0) (p.getD t.2.2 0) (p.getD l 0))

/-- Count triples realizing the given mesh pattern. -/
noncomputable def lvZhangS21Occ (inc : Bool) (p : List ℕ) : ℕ :=
  {t | lvZhangS21IsOccurrence inc p t}.ncard

/-- Permutations of 1 through n with the specified pair of occurrence counts. -/
def lvZhangS21Joint (n k l : ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ lvZhangS21Occ true p = k ∧ lvZhangS21Occ false p = l}

/-- Lv and Zhang, Conjecture 2, pair S21, arXiv:2501.00357v3, p. 9. -/
def wishpool_target_prop : Prop :=
  ∀ n k l : ℕ, (lvZhangS21Joint n k l).ncard = (lvZhangS21Joint n l k).ncard
