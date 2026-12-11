import Target

theorem wishpool_solution : wishpool_target_prop := by
  have hThree : (jacoMaxSet 3).card = 1 := by decide
  have hEleven : (jacoMaxSet 11).card = 1 := by decide
  have hFirst : jacoMaxDeg (3 + 11) ≠ jacoMaxDeg 3 + jacoMaxDeg 11 := by decide
  have hFour : (jacoMaxSet 4).card ≠ 1 := by decide
  have hTen : (jacoMaxSet 10).card ≠ 1 := by decide
  have hSecond : jacoMaxDeg (4 + 10) ≠ jacoMaxDeg 4 + jacoMaxDeg 10 + 1 := by decide
  refine ⟨⟨3, 11, by decide, by decide, by decide, hThree, hEleven, hFirst⟩,
    ⟨4, 10, by decide, by decide, by decide, hFour, hTen, hSecond⟩, ?_⟩
  intro additionLaw
  have h := additionLaw 3 11 (by decide) (by decide) (by decide)
  exact hFirst (by simpa only [ite_eq_left (Or.inl hThree)] using h)
