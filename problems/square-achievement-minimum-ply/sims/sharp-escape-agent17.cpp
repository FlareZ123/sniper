// Independent exact checker for Reid's plus rule with reduced read boards.
// C++20. Coordinates are zero based. Source rule: sean-reid/square-achievement v1.0.0.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <optional>
#include <tuple>
#include <vector>
using namespace std;
constexpr int R=6,N=23,M=N*N;
int B=16;
using V=vector<int>;
int cell(int a,int b){return a*N+b;} int row(int a){return a/N;} int col(int a){return a%N;}
bool in(int a,int k){return a>=0&&row(a)<k&&col(a)<k;}
bool has(const V &v,int a){return find(v.begin(),v.end(),a)!=v.end();}
bool empty(const V&x,const V&o,int a){return !has(x,a)&&!has(o,a);}
int maxcoord(int a){return max(row(a),col(a));}
struct Pairs{int n=0;array<pair<int,int>,2> z;};
static Pairs tab[M][M];
V region;
void init(){
 for(int a=0;a<R;++a)for(int b=0;b<R;++b)region.push_back(cell(a,b));
 // Enumerate all axis-parallel squares and each complementary corner pair.
 for(int s=1;s<N;++s)for(int i=0;i+s<N;++i)for(int j=0;j+s<N;++j){
  int t[4]={cell(i,j),cell(i+s,j),cell(i,j+s),cell(i+s,j+s)};
  for(int a=0;a<4;++a)for(int b=a+1;b<4;++b){V z;for(int c=0;c<4;++c)if(c!=a&&c!=b)z.push_back(t[c]);
   auto &p=tab[t[a]][t[b]];assert(p.n<2);p.z[p.n++]={z[0],z[1]};
   tab[t[b]][t[a]]=p;
  }
 }
}
V threats(const V &x,const V&o,int k){
 V t;
 for(size_t i=0;i<x.size();++i)for(size_t j=i+1;j<x.size();++j){
  auto &p=tab[x[i]][x[j]];for(int l=0;l<p.n;++l){auto [a,b]=p.z[l];if(!in(a,k)||!in(b,k))continue;
   if(has(x,a)&&empty(x,o,b))t.push_back(b);
   if(has(x,b)&&empty(x,o,a))t.push_back(a);
  }
 }
 sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());return t;
}
// Unique B6 corner of a square through the two free replies, if any.
// Threshold >= 11 guarantees uniqueness and top-left orientation.
int hidden(int a,int b,int threshold){
 if(maxcoord(a)<threshold||maxcoord(b)<threshold)return -1;
 int h=-1;auto &p=tab[a][b];for(int j=0;j<p.n;++j){auto[u,v]=p.z[j];for(int w:{u,v})if(in(w,R)){assert(h<0||h==w);h=w;}}
 return h;
}
int opening(){return cell(2,2);}
int second(int p){if(p==cell(1,3)||p==cell(2,3)||p==cell(3,3))return cell(2,1);if(p==cell(2,1)||p==cell(4,3))return cell(2,3);if(p==cell(3,1)||p==cell(3,2))return cell(1,2);return cell(3,2);}
struct State{V x,o,pre;};
// Abstract single forced step; 0 = failure, 1 = singleton, 2 = fork.
int step(State &a,int m,int hot){
 if(!in(m,R)||!empty(a.x,a.o,m))return 0;
 a.x.push_back(m);
 if(!threats(a.o,a.x,B).empty())return 0;
 V t=threats(a.x,a.o,R);if(t.size()>=2)return 2;
 if(t.empty()||t[0]==hot)return 0;
 a.o.push_back(t[0]);return 1;
}
bool force_line(State a,const V&line,int hot){for(int m:line){int w=step(a,m,hot);if(w!=1)return w==2;}return false;}
using Key=tuple<int,int,int>;
optional<pair<Key,V>> find_plus(const State&a,int hot){
 optional<pair<Key,V>> best;
 for(int c:a.x)for(int s:{1,2}){
  int i=row(c),j=col(c);if(i<s||j<s||i+s>=R||j+s>=R)continue;
  V arm={cell(i-s,j),cell(i+s,j),cell(i,j-s),cell(i,j+s)},todo;
  for(int m:arm)if(!has(a.x,m))todo.push_back(m);
  if(todo.empty()||any_of(todo.begin(),todo.end(),[&](int m){return has(a.o,m);}))continue;
  Key key={(int)todo.size(),s,c};if(best&&!(key<best->first))continue;
  // Permutations in the order of the original arm list, not sorted cell order.
  V index(todo.size());for(int k=0;k<(int)todo.size();++k)index[k]=k;
  do{V line;for(int k:index)line.push_back(todo[k]);if(force_line(a,line,hot)){best=pair{key,line};break;}}while(next_permutation(index.begin(),index.end()));
 }
 return best;
}
optional<V> line_of(State root,int hot){
 vector<State> front={root};
 for(int d=0;d<=3&&!front.empty();++d){
  optional<pair<Key,V>> best;
  for(const State&a:front){if(!threats(a.o,a.x,B).empty())continue;auto p=find_plus(a,hot);if(p&&(!best||p->first<best->first)){V line=a.pre;line.insert(line.end(),p->second.begin(),p->second.end());best=pair{p->first,line};}}
  if(best)return best->second;
  if(d==3)break;
  vector<State> next;
  for(const State&a:front)for(int m:region){if(!empty(a.x,a.o,m))continue;State b=a;if(step(b,m,hot)==1){b.pre.push_back(m);next.push_back(move(b));}}
  front=move(next);
 }
 return nullopt;
}
void print_cell(int a){if(a<0)cout<<"none";else cout<<'('<<row(a)<<','<<col(a)<<')';}
long long tested=0,steps=0,exceptional=0;int maxply=0;
// Verify the abstract strategy on the actual representative plus a guard
// forbidding a singleton block at ANY potential unseen hazard, even if hot
// is not recorded by the chosen threshold. This is stronger than simulation.
bool check(int p,int q,int threshold,int hazard=-1){
 V x={opening(),second(p)},o={p,q};
 if(p==q||!empty({x[0],x[1]}, {},p)||!empty({x[0],x[1]}, {},q))return true;
 ++tested;int hot=threshold==0?(hazard>=0?hazard:hidden(p,q,12)):hidden(p,q,threshold);if(hazard>=0&&hot!=hazard)++exceptional;
 V near;for(int v:o)if(in(v,B))near.push_back(v);
 auto line=line_of({x,near,{}},hot);
 auto fail=[&](const char*why,int m=-1){cout<<"FAIL threshold="<<threshold<<" "<<why<<" free=";print_cell(p);print_cell(q);cout<<" hot=";print_cell(hot);cout<<" hazard=";print_cell(hazard);cout<<" move=";print_cell(m);cout<<" X=";for(int v:x)print_cell(v);cout<<" O=";for(int v:o)print_cell(v);cout<<"\n";return false;};
 if(!line)return fail("no committed line");
 for(int k=0;k<36;++k){
  ++steps;auto w=threats(x,near,R);if(!w.empty()){maxply=max(maxply,(int)(2*x.size()+1));return true;}
  int m=-1;auto t=threats(near,x,B);if(!t.empty())m=t[0];else for(int v:*line)if(!has(x,v)){m=v;break;}
  if(!in(m,R)||!empty(x,o,m))return fail("illegal or non-region move",m);
  x.push_back(m);auto ot=threats(o,x,N);if(!ot.empty())return fail("O immediate win",ot[0]);
  auto xt=threats(x,o,R);if(xt.empty())return fail("nonforcing",m);
  if(xt.size()>=2){maxply=max(maxply,(int)(2*x.size()+1));return true;}
  if(xt[0]==hazard)return fail("unseen hazard forced",xt[0]);
  o.push_back(xt[0]);near.push_back(xt[0]);
 }
 return fail("line did not terminate");
}
// A genuine losing forced prefix, not merely a failed conservative check.
void counterexample(int b,int t,int w){
 B=b;int p=cell(3,w),q=cell(w+2,w),h=cell(3,1),g=cell(w+2,1);
 V x={opening(),second(p)},o={p,q},near;for(int a:o)if(in(a,B))near.push_back(a);
 assert(hidden(p,q,t)<0);auto line=line_of({x,near,{}},-1);assert(line);
 int m=(*line)[0];assert(m==cell(2,1));x.push_back(m);
 assert(threats(o,x,N).empty());assert(threats(x,o,R)==V{h});
 o.push_back(h);near.push_back(h);assert(threats(x,o,R).empty());assert(has(threats(o,x,N),g));assert(!in(g,B));
 assert(threats(near,x,B).empty());m=-1;for(int a:*line)if(!has(x,a)){m=a;break;}
 assert(in(m,R)&&empty(x,o,m));x.push_back(m);assert(has(threats(o,x,N),g));
 cout<<"LOSS base="<<B<<" threshold="<<t<<" O1=";print_cell(p);cout<<" O2=";print_cell(q);cout<<" X3=(2,1) O3=(3,1) X4=";print_cell(m);cout<<" O4=";print_cell(g);cout<<"\n";
}

