// g++ -O3 -std=c++17 newton-gap-bands-agent23.cpp -lgmpxx -lgmp -o newton
// Exact all-gap total-degree certificates for any fixed Hankel order m.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using Z=mpz_class;
using Key=std::vector<int>;
using namespace std;
void gridrec(vector<Key>& g,Key &k,int p,int d){if(p==(int)k.size()){g.push_back(k);return;}for(int i=0;i<=d;++i){k[p]=i;gridrec(g,k,p+1,d-i);}}
Z mod2(const Z&z,unsigned long b){Z v;mpz_fdiv_r_2exp(v.get_mpz_t(),z.get_mpz_t(),b);return v;}
struct Experiment{
 int m,d,D,N,W,K,words;unsigned long cut,lim,band;Z L;vector<Key>g;vector<Z>mom;map<Key,Z>cache;map<Key,Z>partcache;vector<pair<Key,int>>perms;
 void indices(const Key&k,Key &I,Key &J)const{I.assign(m,0);J.assign(m,k[0]);for(int i=1;i<m;++i){I[i]=I[i-1]+1+k[i];J[i]=J[i-1]+1+k[m-1+i];}}
 Z vand(const Key&k)const{Key I,J;indices(k,I,J);Z v=1;for(int i=0;i<m;++i)for(int j=i+1;j<m;++j){v*=I[j]-I[i];v*=J[j]-J[i];}return v;}
 Experiment(int m_,int d_):m(m_),d(d_),D(2*d-m*(m-1)),N(D+2*(m-1)),W((d+1)*(d+1)),L(1){
  assert(m>=2&&D>=0);Key k(2*m-1);gridrec(g,k,0,D);for(auto &u:g){Z v=vand(u);mpz_lcm(L.get_mpz_t(),L.get_mpz_t(),v.get_mpz_t());}
  Z nd;mpz_ui_pow_ui(nd.get_mpz_t(),N,2*d); Z bd;mpz_fac_ui(bd.get_mpz_t(),m);bd*=nd;bd*=4*N+1;bd*=L;mpz_mul_2exp(bd.get_mpz_t(),bd.get_mpz_t(),3*m+D+2);
  K=64*((mpz_sizeinbase(bd.get_mpz_t(),2)+2+63)/64);words=K/64;
  band=(unsigned long)K*W;cut=band*d;lim=cut+band;
  cout<<"m="<<m<<" d="<<d<<" D="<<D<<" grid="<<g.size()<<" N="<<N<<" K="<<K<<" L="<<L<<"\n"<<flush;
  Z r=Z(1)<<band,a=Z(1)<<(band+K*(d+1)),b=Z(1)<<(band+K),q=r+1;
  vector<Z>Q(N+1,1),I(N+1,0);for(int i=1;i<=N;++i){Q[i]=mod2(Q[i-1]*q,lim);I[i]=mod2(I[i-1]+Q[i-1],lim);}
  mom.resize(N+1,1);for(int n=2;n<=N;++n){for(int i=1;i<n;++i){Z f=mod2(Q[i]+I[i]*a+mod2(Q[i]*I[n-i],lim)*b,lim);mom[n]=mod2(mom[n]*f,lim);}}
  Key p(m);iota(p.begin(),p.end(),0);do{int s=1;for(int i=0;i<m;++i)for(int j=i+1;j<m;++j)if(p[i]>p[j])s=-s;perms.push_back({p,s});}while(next_permutation(p.begin(),p.end()));
 }
 const Z& partprod(const Key&k){assert(!k.empty());if(k.size()==1)return mom[k[0]];auto it=partcache.find(k);if(it!=partcache.end())return it->second;Key h(k.begin(),k.end()-1);return partcache.emplace(k,mod2(partprod(h)*mom[k.back()],lim)).first->second;}
 const Z& prod(const Key&k){auto it=cache.find(k);if(it!=cache.end())return it->second;assert(is_sorted(k.begin(),k.end()));int h=k.size()/2;Key a(k.begin(),k.begin()+h),b(k.begin()+h,k.end());Z z=mod2(partprod(a)*partprod(b),lim),v;mpz_fdiv_q_2exp(v.get_mpz_t(),z.get_mpz_t(),cut);return cache.emplace(k,move(v)).first->second;}
 Z eval(const Key&k){Key I,J,w(m);indices(k,I,J);map<Key,int>counts;for(auto &[p,s]:perms){for(int i=0;i<m;++i)w[i]=I[i]+J[p[i]];sort(w.begin(),w.end());counts[w]+=s;}Z out=0;for(auto &[u,c]:counts)if(c)out+=c*prod(u);return out*(L/vand(k));}
 // With centered coefficient bounds < 2^(K-2), negativity iff pack<0 or a digit's high bit is set.
 int negdigit(const Z&z) const{if(z<0)return -2;size_t len=(mpz_sizeinbase(z.get_mpz_t(),2)+63)/64,got=0;vector<uint64_t> v(len+2*words,0);mpz_export(v.data(),&got,-1,8,0,0,z.get_mpz_t());for(size_t p=0;p<got;p+=words){if(v[p+words-1]>>63)return p/words;}return -1;}
 pair<int,Z> firstnegative(Z z) const {Z half=Z(1)<<(K-1),base=Z(1)<<K;for(int i=0;i<W;++i){Z v=mod2(z,K);if(v>=half)v-=base;if(v<0)return {i,v};z-=v;mpz_fdiv_q_2exp(z.get_mpz_t(),z.get_mpz_t(),K);}return {-1,z};}
 bool run(){map<Key,size_t>ix;vector<Z>f;for(size_t i=0;i<g.size();++i){ix[g[i]]=i;f.push_back(eval(g[i]));}
  cout<<"moment multisets="<<cache.size()<<" partial products="<<partcache.size()<<"\n"<<flush;cache.clear();partcache.clear();mom.clear();
  vector<size_t>order(g.size());iota(order.begin(),order.end(),0);
  for(int axis=0;axis<2*m-1;++axis){sort(order.begin(),order.end(),[&](size_t i,size_t j){return g[i][axis]>g[j][axis];});vector<size_t>pred(g.size());for(size_t i=0;i<g.size();++i)if(g[i][axis]){Key k=g[i];--k[axis];pred[i]=ix.at(k);}
   for(int j=1;j<=D;++j)for(auto i:order){if(g[i][axis]<j)break;f[i]-=f[pred[i]];}
  }
  size_t neg=0,nz=0;for(size_t i=0;i<f.size();++i){if(f[i]!=0)++nz;int j=negdigit(f[i]);if(j!=-1){if(neg<12){auto [w,x]=firstnegative(f[i]);assert(w>=0);cout<<"NEG Newton index=";for(int u:g[i])cout<<u<<",";cout<<" a="<<w/(d+1)<<" b="<<w%(d+1)<<" coeff="<<x<<"\n";}++neg;}}
  cout<<"m="<<m<<" d="<<d<<" nonzero Newton polynomials="<<nz<<" negative Newton polynomials="<<neg<<"\n"<<flush;return neg==0;
 }
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):3,lo=argc>2?atoi(argv[2]):m*(m-1)/2+2,hi=argc>3?atoi(argv[3]):lo;for(int d=lo;d<=hi;++d){Experiment e(m,d);if(!e.run())return 1;}}
