#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using namespace std;
using R=array<uint32_t,4>;
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R X(R a){return {0U-a[3],a[0],a[1]-3U*a[3],a[2]};}
uint32_t h(R a){return a[0]+151U*a[1]+19087U*a[2]+1021709U*a[3];}
int pop(int s){return __builtin_popcount((unsigned)s);}
int main(int argc,char**argv){
 if(argc!=5)return 2;
 int part=atoi(argv[1]),parts=atoi(argv[2]),limit=atoi(argv[3]),skip=atoi(argv[4]);
 if(part<0||part>=parts||limit<0||skip<0)return 2;
 constexpr int r=15,L=512;
 int rows[r]={127,123,92,127,439,447,87,507,103,102,253,242,287,127,127};for(int &v:rows)v^=511;
 vector<array<int,4>> bases;set<array<int,4>> seen;
 for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)for(int k=j+1;k<r;k++)for(int l=k+1;l<r;l++){
  array<int,4> key{rows[i],rows[j],rows[k],rows[l]};sort(key.begin(),key.end());if(seen.insert(key).second)bases.push_back({i,j,k,l});}
 mt19937 rng(140);shuffle(bases.begin(),bases.end(),rng);
 auto score=[&](auto d){int z=0,tw=0;for(int i:d)z+=pop(rows[i]);for(int i:d)for(int j:d)if(i<j&&rows[i]==rows[j])tw++;return 5*tw-z;};
 stable_sort(bases.begin(),bases.end(),[&](auto a,auto b){return score(a)>score(b);});
 R pow[10][12]{};pow[0][0]={1,0,0,0};for(int k=1;k<=11;k++)pow[0][k]=add(pow[0][k-1],X(pow[0][k-1]));for(int s=1;s<=9;s++)for(int k=0;k<=11;k++)pow[s][k]=X(pow[s-1][k]);
 uint64_t queries=0;int done=0;uint32_t p[5][L],v1[L],v2[L];R z[L];int head[65536],next[L];fill(head,head+65536,-1);vector<int> touched;
 for(size_t id=part+(size_t)skip*parts;id<bases.size()&&done<limit;id+=parts){auto ids=bases[id];
  for(int s=0;s<L;s++){int k=0;for(int i=0;i<r;i++)if(find(ids.begin(),ids.end(),i)==ids.end()&&(s&rows[i])==s)k++;z[s]=pow[pop(s)][k];}
  for(int bit=0;bit<9;bit++)for(int s=0;s<L;s++)if(s&(1<<bit))z[s]=add(z[s],z[s^(1<<bit)]);
  for(int s=0;s<L;s++){R v=z[s];for(int j=0;j<=4;j++){p[j][s]=h(v);v=X(v);}}
  for(int a=0;a<L;a++)for(int b=a;b<L;b++){
   int ab=a&b;uint32_t base=p[0][L-1]+p[1][a]+p[1][b]+p[2][ab];
   for(int s=0;s<L;s++){v1[s]=p[1][s]+p[2][s&a]+p[2][s&b]+p[3][s&ab];v2[s]=p[2][s]+p[3][s&a]+p[3][s&b]+p[4][s&ab];}
   for(int d=b;d<L;d++){int k=v1[d]&65535;if(head[k]<0)touched.push_back(k);next[d]=head[k];head[k]=d;}
   for(int c=b;c<L;c++)for(int t=c;;t=(t-1)&c){uint32_t target=0U-base-v1[c]-v2[t];++queries;for(int d=head[target&65535];d>=c;d=next[d])if(v1[d]==target&&(c&d)==t){cout<<"MODULAR HIT "<<id<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<"\n";return 1;}if(!t)break;}
   for(int k:touched)head[k]=-1;touched.clear();
  }
  ++done;
 }
 cout<<"NO HIT in "<<done<<" of "<<bases.size()<<" distinct bases; queries "<<queries<<"\n";
}
