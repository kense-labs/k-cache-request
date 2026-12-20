---- MODULE Contract ----
\* sync: 1e4ba5a848d53388029774f120d3bb4fe17e5f0d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1e4ba5a
\* anchor accepted: verification/model.k:5@1e4ba5a
\* anchor post: verification/model.k:5@1e4ba5a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9,14,15,17,18}
Observed == {5,6,8,9,14,15,17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1e4ba5a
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
