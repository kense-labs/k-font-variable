---- MODULE Contract ----
\* sync: 230aa948f38e27df645770c7917068e060f44979
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@230aa94
\* anchor accepted: verification/model.k:5@230aa94
\* anchor post: verification/model.k:5@230aa94
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,10,11,12,14,15,16,18,19,20}
Observed == {6,7,8,10,11,12,14,15,16,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@230aa94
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
