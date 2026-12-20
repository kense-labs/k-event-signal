---- MODULE Contract ----
\* sync: 43ba7f8ef5de4156f1d4dbf615dbd4e94d21fbc4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@43ba7f8
\* anchor accepted: verification/model.k:5@43ba7f8
\* anchor post: verification/model.k:5@43ba7f8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,12,14,16,19,20,23,24,26,27,28,30,31,32,37,38,39,40,42,44,45,46,47,48,51,52,53,54,55,56,58,59,60,61,62,63,64}
Observed == {10,12,14,16,19,20,23,24,26,27,28,30,31,32,37,38,39,40,42,44,45,46,47,48,51,52,53,54,55,56,58,59,60,61,62,63,64}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@43ba7f8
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
