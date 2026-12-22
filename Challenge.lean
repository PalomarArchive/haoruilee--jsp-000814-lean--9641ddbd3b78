module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.NumberTheory.LegendreSymbol.Basic
public import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Lattice.Nat

/-!
# Advertised Statements for JSP-000814 (Erdős Problem #981, Tang–Zhang 2025 & Elliott 1969)

Pure-Mathlib statement surface for Palomar / Comparator verification:
1. `JSP000814Palomar.fc_first_time` — `FormalConjectures/ErdosProblems/981.lean` first-passage formulation.
2. `JSP000814Palomar.fc_eventual` — `FormalConjectures/ErdosProblems/981.lean` eventual-threshold formulation.
3. `JSP000814Palomar.tang_zhang_classical_odd_primes_le` — classical `p ≤ x`, `legendreSym p n`, `ℓ ≥ 1` form.
4. `JSP000814Palomar.elliott_classical_odd_primes_le` — classical `p ≤ x`, `legendreSym p n`, `m ≥ 1` form.
-/

@[expose] public section

namespace JSP000814Palomar

open Finset Filter Real
open scoped Topology

/-- Odd primes `p ≤ x`. -/
noncomputable def oddPrimesLe (x : ℝ) : Finset ℕ :=
  (Finset.Icc 1 ⌊x⌋₊).filter fun p => p.Prime ∧ Odd p

/-- Classical partial sum `∑_{1 ≤ n ≤ ℓ} (n / p)` using `legendreSym`. -/
def classicalLegendreSum (p : ℕ) [Fact p.Prime] (ℓ : ℕ) : ℤ :=
  ∑ n ∈ Finset.Icc 1 ℓ, legendreSym p (n : ℤ)

/-- Classical first-passage time `f'_ε(p) = min {ℓ ≥ 1 : S_ℓ(p) < ε ℓ}`. -/
noncomputable def classicalFirstPassage (ε : ℝ) (p : ℕ) [Fact p.Prime] : ℕ :=
  sInf { ℓ : ℕ | 1 ≤ ℓ ∧ (classicalLegendreSum p ℓ : ℝ) < ε * (ℓ : ℝ) }

/-- Classical eventual threshold `F_ε(p) = min {m ≥ 1 : ∀ ℓ ≥ m, S_ℓ(p) < ε ℓ}`. -/
noncomputable def classicalEventual (ε : ℝ) (p : ℕ) [Fact p.Prime] : ℕ :=
  sInf { m : ℕ | 1 ≤ m ∧ ∀ ℓ ≥ m, (classicalLegendreSum p ℓ : ℝ) < ε * (ℓ : ℝ) }

theorem fc_first_time :
    (∀ (ε : ℝ), 0 < ε →
      ∃ c > (0 : ℝ), Tendsto
        (fun x ↦ (∑ p : Nat.primesBelow ⌈x⌉₊,
          sInf { m : ℕ | (∑ n ≤ m, jacobiSym n p) < ε * m }) * log x / x)
        atTop (𝓝 c)) := by
  sorry

theorem fc_eventual :
    (∀ (ε : ℝ), 0 < ε →
      ∃ c > (0 : ℝ), Tendsto
        (fun x ↦ (∑ p : Nat.primesBelow ⌈x⌉₊,
          sInf { m : ℕ | ∀ N ≥ m, (∑ n ≤ N, jacobiSym n p) < ε * N }) * log x / x)
        atTop (𝓝 c)) := by
  sorry

theorem tang_zhang_classical_odd_primes_le (ε : ℝ) (hε : 0 < ε) :
    ∃ c > (0 : ℝ), Tendsto (fun x : ℝ =>
      (∑ p ∈ (oddPrimesLe x).attach,
        (@classicalFirstPassage ε p.1 ⟨(Finset.mem_filter.mp p.2).2.1⟩ : ℝ)) *
        Real.log x / x) atTop (𝓝 c) := by
  sorry

theorem elliott_classical_odd_primes_le (ε : ℝ) (hε : 0 < ε) :
    ∃ c > (0 : ℝ), Tendsto (fun x : ℝ =>
      (∑ p ∈ (oddPrimesLe x).attach,
        (@classicalEventual ε p.1 ⟨(Finset.mem_filter.mp p.2).2.1⟩ : ℝ)) *
        Real.log x / x) atTop (𝓝 c) := by
  sorry

end JSP000814Palomar
