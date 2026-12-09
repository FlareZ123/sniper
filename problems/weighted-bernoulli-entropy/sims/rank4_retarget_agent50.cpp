#define main unsigned_census_main
#include "rank4_full_min_agent50.cpp"
#undef main
int main(int argc,char**argv){assert(argc==5);N=atoi(argv[1]);LIMIT=atoi(argv[4]);read_costs();setup();ifstream f(argv[2]);ofstream o(argv[3]);assert(f&&o);int n;I profiles=0,res=0;while(f>>n){assert(n==N);for(int&i:cnt)f>>i;assert(f&&accumulate(cnt.begin(),cnt.end(),0)==N);profiles++;Model M=init();assert(M.D);if(!bound(M,0,0)){res++;o<<N;for(int x:cnt)o<<' '<<x;o<<'\n';}}cout<<"N "<<N<<" target "<<LIMIT<<" profiles "<<profiles<<" residual "<<res<<endl;}
