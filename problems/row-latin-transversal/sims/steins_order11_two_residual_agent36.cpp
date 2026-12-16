#include <bits/stdc++.h>
using namespace std;
using Mask=unsigned; using P=array<int,11>; constexpr int n=11,f=4,k=6,all=(1<<n)-1,F=(1<<f)-1,S=all^F;
using Rows=array<Mask,n>; using Pair=array<int,4>;
struct Sel{Mask t,h;};
P p,q; Pair g; uint64_t tuples=0,scenarios=0,one=0,two=0,cliques=0,direct=0,fail=0; size_t maxlist=0;
vector<Sel> rr; // two residual arcs, distinct tails and heads
int pc(Mask x){return __builtin_popcount(x);} int lb(Mask x){return __builtin_ctz(x);}
// All possible new arcs completing a selected matching of k-1 arcs.
void good(Rows& bad,Mask t,Mask h){Mask u=t|h; int budget=k+1-pc(u);if(budget<0)return;for(Mask m=all^t;m;m&=m-1){int x=lb(m);int left=budget-!(u>>x&1);if(left<0)continue;bad[x]|=(all^h)&(left?all:(u|(1u<<x)));}}
// A cycle-packing witness on >f tags with one unspecified arc: after adding
// it, the tail and head sets must coincide. It can repair exactly one mismatch
// each, or be a loop at an unused vertex if the current sets already coincide.
void cycleGood(Rows& bad,Mask t,Mask h,int count){if(count+1<=f)return;Mask a=h&~t,b=t&~h;if(pc(a)>1)return;if(!a){for(Mask m=all&~(t|h);m;m&=m-1){int x=lb(m);bad[x]|=1u<<x;}}else bad[lb(a)]|=b;}
void prep(){rr.clear();for(int x=0;x<n;x++)for(int y=0;y<n;y++)if(x!=y&&p[x]!=q[y])rr.push_back({(1u<<x)|(1u<<y),(1u<<p[x])|(1u<<q[y])});}
void fill(Rows&bad,Mask t,Mask h){for(auto [a,b]:rr)if(!(a&t)&&!(b&h))good(bad,t|a,h|b);}
bool feasible(const Rows& a){array<int,n> owner;owner.fill(-1); array<int,n> ord; iota(ord.begin(),ord.end(),0); sort(ord.begin(),ord.end(),[&](int i,int j){return pc(a[i])<pc(a[j]);});
 for(int x:ord){Mask seen=0;auto augment=[&](auto&&self,int i)->bool{for(Mask m=a[i]&~seen;m;m&=m-1){int y=lb(m);if(seen>>y&1)continue;seen|=1u<<y;if(owner[y]<0||self(self,owner[y])){owner[y]=i;return true;}}return false;};if(!augment(augment,x))return false;}return true;}
// Search every permutation in a row-mask graph, with no truncation.
vector<P> perms(Rows a){vector<P> out;P z;auto rec=[&](auto&&self,Mask used,Mask pending)->void{if(!pending){out.push_back(z);return;}int x=-1,best=99;for(Mask m=pending;m;m&=m-1){int i=lb(m),c=pc(a[i]&~used);if(c<best){best=c;x=i;}}if(!best)return;for(Mask m=a[x]&~used;m;m&=m-1){int y=lb(m);z[x]=y;self(self,used|(1u<<y),pending^(1u<<x));}};rec(rec,0,all);return out;}
// Only fixed packed arcs with tags in 'keep' are present.
Sel fixed(Mask keep){Mask h=0;for(Mask m=keep;m;m&=m-1)h|=1u<<g[lb(m)];return{keep,h};}
// Forbid arcs of one changed packed color from full matching witnesses and
// larger cycle packings using any subset of the other fixed/remaining tags.
Rows oneBad(int i){Rows bad{};Mask keep=F^(1u<<i);auto [t,h]=fixed(keep);fill(bad,t,h);
 for(Mask sub=keep;;sub=(sub-1)&keep){auto [a,b]=fixed(sub);int z=pc(sub);if(z>=f-2){for(auto [u,v]:rr)if(!(a&u)&&!(b&v))cycleGood(bad,a|u,b|v,z+2);}if(z>=f-1){for(const P* w:{&p,&q})for(int x=0;x<n;x++)if(!(a>>x&1)&&!(b>>(*w)[x]&1))cycleGood(bad,a|(1u<<x),b|(1u<<(*w)[x]),z+1);}if(!sub)break;}
 return bad;}
