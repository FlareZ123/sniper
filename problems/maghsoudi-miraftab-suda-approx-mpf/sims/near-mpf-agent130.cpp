// Exhaustive small-order feasibility checker for ordered discrepancy <= budget.
// Compile: g++ -O3 -std=c++17 near-mpf-agent130.cpp -o near_mpf
// Usage: near_mpf path n budget; near_mpf clique n budget; near_mpf bip n budget s
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <string>
using namespace std;
struct Opt{int m,e;};
int n, budget;vector<int>A,B,C;vector<vector<Opt>> opts;vector<int> assigned;uint64_t nodes;
bool rec(int cur,int e){nodes++;if(cur==n)return true;int best=-1,sz=1000000;vector<Opt> cand;for(int j=0;j<n;j++)if(!assigned[j]){vector<Opt> v;for(auto o:opts[j])if(e+o.e<=budget){bool ok=true;for(int k=0;k<n;k++)if(assigned[k]&&((o.m>>k&1)!=(C[k]>>j&1))){ok=false;break;}if(ok)v.push_back(o);}if(v.empty())return false;if((int)v.size()<sz){best=j;sz=v.size();cand=move(v);}}assigned[best]=1;for(auto o:cand){C[best]=o.m;if(rec(cur+1,e+o.e))return true;}assigned[best]=0;return false;}
bool solve(){vector<int> prod(1<<n); // for each column subset, mask of product=1 and multiple entries
vector<int> more(1<<n);for(int m=1;m<(1<<n);m++){int b=__builtin_ctz(m),r=m&(m-1);more[m]=more[r]|(prod[r]&B[b]);prod[m]=prod[r]^B[b];prod[m]&=~more[m];}
// prod bit=exactly1, more bit=>=2; all other 0
opts.assign(n,{});int lower=0;
for(int j=0;j<n;j++){int mn=100;for(int m=0;m<(1<<n);m++)if(!(m>>j&1)){int e=__builtin_popcount((prod[m]^A[j])|more[m]);if(e<=budget){opts[j].push_back({m,e});mn=min(mn,e);}}if(mn==100)return false;lower+=mn;if(lower>budget)return false;sort(opts[j].begin(),opts[j].end(),[](Opt a,Opt b){return a.e<b.e;});}
assigned.assign(n,0);C.assign(n,0);return rec(0,0);}
int main(int argc,char**argv){if(argc<4)return 2;string typ=argv[1];n=atoi(argv[2]);budget=atoi(argv[3]);if(n<2||n>10||budget<0)return 2;A.assign(n,0);auto add=[&](vector<int>&a,int i,int j){a[i]|=1<<j;a[j]|=1<<i;};if(typ=="path"){for(int i=1;i<n;i++)add(A,i-1,i);}else if(typ=="clique"){for(int i=0;i<n;i++)for(int j=0;j<i;j++)add(A,i,j);}else if(typ=="bip"){if(argc<5)return 2;int s=atoi(argv[4]);if(s<1||s>=n)return 2;for(int i=0;i<s;i++)for(int j=s;j<n;j++)add(A,i,j);}else return 2;vector<pair<int,int>>edges;for(int i=0;i<n;i++)for(int j=0;j<i;j++)edges.push_back({i,j});uint64_t all=1ull<<edges.size();B.assign(n,0);for(uint64_t a=0;a<all;a++){if(a){uint64_t diff=a^(a-1);while(diff){int k=__builtin_ctzll(diff);diff&=diff-1;auto[i,j]=edges[k];B[i]^=1<<j;B[j]^=1<<i;}}if(solve()){cout<<"YES n="<<n<<" e<="<<budget<<" B=";for(int x:B)cout<<x<<",";cout<<" C=";for(int x:C)cout<<x<<",";cout<<" nodes="<<nodes<<endl;return 0;}}cout<<"NO n="<<n<<" e<="<<budget<<" tested="<<all<<" nodes="<<nodes<<endl;}
