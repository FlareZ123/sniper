#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;
struct Edge{int i,j,d;U s,t,mid;};
vector<Edge>E;vector<vector<int>>G,outs,ins;vector<pair<int,int>>D;vector<int> maxcap,sol;int n,N,B;U ALL;uint64_t nodes=0,shortnodes=0;bool timeout=false;double limit;chrono::steady_clock::time_point start;
using Dir=array<U,4>;
bool has(const Dir&d,int k){return (d[k/64]>>(k%64))&1;}
Dir setdir(Dir d,int k){d[k/64]|=U(1)<<(k%64);return d;}
bool complete(U lamps,U out,U in,Dir dirs){++shortnodes;U open1=lamps&~out,open2=lamps&~in;if(!(open1|open2))return true;vector<int>best,cur;for(int side=0;side<2;side++)for(U x=side?open2:open1;x;x&=x-1){int v=countr_zero(x);cur.clear();for(int k:side?ins[v]:outs[v]){auto e=E[k];if(((e.s|e.t)&lamps)==(e.s|e.t)&&!(e.s&out)&&!(e.t&in)&&!has(dirs,e.d))cur.push_back(k);}if(cur.empty())return false;if(best.empty()||cur.size()<best.size())best=cur;}for(int k:best){auto e=E[k];sol.push_back(k);if(complete(lamps,out|e.s,in|e.t,setdir(dirs,e.d)))return true;sol.pop_back();}return false;}
bool dfs(int k,U ends,U mid,U out,U in,Dir dirs,int m){++nodes;if((nodes&65535)==0&&limit>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>limit){timeout=true;return false;}
 if(k==int(G.size())||m==B)return popcount(mid)>=N-B&&complete(ALL&~mid,out,in,dirs);
 if(popcount(mid)+maxcap[k]<N-B)return false;
 // Force points not coverable by any remaining long segment to be lights.
 U poss=0,longout=0,longin=0;array<int,8> hist{};
 for(;;){poss=longout=longin=0;hist.fill(0);
 for(int z=k;z<int(G.size());z++){int c=0;for(int l:G[z]){auto e=E[l];if(!((e.s|e.t)&mid)&&!(e.s&out)&&!(e.t&in)&&!(e.mid&ends)&&popcount(ends|e.s|e.t)<=B){U v=e.mid&~mid;poss|=v;longout|=e.s;longin|=e.t;c=max(c,popcount(v));}}hist[c]++;}
 U force=ALL&~(mid|poss);if(popcount(ends|force)>B)return false;if(!(force&~ends))break;ends|=force;}
 int forcedShort=max(popcount(ends&~(out|longout)),popcount(ends&~(in|longin)));
 int cap=0,rem=B-m-forcedShort;if(rem<0)return false;for(int j=n-2;j>0;j--){int v=min(rem,hist[j]);cap+=v*j;rem-=v;}if(popcount(mid)+cap<N-B)return false;

 for(int l:G[k]){auto e=E[l];if(!((e.s|e.t)&mid)&&!(e.s&out)&&!(e.t&in)&&!(e.mid&ends)&&popcount(ends|e.s|e.t)<=B){sol.push_back(l);if(dfs(k+1,ends|e.s|e.t,mid|e.mid,out|e.s,in|e.t,setdir(dirs,e.d),m+1))return true;sol.pop_back();if(timeout)return false;}}
 return dfs(k+1,ends,mid,out,in,dirs,m);}
int main(int argc,char**argv){n=atoi(argv[1]);B=atoi(argv[2]);limit=argc>3?atof(argv[3]):0;N=n*n;if(n<2||n>8)return 2;ALL=N==64?~U(0):(U(1)<<N)-1;outs.resize(N);ins.resize(N);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){int x=i/n,y=i%n,dx=j/n-x,dy=j%n-y,g=gcd(dx,dy);pair<int,int>d={dx/g,dy/g};auto it=find(D.begin(),D.end(),d);int id=it-D.begin();if(it==D.end()){D.push_back(d);G.emplace_back();}U m=0;for(int k=1;k<g;k++)m|=U(1)<<((x+k*dx/g)*n+y+k*dy/g);int l=E.size();E.push_back({i,j,id,U(1)<<i,U(1)<<j,m});if(g>1)G[id].push_back(l);else{outs[i].push_back(l);ins[j].push_back(l);}}
 G.erase(remove_if(G.begin(),G.end(),[](auto&g){return g.empty();}),G.end());for(auto&g:G)sort(g.begin(),g.end(),[](int a,int b){return popcount(E[a].mid)>popcount(E[b].mid);});sort(G.begin(),G.end(),[](auto&a,auto&b){int ca=popcount(E[a[0]].mid),cb=popcount(E[b[0]].mid); if(ca!=cb)return ca>cb;auto da=D[E[a[0]].d],db=D[E[b[0]].d];bool ax=da.first==0||da.second==0,bx=db.first==0||db.second==0;if(ax!=bx)return ax;return a.size()>b.size();});maxcap.resize(G.size()+1);for(int k=int(G.size())-1;k>=0;k--)maxcap[k]=maxcap[k+1]+popcount(E[G[k][0]].mid);U corners=U(1)|(U(1)<<(n-1))|(U(1)<<(N-n))|(U(1)<<(N-1));start=chrono::steady_clock::now();bool yes=dfs(0,corners,0,0,0,{},0);cout<<n<<" "<<B<<" "<<(yes?"YES":timeout?"TIMEOUT":"NO")<<" long="<<nodes<<" short="<<shortnodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";if(yes)for(int l:sol){auto e=E[l];cout<<e.i/n<<","<<e.i%n<<" -> "<<e.j/n<<","<<e.j%n<<"\n";}return timeout?3:0;}
