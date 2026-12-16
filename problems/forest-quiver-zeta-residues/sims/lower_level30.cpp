// Exact projective group sieve in F_41(z), z primitive order 11.
// C++17; no external arithmetic library.
#include <array>
#include <vector>
#include <algorithm>
#include <unordered_map>
#include <cassert>
#include <cstdint>
#include <iostream>
using U=uint64_t;using W=__uint128_t;
constexpr int p=41,D=10,L=11;
using F=std::array<uint8_t,D>;
int mod(int a,int n){a%=n;return a<0?a+n:a;}
F one(){F z{};z[0]=1;return z;}
F red(std::array<int,L> a){F z{};for(int i=0;i<D;i++)z[i]=mod(a[i]-a[10],p);return z;}
F mon(int r,int c=1){std::array<int,L>a{};a[mod(r,L)]=c;return red(a);}
F add(F a,const F& b,int s=1){for(int i=0;i<D;i++)a[i]=mod(a[i]+s*b[i],p);return a;}
F mul(const F& a,const F& b){std::array<int,L> t{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)t[(i+j)%L]+=a[i]*b[j];return red(t);}
F power(F a,U e){F r=one();while(e){if(e&1)r=mul(r,a);e>>=1;if(e)a=mul(a,a);}return r;}
F sigma(const F& a,int e){std::array<int,L> t{};for(int i=0;i<D;i++)t[i*e%L]+=a[i];return red(t);}
U mulmod(U a,U b,U q){return (W)a*b%q;}
U powmod(U a,U b,U q){U r=1;while(b){if(b&1)r=mulmod(r,a,q);a=mulmod(a,a,q);b>>=1;}return r;}
bool prime(U q){if(q<2)return false;for(U d=2;d*d<=q;d++)if(q%d==0)return false;return true;}
struct Hash{size_t operator()(const F& a)const{U h=1469598103934665603ULL;for(auto v:a){h^=v;h*=1099511628211ULL;}return h;}};
struct Char{U q;std::array<U,20> logs;};
Char makechar(U q,U order,const std::array<F,20>& base){
 assert(prime(q)&&order%q==0);U e=order/q;assert(e%40==0);
 F g;bool got=false;for(int a=1;a<p&&!got;a++)for(int b=1;b<p&&!got;b++){
  g=power(add(mon(1,a),mon(0,b)),e);if(g!=one())got=true;
 }assert(got&&power(g,q)==one());
 U m=1;while(m*m<q)++m;
 std::unordered_map<F,U,Hash> table;table.reserve(m*2);F cur=one();for(U k=0;k<m;k++){assert(table.emplace(cur,k).second);cur=mul(cur,g);}
 F step=power(g,q-m%q);Char ans{q,{}};
 for(int j=0;j<20;j++){
  F v=power(base[j],e),w=v;bool found=false;for(U i=0;i<=m;i++){
   auto it=table.find(w);if(it!=table.end()){U z=(i*m+it->second)%q;assert(power(g,z)==v);ans.logs[j]=z;found=true;break;}w=mul(w,step);
  }assert(found);
 }
 for(int j=0;j<10;j++)assert((ans.logs[j]+ans.logs[j+10])%q==0);
 std::cout<<"CHAR "<<q;for(auto x:ans.logs)std::cout<<' '<<x;std::cout<<'\n'<<std::flush;return ans;
}
struct Type{int r,j;U key;};
struct Rec{U key;std::array<uint8_t,5> ids;};
U plus(U a,U b,U q){return (a+b)%q;}
U minus(U a,U b,U q){return a>=b?a-b:q-(b-a);}
void enumerate(const std::vector<Type>& t,U q,int k,int i,Rec a,int pos,std::vector<Rec>& out){if(pos==k){out.push_back(a);return;}for(int j=i;j<(int)t.size();j++){auto b=a;b.ids[pos]=j;b.key=plus(a.key,t[j].key,q);enumerate(t,q,k,j,b,pos+1,out);}}
int main(int argc,char**argv){
 int maxk=argc>1?atoi(argv[1]):9;assert(maxk>=1&&maxk<=11&&maxk%2==1);
 U order=1;for(int i=0;i<10;i++)order*=41;--order;U Q=order/40;
 assert(order%40==0&&powmod(41,10,11)==1&&powmod(41,5,11)!=1&&powmod(41,2,11)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 std::array<F,20> base;for(int j=0;j<20;j++){
  F u=mon(1,powmod(20,j,41)),den=add(one(),u,-1),num=add(one(),u);
  base[j]=mul(num,power(den,order-1));assert(mul(base[j],den)==num);
 }
 std::vector<Char> chars;U checked=1;for(U q:{2ULL,3ULL,5ULL,7ULL,11ULL,61ULL,4111ULL,579281ULL}){chars.push_back(makechar(q,order,base));checked*=q;}assert(checked==Q);
 std::array<int,L> frob;frob.fill(-1);int x=1;for(int k=0;k<10;k++){assert(frob[x]==-1);frob[x]=k;x=x*41%11;}assert(x==1);
 std::vector<Type> types;std::vector<F> vals;for(int r=1;r<=5;r++)for(int j=0;j<20;j++){
  W crt=0;std::vector<U> logs;for(auto& c:chars){U log=mulmod(c.logs[j],powmod(41,frob[r],c.q),c.q);logs.push_back(log);U z=Q/c.q;crt=(crt+W(log)*z*powmod(z%c.q,c.q-2,c.q))%Q;}
  U key=(U)crt;for(size_t k=0;k<chars.size();k++)assert(key%chars[k].q==logs[k]);types.push_back({r,j,key});
  F val=sigma(base[j],r),u=mon(r,powmod(20,j,41));assert(mul(val,add(one(),u,-1))==add(one(),u));vals.push_back(val);
 }assert(types.size()==100);
 for(int k=1;k<=maxk;k+=2){int n=(k-1)/2;std::vector<Rec> a;enumerate(types,Q,n,0,Rec{},0,a);U expected=1;for(int i=1;i<=n;i++)expected=expected*(99+i)/i;assert(a.size()==expected);std::sort(a.begin(),a.end(),[](auto x,auto y){return x.key<y.key;});U hits=0,queries=0;for(int f=0;f<20;f++){
  U target=minus(0,types[f].key,Q);for(auto& x:a){++queries;U key=minus(target,x.key,Q);auto it=std::lower_bound(a.begin(),a.end(),key,[](const Rec& a,U b){return a.key<b;});for(;it!=a.end()&&it->key==key;++it){++hits;F v=vals[f];for(int i=0;i<n;i++){v=mul(v,vals[x.ids[i]]);v=mul(v,vals[it->ids[i]]);}for(int i=1;i<D;i++)assert(v[i]==0);assert(v[0]!=0);if(hits<=5){std::cout<<"HIT "<<k<<' '<<f<<' '<<(int)v[0];for(int i=0;i<n;i++)std::cout<<' '<<(int)x.ids[i]<<' '<<(int)it->ids[i];std::cout<<'\n';}}}
  }std::cout<<"DONE "<<k<<' '<<Q<<' '<<a.size()<<' '<<queries<<' '<<hits<<'\n'<<std::flush;
  if(hits){return 0;}
 }
}
