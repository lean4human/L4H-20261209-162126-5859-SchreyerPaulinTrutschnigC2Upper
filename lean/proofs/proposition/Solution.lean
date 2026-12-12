-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.Probability.ExtremeValueCopula.SchreyerPaulinTrutschnigC2

open MeasureTheory

private theorem kendallTau_eq_upstream (μ : Measure (ℝ × ℝ)) :
    SchreyerPaulinTrutschnigC2.kendallTau μ = C2Kendall.kendallTau μ := by
  have hcon :
      {p : (ℝ × ℝ) × (ℝ × ℝ) | 0 < (p.1.1 - p.2.1) * (p.1.2 - p.2.2)} =
        C2Kendall.concordance := by
    ext p
    simp only [C2Kendall.concordance, Set.mem_setOf_eq, mul_pos_iff, sub_pos, sub_neg] <;> tauto
  have hdis :
      {p : (ℝ × ℝ) × (ℝ × ℝ) | (p.1.1 - p.2.1) * (p.1.2 - p.2.2) < 0} =
        C2Kendall.discordance := by
    ext p
    simp only [C2Kendall.discordance, Set.mem_setOf_eq, mul_neg_iff, sub_pos, sub_neg] <;> tauto
  unfold SchreyerPaulinTrutschnigC2.kendallTau C2Kendall.kendallTau
  rw [hcon, hdis]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply C2Kendall.result
  intro μ hμ
  have hbound := h μ hμ
  change SchreyerPaulinTrutschnigC2.spearmanRho μ ≤
    C2Kendall.c2Ceiling (SchreyerPaulinTrutschnigC2.kendallTau μ) at hbound
  rw [kendallTau_eq_upstream] at hbound
  exact hbound
