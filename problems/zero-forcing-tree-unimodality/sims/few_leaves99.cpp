// Exact finite complement of the critical-deletion theorem (Agent 99).
// C++17; no dependencies. ./few_leaves99 L [shape-index]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using U=uint64_t; using W=__uint128_t;
constexpr int M=40;
struct Poly { std::array<U,M> a{}; int d=-1; };
Poly one(){Poly p;p.a[0]=1;p.d=0;return p;}
Poly add(const Poly&p,const Poly&q){Poly r;r.d=std::max(p.d,q.d);for(int i=0;i<=r.d;i++)r.a[i]=p.a[i]+q.a[i];return r;}
Poly mul(const Poly&p,const Poly&q){Poly r;if(p.d<0||q.d<0)return r;r.d=p.d+q.d;assert(r.d<M);for(int i=0;i<=p.d;i++)if(p.a[i])for(int j=0;j<=q.d;j++)r.a[i+j]+=p.a[i]*q.a[j];return r;}
Poly xp(const Poly&p,const Poly&q){ // (1+x)p - xq, q coefficientwise <= p
 Poly r;r.d=p.d+1;assert(r.d<M);if(p.d<0){assert(q.d<0);return {};}
 for(int i=0;i<=p.d;i++){assert(p.a[i]>=q.a[i]);r.a[i]+=p.a[i];r.a[i+1]+=p.a[i]-q.a[i];}
 while(r.d>=0&&!r.a[r.d])--r.d;
 return r;
}
Poly shift(const Poly&p){if(p.d<0)return {};Poly r;r.d=p.d+1;assert(r.d<M);for(int i=0;i<=p.d;i++)r.a[i+1]=p.a[i];return r;}
struct State{Poly A,B,C,F;int n;};
struct Agg{Poly P=one(),Q=one(),R{},S{};};
Agg append(const Agg&g,const State&t){return {mul(g.P,t.F),mul(g.Q,t.B),add(mul(g.R,t.F),mul(g.P,t.C)),add(mul(g.S,t.B),mul(g.Q,t.C))};}
State finish(const Agg&g,int n){State t{xp(g.P,g.Q),xp(g.R,g.S),shift(add(g.Q,g.S)),{},n};t.F=add(t.A,t.B);return t;}
State unary(const State&t){return finish(append(Agg{},t),t.n+1);}
using Shape=std::string;
Shape node(std::vector<Shape> c){std::sort(c.begin(),c.end());Shape s="(";for(auto&x:c)s+=x;return s+")";}
Shape star(int k){return node(std::vector<Shape>(k,"()"));}
std::vector<Shape> children(const Shape&s){std::vector<Shape> c;for(int i=1;i<(int)s.size()-1;){int j=i,depth=0;do{depth+=(s[j]=='('?1:-1);++j;}while(depth);c.push_back(s.substr(i,j-i));i=j;}return c;}
int mins(const Shape&s){return (int)s.size()/2;}
// All skeletons, rooted at indicated branch vertex (path at an end).
std::vector<Shape> shapes(int L){Shape q="()",a=star(2),b=star(3);
 if(L==2)return {node({q})};
 if(L==3)return {star(3)};
 if(L==4)return {star(4),node({q,q,a})};
 if(L==5)return {star(5),node({q,q,q,a}),node({q,a,a})};
 if(L==6)return {star(6),node({q,q,q,q,a}),node({q,q,q,b}),node({q,q,a,a}),node({q,b,a}),node({q,a,node({q,a})}),node({a,a,a})};
 std::abort();
}
using States=std::vector<State>;
std::map<std::pair<Shape,int>,States> memo;
void enumerate(const Shape&s,int cap,const std::function<void(const Agg&,int)>& f);
const States& branches(const Shape&s,int cap){auto key=std::make_pair(s,cap);auto it=memo.find(key);if(it!=memo.end())return it->second;States v;
 enumerate(s,cap,[&](const Agg&g,int n){State t=finish(g,n);for(;;){v.push_back(t);if(t.n==cap)break;t=unary(t);}});
 std::stable_sort(v.begin(),v.end(),[](auto&a,auto&b){return a.n<b.n;});return memo.emplace(std::move(key),std::move(v)).first->second;
}
void enumerate(const Shape&s,int cap,const std::function<void(const Agg&,int)>& f){auto c=children(s);int k=c.size();std::vector<int> rem(k+1);for(int i=k-1;i>=0;i--)rem[i]=rem[i+1]+mins(c[i]);if(1+rem[0]>cap)return;
 std::vector<const States*> options;for(auto&t:c)options.push_back(&branches(t,cap-rem[0]+mins(t)-1));
 // Nondecreasing indices on identical sibling shapes. Every length-expanded
 // rooted tree occurs, since each child shape is expanded independently and
 // an unordered sibling multiset can be sorted in the common variant list.
 std::function<void(int,int,size_t,const Agg&)> rec=[&](int i,int n,size_t prev,const Agg&g){if(i==k){f(g,n);return;}auto&v=*options[i];size_t start=(i&&c[i]==c[i-1])?prev:0;for(size_t j=start;j<v.size();j++){auto&t=v[j];if(n+t.n+rem[i+1]>cap)break;rec(i+1,n+t.n,j,append(g,t));}};
 rec(0,1,0,Agg{});
}
bool unimodal(const Poly&f){bool down=false;for(int i=1;i<=f.d;i++){if(f.a[i]<f.a[i-1])down=true;if(down&&f.a[i]>f.a[i-1])return false;}return true;}
bool lc(const Poly&f,int n,bool ultra){for(int i=1;i<f.d;i++){W lhs=W(f.a[i])*f.a[i],rhs=W(f.a[i-1])*f.a[i+1];if(ultra){lhs*=i*(n-i);rhs*=(i+1)*(n-i+1);}if(lhs<rhs)return false;}return true;}
int main(int argc,char**argv){if(argc<2)return 2;int L=std::atoi(argv[1]);assert(2<=L&&L<=6);auto sh=shapes(L);int cap=L==2?3:L*(L+1)-5;int which=argc>=3?std::atoi(argv[2]):-1;assert(which<0||which<(int)sh.size());U total=0;
 for(int i=0;i<(int)sh.size();i++){if(which>=0&&which!=i)continue;memo.clear();std::array<U,M> counts{};U cnt=0,nonlc=0,nonulc=0;enumerate(sh[i],cap,[&](const Agg&g,int n){Poly f=xp(add(g.P,g.R),add(g.Q,g.S));assert(f.a[0]==1);if(!unimodal(f)){std::cerr<<"FAIL L="<<L<<" shape="<<i<<" n="<<n<<" coeff=";for(int j=0;j<=f.d;j++)std::cerr<<f.a[j]<<",";std::cerr<<"\n";std::exit(1);}nonlc+=!lc(f,n,false);nonulc+=!lc(f,n,true);++cnt;++counts[n];});total+=cnt;std::cout<<"L="<<L<<" shape="<<i<<" skeleton="<<sh[i]<<" cap="<<cap<<" count="<<cnt<<" nonLC="<<nonlc<<" nonULC="<<nonulc<<" by_n=";for(int n=1;n<=cap;n++)if(counts[n])std::cout<<n<<":"<<counts[n]<<",";std::cout<<std::endl;}
 std::cout<<"PASS L="<<L<<" total="<<total<<std::endl;
}
