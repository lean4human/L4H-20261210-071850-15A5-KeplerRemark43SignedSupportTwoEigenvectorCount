import Mathlib

open Matrix
open scoped BigOperators

def keplerTwins {V : Type*} (G : SimpleGraph V) (u v : V) : Prop :=
  ∀ w, w ≠ u → w ≠ v → (G.Adj w u ↔ G.Adj w v)

private theorem keplerTwinsEquivalence {V : Type*} (G : SimpleGraph V) : Equivalence (keplerTwins G) where
  refl _ _ _ _ := Iff.rfl
  symm huv w hwv hwu := (huv w hwu hwv).symm
  trans := by
    intro u v z huv hvz w hwu hwz
    by_cases hwv : w = v
    · subst w
      by_cases huz : u = z
      · subst z
        rfl
      calc
        G.Adj v u ↔ G.Adj u v := G.adj_comm _ _
        _ ↔ G.Adj u z := hvz u hwu.symm huz
        _ ↔ G.Adj z u := G.adj_comm _ _
        _ ↔ G.Adj z v := huv z (Ne.symm huz) hwz.symm
        _ ↔ G.Adj v z := G.adj_comm _ _
    · exact (huv w hwu hwv).trans (hvz w hwv hwz)

def keplerBAlpha {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) : Matrix V V ℝ :=
  α • G.adjMatrix ℝ + (1 - α) • G.lapMatrix ℝ

def keplerClassSetoid {V : Type*} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) : Setoid V where
  r := if α = 1 / 2 then fun u v => G.degree u = G.degree v else keplerTwins G
  iseqv := by
    split
    · exact ⟨fun _ => rfl, Eq.symm, Eq.trans⟩
    · exact keplerTwinsEquivalence G

def keplerIsSignedEigenvector {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) (x : V → ℝ) : Prop :=
  (∃ u v : V, u ≠ v ∧ x u = 1 ∧ x v = -1 ∧ ∀ w, w ≠ u → w ≠ v → x w = 0) ∧
    ∃ eigenvalue : ℝ, keplerBAlpha G α *ᵥ x = eigenvalue • x

def keplerClassGraph {V : Type*} (s : Setoid V) : SimpleGraph V where
  Adj u v := u ≠ v ∧ s.r u v
  symm := ⟨fun _ _ h => ⟨h.1.symm, s.symm h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

abbrev KeplerClass {V : Type*} (s : Setoid V) (q : Quotient s) :=
  {v : V // Quotient.mk s v = q}

open Classical in
noncomputable def keplerClassPairSum {V : Type*} [Fintype V] (s : Setoid V) : ℕ :=
  ∑ q : Quotient s, (Nat.card (KeplerClass s q)).choose 2

def wishpool_target_prop : Prop :=
  ∀ (V : Type*) [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ),
    0 ≤ α → α ≤ 1 →
      Nat.card (keplerClassGraph (keplerClassSetoid G α)).edgeSet =
        keplerClassPairSum (keplerClassSetoid G α) ∧
      Nat.card {x : V → ℝ // keplerIsSignedEigenvector G α x} =
        2 * keplerClassPairSum (keplerClassSetoid G α)
