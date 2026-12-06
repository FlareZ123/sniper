#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr U B=32,M=31,N=1u<<20;
struct Edge{U to; int w;};
bool bit(const array<U,5>&m,int x,int r){return x>=0&&x<5&&r>=0&&r<5&&(m[x]>>r&1);}
const array<pair<int,int>,4> DIR={{{-1,0},{1,0},{0,-1},{0,1}}};
U sig(const array<U,5>&m,int x,int r){U s=0;for(auto [dx,dy]:DIR)if(bit(m,x+dx,r+dy))s|=1u<<((x+dx)*5+r+dy);return s;}
bool valid(const array<U,5>&m){array<U,15> used{};int cnt=0;for(int x=1;x<=3;++x)for(int r=0;r<4;++r)if(!bit(m,x,r)){U s=sig(m,x,r);if(!s)return false;for(int i=0;i<cnt;++i)if(used[i]==s)return false;used[cnt++]=s;}return true;}
int defect(const array<U,5>&m){int sum=0;for(int r=0;r<3;++r)if(bit(m,2,r)){int share=12,adj=0,k=0;for(auto [dx,dy]:DIR){int x=2+dx,y=r+dy;if(y<0)continue;assert(y<5);if(bit(m,x,y)){adj++;continue;}U s=sig(m,x,y);int cnt=__builtin_popcount(s);assert(cnt>=1&&cnt<=4);share+=12/cnt;if(cnt!=2)continue;int xx=2+2*dx,yy=r+2*dy;if(yy<=0||yy>=5||xx<0||xx>=5||!bit(m,xx,yy))continue;bool isolated=true;for(auto [ax,ay]:DIR)if(bit(m,xx+ax,yy+ay))isolated=false;if(isolated)k++;}int d=adj?40-share-2*k:max(0,40-share);assert(d>=0);sum+=d;}return sum;}
int main(){vector<size_t> off(N+1);vector<Edge> edges;edges.reserve(20500000);for(U i=0;i<N;++i){off[i]=edges.size();array<U,5>m={i&M,(i>>5)&M,(i>>10)&M,(i>>15)&M,0};for(U e=0;e<B;++e){m[4]=e;if(valid(m))edges.push_back({(i>>5)|(e<<15),defect(m)-2});}}off[N]=edges.size();cerr<<"edges "<<edges.size()<<endl;
 vector<int> p(N,0),q(N);int it=0;while(true){q=p;for(U s=0;s<N;++s)for(size_t j=off[s];j<off[s+1];j++){auto e=edges[j];q[e.to]=min(q[e.to],p[s]+e.w);}it++;if(p==q)break;p.swap(q);assert(it<100);}cerr<<"potential "<<it<<" "<<*min_element(p.begin(),p.end())<<endl;
 vector<vector<U>> out(N),in(N);uint64_t tight=0;for(U s=0;s<N;++s)for(size_t j=off[s];j<off[s+1];j++){auto e=edges[j];assert(p[e.to]<=p[s]+e.w);if(p[e.to]==p[s]+e.w){out[s].push_back(e.to);in[e.to].push_back(s);tight++;}}cerr<<"tight "<<tight<<endl;vector<Edge>().swap(edges);vector<size_t>().swap(off);
 vector<char> seen(N);vector<U> order;order.reserve(N);for(U s=0;s<N;++s)if(!seen[s]){vector<pair<U,size_t>> st{{s,0}};seen[s]=1;while(!st.empty()){auto &t=st.back();if(t.second<out[t.first].size()){U v=out[t.first][t.second++];if(!seen[v]){seen[v]=1;st.push_back({v,0});}}else{order.push_back(t.first);st.pop_back();}}}
 vector<int> cid(N,-1);vector<vector<U>> comp;for(auto i=order.rbegin();i!=order.rend();i++)if(cid[*i]<0){int k=comp.size();comp.push_back({});vector<U> st{*i};cid[*i]=k;while(!st.empty()){U u=st.back();st.pop_back();comp[k].push_back(u);for(U v:in[u])if(cid[v]<0){cid[v]=k;st.push_back(v);}}}
 vector<int> longest(comp.size());int dagmax=0;
 for(size_t k=0;k<comp.size();k++)for(U u:comp[k])for(U v:out[u])if(cid[v]!=int(k)){
  assert(cid[v]>int(k));longest[cid[v]]=max(longest[cid[v]],longest[k]+1);dagmax=max(dagmax,longest[cid[v]]);
 }
 cerr<<"maximum intercomponent tight-path edges "<<dagmax<<endl;
 int ncyc=0;uint64_t nodes=0,cedges=0,altedges=0,solidedges=0;for(auto &c:comp){bool self=c.size()>1;for(U v:out[c.front()])if(v==c.front())self=true;if(!self)continue;ncyc++;nodes+=c.size();uint64_t es=0;int kind=-1;for(U u:c)for(U v:out[u])if(cid[u]==cid[v]){es++;array<U,5> m={u&M,(u>>5)&M,(u>>10)&M,(u>>15)&M,(v>>15)&M};
 bool alt=true,solid=true;for(int j=0;j<5;j++){
  alt=alt&&!(m[j]&2)&&((m[j]&5)==1||(m[j]&5)==4)&&(!j||((m[j]^m[j-1])&5)==5);
  solid=solid&&(m[j]&16);
 }
 assert(alt||solid);int ek=alt?0:1;if(kind<0)kind=ek;assert(kind==ek);if(alt)altedges++;else solidedges++;
 cout<<"EDGE "<<ncyc<<" "<<u<<" "<<v<<"\n";}cedges+=es;cerr<<"critical SCC "<<ncyc<<" size "<<c.size()<<" edges "<<es<<endl;}
 cerr<<"critical total "<<ncyc<<" "<<nodes<<" "<<cedges<<" alternating "<<altedges<<" solid "<<solidedges<<endl;
}
