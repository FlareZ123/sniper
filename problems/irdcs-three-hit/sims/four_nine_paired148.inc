// Quota-preserving paired-point matching relaxation, Agent148.
// Every rejected matching cut has an independently checked Tutte barrier.
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/max_cardinality_matching.hpp>
#include <cstdlib>
#include <string>

namespace paired148 {
using Graph=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;
struct Edge {int u,v; I cost;};
struct Cut {int deficiency=0, odd=0; vector<int> S;};
long long calls=0, rejects=0;
string dec(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back(char('0'+x%10));x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
struct DSU{
 vector<int> p,sz;
 explicit DSU(int n):p(n),sz(n,1){iota(p.begin(),p.end(),0);}
 int root(int v){while(p[v]!=v){p[v]=p[p[v]];v=p[v];}return v;}
 void link(int a,int b){a=root(a);b=root(b);if(a==b)return;if(sz[a]<sz[b])swap(a,b);p[b]=a;sz[a]+=sz[b];}
};
// Cheap-edge graph: only edges with cost strictly less than threshold.
// Return a *certified* lower bound on the number of expensive edges
// in any perfect matching; zero is always a safe fallback.
Cut barrier(int n,const vector<Edge>& edges,I threshold){
 ++calls; Graph g(n);
 for(const auto&e:edges)if(e.cost<threshold)add_edge(e.u,e.v,g);
 using V=boost::graph_traits<Graph>::vertex_descriptor;
 vector<V> mate(n);auto index=get(boost::vertex_index,g);
 auto mm=boost::make_iterator_property_map(mate.begin(),index);
 boost::edmonds_maximum_cardinality_matching(g,mm);
 if(2*boost::matching_size(g,mm)==size_t(n))return {};
 boost::edmonds_augmenting_path_finder<Graph,decltype(mm),decltype(index)> aug(g,mm,index);
 if(aug.augment_matching())return {};
 vector<int> state(n);aug.get_vertex_state_map(boost::make_iterator_property_map(state.begin(),index));
 vector<uint8_t> in(n);Cut c;
 for(int u=0;u<n;++u)if(state[u]==boost::graph::detail::V_ODD){in[u]=1;c.S.push_back(u);}
 // Independent union-find check: this does not use any matching labels
 // apart from the proposed vertex subset S.
 DSU d(n);for(const auto&e:edges)if(e.cost<threshold&&!in[e.u]&&!in[e.v])d.link(e.u,e.v);
 for(int u=0;u<n;++u)if(!in[u]&&d.root(u)==u&&(d.sz[u]&1))++c.odd;
 int diff=c.odd-int(c.S.size());if(diff<=0||diff%2)return {};
 c.deficiency=diff/2;return c;
}
void describe(const Case& z,int scheme,I t,const Cut& c){
 cerr<<"PAIRED_CUT "<<z.m<<" "<<scheme<<" "<<dec(t)<<" "<<c.deficiency<<" "<<c.odd<<" "<<c.S.size();
 for(int u:c.S)cerr<<" "<<u;cerr<<"\n";
}
struct Instance {int n=N; vector<Edge> edges; I budget=0;bool valid=true;};
Instance build(const Case&z,const State&s,int scheme,const vector<I>* cost,const array<I,D>* omit,I budget){
 Instance q;q.budget=budget;
 array<int,D> lo{},hi{},u{},v{};lo.fill(10);u.fill(-1);v.fill(-1);
 for(int i:s.ids)if(s.live[i]){const auto&r=rows[i];lo[r.d]=min(lo[r.d],r.k);hi[r.d]=max(hi[r.d],r.k);}
 vector<int>A,B,optional;int base=0,forced=0;
 for(int d=FIRST;d<D;++d){
   if(!hi[d]){if(d>=HIGH&&omit)q.budget-=(*omit)[d];continue;}
   u[d]=q.n++;
   if(lo[d]%2==0||hi[d]%2==0)v[d]=q.n++;
   if(d>=MID&&d<HIGH){
     base+=lo[d];
     if(lo[d]!=hi[d]){
       if(hi[d]!=lo[d]+1||v[d]<0){q.valid=false;return q;}
       (lo[d]%2?A:B).push_back(v[d]);
     }
   }
   if(d>=HIGH){if(s.h[d]==2)++forced;else if(s.h[d]==1)optional.push_back(d);else{q.valid=false;return q;}}
 }
 auto edge=[&](int a,int b,I w){
   assert(a>=0&&b>=0&&a!=b&&w>=0);
   if(a>b)swap(a,b);q.edges.push_back({a,b,w});
 };
 int t=z.T-base;
 if(t<0||t>int(A.size()+B.size())){q.valid=false;return q;}
 // A: short odd, marker 2 unused iff short. B: short even, unused iff long.
 // Difference of unused counts A-B equals |A|-t, independent of choices.
 int diff=int(A.size())-t;
 if(diff>0)for(int j=0;j<diff;++j)B.push_back(q.n++);
 if(diff<0)for(int j=0;j<-diff;++j)A.push_back(q.n++);
 for(int a:A)for(int b:B)edge(a,b,0);
 int unused=int(optional.size())-(z.H-forced);
 if(unused<0||unused>int(optional.size())){q.valid=false;return q;}
 // The two high marker pools have the same exact omission count.
 for(int j=0;j<unused;++j){
   int a=q.n++,b=q.n++;
   for(int d:optional){
     I w=omit?(*omit)[d]/2:0;
     edge(a,u[d],w);edge(b,v[d],w);
   }
 }
 for(int i:s.ids)if(s.live[i]){
   const auto&r=rows[i];int k=r.k,d=r.d;vector<int> rest;
   int first=scheme==1&&k%2?k/2:(scheme==2?k-1:0);
   int second=k%2?-1:(first==0?k-1:0);
   int markers=k%2?1:2, pieces=(k+markers)/2;
   I w=cost?(*cost)[i]/pieces:0;
   edge(u[d],r.x[first]-1,w);
   if(second>=0)edge(v[d],r.x[second]-1,w);
   for(int j=0;j<k;++j)if(j!=first&&j!=second)rest.push_back(r.x[j]-1);
   if(scheme==1){for(size_t j=0;j<rest.size()/2;++j)edge(rest[j],rest[rest.size()-1-j],w);}
   else{for(size_t j=0;j<rest.size();j+=2)edge(rest[j],rest[j+1],w);}
 }
 if(q.n%2){q.valid=false;return q;}
 sort(q.edges.begin(),q.edges.end(),[](const Edge&a,const Edge&b){return tie(a.u,a.v,a.cost)<tie(b.u,b.v,b.cost);});
 q.edges.erase(unique(q.edges.begin(),q.edges.end(),[](const Edge&a,const Edge&b){return a.u==b.u&&a.v==b.v;}),q.edges.end());
 return q;
}
bool gate(const Case&z,const State&s,int scheme,const vector<I>* cost,const array<I,D>* omit,I R){
 auto q=build(z,s,scheme,cost,omit,R);
 // Inconsistent construction metadata is a conservative skip, not a cut.
 if(!q.valid){cerr<<"PAIRED_SKIP "<<z.m<<" "<<scheme<<"\n";return true;}
 if(q.budget<0){++rejects;cerr<<"PAIRED_OMIT_BUDGET "<<z.m<<"\n";return false;}
 Cut full=barrier(q.n,q.edges,INF);
 if(full.deficiency){++rejects;describe(z,scheme,INF,full);cerr<<"PAIRED_REJECT "<<z.m<<" "<<scheme<<" FULL\n";return false;}
 if(!cost)return true;
 I maxcost=0;for(auto&e:q.edges)maxcost=max(maxcost,e.cost);
 I step=max<I>(1,q.budget/max(1,q.n/2)/4);
 vector<I> ts{1,step,4*step,16*step,64*step,q.budget+1};
 sort(ts.begin(),ts.end());ts.erase(unique(ts.begin(),ts.end()),ts.end());
 I prev=0,bound=0;vector<pair<I,Cut>> cuts;
 for(I t:ts){
   if(t>maxcost)break;
   Cut c=barrier(q.n,q.edges,t);
   // Sum only certified bounds, one lower bound per disjoint cost layer.
   bound+=(t-prev)*c.deficiency;prev=t;
   if(c.deficiency)cuts.push_back({t,move(c)});
   if(bound>q.budget){
     ++rejects;for(auto& x:cuts)describe(z,scheme,x.first,x.second);
     cerr<<"PAIRED_REJECT "<<z.m<<" "<<scheme<<" WEIGHT "<<dec(bound)<<" "<<dec(q.budget)<<"\n";return false;
   }
 }
 return true;
}
bool run(const Case&z,State&s){
 const char* env=getenv("PAIRED_GATE");if(!env||atoi(env)==0)return true;
 int mode=atoi(env);
 if(!gate(z,s,0,nullptr,nullptr,0))return false;
 if(mode>=1&&!gate(z,s,1,nullptr,nullptr,0))return false;
 if(mode>=2){
   const auto&p=prices.back();vector<I> c(rows.size());array<I,D> omit{};I R=-2520*p.P;
   for(int i:s.ids)if(s.live[i])c[i]=-2520*p.val[i];
   if(!groups(z,s,c,omit,R)||!share(s,c,R)||!pointpass(s,c,R,true)||!groups(z,s,c,omit,R))return false;
   if(!gate(z,s,0,&c,&omit,R))return false;
 }
 return true;
}
} // namespace paired148
