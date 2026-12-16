#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t; using V=vector<U>; using H=array<int,7>;
int N,W,target=12;vector<H> h; vector<V> adj; vector<int> sol; long long nodes=0; int best=0; auto start=chrono::steady_clock::now();
int first(const V&b){for(int i=0;i<W;i++)if(b[i])return 64*i+__builtin_ctzll(b[i]);return -1;}
void del(V&b,int x){b[x/64]&=~(1ULL<<(x%64));}
int pop(const V&b){int n=0;for(U x:b)n+=__builtin_popcountll(x);return n;}
void report(){cerr<<"nodes="<<nodes<<" best="<<best<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
bool dfs(V p,int d){++nodes;if(nodes%100000==0)report();if(d>best){best=d;cerr<<"newbest="<<best<<" nodes="<<nodes<<endl;for(int x:sol){for(int a:h[x])cerr<<a<<' ';cerr<<';';}cerr<<endl;}if(d>=target)return true;if(d+pop(p)<target)return false;
 vector<int> order,colors; V r=p; int c=0;while(first(r)>=0){c++;V q=r;int x;while((x=first(q))>=0){del(r,x);del(q,x);order.push_back(x);colors.push_back(c);for(int i=0;i<W;i++)q[i]&=~adj[x][i];}}
 for(int i=(int)order.size()-1;i>=0;i--){if(d+colors[i]<target)return false;int x=order[i];V q(W);for(int j=0;j<W;j++)q[j]=p[j]&adj[x][j];sol.push_back(x);if(dfs(move(q),d+1))return true;sol.pop_back();del(p,x);}return false;
}
int main(int argc,char**argv){if(argc<2)return 2;ifstream f(argv[1]);H a;while(f>>a[0]){for(int j=1;j<7;j++)f>>a[j];h.push_back(a);}if(argc>2)target=atoi(argv[2]);N=h.size();W=(N+63)/64;cerr<<"N="<<N<<" target="<<target<<endl;vector<int> deg(N);auto ok=[](const H&a,const H&b){int o=0;for(int k=0;k<7;k++)o+=min(a[k],b[k]);return o>=1&&o<=9;};for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(ok(h[i],h[j]))deg[i]++,deg[j]++;vector<int> p(N);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int a,int b){return deg[a]>deg[b];});auto old=h;for(int i=0;i<N;i++)h[i]=old[p[i]];adj.assign(N,V(W));for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(ok(h[i],h[j]))adj[i][j/64]|=1ULL<<(j%64),adj[j][i/64]|=1ULL<<(i%64);cerr<<"built graph"<<endl;V all(W,~0ULL);if(N%64)all.back()=(1ULL<<(N%64))-1;bool sat=dfs(move(all),0);report();cout<<(sat?"SAT":"UNSAT")<<endl;}
