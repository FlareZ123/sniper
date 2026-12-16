#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;
U canon(U m,int n){array<int,9> adj{},color{},next{},p{};for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(m>>(j*(j-1)/2+i)&1){adj[i]|=1<<j;adj[j]|=1<<i;}
 for(int i=0;i<n;i++)color[i]=__builtin_popcount((unsigned)adj[i]);
 for(;;){array<array<int,10>,9> sig{};for(int i=0;i<n;i++){sig[i][0]=color[i];for(int j=0;j<n;j++)if(adj[i]>>j&1)++sig[i][1+color[j]];}iota(p.begin(),p.begin()+n,0);sort(p.begin(),p.begin()+n,[&](int a,int b){return sig[a]<sig[b];});int k=0;next[p[0]]=0;for(int i=1;i<n;i++){if(sig[p[i]]!=sig[p[i-1]])++k;next[p[i]]=k;}bool stable=true;for(int i=0;i<n;i++)for(int j=0;j<i;j++)if((next[i]==next[j])!=(color[i]==color[j]))stable=false;color=next;if(stable)break;}
 vector<pair<int,int>> cells;for(int a=0;a<n;){int b=a+1;while(b<n&&color[p[a]]==color[p[b]])++b;cells.emplace_back(a,b);sort(p.begin()+a,p.begin()+b);a=b;}U best=~U(0);auto walk=[&](auto&&self,int c)->void{if(c==(int)cells.size()){U x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(adj[p[i]]>>p[j]&1)x|=U(1)<<(j*(j-1)/2+i);best=min(best,x);return;}auto [a,b]=cells[c];do self(self,c+1);while(next_permutation(p.begin()+a,p.begin()+b));};walk(walk,0);return best;}
int main(int argc,char**argv){assert(argc==2);int N=stoi(argv[1]);assert(1<=N&&N<=9);set<U> old={0};const int expected[]={0,1,2,4,11,34,156,1044,12346,274668};for(int n=2;n<=N;n++){set<U> fresh;int shift=(n-1)*(n-2)/2;for(U m:old)for(U s=0;s<(U(1)<<(n-1));s++)fresh.insert(canon(m|(s<<shift),n));old.swap(fresh);cerr<<n<<" "<<old.size()<<"\n";assert(old.size()==(size_t)expected[n]);}for(U m:old)cout<<m<<"\n";}