// For each possible first changed arc, compute bad second arcs from every
// full-matching witness or >f cycle witness with fixed others.
array<Rows,n*n> pairBad(int i,int j){array<Rows,n*n> a{};Mask keep=F^(1u<<i)^(1u<<j);auto [t,h]=fixed(keep);
 for(int x=0;x<n;x++)for(int y=0;y<n;y++){auto& b=a[n*x+y];Mask xx=1u<<x,yy=1u<<y;if(!(t&xx)&&!(h&yy))fill(b,t|xx,h|yy);
  for(Mask sub=keep;;sub=(sub-1)&keep){auto [u,v]=fixed(sub);int z=pc(sub);if(!(u&xx)&&!(v&yy)){u|=xx;v|=yy;if(z>=f-3)for(auto [c,d]:rr)if(!(u&c)&&!(v&d))cycleGood(b,u|c,v|d,z+3);if(z>=f-2)for(const P* w:{&p,&q})for(int w0=0;w0<n;w0++)if(!(u>>w0&1)&&!(v>>(*w)[w0]&1))cycleGood(b,u|(1u<<w0),v|(1u<<(*w)[w0]),z+2);}if(!sub)break;}
 }return a;}
bool complete(const array<P,k>& z){auto rec=[&](auto&&self,int c,Mask t,Mask h)->bool{if(pc(t|h)>k+1)return false;if(c==k)return true;for(int x=0;x<n;x++){int y=z[c][x];if(!(t>>x&1)&&!(h>>y&1)&&self(self,c+1,t|(1u<<x),h|(1u<<y)))return true;}return false;};return rec(rec,0,0,0);}
// A separate exact maximum-cycle search for any full clique; needed only if
// the pairwise filters leave a candidate not already solved by complete().
bool bigger(const array<P,k>& z){auto rec=[&](auto&&self,int c,Mask t,Mask h)->bool{if(pc(t)+k-c<=f)return false;if(c==k)return t==h;if(self(self,c+1,t,h))return true;for(int x=0;x<n;x++){int y=z[c][x];if(!(t>>x&1)&&!(h>>y&1)&&self(self,c+1,t|(1u<<x),h|(1u<<y)))return true;}return false;};return rec(rec,0,0,0);}
bool scenario(){++scenarios;array<vector<P>,f> L;array<Rows,f> A;for(int i=0;i<f;i++){Rows bad=oneBad(i);Rows a;for(int x=0;x<n;x++)a[x]=all&~bad[x];a[i]&=1u<<g[i]; // exact fixed arc
 // cheap perfect matching feasibility via subset DP / MRV before enumeration
 if(!feasible(a)){++one;return true;}A[i]=a;}
 // Materialize only after every single-color graph passes Hall.
 for(int i=0;i<f;i++){L[i]=perms(A[i]);if(L[i].empty())throw runtime_error("Hall mismatch");maxlist=max(maxlist,L[i].size());}
 // order lists smallest first, lazy pair compatibility; enumerate all cliques.
 array<int,f> order; iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return L[a].size()<L[b].size();});
 vector<vector<array<Rows,n*n>>> B(f);for(int a=0;a<f;a++){B[a].resize(f);for(int b=a+1;b<f;b++){B[a][b]=pairBad(order[a],order[b]);bool any=false;for(const auto&w:L[order[a]]){Rows m=A[order[b]];for(int x=0;x<n;x++)for(int v=0;v<n;v++)m[v]&=~B[a][b][n*x+w[x]][v];if(feasible(m)){any=true;break;}}if(!any){++two;return true;}}}
 array<P,k> z;z[0]=p;z[1]=q;uint64_t before=cliques;
 auto rec=[&](auto&&self,int d, const vector<vector<int>>& cand)->bool{if(d==f){++cliques;if(complete(z)||bigger(z)){++direct;return true;}cerr<<"COUNTEREXAMPLE candidate\n";for(auto w:z){for(int y:w)cerr<<y<<' ';cerr<<'\n';}return false;}
 int i=order[d];for(int idx:cand[d]){const auto& w=L[i][idx];z[2+i]=w;auto next=cand;bool ok=true;for(int e=d+1;e<f;e++){Rows forb{};for(int x=0;x<n;x++)for(int v=0;v<n;v++)forb[v]|=B[d][e][n*x+w[x]][v];auto& dest=next[e];dest.clear();for(int jdx:cand[e]){const auto& y=L[order[e]][jdx];bool legal=true;for(int v=0;v<n;v++)if(forb[v]>>y[v]&1){legal=false;break;}if(legal)dest.push_back(jdx);}if(dest.empty()){ok=false;break;}}
 if(ok&&!self(self,d+1,next))return false;}return true;};
 vector<vector<int>> cand(f);for(int d=0;d<f;d++){cand[d].resize(L[order[d]].size());iota(cand[d].begin(),cand[d].end(),0);}bool ok=rec(rec,0,cand);if(cliques==before)++two;return ok;}
