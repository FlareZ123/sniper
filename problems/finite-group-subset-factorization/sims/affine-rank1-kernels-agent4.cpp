#define main rank_census_main
#include "affine-rank-obstructions-agent4.cpp"
#undef main
#include <string>
int main(){init();int o,pu,n=0;while(cin>>o>>pu){Word w,v;for(int i=0;i<5;i++){char c;cin>>w[i]>>c>>v[i];assert(c==':');}assert(w==orbits[o]);auto A=matrix(w,v);auto Rr=exact(A);auto u=ker1(Rr,A);cout<<pu;for(auto x:u){assert(x>=-24&&x<=24);cout<<' '<<int(x);}cout<<'\n';n++;}cerr<<"KERNEL RECORDS "<<n<<'\n';assert(n==9217);}
