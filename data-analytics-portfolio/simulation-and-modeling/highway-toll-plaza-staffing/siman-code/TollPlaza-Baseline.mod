
;
;
;     Model statements for module:  DiscreteProcessing.Create 1 (Cars Arrive)
;

22$           CREATE,        1,SecondstoBaseTime(0.0),Entity 1:SecondstoBaseTime(EXPO(3.04)):NEXT(23$);

23$           ASSIGN:        Cars Arrive.NumberOut=Cars Arrive.NumberOut + 1:NEXT(10$);


;
;
;     Model statements for module:  Decisions.Decide 1 (Needs Change?)
;
10$           BRANCH,        1:
                             With,(40)/100,26$,Yes:
                             Else,27$,Yes;
26$           ASSIGN:        Needs Change?.NumberOut True=Needs Change?.NumberOut True + 1:NEXT(9$);

27$           ASSIGN:        Needs Change?.NumberOut False=Needs Change?.NumberOut False + 1:NEXT(11$);


;
;
;     Model statements for module:  DiscreteProcessing.Assign 1 (ChangeCar)
;
9$            ASSIGN:        Entity.Type=Change Car:
                             CarType=1:NEXT(1$);


;
;
;     Model statements for module:  DiscreteProcessing.PickStation 1 (Pick Change Booth)
;
1$            FINDJ,         1,4:Min(+Pick Change Booth PS(4,J));
32$           ASSIGN:        Pick Change Booth_att=Pick Change Booth PS(1,J);
29$           ROUTE:         0.0,Pick Change Booth_att;


;
;
;     Model statements for module:  DiscreteProcessing.Assign 2 (ExactCar)
;
11$           ASSIGN:        Entity.Type=Exact Car:
                             CarType=2:NEXT(12$);


;
;
;     Model statements for module:  DiscreteProcessing.PickStation 2 (Pick Exact Booth)
;
12$           FINDJ,         1,8:Min(+Pick Exact Booth PS(4,J));
37$           ASSIGN:        Pick Exact Booth_att=Pick Exact Booth PS(1,J);
34$           ROUTE:         0.0,Pick Exact Booth_att;


;
;
;     Model statements for module:  DiscreteProcessing.Station 1
;

