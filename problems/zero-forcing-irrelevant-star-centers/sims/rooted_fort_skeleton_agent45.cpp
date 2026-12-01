// Exact small-order check of compressed skeleton fort/subfort tests.
#define main prior_forest_main
#include "forest_forts_agent45.cpp"
#undef main
#include <set>
using U=uint64_t;
int main(){long long rooted=0,forests=0,subsets=0,positive=0;
 for(int n=1;n<=5;n++){vector<pair<int,int>> es;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)es.push_back({u,v});
 for(U m=0;m<(U(1)<<es.size());m++){Graph g{n,{}};for(int j=0;j<(int)es.size();j++)if(m>>j&1)g.edges.push_back(es[j]);if(!g.connected())continue;
 for(int r=0;r<n;r++){rooted++;Subdiv s(g,r);bool success=false;int q=n-1-__builtin_popcountll(s.ports);bool dense=true;vector<int> gd(n);for(auto [u,v]:g.edges)gd[u]++,gd[v]++;for(int d:gd)if(d<q+2)dense=false;
 for(U B=1;B<(U(1)<<g.edges.size());B++){U port=(B<<s.offset())&s.ports;if(!port||(port&(port-1)))continue;int ei=__builtin_ctzll(port)-s.offset();auto [x,y]=g.edges[ei];int v=x==r?y:x;U f=forest_candidate(g,s,B);if(!f)continue;U A=0;for(int i=0;i<n;i++)if(i!=r&&(f>>s.orig[i]&1))A|=U(1)<<i;assert(A);
 vector<vector<pair<int,int>>> adj(n);U C=U(1)<<ei,T=A|(U(1)<<r)|(U(1)<<v);int cut=0;bool internal=false;for(int j=0;j<(int)g.edges.size();j++){auto [a,b]=g.edges[j];bool aa=A>>a&1,bb=A>>b&1;if(aa!=bb){assert(B>>j&1);C|=U(1)<<j;T|=(U(1)<<a)|(U(1)<<b);cut++;}if(B>>j&1){if(aa&&bb)internal=true;adj[a].push_back({b,j});adj[b].push_back({a,j});}}
 if(internal)continue;forests++;assert(__builtin_popcountll(A)<=q+1);assert(cut<=2*__builtin_popcountll(A)-1);int branches=0;for(int i=0;i<n;i++)if(!(T>>i&1)&&adj[i].size()>=3){T|=U(1)<<i;branches++;}assert(branches<=__builtin_popcountll(A)-1);
 vector<pair<int,int>> sk;vector<U> expansion;U used=0;for(int a=0;a<n;a++)if(T>>a&1)for(auto [b,j]:adj[a])if(!(used>>j&1)){U path=U(1)<<j;int p=a,w=b;while(!(T>>w&1)){assert(adj[w].size()==2);auto [z,k]=adj[w][adj[w][0].first==p?1:0];path|=U(1)<<k;p=w;w=z;}used|=path;sk.push_back({a,w});expansion.push_back(path);}assert(used==B);
 U forced=0,pe=0;for(int j=0;j<(int)sk.size();j++){if(expansion[j]&C){assert(__builtin_popcountll(expansion[j])==1);forced|=U(1)<<j;}if(expansion[j]&(U(1)<<ei))pe=U(1)<<j;}assert(pe);
 bool subAvoid=false;
 for(U a=A;;a=(a-1)&A){bool unionComponents=true;for(auto [u,w]:g.edges)if((A>>u&1)&&(A>>w&1)&&((a>>u&1)!=(a>>w&1)))unionComponents=false;
 if(unionComponents)for(U E=0;E<(U(1)<<sk.size());E++){if(E&pe)continue;bool good=(a||E);vector<int>d(n);U B2=0;for(int j=0;j<(int)sk.size();j++)if(E>>j&1){auto [u,w]=sk[j];d[u]++;d[w]++;B2|=expansion[j];}for(int i=0;i<n;i++)if(i!=r&&!(a>>i&1)&&d[i]==1)good=false;for(int j=0;j<(int)g.edges.size();j++){auto [u,w]=g.edges[j];if((a>>u&1)!=(a>>w&1))if(!(B2>>j&1))good=false;}U f2=B2<<s.offset();for(int i=0;i<n;i++)if(a>>i&1)f2|=U(1)<<s.orig[i];assert(good==s.fort(f2));subsets++;if(good)subAvoid=true;}
 if(!a)break;}
 bool essential=s.closure((s.full^f)|port)==s.full;assert(essential==!subAvoid);success|=essential;
 }
 assert(success==D(g,r));if(dense)assert(!success);positive+=success;
 }}}
 cout<<"rooted="<<rooted<<" forest candidates="<<forests<<" compressed subfort checks="<<subsets<<" positive="<<positive<<" PASS\n";
 // Equality in cut bound and sharpness of min-degree threshold, s=|A|.
 for(int s=2;s<=40;s++){int n=2*s+1;vector<vector<int>> adj(n);auto add=[&](int a,int b){adj[a].push_back(b);adj[b].push_back(a);};for(int a=0;a<s;a++)for(int b=a+1;b<s;b++)add(a,b);for(int a=s;a<n;a++)for(int b=a+1;b<n;b++)add(a,b);int root=s;add(root,0);for(int i=1;i<s;i++)add(s+i,i-1),add(s+i,i);int cut=0,mindeg=n;for(int a=0;a<n;a++){mindeg=min(mindeg,(int)adj[a].size());if(a<s)for(int b:adj[a])if(b>=s)cut++;}assert(cut==2*s-1&&mindeg==s&&n-1-adj[root].size()==s-1);}
 cout<<"sharpness construction s=2..40 PASS\n";return 0;}
