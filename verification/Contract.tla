---- MODULE Contract ----
\* sync: da8890e0510436422cab054e21576929a201a07c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@da8890e
\* anchor accepted: verification/model.k:6@da8890e
\* anchor post: verification/model.k:6@da8890e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,13,14,15}
Observed == {7,8,9,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@da8890e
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