0$            STATION,       Booth 1;
40$           DELAY:         0.0,,VA:NEXT(14$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 2 (Booth 1 Process)
;
14$           ASSIGN:        Booth 1 Process.NumberIn=Booth 1 Process.NumberIn + 1:
                             Booth 1 Process.WIP=Booth 1 Process.WIP+1;
44$           QUEUE,         Booth 1 Process.Queue;
43$           SEIZE,         2,VA:
                             Toll Booth 1,1:NEXT(42$);

42$           DELAY:         UNIF(10,13),,VA;
41$           RELEASE:       Toll Booth 1,1;
89$           ASSIGN:        Booth 1 Process.NumberOut=Booth 1 Process.NumberOut + 1:
                             Booth 1 Process.WIP=Booth 1 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Dispose 1 (Dispose 1)
;
13$           ASSIGN:        Dispose 1.NumberOut=Dispose 1.NumberOut + 1;
92$           DISPOSE:       Yes;


;
;
;     Model statements for module:  DiscreteProcessing.Station 2
;

2$            STATION,       Booth 2;
95$           DELAY:         0.0,,VA:NEXT(15$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 3 (Booth 2 Process)
;
15$           ASSIGN:        Booth 2 Process.NumberIn=Booth 2 Process.NumberIn + 1:
                             Booth 2 Process.WIP=Booth 2 Process.WIP+1;
99$           QUEUE,         Booth 2 Process.Queue;
98$           SEIZE,         2,VA:
                             Toll Booth 2,1:NEXT(97$);

97$           DELAY:         UNIF(10,13),,VA;
96$           RELEASE:       Toll Booth 2,1;
144$          ASSIGN:        Booth 2 Process.NumberOut=Booth 2 Process.NumberOut + 1:
                             Booth 2 Process.WIP=Booth 2 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Station 3
;

3$            STATION,       Booth 3;
149$          DELAY:         0.0,,VA:NEXT(16$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 4 (Booth 3 Process)
;
16$           ASSIGN:        Booth 3 Process.NumberIn=Booth 3 Process.NumberIn + 1:
                             Booth 3 Process.WIP=Booth 3 Process.WIP+1;
153$          QUEUE,         Booth 3 Process.Queue;
152$          SEIZE,         2,VA:
                             Toll Booth 3,1:NEXT(151$);

151$          DELAY:         UNIF(10,13),,VA;
150$          RELEASE:       Toll Booth 3,1;
198$          ASSIGN:        Booth 3 Process.NumberOut=Booth 3 Process.NumberOut + 1:
                             Booth 3 Process.WIP=Booth 3 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Station 4
;

4$            STATION,       Booth 4;
203$          DELAY:         0.0,,VA:NEXT(17$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 5 (Booth 4 Process)
;
17$           ASSIGN:        Booth 4 Process.NumberIn=Booth 4 Process.NumberIn + 1:
                             Booth 4 Process.WIP=Booth 4 Process.WIP+1;
207$          QUEUE,         Booth 4 Process.Queue;
206$          SEIZE,         2,VA:
                             Toll Booth 4,1:NEXT(205$);

205$          DELAY:         UNIF(10,13),,VA;
204$          RELEASE:       Toll Booth 4,1;
252$          ASSIGN:        Booth 4 Process.NumberOut=Booth 4 Process.NumberOut + 1:
                             Booth 4 Process.WIP=Booth 4 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Station 5
;

5$            STATION,       Booth 5;
257$          DELAY:         0.0,,VA:NEXT(18$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 6 (Booth 5 Process)
;
18$           ASSIGN:        Booth 5 Process.NumberIn=Booth 5 Process.NumberIn + 1:
                             Booth 5 Process.WIP=Booth 5 Process.WIP+1;
261$          QUEUE,         Booth 5 Process.Queue;
260$          SEIZE,         2,VA:
                             Toll Booth 5,1:NEXT(259$);

259$          DELAY:         UNIF(5,7),,VA;
258$          RELEASE:       Toll Booth 5,1;
306$          ASSIGN:        Booth 5 Process.NumberOut=Booth 5 Process.NumberOut + 1:
                             Booth 5 Process.WIP=Booth 5 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Station 6
;

6$            STATION,       Booth 6;
311$          DELAY:         0.0,,VA:NEXT(19$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 7 (Booth 6 Process)
;
19$           ASSIGN:        Booth 6 Process.NumberIn=Booth 6 Process.NumberIn + 1:
                             Booth 6 Process.WIP=Booth 6 Process.WIP+1;
315$          QUEUE,         Booth 6 Process.Queue;
314$          SEIZE,         2,VA:
                             Toll Booth 6,1:NEXT(313$);

313$          DELAY:         UNIF(5,7),,VA;
312$          RELEASE:       Toll Booth 6,1;
360$          ASSIGN:        Booth 6 Process.NumberOut=Booth 6 Process.NumberOut + 1:
                             Booth 6 Process.WIP=Booth 6 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Station 7
;

7$            STATION,       Booth 7;
365$          DELAY:         0.0,,VA:NEXT(20$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 8 (Booth 7 Process)
;
20$           ASSIGN:        Booth 7 Process.NumberIn=Booth 7 Process.NumberIn + 1:
                             Booth 7 Process.WIP=Booth 7 Process.WIP+1;
369$          QUEUE,         Booth 7 Process.Queue;
368$          SEIZE,         2,VA:
                             Toll Booth 7,1:NEXT(367$);

367$          DELAY:         UNIF(5,7),,VA;
366$          RELEASE:       Toll Booth 7,1;
414$          ASSIGN:        Booth 7 Process.NumberOut=Booth 7 Process.NumberOut + 1:
                             Booth 7 Process.WIP=Booth 7 Process.WIP-1:NEXT(13$);


;
;
;     Model statements for module:  DiscreteProcessing.Station 8
;

8$            STATION,       Booth 8;
419$          DELAY:         0.0,,VA:NEXT(21$);


;
;
;     Model statements for module:  DiscreteProcessing.Process 9 (Booth 8 Process)
;
21$           ASSIGN:        Booth 8 Process.NumberIn=Booth 8 Process.NumberIn + 1:
                             Booth 8 Process.WIP=Booth 8 Process.WIP+1;
423$          QUEUE,         Booth 8 Process.Queue;
422$          SEIZE,         2,VA:
                             Toll Booth 8,1:NEXT(421$);

421$          DELAY:         UNIF(5,7),,VA;
420$          RELEASE:       Toll Booth 8,1;
468$          ASSIGN:        Booth 8 Process.NumberOut=Booth 8 Process.NumberOut + 1:
                             Booth 8 Process.WIP=Booth 8 Process.WIP-1:NEXT(13$);







