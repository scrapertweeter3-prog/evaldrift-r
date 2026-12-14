library(evaldrift)

score <- function(w) eval_drift("identical text", "identical text", weights = w)$drift
valid <- c(lev = 0.25, shingle = 0.4, trigram = 0.35)
stopifnot(score(valid) == 0, score(c(shingle = 0, trigram = 0, lev = 1)) == 0)
for (w in list(valid * 2, unname(valid), c(valid, extra = 0),
               c(lev = -1, shingle = 1, trigram = 1), c(lev = Inf, shingle = 0, trigram = 0),
               c(lev = NA_real_, shingle = 0, trigram = 1), c(lev = 0, lev = 0, trigram = 1))) {
  err <- tryCatch({score(w); NULL}, error = identity)
  stopifnot(inherits(err, "error"), grepl("weights", conditionMessage(err)))
}
