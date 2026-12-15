#pragma once
// Exact simplex-grid lower/upper bounds for nonnegative support queries.
#include <algorithm>
#include <array>
#include <cstdint>
#include <limits>
#include <map>
#include <numeric>
#include <unordered_map>
#include <stdexcept>
#include <vector>
namespace grid132 {
using U=uint64_t; using W=__uint128_t;
inline U narrow(W x){if(x>std::numeric_limits<U>::max())throw std::overflow_error("grid u64");return U(x);}
constexpr int choose(int n,int k){return k==0?1:choose(n-1,k-1)*n/k;}
constexpr int power(int a,int b){return b==0?1:a*power(a,b-1);}
template<int N,int Q> struct Table{
 static constexpr int R=choose(Q+N-1,N-1);
 using Ray=std::array<unsigned,N>;
 std::array<Ray,R> ray{};
 std::array<int,power(Q+1,N)> id{};
 int count=0;
 Table(){id.fill(-1);Ray x{};generate(0,Q,x);if(count!=R)throw std::logic_error("ray count");}
 static int code(const Ray&x){int v=0;for(auto a:x)v=v*(Q+1)+int(a);return v;}
 void generate(int i,int rem,Ray&x){if(i==N-1){x[i]=rem;id[code(x)]=count;ray[count++]=x;return;}for(int k=0;k<=rem;k++){x[i]=k;generate(i+1,rem-k,x);}}
};
template<int N,int Q> class Support {
 static_assert((N==3||N==4)&&Q>=1);
 using T=Table<N,Q>; using Ray=typename T::Ray;
 static constexpr int R=T::R;
 static const T& table(){static const T t;return t;}
 public: using Point=std::array<U,N>;
 private:
 struct Signed{std::array<int64_t,N>s;Point p;};
 struct Node{std::array<U,R> bound;std::array<size_t,R> win;int l=-1,r=-1;size_t a,b;};
 struct Query{std::array<int,N> id{};std::array<U,N> weight{};int n=0;};
 bool lower;
 std::vector<Node> nodes;
 std::unordered_map<U,std::pair<U,size_t>> cache;
 static U dot(const Point&a,const Point&b){W v=0;for(int j=0;j<N;j++){W z=W(a[j])*b[j];if(~W(0)-v<z)throw std::overflow_error("grid dot");v+=z;}return narrow(v);}
 static U raydot(const Point&a,const Ray&b){W v=0;for(int j=0;j<N;j++)v+=W(a[j])*b[j];return narrow(v);}
 static bool dominates(const std::map<int64_t,int64_t>& m,int64_t a,int64_t b){auto it=m.upper_bound(a);return it!=m.begin()&&std::prev(it)->second<=b;}
 static void insert(std::map<int64_t,int64_t>&m,int64_t a,int64_t b){if(dominates(m,a,b))return;auto it=m.lower_bound(a);while(it!=m.end()&&it->second>=b)it=m.erase(it);m[a]=b;}
 void prune(std::vector<Point> raw){
  std::vector<Signed> a;a.reserve(raw.size());
  for(const auto&v:raw){Signed z;z.p=v;for(int j=0;j<N;j++){if(v[j]>U(INT64_MAX))throw std::overflow_error("grid sign");z.s[j]=lower?int64_t(v[j]):-int64_t(v[j]);}a.push_back(z);}
  std::array<int,N> order{};int active=0,all=0;
  for(int j=0;j<N;j++){bool diff=false;for(const auto&z:a)if(z.s[j]!=a[0].s[j]){diff=true;break;}if(diff)order[active++]=j;}
  all=active;for(int j=0;j<N;j++){bool seen=false;for(int k=0;k<active;k++)if(order[k]==j)seen=true;if(!seen)order[all++]=j;}
  std::sort(a.begin(),a.end(),[&](const Signed&x,const Signed&y){for(int j:order)if(x.s[j]!=y.s[j])return x.s[j]<y.s[j];return false;});
  if(active<=3){std::map<int64_t,int64_t> m;std::vector<Signed> keep;for(const auto&z:a){int y=order[1],w=order[2];if(dominates(m,z.s[y],z.s[w]))continue;insert(m,z.s[y],z.s[w]);
    if(active==2){while(keep.size()>=2){const auto&u=keep[keep.size()-2].s;const auto&v=keep.back().s;int x=order[0];__int128 cross=__int128(v[x]-u[x])*(z.s[y]-u[y])-__int128(v[y]-u[y])*(z.s[x]-u[x]);if(cross>0)break;keep.pop_back();}}keep.push_back(z);}
   for(const auto&z:keep)p.push_back(z.p);
  }else if constexpr(N==4){
   std::vector<int64_t> ys;ys.reserve(a.size());for(const auto&z:a)ys.push_back(z.s[1]);std::sort(ys.begin(),ys.end());ys.erase(std::unique(ys.begin(),ys.end()),ys.end());
   std::vector<std::map<int64_t,int64_t>> m(ys.size()+1);
   for(const auto&z:a){size_t y=std::lower_bound(ys.begin(),ys.end(),z.s[1])-ys.begin()+1;bool bad=false;
    for(size_t j=y;j;j-=j&-j)if(dominates(m[j],z.s[2],z.s[3])){bad=true;break;}
    if(bad)continue;p.push_back(z.p);for(size_t j=y;j<m.size();j+=j&-j)insert(m[j],z.s[2],z.s[3]);}
  }
 }
 int build(size_t a,size_t b){
  int i=int(nodes.size());nodes.push_back({});nodes[i].a=a;nodes[i].b=b;
  if(b-a<=12){for(int k=0;k<R;k++){U best=raydot(p[a],table().ray[k]);size_t w=a;for(size_t j=a+1;j<b;j++){U v=raydot(p[j],table().ray[k]);if(lower?v<best:v>best){best=v;w=j;}}nodes[i].bound[k]=best;nodes[i].win[k]=w;}return i;}
  Point mn=p[a],mx=p[a];for(size_t j=a+1;j<b;j++)for(int k=0;k<N;k++){mn[k]=std::min(mn[k],p[j][k]);mx[k]=std::max(mx[k],p[j][k]);}
  int ax=0;for(int k=1;k<N;k++)if(mx[k]-mn[k]>mx[ax]-mn[ax])ax=k;
  size_t mid=(a+b)/2;std::nth_element(p.begin()+a,p.begin()+mid,p.begin()+b,[&](const Point&x,const Point&y){return x[ax]<y[ax];});
  int l=build(a,mid),r=build(mid,b);nodes[i].l=l;nodes[i].r=r;
  for(int k=0;k<R;k++){int j=(lower?nodes[l].bound[k]<=nodes[r].bound[k]:nodes[l].bound[k]>=nodes[r].bound[k])?l:r;nodes[i].bound[k]=nodes[j].bound[k];nodes[i].win[k]=nodes[j].win[k];}
  return i;
 }
 static Query decompose(const Point&x){
  Query z;W sum=0;for(U v:x)sum+=v;if(!sum)return z;U S=narrow(sum);
  Ray q{};std::array<U,N> r{};int used=0;for(int i=0;i<N;i++){W w=W(Q)*x[i];q[i]=unsigned(w/S);r[i]=U(w%S);used+=q[i];}
  auto add=[&](const Ray&v,U w){if(!w)return;int id=table().id[T::code(v)];if(id<0||z.n>=N)throw std::logic_error("grid decomposition");z.id[z.n]=id;z.weight[z.n++]=w;};
  int k=Q-used;
  if(k==0){add(q,S);return z;}
  if constexpr(N==3){
   if(k==1){for(int i=0;i<N;i++){auto v=q;v[i]++;add(v,r[i]);}}
   else if(k==2){for(int i=0;i<N;i++){auto v=q;for(int j=0;j<N;j++)if(i!=j)v[j]++;add(v,S-r[i]);}}
   else throw std::logic_error("grid deficit");
  }else{
   // Systematic rounding of a point in the k-th hypersimplex.
   std::array<W,N+1> cum{};std::vector<U> bp{0,S};for(int i=0;i<N;i++){cum[i+1]=cum[i]+r[i];if(i<N-1)bp.push_back(U(cum[i+1]%S));}
   if(cum[N]!=W(k)*S)throw std::logic_error("grid remainder");std::sort(bp.begin(),bp.end());bp.erase(std::unique(bp.begin(),bp.end()),bp.end());
   for(size_t j=0;j+1<bp.size();j++){U a=bp[j];Ray v=q;int chosen=0;for(int i=0;i<N;i++){W lo=cum[i],hi=cum[i+1],y=a;if(y<lo)y+=((lo-y+S-1)/S)*S;if(y<hi){v[i]++;chosen++;}}if(chosen!=k)throw std::logic_error("grid sample");add(v,bp[j+1]-a);}
  }
  return z;
 }
 static W bound(const Node&n,const Query&q){W b=0;for(int i=0;i<q.n;i++)b+=W(q.weight[i])*n.bound[q.id[i]];return b;}
 void search(int i,const Point&x,const Query&q,W b,U&best,size_t&win)const{
  if(lower?b>=W(Q)*best:b<=W(Q)*best)return;
  const Node& n=nodes[i];if(n.l<0){for(size_t j=n.a;j<n.b;j++){U v=dot(x,p[j]);if(lower?v<best:v>best){best=v;win=j;}}return;}
  W bl=bound(nodes[n.l],q),br=bound(nodes[n.r],q);
  if(lower?bl<br:bl>br){search(n.l,x,q,bl,best,win);search(n.r,x,q,br,best,win);}else{search(n.r,x,q,br,best,win);search(n.l,x,q,bl,best,win);}
 }
 std::pair<U,size_t> exact(const Point&x)const{
  if(nodes.empty()){U best=dot(x,p[0]);size_t win=0;for(size_t i=1;i<p.size();i++){U v=dot(x,p[i]);if(lower?v<best:v>best){best=v;win=i;}}return {best,win};}
  Query q=decompose(x);if(!q.n)return {0,0};size_t win=nodes[0].win[q.id[0]];U best=dot(x,p[win]);for(int i=1;i<q.n;i++){size_t j=nodes[0].win[q.id[i]];U v=dot(x,p[j]);if(lower?v<best:v>best){best=v;win=j;}}search(0,x,q,bound(nodes[0],q),best,win);return {best,win};
 }
 struct Dynamic{std::array<Point,N> ray{};std::array<U,N> wt{};int n=0;};
 static Dynamic decomp(const Point&x,unsigned M){
  Dynamic z;W sum=0;for(U v:x)sum+=v;if(!sum)return z;U S=narrow(sum);Point q{};std::array<U,N> r{};unsigned used=0;
  for(int i=0;i<N;i++){W w=W(M)*x[i];q[i]=U(w/S);r[i]=U(w%S);used+=q[i];}
  auto add=[&](const Point&v,U w){if(!w)return;if(z.n>=N)throw std::logic_error("dynamic grid size");z.ray[z.n]=v;z.wt[z.n++]=w;};unsigned k=M-used;
  if(!k){add(q,S);return z;}
  if constexpr(N==3){if(k==1){for(int i=0;i<N;i++){auto v=q;v[i]++;add(v,r[i]);}}else if(k==2){for(int i=0;i<N;i++){auto v=q;for(int j=0;j<N;j++)if(i!=j)v[j]++;add(v,S-r[i]);}}else throw std::logic_error("dynamic deficit");}
  else{std::array<W,N+1> cum{};std::array<U,N+1> bp{};bp[N]=S;for(int i=0;i<N;i++){cum[i+1]=cum[i]+r[i];if(i<N-1)bp[i+1]=U(cum[i+1]%S);}if(cum[N]!=W(k)*S)throw std::logic_error("dynamic remainder");std::sort(bp.begin(),bp.end());
   for(int j=0;j<N;j++){U a=bp[j];if(a==bp[j+1])continue;Point v=q;unsigned chosen=0;for(int i=0;i<N;i++){W lo=cum[i],hi=cum[i+1],y=a;if(y<lo)y+=((lo-y+S-1)/S)*S;if(y<hi){v[i]++;chosen++;}}if(chosen!=k)throw std::logic_error("dynamic sample");add(v,bp[j+1]-a);}}
  return z;
 }
 std::pair<U,size_t> cached(Point r){U g=0;for(U x:r)g=std::gcd(g,x);if(!g)throw std::logic_error("zero ray");U key=0;for(U&x:r){x/=g;if(x>=128)throw std::logic_error("ray key");key=(key<<7)|x;}auto it=cache.find(key);if(it==cache.end())it=cache.emplace(key,exact(r)).first;return {narrow(W(g)*it->second.first),it->second.second};}
 static bool close(U b,U w,unsigned ppm,bool lower){return lower?W(b)*1000000>=W(w)*(1000000-ppm):W(b)*1000000<=W(w)*(1000000+ppm);}

 public:
 std::vector<Point> p;
 explicit Support(std::vector<Point> raw,bool lo):lower(lo){if(raw.empty())throw std::logic_error("empty grid support");prune(std::move(raw));if(p.empty())throw std::logic_error("pruned grid support");if(p.size()>12){nodes.reserve(2*p.size());build(0,p.size());}}
 U ext(const Point&x)const{return exact(x).first;}
 // Directed interpolation is accepted only with a certified relative gap.
 // Exact fallback means the tolerance never compromises a proof bound.
 U ext_bound(const Point&x,unsigned ppm){
  if(!ppm||ppm>=1000000||nodes.empty())return ext(x);
  Query q=decompose(x);if(!q.n)return 0;size_t win=nodes[0].win[q.id[0]];U witness=dot(x,p[win]);for(int i=1;i<q.n;i++){size_t j=nodes[0].win[q.id[i]];U v=dot(x,p[j]);if(lower?v<witness:v>witness){witness=v;win=j;}}
  W b=bound(nodes[0],q);U v=narrow(b/Q+(!lower&&b%Q!=0));if(close(v,witness,ppm,lower))return v;
  for(unsigned M: {unsigned(2*Q),unsigned(4*Q),unsigned(8*Q)}){
   auto a=decomp(x,M);W z=0;for(int i=0;i<a.n;i++){auto [e,j]=cached(a.ray[i]);z+=W(a.wt[i])*e;U y=dot(x,p[j]);if(lower?y<witness:y>witness){witness=y;win=j;}}
   U w=narrow(z/M+(!lower&&z%M!=0));v=lower?std::max(v,w):std::min(v,w);if(close(v,witness,ppm,lower))return v;
  }
  search(0,x,q,b,witness,win);return witness;
 }
};
}
