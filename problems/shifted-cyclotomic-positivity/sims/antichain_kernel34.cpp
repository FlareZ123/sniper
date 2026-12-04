#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint64_t;
int k,N,target;uint64_t visits=0,hard=0;vector<int> fam;vector<U> compatible;int pop[64],dist[64][64];
int greedy(int r){int m=fam.size();U seen=1ull<<r;int sum=pop[fam[r]],d[64];for(int i=0;i<m;i++)d[i]=dist[fam[i]][fam[r]];for(int j=1;j<m;j++){int p=-1;for(int i=0;i<m;i++)if(!(seen>>i&1)&&(p<0||d[i]<d[p]))p=i;sum+=d[p];seen|=1ull<<p;for(int i=0;i<m;i++)if(!(seen>>i&1))d[i]=min(d[i],dist[fam[i]][fam[p]]);}return sum;}
void check(int total){visits++;if(total<=target)return;hard++;int m=fam.size();for(int r=0;r<m;r++)if(greedy(r)<=target)return;cerr<<"FAIL";for(int s:fam)cerr<<' '<<s;cerr<<'\n';exit(1);}
void dfs(U avail,int total){check(total);while(avail){int i=__builtin_ctzll(avail);avail&=avail-1;fam.push_back(i);dfs(avail&compatible[i],total+pop[i]);fam.pop_back();}}
int main(int argc,char**argv){k=argc>1?atoi(argv[1]):6;assert(1<=k&&k<=6);N=1<<k;int t[]={0,1,2,4,7,12,22};target=t[k];compatible.resize(N);for(int i=1;i<N;i++){pop[i]=__builtin_popcount((unsigned)i);for(int j=1;j<N;j++)dist[i][j]=__builtin_popcount((unsigned)(i&~j));for(int j=i+1;j<N;j++)if((i&j)!=i&&(i&j)!=j)compatible[i]|=1ull<<j;}U a=N==64?~1ull:((1ull<<N)-2);dfs(a,0);cout<<"k="<<k<<" antichains="<<visits<<" nontrivial="<<hard<<" upper="<<target<<" PASS\n";}
