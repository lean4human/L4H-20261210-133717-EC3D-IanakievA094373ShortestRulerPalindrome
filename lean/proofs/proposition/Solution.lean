-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Palindromes.IanakievShortestRulerPalindrome

open D5.S1.Words.Palindromes.IanakievShortestRulerPalindrome

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  exact ⟨F, S, P, result⟩
