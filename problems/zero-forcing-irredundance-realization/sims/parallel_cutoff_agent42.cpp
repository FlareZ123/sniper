#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t; using C=std::array<int,4>;
struct Graph {
 std::vector<U> adj;
 int vertex(){adj.push_back(0);return adj.size()-1;}
 void edge(int u,int v){adj[u]|=U(1)<<v;adj[v]|=U(1)<<u;}
 U all()const{return (U(1)<<adj.size())-1;}
 U closure(U s)const{for(;;){U next=s;for(unsigned i=0;i<adj.size();++i)if(s>>i&1){U w=adj[i]&~s;if(w && !(w&(w-1)))next|=w;}if(next==s)return s;s=next;}}
};
void module(Graph& g){int x=g.vertex(),y=g.vertex();g.edge(0,x);g.edge(x,y);g.edge(y,1);}
int pop(U n){return __builtin_popcountll(n);}
struct Result{int z=10000,upper=-1,ir=-1;bool operator==(const Result&b)const{return z==b.z&&upper==b.upper&&ir==b.ir;}};
struct Row{U core; std::array<unsigned,4> colors;};
struct Table{
 Graph h; unsigned m; U mask;std::vector<Row> rows;
 Table(Graph g):h(g),m(g.adj.size()),mask(g.all()),rows(81*(mask+1)){
  for(int id=0;id<81;++id){Graph g=h;int j=id;U seeds=0;std::array<int,4> starts;starts.fill(-1);C counts{};
   for(int p=0;p<4;++p){counts[p]=j%3;j/=3;for(int a=0;a<counts[p];++a){int x=g.adj.size();if(a==0)starts[p]=x;module(g);seeds|=U(p)<<x;}}
   for(U r=0;r<=mask;++r){U c=g.closure(r|seeds);Row out{c&mask,{}};for(int p=0;p<4;++p)if(starts[p]>=0){out.colors[p]=(c>>starts[p])&3;for(int a=0;a<counts[p];++a)assert(((c>>(starts[p]+2*a))&3)==out.colors[p]);} rows[id*(mask+1)+r]=out;}
  }
 }
 const Row& get(U r,C c)const{int id=0;for(int p=3;p>=0;--p){assert(c[p]>=0);id=id*3+std::min(c[p],2);}return rows[id*(mask+1)+r];}
 bool irredundant(U r,C c)const{for(unsigned i=0;i<m;++i)if(r>>i&1)if(get(r^(U(1)<<i),c).core>>i&1)return false;
  for(int p=1;p<4;++p)if(c[p])for(int j=0;j<2;++j)if(p>>j&1){C d=c;int k=p^(1<<j);--d[p];++d[k];if(get(r,d).colors[k]>>j&1)return false;}return true;}
 bool forcing(U r,C c)const{auto out=get(r,c);if(out.core!=mask)return false;for(int p=0;p<4;++p)if(c[p]&&out.colors[p]!=3)return false;return true;}
 Result evaluate(int q)const{Result out;for(int e=0;e<=q;++e)for(int a=0;a<=q-e;++a)for(int b=0;b<=q-e-a;++b){int d=q-e-a-b;C c{e,a,b,d};if(d>=2)continue;for(U r=0;r<=mask;++r){if(!irredundant(r,c))continue;int k=pop(r)+a+b+2*d;out.ir=std::max(out.ir,k);if(forcing(r,c)){assert(e<=1);out.z=std::min(out.z,k);out.upper=std::max(out.upper,k);}}}return out;}
};
Result direct(Graph g,int q){for(int i=0;i<q;++i)module(g);U all=g.all();std::vector<U> cs(all+1);for(U s=0;s<=all;++s)cs[s]=g.closure(s);Result r;for(U s=0;s<=all;++s){bool ok=true;for(U t=s;t;t&=t-1){U b=t&-t;if(cs[s^b]&b){ok=false;break;}}if(!ok)continue;int k=pop(s);r.ir=std::max(r.ir,k);if(cs[s]==all){r.z=std::min(r.z,k);r.upper=std::max(r.upper,k);}}return r;}
int main(){int cores=0,cases=0,wf=0,directchecks=0,wf8=0,maxgap=-1;for(int edge=0;edge<2;++edge)for(int l=0;l<=3;++l)for(int r=0;r<=3;++r)for(int p=0;p<=3;++p){Graph h;h.vertex();h.vertex();if(edge)h.edge(0,1);for(int i=0;i<l;++i)h.edge(0,h.vertex());for(int i=0;i<r;++i)h.edge(1,h.vertex());for(int i=0;i<p;++i){int u=h.vertex();h.edge(0,u);h.edge(1,u);}Table t(h);++cores;Result previous;for(int q=2;q<=9;++q){Result v=t.evaluate(q);++cases;assert(v.z<=v.upper&&v.upper<=v.ir);if(q==2||(q==3&&h.adj.size()<=8)){assert(v==direct(h,q));++directchecks;}if(q==9){assert(v.z==previous.z+1&&v.upper==previous.upper+1);}if(v.z==v.upper){++wf;if(q==8)++wf8;maxgap=std::max(maxgap,v.ir-v.z);assert(v.ir-v.z<=1);}previous=v;}}
 std::cout<<"cores="<<cores<<" finite_cases="<<cases<<" well_forced="<<wf<<" direct_checks="<<directchecks<<" stable_wf_cores="<<wf8<<" max_eligible_gap="<<maxgap<<"\n";
}
