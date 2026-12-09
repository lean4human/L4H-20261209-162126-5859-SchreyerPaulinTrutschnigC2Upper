import Mathlib

open MeasureTheory Set

/-- The uniform marginal law on the real unit interval. -/
noncomputable def SchreyerPaulinTrutschnigC2.uniform01 : Measure ℝ :=
  volume.restrict (Icc 0 1)

/-- A bivariate copula law with a max-stable joint distribution function. -/
def SchreyerPaulinTrutschnigC2.IsMaxStableCopulaLaw (μ : Measure (ℝ × ℝ)) : Prop :=
  IsProbabilityMeasure μ ∧
    μ.map Prod.fst = SchreyerPaulinTrutschnigC2.uniform01 ∧
    μ.map Prod.snd = SchreyerPaulinTrutschnigC2.uniform01 ∧
    ∀ u v r : ℝ, u ∈ Icc 0 1 → v ∈ Icc 0 1 → 0 < r →
      (μ (Iic (u ^ r) ×ˢ Iic (v ^ r))).toReal = (μ (Iic u ×ˢ Iic v)).toReal ^ r

/-- Kendall's tau as signed concordance of two independent draws from the law. -/
noncomputable def SchreyerPaulinTrutschnigC2.kendallTau (μ : Measure (ℝ × ℝ)) : ℝ :=
  ((μ.prod μ) {p | 0 < (p.1.1 - p.2.1) * (p.1.2 - p.2.2)}).toReal -
    ((μ.prod μ) {p | (p.1.1 - p.2.1) * (p.1.2 - p.2.2) < 0}).toReal

/-- Spearman's rho as the normalized mixed moment of the uniform marginals. -/
noncomputable def SchreyerPaulinTrutschnigC2.spearmanRho (μ : Measure (ℝ × ℝ)) : ℝ :=
  12 * (∫ p, p.1 * p.2 ∂μ) - 3

/-- The right-hand inequality of Conjecture (C2) in arXiv:1502.04620v2. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ μ : Measure (ℝ × ℝ), SchreyerPaulinTrutschnigC2.IsMaxStableCopulaLaw μ →
    let t := SchreyerPaulinTrutschnigC2.kendallTau μ
    SchreyerPaulinTrutschnigC2.spearmanRho μ ≤
      3 * t / (2 + t ^ 3) - (1 - t) ^ 2 * t ^ 4 / 3