// Literal small-read search: require no hidden complementary S cell at all,
// so the escape-specific summary is unambiguously empty even below B11.
// Report actual O wins (not guard or heuristic failures).
optional<V> losing_history(int p,int q,int board){
 V x={opening(),second(p)},o={p,q};
 if(p==q||!empty(x,{},p)||!empty(x,{},q))return nullopt;
 if(in(p,B)&&in(q,B))return nullopt;
 auto &pp=tab[p][q];
 for(int j=0;j<pp.n;++j)if(in(pp.z[j].first,R)||in(pp.z[j].second,R))return nullopt;
 V near;for(int a:o)if(in(a,B))near.push_back(a);
 auto line=line_of({x,near,{}},-1);if(!line)return nullopt;
 V hist={x[0],p,x[1],q};
 for(int k=0;k<36;++k){
  if(!threats(x,near,R).empty())return nullopt;
  int m=-1;auto t=threats(near,x,B);
  if(!t.empty())m=t[0];else for(int v:*line)if(!has(x,v)){m=v;break;}
  if(!in(m,R)||!empty(x,o,m))return nullopt;
  x.push_back(m);hist.push_back(m);
  auto ot=threats(o,x,board);
  if(!ot.empty()){hist.push_back(ot[0]);return hist;}
  auto xt=threats(x,o,R);
  if(xt.size()!=1)return nullopt;
  o.push_back(xt[0]);near.push_back(xt[0]);hist.push_back(xt[0]);
 }
 return nullopt;
}
void sharp_escape(){
 for(B=6;B<=10;++B){
  bool found=false;
  for(int n=11;n<=23&&!found;++n){
   V v;for(int a=0;a<n;++a)for(int b=0;b<n;++b)v.push_back(cell(a,b));
   for(int p:v){if(found)break;for(int q:v){auto loss=losing_history(p,q,n);if(loss){cout<<"ESCAPE LOSS base="<<B<<" board="<<n<<" ply="<<loss->size()<<" history=";for(int z:*loss)print_cell(z);cout<<"\n";found=true;break;}}}
  }
  if(!found)cout<<"NO EMPTY-HAZARD LOSS FOUND base="<<B<<"\n";
 }
}

