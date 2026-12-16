// Exact normalized support-six enumeration for the five-sage interior Gram matrix.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int N=60, M=240, P=1009;
int mod(int x,int p){return (x%p+p)%p;}
int inv(int x){for(int y=1;y<P;y++)if(x*y%P==1)return y;assert(false);return 0;}
constexpr uint64_t lanes(uint64_t a){uint64_t x=0;for(int i=0;i<6;i++)x|=a<<(10*i);return x;}
constexpr uint64_t guard=lanes(512), base=lanes(240), low=lanes(511);
uint64_t add(uint64_t a,uint64_t b){uint64_t s=a+b+guard-base;return (s&low)-(((~s&guard)>>9)*272);}
// Linear modular projection: loss of information can only introduce candidates.
uint64_t rng=0x9e3779b97f4a7c15ULL;
uint64_t next_rand(){rng^=rng>>12;rng^=rng<<25;rng^=rng>>27;return rng*2685821657736338717ULL;}
int main(int argc,char**argv){
 assert(argc==2);int shard=atoi(argv[1]);assert(-1<=shard&&shard<12);
 for(int x=0;x<240;x++)for(int y=0;y<240;y++)assert(add(lanes(x),lanes(y))==lanes((x+y)%240));
 map<array<int,3>,int> index; vector<array<int,3>> triples;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)if(a!=b&&a!=c&&b!=c){int n=index.size(); index[{a,b,c}]=n;triples.push_back({a,b,c});}
 int A[N][N]={}, B[N][N]={}, aug[N][2*N]={};
 array<int,5> s={0,1,2,3,4}; int permutations=0;
 do {int x[3];for(int i=0;i<3;i++)x[i]=index.at({s[i],s[i+1],s[i+2]});for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)A[x[i]][x[j]]++;permutations++;}while(next_permutation(s.begin(),s.end()));
 assert(permutations==120);
 for(int i=0;i<N;i++){assert(accumulate(A[i],A[i]+N,0)==12);for(int j=0;j<N;j++)aug[i][j]=A[i][j];aug[i][N+i]=1;}
 for(int j=0;j<N;j++){int i=j;while(i<N&&!aug[i][j])i++;assert(i<N);for(int k=0;k<2*N;k++)swap(aug[i][k],aug[j][k]);int d=inv(aug[j][j]);for(int k=0;k<2*N;k++)aug[j][k]=aug[j][k]*d%P;for(int r=0;r<N;r++)if(r!=j){int m=aug[r][j];for(int k=0;k<2*N;k++)aug[r][k]=mod(aug[r][k]-m*aug[j][k],P);}}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){assert(aug[i][j]==(i==j));int x=aug[i][j+N]*M%P;B[i][j]=x>P/2?x-P:x;}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){int sum=0;for(int k=0;k<N;k++)sum+=A[i][k]*B[k][j];assert(sum==(i==j?M:0));}
 vector<int> coeff;for(int d=-4;d<=8;d++)if(d)coeff.push_back(d);assert(coeff.size()==12);
 int proj[6][N];for(auto& r:proj)for(auto& x:r)x=next_rand()%M;
 uint64_t sig[N][12],neg[N][12],target=0;
 for(int i=0;i<N;i++)for(int k=0;k<12;k++){sig[i][k]=neg[i][k]=0;for(int l=0;l<6;l++){int v=0;for(int j=0;j<N;j++)v+=proj[l][j]*B[j][i]*coeff[k];int a=mod(v,M);sig[i][k]|=uint64_t(a)<<(10*l);neg[i][k]|=uint64_t(mod(-a,M))<<(10*l);}}
 for(int l=0;l<6;l++){int v=accumulate(proj[l],proj[l]+N,0);target|=uint64_t(mod(160*v,M))<<(10*l);}
 if(shard==-1){
 // The first three support indices are 0,i,j. Store all projected keys,
 // even if equal; the last three indices k,l,m must exceed j.
 unordered_multimap<uint64_t,uint32_t> H;H.reserve(3000000);
 uint64_t left=0,right=0,passed=0,exact=0;
 for(int i=1;i<N-4;i++)for(int j=i+1;j<N-3;j++)for(int a=0;a<12;a++)for(int b=0;b<12;b++)for(int c=0;c<12;c++){
  uint64_t key=add(sig[0][a],add(sig[i][b],sig[j][c]));
  H.emplace(key,((((i*60+j)*12+a)*12+b)*12+c));left++;
 }
 map<uint64_t,set<uint64_t>> by_support;
 for(int k=3;k<N-2;k++)for(int l=k+1;l<N-1;l++)for(int m=l+1;m<N;m++)for(int d=0;d<12;d++)for(int e=0;e<12;e++)for(int f=0;f<12;f++){
  right++;uint64_t key=add(target,add(neg[k][d],add(neg[l][e],neg[m][f])));auto range=H.equal_range(key);
  for(auto it=range.first;it!=range.second;++it){uint32_t t=it->second;int c=t%12;t/=12;int b=t%12;t/=12;int a=t%12;t/=12;int j=t%60;int i=t/60;if(j>=k)continue;passed++;
   array<int,6> ids={0,i,j,k,l,m}, vals={a,b,c,d,e,f};uint64_t u=0,mask=0;bool ok=true;
   for(int r=0;r<N;r++){int v=80;for(int q=0;q<6;q++)v+=B[r][ids[q]]*coeff[vals[q]];if(v!=0&&v!=240){ok=false;break;}if(v==240)u|=uint64_t(1)<<r;}
   if(ok){exact++;for(int q=0;q<6;q++)mask|=uint64_t(1)<<ids[q];by_support[mask].insert(u);}
  }
 }
 cout<<"left "<<left<<" right "<<right<<" projected matches "<<passed<<" exact vectors "<<exact<<" supports "<<by_support.size()<<"\n";
 const uint64_t all=(uint64_t(1)<<60)-1;int joint=0;map<pair<int,int>,int> profile;
 for(auto& [mask,us]:by_support){for(auto u:us)profile[{(int)us.size(),__builtin_popcountll(u)}]++;for(auto u:us)for(auto v:us)if(!(u&v)&&us.count(all^(u|v)))joint++;}
 for(auto [p,n]:profile)cout<<"support multiplicity "<<p.first<<" color size "<<p.second<<" vectors "<<n<<"\n";
 cout<<"ordered 3-color partitions "<<joint<<"\n";
 // Also output support and indicator masks for reproducible downstream tests.
 for(auto& [mask,us]:by_support){cout<<"S "<<mask;for(auto u:us)cout<<" "<<u;cout<<"\n";}
 }else{
 // First four indices 0,i,j,k; last three l,m,n. Hash all possible last triples.
 const size_t CAP=size_t(1)<<27, MASK=CAP-1;
 vector<uint64_t> keys(CAP,UINT64_MAX);vector<uint32_t> vals(CAP);
 auto hash=[](uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};
 uint64_t left=0,right=0,passed=0,exact=0;
 for(int l=4;l<N-2;l++)for(int m=l+1;m<N-1;m++)for(int n=m+1;n<N;n++)for(int e=0;e<12;e++)for(int f=0;f<12;f++)for(int g=0;g<12;g++){
  uint64_t key=add(sig[l][e],add(sig[m][f],sig[n][g]));size_t h=hash(key)&MASK;while(keys[h]!=UINT64_MAX)h=(h+1)&MASK;keys[h]=key;vals[h]=(((((l*60+m)*60+n)*12+e)*12+f)*12+g);right++;
 }
 map<uint64_t,set<uint64_t>> by_support;
 int a=shard;
 for(int i=1;i<N-5;i++)for(int j=i+1;j<N-4;j++)for(int k=j+1;k<N-3;k++)for(int b=0;b<12;b++)for(int c=0;c<12;c++)for(int d=0;d<12;d++){
  left++;uint64_t key=add(target,add(neg[0][a],add(neg[i][b],add(neg[j][c],neg[k][d]))));size_t h=hash(key)&MASK;
  for(;keys[h]!=UINT64_MAX;h=(h+1)&MASK){if(keys[h]!=key)continue;uint32_t t=vals[h];int g=t%12;t/=12;int f=t%12;t/=12;int e=t%12;t/=12;int n=t%60;t/=60;int m=t%60;int l=t/60;if(k>=l)continue;passed++;
   array<int,7> ids={0,i,j,k,l,m,n}, vv={a,b,c,d,e,f,g};uint64_t u=0,mask=0;bool ok=true;
   for(int r=0;r<N;r++){int v=80;for(int q=0;q<7;q++)v+=B[r][ids[q]]*coeff[vv[q]];if(v!=0&&v!=240){ok=false;break;}if(v==240)u|=uint64_t(1)<<r;}
   if(ok){exact++;for(int q=0;q<7;q++)mask|=uint64_t(1)<<ids[q];by_support[mask].insert(u);}
  }
 }
 cout<<"shard "<<shard<<" left "<<left<<" right "<<right<<" projected matches "<<passed<<" exact vectors "<<exact<<" supports "<<by_support.size()<<"\n";
 for(auto& [mask,us]:by_support){cout<<"S "<<mask;for(auto u:us)cout<<" "<<u;cout<<"\n";}
 }
}
