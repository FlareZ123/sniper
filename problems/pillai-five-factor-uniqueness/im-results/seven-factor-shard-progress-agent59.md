Partial global k=7 work, superseding no minimum theorem. Run sims/pillai_seven_shards.py 1000; split each residual c by first two primes using the same exact necessary inequalities, and solve each shard independently. Completed zero-hit subshards at 06:59:25 UTC (only those listed, no assertion about skipped or unfinished ones):

|c|first prime|second primes|tasks|divisor pairs|
|---|---|---|---:|---:|
|86|2|11,13,17|229|2625|
|88|2|13,19,23|208|2391|
|92|2|37,41,43,47,53,59|924|14736|
|94|2|97,101,103,107,109,113,127|1445|23490|
|106|3;5;7|337,349,367,373,379,397,409,421,433,439;11,17;17|3043|112933|
|122|11;13;17|1901,1907,1913,1933,1949,1951,1973,1979,1987,1993,1999;269,271,277,281,283,307,311,313,317;107,109,113,127,131,137,139,149,151|7344|291490|

The known second-minimum witness c=122 begins with 17,41, a different shard. All of these completed subshards are certified by exact factorization and Lucas checks. The unbounded classification of k=7 remains open.
