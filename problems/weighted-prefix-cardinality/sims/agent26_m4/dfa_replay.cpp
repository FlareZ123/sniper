// Shared-library adapter around the exact coefficient/pressure implementation.
#define main coeff_pressure_main
#include "coeff_pressure.cpp"
#undef main
extern "C" int dfa_data(int n,const int* words,int B,int A,uint64_t* out,uint64_t* py){
 vector<W> v(words,words+n);DFA d(v);auto cap=d.caps(B,A);copy(cap.begin(),cap.end(),out);int i=0;
 for(auto [p,q]:vector<pair<int,int>>{{2,5},{1,2},{11,20},{3,5},{5,8},{2,3},{7,10},{3,4},{4,5}})py[i++]=d.pressure(p,q);return d.states.size();
}
