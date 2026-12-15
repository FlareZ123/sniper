#define main rank_six_previous_main
#include "rank_six_lectic142.cpp"
#undef main
int main(int argc,char**argv){assert(argc==3);init();auto cats=catalogue(argv[1]);ifstream f(argv[2]);unsigned long long X;int n,m,count=0,exact20=0;while(f>>hex>>X>>dec>>n>>m){auto A=reconstruct(X);assert((int)A.size()==n);int cols=0;for(auto u:A)cols=max(cols,64-countl_zero(u));assert(cols==m);auto M=signatures(strip({A,m}));bool match20=isomorphic(M,cats[38])||isomorphic(M,cats[39]);if(match20){++exact20;cout<<hex<<X<<dec<<' '<<n<<' '<<m<<'\n';}++count;}assert(count==19002);cerr<<"CAT20_ORBITS "<<exact20<<" of "<<count<<'\n';}
