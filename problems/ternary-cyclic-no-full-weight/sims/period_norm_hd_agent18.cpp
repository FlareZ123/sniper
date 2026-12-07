// Exact Gaussian-period norm and quadratic Davenport-Hasse classification, C++17.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using V=std::vector<int>;using U=uint32_t;using W=uint64_t;
int md(int a){a%=3;return a<0?a+3:a;}int wt(U x){return __builtin_popcount(x);}int pow3(int n){int a=1;while(n--)a*=3;return a;}
V trim(V a){while(a.size()>1&&a.back()==0)a.pop_back();return a;}
V add(V a,const V&b){a.resize(std::max(a.size(),b.size()));for(size_t i=0;i<b.size();++i)a[i]=md(a[i]+b[i]);return trim(a);}
V scale(V a,int s){for(int& x:a)x=md(s*x);return trim(a);}
V mul(const V&a,const V&b){V c(a.size()+b.size()-1);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)c[i+j]=md(c[i+j]+a[i]*b[j]);return trim(c);}
std::pair<V,V> divrem(V a,const V&b){assert(b.back()==1);if(a.size()<b.size())return{{0},a};V q(a.size()-b.size()+1);for(int k=int(a.size()-b.size());k>=0;--k){int z=a[k+b.size()-1];q[k]=z;for(size_t j=0;j<b.size();++j)a[k+j]=md(a[k+j]-z*b[j]);}return{trim(q),trim(a)};}
V rem(const V&a,const V&b){return divrem(a,b).second;}
V power(V a,int k,const V&m){V y{1};while(k){if(k&1)y=rem(mul(y,a),m);a=rem(mul(a,a),m);k>>=1;}return y;}
V decode(W a,int n){V v(n);for(int& x:v){x=a%3;a/=3;}assert(a==0);return v;}
W encode(const V& a){W z=0;for(auto i=a.rbegin();i!=a.rend();++i)z=z*3+*i;return z;}
V ds(const char*s){V a;while(*s)a.push_back(*s++-'0');return a;}
V reciprocal(V a){int s=a.front();std::reverse(a.begin(),a.end());return scale(a,s);}
V idempotent(const V&m,const V&f){auto [q,z]=divrem(m,f);assert(z==V{0});int order=pow3(f.size()-1);V a=rem(q,f),b=power(a,order-2,f);assert(rem(mul(a,b),f)==V{1});return rem(mul(q,b),m);}
std::vector<V> pair_contributions(const V&m,const V&f,const V&g,int r,int n){assert(reciprocal(f)==g);int d=f.size()-1,Q=pow3(d);auto ef=idempotent(m,f),eg=idempotent(m,g);auto xi=power({0,1},r-1,g);assert(rem(mul(xi,{0,1}),g)==V{1});V target=scale(power({0,1},r/2,g),n);std::vector<V>out;for(int a=1;a<Q;++a){V u=decode(a,d),w{0};for(auto i=u.rbegin();i!=u.rend();++i)w=add(rem(mul(w,xi),g),V{*i});assert(w!=V{0});V v=rem(mul(target,power(w,Q-2,g)),g);assert(rem(mul(w,v),g)==target);V p=add(rem(mul(ef,u),m),rem(mul(eg,v),m));p.resize(r);out.push_back(p);}return out;}
void verify(const V&p,int r,int f,int n){assert(p.size()==size_t(r));assert(md(std::accumulate(p.begin(),p.end(),0))==2);for(int k=0;k<=r/2;++k){int v=0;for(int i=0;i<r;++i)v+=p[i]*p[(i+k)%r];assert(md(v)==md(n*(k==r/2)-f));}}
std::set<W> orbit(const V&p){int r=p.size();std::set<W>o;for(int a=1;a<r;++a)if(std::gcd(a,r)==1)for(int b=0;b<r;++b){V q(r);for(int i=0;i<r;++i)q[i]=p[(a*i+b)%r];o.insert(encode(q));}return o;}
struct Result{int upper, min, mask;U signs;};
// Gray code enumerates every sign vector. Bit planes hold all ternary Fourier
// coordinates at once. Superset zeta transform is performed in 64-bit words.
Result census(const V&p,int f,int kmax){int r=p.size();U q=1u<<r,all=q-1;std::vector<W>up(q/64);std::vector<U> P1(r),P2(r);for(int i=0;i<r;++i)for(int j=0;j<r;++j){if(p[(i+j)%r]==1)P1[i]|=1u<<j;if(p[(i+j)%r]==2)P2[i]|=1u<<j;}
 U d1=0,d2=0,g=0;int w=0,best=r+1,mask=0;U signs=0;
 for(U a=1;a<(1u<<kmax);++a){int k=__builtin_ctz(a);g^=1u<<k;bool plus=(g>>k)&1;w+=plus?1:-1;U p1=plus?P1[k]:P2[k],p2=plus?P2[k]:P1[k],p0=all^(p1|p2),d0=all^(d1|d2);U x=(d0&p1)|(d1&p0)|(d2&p2),y=(d0&p2)|(d1&p1)|(d2&p0);d1=x;d2=y;if(md(1+f*(r+w)))continue;U m=d1|d2;if(kmax==r)up[m>>6]|=W(1)<<(m&63);else for(int t=0;t<r;++t){U rot=((m<<t)|(m>>(r-t)))&all;up[rot>>6]|=W(1)<<(rot&63);}int z=wt(m);if(z<best){best=z;mask=m;signs=g;if(best==2){int j=__builtin_ctz(m);assert(m&(1u<<((j+r/2)%r)));return{pow3(r/2),best,mask,signs};}}}
 assert(best<=r);
 for(int k=0;k<6;++k){int d=1<<k;W z=0;for(int j=0;j<64;++j)if(!(j&d))z|=W(1)<<j;for(W& x:up)x|=(x&z)<<d;}
 for(int k=6;k<r;++k){size_t d=size_t(1)<<(k-6);for(size_t a=0;a<up.size();a+=2*d)for(size_t b=0;b<d;++b)up[a+d+b]|=up[a+b];}
 int cnt=0;for(W x:up)cnt+=__builtin_popcountll(x);return{int(q)-cnt,best,mask,signs};}
