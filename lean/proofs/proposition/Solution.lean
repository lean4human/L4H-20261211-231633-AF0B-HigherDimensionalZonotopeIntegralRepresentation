-- trureturing-ref: 8b6d62c04378ade8515cc1f4888657cef36d9217
import Target
import D5.S3.Geometry.Polygons.MehrdadIntegralZonotope

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨p, hp, hneg⟩ :=
    D5.S3.Geometry.Polygons.MehrdadIntegralZonotope.counterexample
      7 2 (by decide) (Or.inl rfl)
  exact hneg (h 7 (by decide) 2 (by decide) p hp)
