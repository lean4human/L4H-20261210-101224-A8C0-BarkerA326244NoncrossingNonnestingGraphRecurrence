import Mathlib

-- Graph definitions adapted from TrureTuring at 1161e97e2525bf5f234321685d4420c8c52f30a4.

/-- The two strict orders for crossing edges in OEIS A326244. -/
def A326244.Crossing {n : ℕ} (e f : Fin n × Fin n) : Prop :=
  (e.1 < f.1 ∧ f.1 < e.2 ∧ e.2 < f.2) ∨
    (f.1 < e.1 ∧ e.1 < f.2 ∧ f.2 < e.2)

/-- The two strict orders for nesting edges in OEIS A326244. -/
def A326244.Nesting {n : ℕ} (e f : Fin n × Fin n) : Prop :=
  (e.1 < f.1 ∧ f.1 < f.2 ∧ f.2 < e.2) ∨
    (f.1 < e.1 ∧ e.1 < e.2 ∧ e.2 < f.2)

/-- Each edge is stored once, as the pair with increasing labels. -/
def A326244.IsAvoiding {n : ℕ} (E : Finset (Fin n × Fin n)) : Prop :=
  (∀ e ∈ E, e.1 < e.2) ∧
    ∀ e ∈ E, ∀ f ∈ E, ¬ A326244.Crossing e f ∧ ¬ A326244.Nesting e f

open scoped Classical in
/-- The count of simple graphs avoiding both orders on the fixed label set. -/
noncomputable def A326244.a (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun E : Finset (Fin n × Fin n) => A326244.IsAvoiding E)).card

/-- Colin Barker's recurrence for OEIS A326244. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n →
    (A326244.a n : ℤ) = 6 * A326244.a (n - 1) - 8 * A326244.a (n - 2) +
      4 * A326244.a (n - 3)
