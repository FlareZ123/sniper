#define main rank8_census_unused_main
#include "rank8_census.cpp"
#undef main
#include "flattening_geometry.cpp"
int main(){setup();if(FG::q==3)realsetup();uint64_t total[5]={},good[5]={};uint64_t n=1;for(int i=0;i<16;i++)n*=FG::q;
#pragma omp parallel for reduction(+:total[:5],good[:5]) schedule(static)
 for(uint64_t a=1;a<n;a++){uint64_t z=a;FG::Mat T{};for(int i=0;i<16;i++){T[i%4][i/4]=z%FG::q;z/=FG::q;}int r=FG::rank(T);total[r]++;bool b=FG::q==3?realtab[a]:FG::real(T);good[r]+=b;}for(int i=1;i<=4;i++)cout<<i<<" "<<total[i]<<" "<<good[i]<<"\n";}
