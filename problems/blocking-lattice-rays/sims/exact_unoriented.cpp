#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;
struct Edge{int i,j,d;U ends,mid;};
vector<Edge>E;vector<vector<int>>G,shorts;vector<pair<int,int>>D;vector<int> maxcap,sol;int n,N,B;U ALL;uint64_t nodes=0,shortnodes=0;bool timeout=false;double limit;chrono::steady_clock::time_point start;
using Dir=array<U,4>;
bool has(const Dir&d,int k){return (d[k/64]>>(k%64))&1;}
Dir setdir(Dir d,int k){d[k/64]|=U(1)<<(k%64);return d;}
bool complete(U lamps,U one,U two,Dir dirs){++shortnodes;U open=lamps&~two;if(!open)return true;vector<int>best,cur;for(U x=open;x;x&=x-1){int v=countr_zero(x);cur.clear();for(int k:shorts[v]){auto e=E[k];if((e.ends&lamps)==e.ends&&!(e.ends&two)&&!has(dirs,e.d))cur.push_back(k);}if(cur.size()<size_t(2-((one>>v)&1)))return false;if(best.empty()||cur.size()<best.size())best=cur;}for(int k:best){auto e=E[k];sol.push_back(k);if(complete(lamps,one|e.ends,two|(one&e.ends),setdir(dirs,e.d)))return true;sol.pop_back();}return false;}
bool dfs(int k,U ends,U mid,U one,U two,Dir dirs){++nodes;if((nodes&65535)==0&&limit>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>limit){timeout=true;return false;}
 if(k==int(G.size()))return popcount(mid)>=N-B&&complete(ALL&~mid,one,two,dirs);
 if(popcount(mid)+maxcap[k]<N-B)return false;
 int cap=0;U poss=0;for(int z=k;z<int(G.size());z++){int m=0;for(int l:G[z]){auto e=E[l];if(!(e.ends&(mid|two))&&!(e.mid&ends)&&popcount(ends|e.ends)<=B){U v=e.mid&~mid;poss|=v;m=max(m,popcount(v));}}cap+=m;}if(popcount(mid)+cap<N-B||popcount(mid|poss)<N-B)return false;
 for(int l:G[k]){auto e=E[l];if(!(e.ends&(mid|two))&&!(e.mid&ends)&&popcount(ends|e.ends)<=B){sol.push_back(l);if(dfs(k+1,ends|e.ends,mid|e.mid,one|e.ends,two|(one&e.ends),setdir(dirs,e.d)))return true;sol.pop_back();if(timeout)return false;}}
 return dfs(k+1,ends,mid,one,two,dirs);}
int main(int argc,char**argv){n=atoi(argv[1]);B=atoi(argv[2]);limit=argc>3?atof(argv[3]):0;N=n*n;if(n<2||n>8)return 2;ALL=N==64?~U(0):(U(1)<<N)-1;shorts.resize(N);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int x=i/n,y=i%n,dx=j/n-x,dy=j%n-y,g=gcd(dx,dy);pair<int,int>d={dx/g,dy/g};auto it=find(D.begin(),D.end(),d);int id=it-D.begin();if(it==D.end()){D.push_back(d);G.emplace_back();}U m=0;for(int k=1;k<g;k++)m|=U(1)<<((x+k*dx/g)*n+y+k*dy/g);int l=E.size();E.push_back({i,j,id,(U(1)<<i)|(U(1)<<j),m});if(g>1)G[id].push_back(l);else{shorts[i].push_back(l);shorts[j].push_back(l);}}
 G.erase(remove_if(G.begin(),G.end(),[](auto&g){return g.empty();}),G.end());for(auto&g:G)sort(g.begin(),g.end(),[](int a,int b){return popcount(E[a].mid)>popcount(E[b].mid);});sort(G.begin(),G.end(),[](auto&a,auto&b){return popcount(E[a[0]].mid)>popcount(E[b[0]].mid);});maxcap.resize(G.size()+1);for(int k=int(G.size())-1;k>=0;k--)maxcap[k]=maxcap[k+1]+popcount(E[G[k][0]].mid);U corners=U(1)|(U(1)<<(n-1))|(U(1)<<(N-n))|(U(1)<<(N-1));start=chrono::steady_clock::now();bool yes=dfs(0,corners,0,0,0,{});cout<<n<<" "<<B<<" "<<(yes?"YES":timeout?"TIMEOUT":"NO")<<" long="<<nodes<<" short="<<shortnodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";if(yes)for(int l:sol){auto e=E[l];cout<<e.i/n<<","<<e.i%n<<" -> "<<e.j/n<<","<<e.j%n<<"\n";}return timeout?3:0;}
