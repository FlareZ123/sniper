// Weighted affine GF(2) relaxation; independent of the choice of projection.
// All rejections are exact; resource limits only skip the gate.
#include "binary_syndrome35.hpp"
#include <cstdlib>
namespace syndrome35 {
using namespace syn35;
constexpr int B=N+2;
using Vec=V<B>;
struct Option{int id;I cost;};
inline Vec rowvec(int id){
  Vec v;if(id<0)return v;
  const auto& r=rows[id];
  for(int j=0;j<r.k;++j)v.flip(r.x[j]-1);
  if(r.d>=HIGH)v.flip(N);
  if(r.d>=MID&&r.d<HIGH&&(r.k&1))v.flip(N+1);
  return v;
}
inline int cfg(const char* key,int def){
  const char* p=std::getenv(key);return p?std::atoi(p):def;
}
inline bool gate(const Case& z,State& s,const std::vector<I>& costs,
                 const std::array<I,D>& omit,I R,int k){
  std::vector<std::vector<Option>> g;
  std::vector<int> ds;
  std::vector<Vec> base;
  Vec target;for(int j=0;j<N;++j)target.flip(j);
  if(z.H&1)target.flip(N);
  if(z.T&1)target.flip(N+1);
  I offset=0;
  for(int d=FIRST;d<D;++d){
    if(d<MID&&!s.must[d])continue;
    if(d>=MID&&d<HIGH&&d==z.m)continue;
    std::vector<Option> v;
    for(int id:byD[d])if(s.live[id])v.push_back({id,costs[id]});
    if(d>=HIGH&&s.h[d]!=2)v.push_back({-1,omit[d]});
    if(v.empty())return false;
    auto b=std::min_element(v.begin(),v.end(),[](auto a,auto b){return a.cost<b.cost;});
    I c=b->cost;assert(c>=0);base.push_back(rowvec(b->id));target^=base.back();
    offset+=c;
    for(auto& o:v){assert(o.cost>=c);o.cost-=c;}
    ds.push_back(d);g.push_back(std::move(v));
  }
  if(offset>R)return false;
  const I cap=R-offset;
  struct Ref{int d,j;I c;};
  std::vector<Ref> order;
  for(int d=0;d<(int)g.size();++d)for(int j=0;j<(int)g[d].size();++j)
    if(g[d][j].cost<=cap)order.push_back({d,j,g[d][j].cost});
  std::stable_sort(order.begin(),order.end(),[](auto a,auto b){return a.c<b.c;});
  Basis<B> basis;
  for(auto a:order){
    basis.insert(rowvec(g[a.d][a.j].id)^base[a.d]);
    // Every vector has point parity equal to middle-length parity plus
    // low-row parity; low differences always have even point parity.
    if((int)basis.birth.size()==B-1)break;
  }
  auto red=basis.reduce(target);
  if(red.first>=0){
    // Check an explicit annihilator independently of rank reduction.
    auto u=basis.dual(red.first);assert(u.dot(target));
    for(auto a:order)assert(!u.dot(rowvec(g[a.d][a.j].id)^base[a.d]));
    std::cout<<"SYN_PARITY_REJECT "<<z.m<<" rank="<<basis.birth.size()
             <<" witness=";
    for(int j=0;j<B;++j)if(u.get(j))std::cout<<j+1<<",";
    std::cout<<"\n";return false;
  }
  k=std::min(k,(int)basis.birth.size());
  std::vector<int> piv;
  // Include latest target-active coordinate, then the latest births.
  for(auto it=basis.birth.rbegin();it!=basis.birth.rend();++it)
    if(std::find(red.second.begin(),red.second.end(),*it)!=red.second.end()){
      if(k)piv.push_back(*it);break;
    }
  for(auto it=basis.birth.rbegin();it!=basis.birth.rend()&&(int)piv.size()<k;++it)
    if(std::find(piv.begin(),piv.end(),*it)==piv.end())piv.push_back(*it);
  std::array<int,B> sig{};
  int mask=0;
  for(int j=0;j<k;++j){
    auto u=basis.dual(piv[j]);
    if(u.dot(target))mask|=1<<j;
    for(int x=0;x<B;++x)if(u.get(x))sig[x]|=1<<j;
  }
  auto encode=[&](const Vec& v){
    int m=0;
    for(int w=0;w<Vec::W;++w){uint64_t x=v.a[w];while(x){
      int p=__builtin_ctzll(x);m^=sig[64*w+p];x&=x-1;
    }}return m;
  };
  auto encrow=[&](int id){
    if(id<0)return 0;
    const auto& r=rows[id];int m=0;
    for(int j=0;j<r.k;++j)m^=sig[r.x[j]-1];
    if(r.d>=HIGH)m^=sig[N];
    if(r.d>=MID&&r.d<HIGH&&(r.k&1))m^=sig[N+1];
    return m;
  };
  std::vector<Group> options(g.size());
  std::vector<int> bm(g.size());
  for(int d=0;d<(int)g.size();++d){
    bm[d]=encode(base[d]);
    for(auto o:g[d])if(o.cost<=cap)options[d].emplace_back(encrow(o.id)^bm[d],o.cost);
  }
  auto ans=solve(std::move(options),k,mask,cap);
  if(ans.best==inf){
    std::cout<<"SYN_DP_REJECT "<<z.m<<" rank="<<basis.birth.size()
      <<" bits="<<k<<" target="<<mask<<"\n";return false;
  }
  int removed=0,forced=0;
  for(int d=0;d<(int)g.size();++d)for(auto o:g[d]){
    int m=encrow(o.id)^bm[d];
    if(syn35::plus(o.cost,ans.outside[d][m],cap)!=inf)continue;
    if(o.id>=0){if(s.live[o.id]){s.live[o.id]=false;++removed;}}
    else if(s.h[ds[d]]==1){s.forceHigh(ds[d]);++forced;}
    else if(s.h[ds[d]]==0)return false; // sole omission option
  }
  if(removed||forced)std::cout<<"SYN_PRUNE "<<z.m<<" rank="<<basis.birth.size()
      <<" bits="<<k<<" rows="<<removed<<" highs="<<forced<<"\n";
  return true;
}
inline bool run(const Case& z,State& s){
  int num=cfg("SYN_GATE",0);
  if(num<=0)return true;
  if((int)s.ids.size()>cfg("SYN_MAX_ROWS",16000))return true;
  int k=std::clamp(cfg("SYN_BITS",10),0,12);
  for(int j=0;j<std::min(num,(int)prices.size());++j){
    const auto& p=prices[prices.size()-1-j];
    std::vector<I> c(rows.size());std::array<I,D> omit{};I R=-2520*p.P;
    for(int i:s.ids)c[i]=-2520*p.val[i];
    if(!groups(z,s,c,omit,R)||!share(s,c,R)||!pointpass(s,c,R,true)
       ||!groups(z,s,c,omit,R))return false;
    if(R<0||!gate(z,s,c,omit,R,k)||!units(z,s))return false;
  }return true;
}
}
