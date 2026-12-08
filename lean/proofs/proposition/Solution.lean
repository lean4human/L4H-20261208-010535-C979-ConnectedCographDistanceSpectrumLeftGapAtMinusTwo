-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.SpectralGraph.MannaMandalTuraCographDistanceGapRefutation

private theorem uniformGap_iff_upstreamClaim :
    wishpool_target_prop ↔
      D5.S3.Combinatorics.SpectralGraph.MannaMandalTuraCographDistanceGapRefutation.claim :=
  Iff.rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact D5.S3.Combinatorics.SpectralGraph.MannaMandalTuraCographDistanceGapRefutation.result
    (uniformGap_iff_upstreamClaim.mp h)
