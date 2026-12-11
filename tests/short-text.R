library(evaldrift)

stopifnot(
  eval_drift("a", "b")$trigram_jaccard == 1,
  eval_drift("no", "yes")$trigram_jaccard == 0,
  eval_drift("yes", "no")$trigram_jaccard == 0,
  eval_drift("", "")$drift == 0,
  eval_drift("", "xyz")$levenshtein_sim == 0,
  eval_drift("xyz", "")$levenshtein_sim == 0,
  eval_drift("你好", "你好")$drift == 0,
  eval_drift("abcd", "abce")$trigram_jaccard == 0.5
)
