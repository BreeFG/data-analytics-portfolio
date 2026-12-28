
;
;
;     Model statements for module:  DiscreteProcessing.Create 1 (Patient Arrives)
;

12$           CREATE,        1,MinutesToBaseTime(0.0),Patient:MinutesToBaseTime(EXPO(5.95)):NEXT(13$);

13$           ASSIGN:        Patient Arrives.NumberOut=Patient Arrives.NumberOut + 1:NEXT(0$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 1 (Sign In)
;
0$            ASSIGN:        Sign In.NumberIn=Sign In.NumberIn + 1:
                             Sign In.WIP=Sign In.WIP+1;
45$           STACK,         1:Save:NEXT(19$);

19$           QUEUE,         Sign In.Queue;
18$           SEIZE,         2,VA:
                             Receptionist,1:NEXT(17$);

17$           DELAY:         Triangular(1,4,8),,VA:NEXT(60$);

60$           ASSIGN:        Sign In.WaitTime=Sign In.WaitTime + Diff.WaitTime;
24$           TALLY:         Sign In.WaitTimePerEntity,Diff.WaitTime,1;
26$           TALLY:         Sign In.TotalTimePerEntity,Diff.StartTime,1;
50$           ASSIGN:        Sign In.VATime=Sign In.VATime + Diff.VATime;
51$           TALLY:         Sign In.VATimePerEntity,Diff.VATime,1;
16$           RELEASE:       Receptionist,1;
65$           STACK,         1:Destroy:NEXT(64$);

64$           ASSIGN:        Sign In.NumberOut=Sign In.NumberOut + 1:
                             Sign In.WIP=Sign In.WIP-1:NEXT(1$);


;
;
;     Model statements for module:  Decisions.Decide 1 (After Sign In)
;
1$            BRANCH,        1:
                             With,(98.88)/100,67$,Yes:
                             Else,68$,Yes;
67$           ASSIGN:        After Sign In.NumberOut True=After Sign In.NumberOut True + 1:NEXT(2$);

68$           ASSIGN:        After Sign In.NumberOut False=After Sign In.NumberOut False + 1:NEXT(4$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 2 (Nurses Station)
;
2$            ASSIGN:        Nurses Station.NumberIn=Nurses Station.NumberIn + 1:
                             Nurses Station.WIP=Nurses Station.WIP+1;
98$           STACK,         1:Save:NEXT(72$);

72$           QUEUE,         Nurses Station.Queue;
71$           SEIZE,         2,VA:
                             Nurse,1:NEXT(70$);

70$           DELAY:         Triangular(2,5,7),,VA:NEXT(113$);

113$          ASSIGN:        Nurses Station.WaitTime=Nurses Station.WaitTime + Diff.WaitTime;
77$           TALLY:         Nurses Station.WaitTimePerEntity,Diff.WaitTime,1;
79$           TALLY:         Nurses Station.TotalTimePerEntity,Diff.StartTime,1;
103$          ASSIGN:        Nurses Station.VATime=Nurses Station.VATime + Diff.VATime;
104$          TALLY:         Nurses Station.VATimePerEntity,Diff.VATime,1;
69$           RELEASE:       Nurse,1;
118$          STACK,         1:Destroy:NEXT(117$);

117$          ASSIGN:        Nurses Station.NumberOut=Nurses Station.NumberOut + 1:
                             Nurses Station.WIP=Nurses Station.WIP-1:NEXT(3$);


;
;
;     Model statements for module:  Decisions.Decide 2 (After Nurse)
;
3$            BRANCH,        1:
                             With,(91.67)/100,120$,Yes:
                             Else,121$,Yes;
120$          ASSIGN:        After Nurse.NumberOut True=After Nurse.NumberOut True + 1:NEXT(4$);

121$          ASSIGN:        After Nurse.NumberOut False=After Nurse.NumberOut False + 1:NEXT(8$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 3 (Exam Room)
;
4$            ASSIGN:        Exam Room.NumberIn=Exam Room.NumberIn + 1:
                             Exam Room.WIP=Exam Room.WIP+1;
151$          STACK,         1:Save:NEXT(125$);

125$          QUEUE,         Exam Room.Queue;
124$          SEIZE,         2,VA:
                             Doctor,1:NEXT(123$);

123$          DELAY:         Triangular(4,7,13),,VA:NEXT(166$);

166$          ASSIGN:        Exam Room.WaitTime=Exam Room.WaitTime + Diff.WaitTime;
130$          TALLY:         Exam Room.WaitTimePerEntity,Diff.WaitTime,1;
132$          TALLY:         Exam Room.TotalTimePerEntity,Diff.StartTime,1;
156$          ASSIGN:        Exam Room.VATime=Exam Room.VATime + Diff.VATime;
157$          TALLY:         Exam Room.VATimePerEntity,Diff.VATime,1;
122$          RELEASE:       Doctor,1;
171$          STACK,         1:Destroy:NEXT(170$);

170$          ASSIGN:        Exam Room.NumberOut=Exam Room.NumberOut + 1:
                             Exam Room.WIP=Exam Room.WIP-1:NEXT(6$);


;
;
;     Model statements for module:  DiscreteProcessing.Assign 1 (Count Exam Visit)
;
6$            ASSIGN:        Exam Visit=Exam Visit +1:NEXT(5$);


;
;
;     Model statements for module:  Decisions.Decide 3 (After Exam)
;
5$            BRANCH,        1:
                             With,(4.28)/100,2$,Yes:
                             With,(47.06)/100,4$,Yes:
                             With,(2.14)/100,8$,Yes:
                             Else,7$,Yes;

;
;
;     Model statements for module:  DiscreteProcessing.Process 4 (Check out)
;
7$            ASSIGN:        Check out.NumberIn=Check out.NumberIn + 1:
                             Check out.WIP=Check out.WIP+1;
204$          STACK,         1:Save:NEXT(178$);

178$          QUEUE,         Check out.Queue;
177$          SEIZE,         2,VA:
                             Checkout Clerk,1:NEXT(176$);

176$          DELAY:         Triangular(3,5,8),,VA:NEXT(219$);

219$          ASSIGN:        Check out.WaitTime=Check out.WaitTime + Diff.WaitTime;
183$          TALLY:         Check out.WaitTimePerEntity,Diff.WaitTime,1;
185$          TALLY:         Check out.TotalTimePerEntity,Diff.StartTime,1;
209$          ASSIGN:        Check out.VATime=Check out.VATime + Diff.VATime;
210$          TALLY:         Check out.VATimePerEntity,Diff.VATime,1;
175$          RELEASE:       Checkout Clerk,1;
224$          STACK,         1:Destroy:NEXT(223$);

223$          ASSIGN:        Check out.NumberOut=Check out.NumberOut + 1:
                             Check out.WIP=Check out.WIP-1:NEXT(10$);


;
;
;     Model statements for module:  InputOutput.Record 1
;
10$           DELAY:         0.0,,Other:NEXT(227$);

227$          TALLY:         Exam Visit per Patient,Exam Visit,1:NEXT(226$);

226$          DELAY:         0.0,,Other:NEXT(11$);


;
;
;     Model statements for module:  DiscreteProcessing.Dispose 1 (Patient Leaves)
;
11$           ASSIGN:        Patient Leaves.NumberOut=Patient Leaves.NumberOut + 1;
228$          DISPOSE:       Yes;


;
;
;     Model statements for module:  DiscreteProcessing.Process 5 (Lab XRay)
;
8$            ASSIGN:        Lab XRay.NumberIn=Lab XRay.NumberIn + 1:
                             Lab XRay.WIP=Lab XRay.WIP+1;
258$          STACK,         1:Save:NEXT(232$);

232$          QUEUE,         Lab XRay.Queue;
231$          SEIZE,         2,VA:
                             Lab Tech,1:NEXT(230$);

230$          DELAY:         Triangular(15,23,38),,VA:NEXT(273$);

273$          ASSIGN:        Lab XRay.WaitTime=Lab XRay.WaitTime + Diff.WaitTime;
237$          TALLY:         Lab XRay.WaitTimePerEntity,Diff.WaitTime,1;
239$          TALLY:         Lab XRay.TotalTimePerEntity,Diff.StartTime,1;
263$          ASSIGN:        Lab XRay.VATime=Lab XRay.VATime + Diff.VATime;
264$          TALLY:         Lab XRay.VATimePerEntity,Diff.VATime,1;
229$          RELEASE:       Lab Tech,1;
278$          STACK,         1:Destroy:NEXT(277$);

277$          ASSIGN:        Lab XRay.NumberOut=Lab XRay.NumberOut + 1:
                             Lab XRay.WIP=Lab XRay.WIP-1:NEXT(9$);


;
;
;     Model statements for module:  Decisions.Decide 4 (After Lab)
;
9$            BRANCH,        1:
                             With,(83.33)/100,280$,Yes:
                             Else,281$,Yes;
280$          ASSIGN:        After Lab.NumberOut True=After Lab.NumberOut True + 1:NEXT(4$);

281$          ASSIGN:        After Lab.NumberOut False=After Lab.NumberOut False + 1:NEXT(7$);







