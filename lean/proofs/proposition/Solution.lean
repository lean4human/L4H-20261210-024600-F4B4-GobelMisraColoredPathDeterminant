-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.GobelMisraColoredPathDeterminantRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Combinatorics.GobelMisraColoredPathDeterminantRefutation.result ?_
  intro V E m P Q hDet
  let p : GobelMisraTarget.ColoredPath V E m := ⟨P.vertexColor, P.edgeColor⟩
  let q : GobelMisraTarget.ColoredPath V E m := ⟨Q.vertexColor, Q.edgeColor⟩
  let toUpstream (R : GobelMisraTarget.ColoredPath V E m) :
      D5.S3.Combinatorics.GobelMisraColoredPathDeterminantRefutation.ColoredPath V E m :=
    ⟨R.vertexColor, R.edgeColor⟩
  have hTargetDet : (GobelMisraTarget.concentration p).det =
      (GobelMisraTarget.concentration q).det := hDet
  rcases h V E m p q hTargetDet with hSame | hReflected | hEven | hOdd
  · exact Or.inl (congrArg toUpstream hSame)
  · exact Or.inr (Or.inl (congrArg toUpstream hReflected))
  · exact Or.inr (Or.inr (Or.inl hEven))
  · exact Or.inr (Or.inr (Or.inr hOdd))
