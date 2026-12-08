-- trureturing-ref: 4ba5dfd8a2eae1889efb6c6b05417ce6d8e3ef83
import Target
import D5.S3.Combinatorics.Graph.Lollipop.DetourDistance

theorem wishpool_solution : wishpool_target_prop := by
  intro d n hd hn
  exact AlsinaiAhmed.Lollipop.lower_detour_different_distance d n hd hn
