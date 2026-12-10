#!/bin/bash
set -euo pipefail
# Run in a scratch copy of relative5, retaining ../tracecompressed_fast45.cpp.
# No source downloads, network calls, or non-exact numerical computations.
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-5}
g++ -std=c++20 -O3 -march=native -fopenmp plan5.cpp -o plan5
g++ -std=c++20 -O3 -march=native -fopenmp rel5.cpp -o rel5
g++ -std=c++20 -O3 -march=native -fopenmp coset5.cpp -o coset5
g++ -std=c++20 -O3 -march=native -fopenmp test_coset5.cpp -o test_coset5
./test_coset5
for n in 8 9 10 11; do
 python3 points5.py "$n" "data$n"
 ./plan5 "$n" "data$n"
done
for n in 8 9; do
 ./rel5 left "$n" "data$n"
done
./rel5 rel 8 data8 45501 7 128
./rel5 rel 8 data8 45502 13 128
./rel5 rel 8 data8 45503 17 128
./rel5 rank 8 data8 128 45501 45502 45503 | tee rank8_final.out
grep -F 'rank=4256/4256 bad_sectors=0/' rank8_final.out
./rel5 rel 9 data9 45511 11 128
./rel5 rel 9 data9 45512 17 128
./rel5 rel 9 data9 45513 23 128
./rel5 rel 9 data9 45514 29 128
./rel5 rank 9 data9 128 45511 45512 45513 45514 | tee rank9_final.out
grep -F 'rank=16704/16704 bad_sectors=0/' rank9_final.out
# At n=10 use full sector enumeration, then targeted probes.
seeds=()
for spec in 45521:4411:0 45522:4411:1 45523:4411:2 45524:4411:3 45525:33211:0 45526:33211:7; do
 IFS=: read -r seed sizes sign <<< "$spec"
 ./coset5 probe 10 data10 "$seed" 128 "$sizes" "$sign"
 seeds+=("$seed")
done
./coset5 rank 10 data10 128 "${seeds[@]}" > rank10_six.out
last=rank10_six.out
for spec in 45527:43111:0 45528:43111:1 45529:42211:0 45530:222211:0 45531:222211:15 45532:222211:0 45533:222211:15 45534:222211:0; do
 IFS=: read -r seed sizes sign <<< "$spec"
 bash do_coset.sh 10 data10 "$last" "$sizes" "$sign" "$seed" "${seeds[@]}"
 seeds+=("$seed")
 last=rank10_$seed.out
done
grep -F 'rank=68760/68760 bad_sectors=0/' "$last"
# At n=11 use one representative per trace/sign orbit.
python3 trace_reps.py 11 data11 reps11.out
python3 target_coset.py select 11 data11 data11trace reps11.out
seeds=()
last=all
for spec in 45601:44111:0 45602:44111:3 45603:44111:1 45604:33311:0 45605:43211:1 45606:43211:3 45607:43211:7 45608:332111:0 45609:332111:7 45610:332111:0 45611:332111:7 45612:43211:1 45613:332111:0 45614:332111:7; do
 IFS=: read -r seed sizes sign <<< "$spec"
 bash do_coset.sh 11 data11trace "$last" "$sizes" "$sign" "$seed" "${seeds[@]}"
 seeds+=("$seed")
 last=rank11_$seed.out
done
grep -F 'rank=7403/7403 bad_sectors=0/' "$last"
