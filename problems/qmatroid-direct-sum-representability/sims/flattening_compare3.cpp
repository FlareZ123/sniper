#define main rank8_census_unused_main
#include "rank8_census.cpp"
#undef main
#include "flattening_geometry.cpp"
int main(){setup();realsetup();atomic<int> bad(0),wins(0);double st=omp_get_wtime();
#pragma omp parallel for schedule(static)
 for(int x=1;x<P(16);x++){W a=pack(x);FG::Mat T{};for(int j=0;j<4;j++)for(int i=0;i<4;i++)T[i][j]=at(a,4*j+i);bool r=FG::real(T);if(r)wins++;if(r!=bool(realtab[x])){int n=++bad;if(n<=10){
#pragma omp critical
 {cerr<<"MISMATCH "<<x<<" predicted="<<r<<" actual="<<int(realtab[x])<<" rank="<<FG::rank(T)<<"\n";}}}}
 cerr<<"DONE ternary full compare count="<<P(16)-1<<" real="<<wins<<" mismatches="<<bad<<" seconds="<<omp_get_wtime()-st<<"\n";assert(!bad);}
