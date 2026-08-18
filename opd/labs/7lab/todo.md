# Лаб7

```
java -jar -Dmode=dual -Dcode=labs/opd/lab7/test.asm bcomp-ng.jar
```

В дуал моде вписываем следующие приколы:

ma 3D
mw 81E1104002

ma E0
mw 80E0101040 -> goto E0

ma E1
mw 0020008010
mw 0001002001
mw 0020E09021
mw 0010004020
mw 80C4101040

! меня попросили только по
3D 81E0104002    if CR(12) = 1 then GOTO RESERVED @ E0 
выполнять синтезированную мной комманду 

