#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
int p,u,d,m,N,M,D,K,target;vector<int>sub;int caps[64];vector<pair<int,int>>constraints;int n[8],i[8],quota[8],cutcount[8],bound[5][16],dim[80];uint64_t total=0,bad=0,top=0;unordered_map<uint64_t,bool>memo;vector<int>order;
int F(int m){return 1+(m+1)*(m+1)/4;}
int cap(int q){int a=-1;while(q*F(a+1)<F(m)&&F(a+1)<M/q)++a;assert(a>=0);return a;}
int sumMask(int mask,int *v){int s=0;while(mask){int b=__builtin_ctz(mask);mask&=mask-1;s+=v[b];}return s;}
bool win(int j,uint64_t key){
 if(j==K)return true;
 auto it=memo.find(key);if(it!=memo.end())return it->second;
 int a=(D-K+j)/(p-1);int good[8]={0};
 for(int b:order){if(i[b]>=n[b])continue;bool ok=true;for(int e=1;e<N;e++)if(__builtin_parity(b&e)&&cutcount[e]==quota[e]){ok=false;break;}if(!ok)continue;
  i[b]++;for(int e=1;e<N;e++)if(__builtin_parity(b&e))cutcount[e]++;
  bool w=win(j+1,key+(uint64_t(1)<<(6*b)));
  i[b]--;for(int e=1;e<N;e++)if(__builtin_parity(b&e))cutcount[e]--;
  if(w){good[b]=n[b]-i[b];if(a==0)return memo[key]=true;for(size_t s=0;s<sub.size();s++)if(sumMask(sub[s],good)>bound[a][s])return memo[key]=true;}
 }
 return memo[key]=false;
}
bool game(int k){K=k;memo.clear();return win(0,0);}
void eval(){total++;for(int e=1;e<N;e++){int s=0;for(int b=0;b<N;b++)if(__builtin_parity(b&e))s+=n[b];if(!s)return;quota[e]=(s-1)/2;}
 sort(order.begin(),order.end(),[](int a,int b){return n[a]>n[b];});
 if(game(D)){top++;return;}
 int val=1;for(int k=1;k<D;k++)if(game(k))val+=dim[k];
 if(N*val<target){bad++;cout<<"BAD ";for(int b=0;b<N;b++)cout<<n[b]<<",";cout<<" dim "<<val<<endl;}
 if(total%100000==0)cerr<<"progress "<<total<<" top "<<top<<" bad "<<bad<<endl;
}
void rec(int b,int rem){if(b==N){if(!rem)eval();return;}int hi=min(rem,M/N-1);if(b>=2)hi=min(hi,n[1]);if(b>=3)hi=min(hi,n[2]);if(b>=5)hi=min(hi,n[4]);
 for(auto [s,c]:constraints)if(s>>b&1){int prev=sumMask(s&((1<<b)-1),n);hi=min(hi,c-prev);}
 int lo=max(0,rem-(N-b-1)*(b>=2?n[1]:M/N-1));if(b==N-1)lo=rem;for(int x=lo;x<=hi;x++){n[b]=x;rec(b+1,rem-x);}}
int main(int argc,char**argv){assert(argc==5);p=atoi(argv[1]);u=atoi(argv[2]);d=atoi(argv[3]);m=atoi(argv[4]);N=1<<u;assert(N<=8&&m<64&&d<=3);M=N;for(int j=0;j<d;j++)M*=p;D=(p-1)*d;target=min(F(m),M);for(int s=1;s<(1<<N);s+=2){bool ok=true;for(int b=0;b<N;b++)if(s>>b&1)for(int c=0;c<N;c++)if((s>>c&1)&&!(s>>(b^c)&1))ok=false;if(ok)sub.push_back(s);}sort(sub.begin(),sub.end(),[](int a,int b){return __builtin_popcount(a)>__builtin_popcount(b);});assert(sub.size()<=16);int P=M/N;int lines=(P-1)/(p-1);for(size_t z=0;z<sub.size();z++){int s=sub[z],q=N/__builtin_popcount(s);if(q>1)constraints.push_back({s,cap(q)});constraints.push_back({s,lines*cap(q*P/p)});int powp=P;for(int a=0;a<d;a++,powp/=p)bound[a][z]=a?cap(q*powp):0;}
 vector<int>v={1};for(int j=0;j<d;j++){vector<int>w(v.size()+p-1);for(size_t k=0;k<v.size();k++)for(int l=0;l<p;l++)w[k+l]+=v[k];v=w;}for(int k=0;k<=D;k++)dim[k]=v[k];for(int b=0;b<N;b++)order.push_back(b);rec(0,m);cout<<"p,u,d,m="<<p<<","<<u<<","<<d<<","<<m<<" profiles "<<total<<" top "<<top<<" bad "<<bad<<endl;}
