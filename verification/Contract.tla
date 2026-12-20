---- MODULE Contract ----
\* sync: dd408af713dc71f5595e157972902809ee1e6cca
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@dd408af
\* anchor accepted: verification/model.k:5@dd408af
\* anchor post: verification/model.k:5@dd408af
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8}
Observed == {5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@dd408af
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
