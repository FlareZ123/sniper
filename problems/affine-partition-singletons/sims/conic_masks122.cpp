// Enumerate every surviving mask, using A32's exact first/second-jet sieve.
#define main a32_main
#include "conic_mask32.cpp"
#undef main
int main(){init();int k;S s;int cnt[5]{},pos[5]{},num[5]{},ord1[5]{},ord2[5]{};while(cin>>k){for(int&i:s)cin>>i;assert(maxline(s)<=4);Jet J(s);auto C=trace(J);RankDFS F(J,C,1);auto T=tangent(J);T.insert(T.end(),C.begin(),C.end());RankDFS G(J,T,2);cnt[k]++;map<Mask,int>M;for(auto [mask,d]:F.out)M[mask]|=1;for(auto [mask,d]:G.out)M[mask]|=2;pos[k]+=!M.empty();num[k]+=M.size();ord1[k]+=F.nm;ord2[k]+=G.nm;for(auto [mask,o]:M){cout<<k;for(int u:s)cout<<' '<<u;cout<<' '<<mask<<' '<<o<<'\n';}}for(int i=0;i<5;i++)cerr<<i<<" shapes="<<cnt[i]<<" surviving="<<pos[i]<<" masks="<<num[i]<<" ord1="<<ord1[i]<<" ord2="<<ord2[i]<<'\n';}
