// Independent rank-stable core enumeration by individualization/refinement.
// Output S records (signed reciprocal degree-4 coeffs) and P records
// (signed reciprocal degree-3 base and degree-4 extension), no float.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t; using Code=uint64_t;
using Poly=array<int64_t,10>;
struct Graph {
 int n; array<Mask,10> adj{};
 explicit Graph(int k):n(k){}
 void edge(int a,int b){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
 int deg(int i)const{return __builtin_popcount(adj[i]);}
 bool connected()const{if(!n)return true;Mask seen=1;while(true){Mask next=seen;for(int i=0;i<n;++i)if(seen>>i&1)next|=adj[i];if(next==seen)return seen==(Mask(1)<<n)-1;seen=next;}}
};
Graph decode(int n,Code bits){Graph g(n);for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(bits>>(j*(j-1)/2+i)&1)g.edge(i,j);return g;}
Code encode(const Graph&g,const vector<int>&p){Code b=0;for(int j=1;j<g.n;++j)for(int i=0;i<j;++i)if(g.adj[p[i]]>>p[j]&1)b|=Code(1)<<(j*(j-1)/2+i);return b;}
using Part=vector<vector<int>>;
Part refine(const Graph&g,Part p){for(;;){Part q;for(const auto&cell:p){map<vector<int>,vector<int>> groups;for(int u:cell){vector<int> counts;for(const auto&other:p){int c=0;for(int v:other)c+=(g.adj[u]>>v)&1;counts.push_back(c);}groups[counts].push_back(u);}for(auto&item:groups)q.push_back(item.second);}if(q.size()==p.size())return q;p=move(q);}}
Code canon(const Graph&g){Part p;map<int,vector<int>> ds;for(int i=0;i<g.n;++i)ds[g.deg(i)].push_back(i);for(auto&item:ds)p.push_back(item.second);Code best=~Code(0);function<void(Part)> rec=[&](Part a){a=refine(g,move(a));int k=-1;for(int i=0;i<(int)a.size();++i)if(a[i].size()>1&&(k<0||a[i].size()<a[k].size()))k=i;if(k<0){vector<int> perm;for(auto&cell:a)perm.push_back(cell.front());best=min(best,encode(g,perm));return;}vector<int> reps;for(int u:a[k]){bool twin=false;for(int v:reps)if(((g.adj[u]^g.adj[v])&~((Mask(1)<<u)|(Mask(1)<<v)))==0){twin=true;break;}if(twin)continue;reps.push_back(u);Part b=a;vector<int> rest;for(int v:a[k])if(v!=u)rest.push_back(v);b[k]={u};b.insert(b.begin()+k+1,rest);rec(move(b));}};rec(move(p));return best;}
// DP on independent collections of nontrivial clique blocks. Process each
// clique once and accumulate over the union of vertices used. Singleton
// blocks are implicit, so each clique partition occurs exactly once.
struct Count {
 int n;vector<Poly> coeff;vector<bool> clique;
 explicit Count(const Graph&g):n(g.n),coeff(1<<n),clique(1<<n){int all=(1<<n)-1;clique[0]=true;for(int m=1;m<=all;++m){int i=__builtin_ctz((unsigned)m);int rest=m^(1<<i);clique[m]=clique[rest]&&((g.adj[i]&rest)==(Mask)rest);}
 vector<Poly> exact(1<<n);exact[0][0]=1;
 for(int c=1;c<=all;++c)if(clique[c]&&__builtin_popcount((unsigned)c)>=2){int e=__builtin_popcount((unsigned)c)-1;int free=all^c;for(int m=free;;m=(m-1)&free){for(int j=0;j+e<n;++j)exact[m|c][j+e]+=exact[m][j];if(m==0)break;}}
 // Subset zeta transform: sum all collections whose support lies in mask.
 coeff=move(exact);for(int i=0;i<n;++i)for(int m=0;m<=all;++m)if(m>>i&1)for(int j=0;j<n;++j)coeff[m][j]+=coeff[m^(1<<i)][j];
 }
 int rank(int m)const{for(int j=n-1;j>=0;--j)if(coeff[m][j])return j;return 0;}
};
int main(){set<Code> prev={0};set<array<int64_t,5>> stable4;set<array<int64_t,9>> pencils;int ns3=0,ns4=0;
 for(int n=1;n<=9;++n){set<Code> next;for(Code b:prev){Graph g=decode(n,b);Mask free=0;for(int i=0;i<n-1;++i)if(g.deg(i)<4)free|=Mask(1)<<i;for(Mask m=free;;m=(m-1)&free){if(__builtin_popcount(m)<=4){Graph h=g;for(int i=0;i<n-1;++i)if(m>>i&1)h.edge(i,n-1);next.insert(canon(h));}if(!m)break;}}
 set<Code> kept;int count4=0,st3=0,st4=0;for(Code b:next){Graph g=decode(n,b);Count c(g);int all=(1<<n)-1,d=c.rank(all);if(d>4)continue;kept.insert(b);if(d==4)++count4;if((d!=3&&d!=4)||!g.connected())continue;bool stable=true;for(int i=0;i<n;++i)if(c.rank(all^(1<<i))!=d)stable=false;if(!stable)continue;
 if(d==4){++st4;++ns4;array<int64_t,5> q{};for(int j=0;j<=4;++j)q[j]=((j&1)?-1:1)*c.coeff[all][j];stable4.insert(q);}
 else {++st3;++ns3;assert(n==7);for(int nb=0;nb<=all;++nb){Poly p{};for(int m=nb;;m=(m-1)&nb){if(c.clique[m]){int e=__builtin_popcount((unsigned)m);for(int j=0;j+e<=4;++j)p[j+e]+=c.coeff[all^m][j];}if(!m)break;}array<int64_t,9> a{};for(int j=0;j<=3;++j)a[j]=((j&1)?-1:1)*c.coeff[all][j];for(int j=0;j<=4;++j)a[4+j]=((j&1)?-1:1)*p[j];pencils.insert(a);}}
 }cerr<<"order "<<n<<" deg<=4 "<<next.size()<<" rank<=4 "<<kept.size()<<" rank4 "<<count4<<" stable3 "<<st3<<" stable4 "<<st4<<"\n";prev=move(kept);}
 cerr<<"stable3 "<<ns3<<" stable4 "<<ns4<<" distinct quartics "<<stable4.size()<<" pencils "<<pencils.size()<<"\n";assert(ns3==7&&ns4==236&&pencils.size()==260);
 for(auto&q:stable4){cout<<"S";for(auto x:q)cout<<" "<<x;cout<<"\n";}for(auto&q:pencils){cout<<"P";for(auto x:q)cout<<" "<<x;cout<<"\n";}
}
