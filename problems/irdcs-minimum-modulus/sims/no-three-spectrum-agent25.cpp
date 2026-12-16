// Exact finite spectrum of IRDCS avoiding multiples of 3, n=2..40.
// Every negative return exhausts the full exact-cover recursion; no cutoff.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std; using U=uint64_t;
const int W=256;
struct Row{int m,r;U pts;int sz;};
struct Bits{array<U,W>a{};void set(int i){a[i>>6]|=1ull<<(i&63);}};
int N,K;vector<Row> R;vector<Bits> col,mod,conf;vector<int> sol;U nodes=0;
Bits operator&(const Bits&a,const Bits&b){Bits c;for(int i=0;i<K;i++)c.a[i]=a.a[i]&b.a[i];return c;}
Bits minusb(const Bits&a,const Bits&b){Bits c;for(int i=0;i<K;i++)c.a[i]=a.a[i]&~b.a[i];return c;}
int cntand(const Bits&a,const Bits&b,int best){int s=0;for(int i=0;i<K;i++){s+=__builtin_popcountll(a.a[i]&b.a[i]);if(s>=best)return s;}return s;}
bool dfs(U rem,const Bits&av){if(!rem)return true;nodes++;int best=1000000,pi=-1;
 for(int p=0;p<N;p++)if((rem>>p)&1){int s=cntand(av,col[p],best);if(s<best){best=s;pi=p;if(!s)return false;if(s==1)break;}}
 auto bs=av&col[pi];for(int w=0;w<K;w++){U v=bs.a[w];while(v){int i=64*w+__builtin_ctzll(v);v&=v-1;sol.push_back(i);if(dfs(rem&~R[i].pts,minusb(av,conf[i])))return true;sol.pop_back();}}return false;}
bool solve(int n){N=n;R.clear();col.clear();mod.clear();conf.clear();sol.clear();nodes=0;
 for(int m=2;m<N;m++){if(m%3==0)continue;for(int r=0;r<m&&r+m<N;r++){U s=0;int sz=0;for(int j=r;j<N;j+=m){s|=U(1)<<j;sz++;}R.push_back({m,r,s,sz});}}
 sort(R.begin(),R.end(),[](auto a,auto b){return tie(a.sz,a.m,a.r)>tie(b.sz,b.m,b.r);});K=(R.size()+63)/64;assert(K<=W);col.resize(N);mod.resize(N);conf.resize(R.size());Bits av;
 for(int i=0;i<(int)R.size();i++){av.set(i);auto r=R[i];mod[r.m].set(i);for(int p=0;p<N;p++)if((r.pts>>p)&1)col[p].set(i);}
 for(int i=0;i<(int)R.size();i++){auto r=R[i];conf[i]=mod[r.m];for(int p=0;p<N;p++)if((r.pts>>p)&1)for(int w=0;w<K;w++)conf[i].a[w]|=col[p].a[w];}
 bool ok=dfs((U(1)<<N)-1,av);cout<<n<<" "<<(ok?"SAT":"UNSAT")<<" "<<nodes;
 if(ok){vector<int>hit(n),used(n);for(int i:sol){auto r=R[i];assert(r.m>=2&&r.m%3&&r.r+r.m<n&&!used[r.m]++);for(int x=r.r;x<n;x+=r.m)hit[x]++;cout<<" "<<r.m<<","<<r.r;}for(int h:hit)assert(h==1);}
 cout<<"\n";return ok;}
int main(){U total=0;for(int n=2;n<=40;n++){bool ok=solve(n);assert(ok==(n==34||(n>=36&&n<=39)));total+=nodes;}assert(total==76964);cout<<"PASS "<<total<<" recursive nodes; SAT 34,36..39\n";}
