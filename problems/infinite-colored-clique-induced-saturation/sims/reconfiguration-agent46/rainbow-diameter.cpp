#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <string>
#include <vector>
#include <unordered_map>
using namespace std;
int main(int argc,char**argv){
 int n=argc>1?stoi(argv[1]):5,k=argc>2?stoi(argv[2]):3;
 if(n<3||n>6||k<2||k>8||(n==6&&k>=4)){cerr<<"supported: n3..5,k2..8; n6,k2..3\n";return 2;}
 int m=n*(n-1)/2;vector<pair<int,int>>edges;int eid[7][7];
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){eid[i][j]=eid[j][i]=edges.size();edges.push_back({i,j});}
 vector<uint32_t>powk(m+1,1);for(int e=1;e<=m;++e)powk[e]=powk[e-1]*k;
 vector<array<uint8_t,2>>triangle[21];
 for(int e=0;e<m;++e){auto[u,v]=edges[e];for(int w=0;w<n;++w)if(w!=u&&w!=v)triangle[e].push_back({uint8_t(eid[u][w]),uint8_t(eid[v][w])});}
 vector<uint32_t>states;bool sparse=powk[m]>20000000;vector<int32_t>index(sparse?0:powk[m],-1);unordered_map<uint32_t,int32_t>smap;uint8_t assigned[21]={0};
 auto enumerate=[&](auto&&self,int e,uint32_t x)->void{
  if(e==m){states.push_back(x);return;}
  for(int c=0;c<k;++c){bool ok=true;for(auto t:triangle[e])if(t[0]<e&&t[1]<e&&assigned[t[0]]!=assigned[t[1]]&&c!=assigned[t[0]]&&c!=assigned[t[1]]){ok=false;break;}
   if(ok){assigned[e]=c;self(self,e+1,x+c*powk[e]);}}
 };
 enumerate(enumerate,0,0);
 size_t N=states.size();
 if(sparse)smap.reserve(N*2);
 for(size_t p=0;p<N;++p){if(sparse)smap[states[p]]=p;else index[states[p]]=p;}
 auto lookup=[&](uint32_t x)->int32_t{if(!sparse)return index[x];auto it=smap.find(x);return it==smap.end()?-1:it->second;};
 cerr<<"enumerated n="<<n<<" k="<<k<<" states="<<N<<"\n";
 vector<uint32_t>offset(N+1,0),adj;
 for(size_t p=0;p<N;++p){uint32_t x=states[p],y=x;uint8_t c[21];for(int e=0;e<m;++e){c[e]=y%k;y/=k;}
  for(int e=0;e<m;++e)for(int b=0;b<k;++b)if(b!=c[e]){
   bool ok=true;for(auto t:triangle[e])if(c[t[0]]!=c[t[1]]&&b!=c[t[0]]&&b!=c[t[1]]){ok=false;break;}
   if(ok){uint32_t z=x+(b-int(c[e]))*int(powk[e]);assert(lookup(z)>=0);adj.push_back(lookup(z));}
  }
  offset[p+1]=adj.size();
 }
 cerr<<"built adjacency directed_moves="<<adj.size()<<"\n";
 vector<vector<uint8_t>>eperms;vector<int>perm(n);iota(perm.begin(),perm.end(),0);
 do{vector<uint8_t>p(m);for(int e=0;e<m;++e)p[e]=eid[perm[edges[e].first]][perm[edges[e].second]];eperms.push_back(move(p));}while(next_permutation(perm.begin(),perm.end()));
 
 vector<uint8_t>covered(N,0),dist(N,255);vector<uint32_t>que(N),parent(N,0);
 int diam=-1;uint32_t bestS=0,bestT=0;size_t orbits=0;map<int,size_t>eccOrbits,eccStates;uint64_t totalReach=0;
 for(uint32_t s=0;s<N;++s)if(!covered[s]){
  orbits++;uint8_t c[21];uint32_t y=states[s];for(int e=0;e<m;++e){c[e]=y%k;y/=k;}
  vector<int>used;for(int a=0;a<k;++a)if(find(c,c+m,a)!=c+m)used.push_back(a);
  vector<vector<uint8_t>>cperms;vector<uint8_t>cp(k,255);vector<uint8_t>taken(k,0);
  auto maps=[&](auto&&self,size_t j)->void{if(j==used.size()){cperms.push_back(cp);return;}for(int b=0;b<k;++b)if(!taken[b]){taken[b]=1;cp[used[j]]=b;self(self,j+1);taken[b]=0;}};
  maps(maps,0);
  size_t orbitSize=0;
  for(const auto&p:eperms)for(const auto&cp:cperms){uint32_t z=0;for(int e=0;e<m;++e)z+=cp[c[e]]*powk[p[e]];int t=lookup(z);assert(t>=0);if(!covered[t]){covered[t]=1;orbitSize++;}}
  fill(dist.begin(),dist.end(),255);size_t l=0,r=1;que[0]=s;dist[s]=0;uint32_t far=s;
  while(l<r){uint32_t u=que[l++];if(dist[u]>dist[far])far=u;for(uint32_t p=offset[u];p<offset[u+1];++p){uint32_t v=adj[p];if(dist[v]==255){dist[v]=dist[u]+1;que[r++]=v;}}}
  if(r!=N){cerr<<"DISCONNECTED reached="<<r<<" total="<<N<<"\n";return 3;}
  int ecc=dist[far];eccOrbits[ecc]++;eccStates[ecc]+=orbitSize;totalReach+=r;
  if(ecc>diam){diam=ecc;bestS=s;bestT=far;cerr<<"diameter_lower "<<diam<<" source "<<states[s]<<" target "<<states[far]<<" orbit "<<orbits<<"\n";}
  if(orbits%25==0)cerr<<"orbits_processed "<<orbits<<" source_index "<<s<<"\n";
 }
 cout<<"n "<<n<<" palette "<<k<<" edges "<<m<<" states "<<N<<" directed_moves "<<adj.size()<<" orbits "<<orbits<<" exact_diameter "<<diam<<"\n";
 for(auto[e,c]:eccOrbits)cout<<"eccentricity "<<e<<" orbits "<<c<<" states "<<eccStates[e]<<"\n";
 fill(dist.begin(),dist.end(),255);size_t l=0,r=1;que[0]=bestS;dist[bestS]=0;
 while(l<r&&dist[bestT]==255){uint32_t u=que[l++];for(uint32_t p=offset[u];p<offset[u+1];++p){uint32_t v=adj[p];if(dist[v]==255){dist[v]=dist[u]+1;parent[v]=u;que[r++]=v;}}}
 vector<uint32_t>path;for(uint32_t u=bestT;;u=parent[u]){path.push_back(u);if(u==bestS)break;}reverse(path.begin(),path.end());
 cout<<"witness_source "<<states[bestS]<<" witness_target "<<states[bestT]<<"\n";
 for(size_t i=0;i<path.size();++i){uint32_t z=states[path[i]];cout<<"path "<<i<<" code "<<z<<" colours ";for(int e=0;e<m;++e){cout<<z%k;z/=k;}cout<<"\n";}
 cout<<"PASS: exhaustive valid-state enumeration; every orbit representative BFS covers all states\n";
}
