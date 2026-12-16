#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=unsigned;
int main(int argc,char**argv){
 int q=argc>1?atoi(argv[1]):10; assert(q%2==0&&q>=4&&q<=12); int m=q-1,t=q/2,a=t-1; Mask F=(1u<<q)-1,I=F^1u;
 vector<Mask> inn,out; vector<int> ii(1u<<q,-1),oi(1u<<q,-1); vector<vector<int>> vals(1u<<q);
 for(Mask s=0;s<=F;s++){for(int k=0;k<q;k++)if((s>>k)&1u)vals[s].push_back(k);if(!(s&1)&&__builtin_popcount(s)==a){ii[s]=inn.size();inn.push_back(s);}if(__builtin_popcount(s)==t){oi[s]=out.size();out.push_back(s);}}
 int N=inn.size(),M=out.size(),W=(N+63)/64; vector<vector<uint64_t>> parity(2,vector<uint64_t>(W));
 auto par=[&](Mask s){int p=0;for(int x:vals[s])p^=(x&1);return p;};for(int k=0;k<N;k++)parity[par(inn[k])][k/64]|=1ull<<(k%64);
 auto rot=[&](Mask s,int j){return ((s<<j)|(s>>(q-j)))&F;};
 vector<int> reps;for(int k=0;k<M;k++){Mask s=out[k];bool min=true;for(int j=1;j<q;j++)if(rot(s,j)<s)min=false;if(min)reps.push_back(k);}
 cerr<<"q="<<q<<" N="<<N<<" M="<<M<<" reps="<<reps.size()<<"\n";
 vector<vector<vector<int>>> side(N,vector<vector<int>>(M));
 vector<bool> need(M);for(int p:reps){need[p]=true;need[oi[F^out[p]]]=true;}
 for(int u=0;u<N;u++)for(int p=0;p<M;p++)if(need[p]){
  const auto& d=vals[I^inn[u]]; auto perm=vals[out[p]]; vector<bool> seen(M);
  do{Mask c=0;for(int j=0;j<t;j++)c|=1u<<((perm[j]-d[j]+q)%q);if(__builtin_popcount(c)==t)seen[oi[c]]=true;}while(next_permutation(perm.begin(),perm.end()));
  for(int j=0;j<M;j++)if(seen[j])side[u][p].push_back(j);
 }
 cerr<<"side done\n";
 vector<uint64_t> z((size_t)M*M*W);auto Z=[&](int r,int c){return &z[((size_t)r*M+c)*W];};
 vector<bool> done((size_t)M*M);
 for(int r=0;r<M;r++)for(int c=0;c<M;c++)if(!done[(size_t)r*M+c]){
  uint64_t* zz=Z(r,c);auto perm=vals[out[c]];const auto& rows=vals[out[r]];
  do{Mask d=0;for(int j=0;j<t;j++)d|=1u<<((perm[j]-rows[j]+q)%q);if(!(d&1)&&__builtin_popcount(d)==t){int k=ii[I^d];assert(k>=0);zz[k/64]|=1ull<<(k%64);}}while(next_permutation(perm.begin(),perm.end()));
  for(int j=0;j<q;j++){int rr=oi[rot(out[r],j)],cc=oi[rot(out[c],j)];copy(zz,zz+W,Z(rr,cc));done[(size_t)rr*M+cc]=true;}
 }
 cerr<<"Z done\n";
 long long yes=0,bad=0,invalid=0;vector<int> univR(N,1),univC(N,1),univS(N,1);vector<uint64_t> poss(W);
 for(int u=0;u<N;u++)for(int v=0;v<N;v++){
  fill(poss.begin(),poss.end(),0);int p=par(inn[u])^par(inn[v]);auto& target=parity[p];bool complete=false;
  for(int s:reps){int ss=oi[F^out[s]];
   for(int c:side[u][s]){for(int r:side[v][ss]){
    const uint64_t* zz=Z(oi[F^out[r]],oi[F^out[c]]);complete=true;for(int w=0;w<W;w++){poss[w]|=zz[w];if(poss[w]!=target[w])complete=false;}
    if(complete)break;
   }if(complete)break;}if(complete)break;
  }
  for(int k=0;k<N;k++){bool ok=(poss[k/64]>>(k%64))&1, want=par(inn[k])==p;yes+=ok;if(ok&&!want)invalid++;if(want&&!ok){bad++;univR[u]=univC[v]=univS[k]=0;if(q<=6){cerr<<"bad "<<inn[u]<<" "<<inn[v]<<" "<<inn[k]<<"\n";}}}
 }
 cout<<"q "<<q<<" profiles "<<1LL*N*N*N<<" completed "<<yes<<" missing_parity "<<bad<<" invalid "<<invalid<<"\n";
 for(auto *u:{&univR,&univC,&univS})cout<<"universal profiles "<<accumulate(u->begin(),u->end(),0)<<"\n";
 assert(invalid==0);
}
