---- MODULE Contract ----
\* sync: ac4afddfc61435f8828c0c54291c02c203ec886b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@ac4afdd
\* anchor accepted: verification/model.k:5@ac4afdd
\* anchor post: verification/model.k:5@ac4afdd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,6,8,12}
Observed == {1,2,3,4,6,8,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@ac4afdd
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
