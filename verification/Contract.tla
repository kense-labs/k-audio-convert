---- MODULE Contract ----
\* sync: b71f59d8ed532b9257d3c50d71b9bbe1dcf95ed8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b71f59d
\* anchor accepted: verification/model.k:5@b71f59d
\* anchor post: verification/model.k:5@b71f59d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,4,5,6}
Observed == {1,2,4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b71f59d
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
