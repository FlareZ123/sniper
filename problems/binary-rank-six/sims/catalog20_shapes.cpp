#define main rank_six_previous_main
#include "rank_six_lectic142.cpp"
#undef main
#include <map>
int main(int argc,char**argv){assert(argc==2);init();ifstream f(argv[1]);unsigned long long X;int n,m,count=0;vector<pair<Cat,int>> classes;map<pair<int,int>,int> sizes;while(f>>hex>>X>>dec>>n>>m){auto A=reconstruct(X);auto G=signatures({A,m});++sizes[{n,m}];bool found=false;for(auto&[H,k]:classes)if(isomorphic(G,H)||isomorphic(G,signatures({transpose(H.M.a,H.M.cols),(int)H.M.a.size()}))){++k;found=true;break;}if(!found)classes.push_back({move(G),1});++count;}assert(count==190);for(auto [nm,k]:sizes)cerr<<nm.first<<'x'<<nm.second<<' '<<k<<'\n';cerr<<"FULL_CONTEXT_ISOMORPHISM_CLASSES "<<classes.size()<<'\n';for(auto&[G,k]:classes){cerr<<G.M.a.size()<<'x'<<G.M.cols<<" multiplicity "<<k<<'\n';for(auto x:G.M.a)cout<<hex<<x<<' ';cout<<'\n';}}