// Generate binary cyclic words in canonical rotation, then multisets of words
// in nondecreasing order with total f marks and n-f unmarked positions.
vector<string> words;vector<P> reps;
void representatives(){for(int l=1;l<=n;l++)for(int bits=0;bits<(1<<l);bits++){if(pc(bits)>f||l-pc(bits)>n-f)continue;string w;for(int j=0;j<l;j++)w+=char('0'+(bits>>j&1));bool canon=true;for(int j=1;j<l;j++)if(w.substr(j)+w.substr(0,j)<w){canon=false;break;}if(canon)words.push_back(w);}sort(words.begin(),words.end());vector<string> chosen;
 auto rec=[&](auto&&self,int start,int a,int b)->void{if(a==f&&b==n-f){P z;int i=0,j=f;for(auto& w:chosen){vector<int> v;for(char c:w)v.push_back(c=='1'?i++:j++);for(int s=0;s<(int)v.size();s++)z[v[s]]=v[(s+1)%v.size()];}int e=0;for(int x=0;x<f;x++)e+=z[x]<f;if(e==0){bool loop=false;for(int x=f;x<n;x++)if(z[x]==x)loop=true;if(!loop)reps.push_back(z);}return;}for(int k0=start;k0<(int)words.size();k0++){auto &w=words[k0];int c=count(w.begin(),w.end(),'1'),d=w.size()-c;if(a+c>f||b+d>n-f)continue;chosen.push_back(w);self(self,k0,a+c,b+d);chosen.pop_back();}};rec(rec,0,0,0);}

vector<string> signature(const P& z){Mask seen=0;vector<string> out;for(int i=0;i<n;i++)if(!(seen>>i&1)){string w;int x=i;do{seen|=1u<<x;w+=x<f?'1':'0';x=z[x];}while(x!=i);string a=w;for(int j=1;j<(int)w.size();j++)a=min(a,w.substr(j)+w.substr(0,j));out.push_back(a);}sort(out.begin(),out.end());return out;}
P conjugate(const P& z,const P& h){P w;for(int i=0;i<n;i++)w[h[i]]=h[z[i]];return w;}
vector<P> automorphisms(const P& z){vector<P> out;P h;auto rec=[&](auto&&self,Mask dom,Mask im)->void{if(dom==all){out.push_back(h);return;}int x=lb(all^dom);for(int y=0;y<n;y++)if((x<f)==(y<f)&&!(im>>y&1)){int a=x,b=y;Mask d=dom,e=im;bool ok=true;do{if(d>>a&1||e>>b&1||(a<f)!=(b<f)){ok=false;break;}h[a]=b;d|=1u<<a;e|=1u<<b;a=z[a];b=z[b];}while(a!=x);if(ok&&b==y)self(self,d,e);}};rec(rec,0,0);return out;}
uint64_t rawtuples=0,rawscenarios=0;
int main(int argc,char**argv){representatives();cerr<<"first P reps="<<reps.size()<<'\n';int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):reps.size();for(int ii=start;ii<end;ii++){p=reps[ii];auto ps=signature(p);auto autos=automorphisms(p);Mask d=0,in=0;int ep=0;for(int x=0;x<n;x++)if(x>=f&&p[x]>=f){d|=1u<<x;in|=1u<<p[x];}else if(x<f&&p[x]<f)ep++;Rows a;for(int x=0;x<n;x++){a[x]=all;if(x>=f){a[x]&=~d;a[x]&=~(1u<<x);}if(in>>x&1)a[x]&=F;if(ep&&x<f)a[x]&=S;}
 uint64_t before=tuples;auto rec=[&](auto&&self,Mask used,Mask pending,int eq)->bool{if(!pending){++rawtuples;if(eq==0&&signature(q)<ps)return true;vector<P> common;for(const auto&h:autos){P w=conjugate(q,h);if(w<q)return true;if(w==q)common.push_back(h);}++tuples;prep();iota(g.begin(),g.end(),0);do{++rawscenarios;bool canon=true;for(const auto&h:common){Pair gg;for(int i=0;i<f;i++)gg[h[i]]=h[g[i]];if(gg<g){canon=false;break;}}if(canon&&!scenario())return false;}while(next_permutation(g.begin(),g.end()));return true;}int x=-1,best=99;for(Mask m=pending;m;m&=m-1){int i=lb(m),c=pc(a[i]&~used);if(c<best){x=i;best=c;}}if(!best)return true;for(Mask m=a[x]&~used;m;m&=m-1){int y=lb(m);int e=eq+(x<f&&y<f);if(e+ep>1)continue;q[x]=y;if(!self(self,used|(1u<<y),pending^(1u<<x),e))return false;}return true;};if(!rec(rec,0,all,0))return 2;cerr<<"P "<<ii<<" tuples="<<tuples-before<<" cumulative="<<tuples<<" scenarios="<<scenarios<<" one="<<one<<" pair="<<two<<" cliques="<<cliques<<" direct="<<direct<<" rawtuples="<<rawtuples<<" rawscenarios="<<rawscenarios<<" maxlist="<<maxlist<<'\n';}cout<<"PASS P="<<end-start<<" tuples="<<tuples<<" scenarios="<<scenarios<<" one="<<one<<" pair="<<two<<" cliques="<<cliques<<" direct="<<direct<<" rawtuples="<<rawtuples<<" rawscenarios="<<rawscenarios<<" maxlist="<<maxlist<<'\n';}
