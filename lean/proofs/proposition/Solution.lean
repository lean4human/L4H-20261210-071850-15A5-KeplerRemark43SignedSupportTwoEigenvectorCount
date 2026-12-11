-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.SpectralGraph.KeplerSupportTwo

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ _ G _ α _ _
  exact D5.S3.Combinatorics.SpectralGraph.KeplerSupportTwo.graphwise_count G α