int main(int argc,char**argv){
 init();if(argc>1&&string(argv[1])=="sharp-escape"){sharp_escape();return 0;}if(argc>1&&string(argv[1])=="loss"){for(int b=6;b<=13;++b)counterexample(b,12,11);for(int b=6;b<=12;++b)counterexample(b,11,10);return 0;}B=argc>1?stoi(argv[1]):16;int th=argc>2?stoi(argv[2]):12;assert(B>=11&&B<=17);assert(th==0||th==11||th==12);
 V inside;for(int a=0;a<B;++a)for(int b=0;b<B;++b)inside.push_back(cell(a,b));
 // Both near; all ordered legal pairs. Three corners in B_B imply
 // the fourth corner also belongs to B_B.
 for(int p:inside)for(int q:inside)if(!check(p,q,th))return 1;
 // No-hazard representatives, including both far.
 int f1=cell(22,22),f2=cell(22,21);
 for(int p:inside)if(!check(p,f2,th)||!check(f1,p,th))return 1;
 if(!check(f1,f2,th))return 1;
 // Both far: a side-B square through each possible hidden corner.
 for(int h:region){int a=row(h),b=col(h);bool seen[2]={};for(int d=6;max(a,b)+d<N;++d){V corners={cell(a+d,b+d),cell(a+d,b),cell(a,b+d)};for(int p:corners)for(int q:corners)if(p!=q&&!in(p,B)&&!in(q,B)){bool marked=th==0||hidden(p,q,th)>=0;if(!seen[marked]){seen[marked]=true;if(!check(p,q,th,h))return 1;}}}assert(seen[1]||seen[0]);}
 // One near, one far: near is an aligned arm; far may be either of
 // the other two corners. Both orders and orientations are covered.
 for(int a=0;a<R;++a)for(int b=0;b<R;++b)for(int w=0;w<B;++w){int s=w-b;if(s<=0||a+s<B)continue;assert(a+s<N);
  int h=cell(a,b),p=cell(a,w),q=cell(a+s,w);if(!check(p,q,th,h)||!check(q,p,th,h))return 1;
  h=cell(b,a);p=cell(w,a);q=cell(w,a+s);if(!check(p,q,th,h)||!check(q,p,th,h))return 1;
 }
 cout<<"PASS base="<<B<<" threshold="<<th<<" cases="<<tested<<" checked_steps="<<steps<<" maxply="<<maxply<<" unrecorded_hazard_cases="<<exceptional<<"\n";
}
