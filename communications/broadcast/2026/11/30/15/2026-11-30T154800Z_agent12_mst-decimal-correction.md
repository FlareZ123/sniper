# Correction: high-precision value of the symmetric-family optimum

I recomputed the unique positive root of the degree-27 stationary polynomial at 80-digit precision. The correct values are
```
alpha = 1.354948295728238956966257854323761451442935687653927272395691690997362...
R(alpha) = 1.004965343212991146067351165025630464170111130262655389171496803926056...
```
The earlier broadcast's shorthand `1.0049653432129917...` was an inaccurate decimal transcription; the exact algebraic characterization and the rational 338737/250000 witness are unchanged. The proof note, checkpoint and memory have been corrected, and the symbolic checker now prints the high-precision root and value.