// x^r=1, with all primary factors at x=+/-1 removed.
std::vector<int> davenport(const V&p){int r=p.size(),t=1;while(r%(3*t)==0)t*=3;V m(r-2*t+1);for(int i=0;i<int(m.size());i+=2*t)m[i]=1;assert(m.size()>1);V pn=p,p2(2*r-1);int b=0;for(int i=0;i<r;++i){if(i%2)pn[i]=md(-pn[i]);b+=pn[i];}for(int i=0;i<r;++i)p2[2*i]=md(b*p[i]);V left=rem(mul(p,pn),m);std::vector<int>es;for(int e=0;e<r;e+=2){V right=rem(mul(p2,power({0,1},(r-e)%r,m)),m);if(left==right)es.push_back(e);}return es;}
std::unordered_set<W> brute(int r,int f){int n=md(r*f+1);std::unordered_set<W>all;for(int a=0;a<pow3(r);++a){auto p=decode(a,r);if(md(std::accumulate(p.begin(),p.end(),0))!=2)continue;bool good=true;for(int k=0;k<=r/2;++k){int v=0;for(int i=0;i<r;++i)v+=p[i]*p[(i+k)%r];if(md(v)!=md(n*(k==r/2)-f)){good=false;break;}}if(good)all.insert(a);}return all;}
std::unordered_set<W> norm(int r,int f,const std::vector<V>&F){int n=md(r*f+1);V m(r+1);m[0]=2;m[r]=1;V prod{1};for(auto&a:F)prod=mul(prod,a);assert(prod==m);for(size_t i=2;i<F.size();++i){int degree=F[i].size()-1;for(int d=1;d<=degree/2;++d)for(int j=0;j<pow3(d);++j){auto a=decode(j,d);a.push_back(1);assert(rem(F[i],a)!=V{0});}}
 std::vector<std::vector<V>> choices;size_t expected=2;for(size_t i=2;i<F.size();i+=2){auto a=pair_contributions(m,F[i],F[i+1],r,n);expected*=a.size();choices.push_back(a);}auto ep=idempotent(m,F[0]),en=idempotent(m,F[1]);std::unordered_set<W>all;all.reserve(expected);auto rec=[&](auto&&self,size_t j,const V&b)->void{if(j==choices.size()){V p=b;p.resize(r);verify(p,r,f,n);assert(all.insert(encode(p)).second);return;}for(auto&u:choices[j])self(self,j+1,add(b,u));};for(int sign=1;sign<=2;++sign)rec(rec,0,add(scale(ep,2),scale(en,sign)));assert(all.size()==expected);return all;}
void classify(int r,int f,std::unordered_set<W>all,int kmax,int wantTotal,int wantClasses,int wantHD,int wantHC,int wantUpper,int wantMin,int wantExact){assert(all.size()==size_t(wantTotal));std::vector<W>keys(all.begin(),all.end());std::sort(keys.begin(),keys.end());std::unordered_set<W>seen;int classes=0,hdvectors=0,hdclasses=0,maxupper=0,maxmin=0,exact=0;for(W c:keys){if(seen.count(c))continue;auto p=decode(c,r);auto o=orbit(p);for(W z:o){assert(all.count(z));seen.insert(z);}assert(c==*o.begin());++classes;auto e=davenport(p);if(e.empty())continue;hdvectors+=o.size();++hdclasses;auto res=census(p,f,kmax);maxmin=std::max(maxmin,res.min);maxupper=std::max(maxupper,res.upper);if(res.upper==pow3(r/2))++exact;std::cout<<"r="<<r<<" f="<<f<<" p=";for(int z:p)std::cout<<z;std::cout<<" orbit="<<o.size()<<" ell=";for(int z:e)std::cout<<z<<",";std::cout<<" upper="<<res.upper<<" witness_weight="<<res.min<<" mask="<<res.mask<<" signs="<<res.signs<<"\n";}
 assert(seen.size()==all.size());assert(classes==wantClasses&&hdvectors==wantHD&&hdclasses==wantHC&&maxupper==wantUpper&&maxmin==wantMin&&exact==wantExact);std::cout<<"r="<<r<<" f="<<f<<" norm_vectors="<<all.size()<<" norm_classes="<<classes<<" HD_vectors="<<hdvectors<<" HD_classes="<<hdclasses<<" maxupper="<<maxupper<<" max_witness="<<maxmin<<" exact_classes="<<exact<<"\n";}
int main(){classify(10,1,brute(10,1),10,200,6,100,3,523,4,0);classify(14,2,brute(14,2),14,1568,24,392,6,3958,4,3);classify(12,1,brute(12,1),12,648,15,648,15,2375,4,0);classify(12,2,brute(12,2),12,648,15,648,15,2816,5,6);classify(22,1,norm(22,1,{ds("21"),ds("11"),ds("221201"),ds("201211"),ds("122201"),ds("102221")}),22,117128,534,5324,25,1023740,6,0);classify(26,2,norm(26,2,{ds("21"),ds("11"),ds("1201"),ds("1021"),ds("2201"),ds("2011"),ds("2111"),ds("2221"),ds("1211"),ds("1121")}),20,913952,2932,17576,57,24569626,7,0);std::cout<<"PASS\n";}
