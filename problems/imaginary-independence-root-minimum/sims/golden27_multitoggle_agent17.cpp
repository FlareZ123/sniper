#define main one_toggle_main
#include "golden27_one_toggle_agent17.cpp"
#undef main
#include <thread>
#include <atomic>
#include <mutex>
static uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Index {
 static constexpr uint32_t cap=1<<24, null=UINT32_MAX;
 vector<Key> keys;vector<uint32_t> heads,next;
 Index(const vector<Packed>&F):keys(cap),heads(cap,null),next(F.size(),null){
  uint64_t count=0;
  for(Mask A=0;A<=ALL;A++){
   Key k=key(F[A]);uint32_t slot=mix(k)&(cap-1);
   while(heads[slot]!=null&&keys[slot]!=k)slot=(slot+1)&(cap-1);
   if(heads[slot]==null){keys[slot]=k;count++;}
   next[A]=heads[slot];heads[slot]=A;
  }cout<<"INDEX distinct "<<count<<endl;assert(count<cap/2);
 }
 uint32_t get(Key k)const{uint32_t slot=mix(k)&(cap-1);while(heads[slot]!=null){if(keys[slot]==k)return heads[slot];slot=(slot+1)&(cap-1);}return null;}
};
struct Edge{int u,v,s;Mask uv,C;};
struct Pair {V val;Mask uni,C;bool active;};
static V mulx(V a,int p){while(p--)a=x(a);return a;}
static bool complete_except(Mask U,const vector<Edge>& es){
 Mask tmp=U;
 while(tmp){int v=__builtin_ctz(tmp);tmp&=tmp-1;Mask missing=tmp&~H[v];for(const auto&e:es)if(e.uv>>v&1)missing&=~e.uv;if(missing)return false;}
 return true;
}
static Mask common(Mask U){Mask c=ALL;while(U){int v=__builtin_ctz(U);U&=U-1;c&=H[v];}return c;}
static mutex mu;
static void witness_multi(Mask D,Mask A,const vector<Edge>& es){
 lock_guard<mutex> l(mu);
 vector<Mask> h(H.begin(),H.end());Mask B=ALL^D;
 for(auto&e:es){assert(!(D&e.uv)&&(A&e.uv)!=e.uv);h[e.u]^=Mask(1)<<e.v;h[e.v]^=Mask(1)<<e.u;}
 assert(!(A&D));assert(zero(add(direct(h,B),x(direct(h,A)))));
 vector<int> old;for(int i=0;i<n;i++)if(B>>i&1)old.push_back(i);assert(old.size()==25);
 vector<Mask> adj(26);for(int i=0;i<25;i++)for(int j=0;j<25;j++)if(h[old[i]]>>old[j]&1)adj[i]|=Mask(1)<<j;
 for(int i=0;i<25;i++)if(A>>old[i]&1){adj[i]|=Mask(1)<<25;adj[25]|=Mask(1)<<i;}
 assert(zero(direct(adj,(Mask(1)<<26)-1)));
 cout<<"EXACT WITNESS deletion="<<D<<" toggles=";for(auto&e:es)cout<<e.u<<":"<<e.v<<",";cout<<" new="<<A<<"\nADJ ";for(Mask m:adj)cout<<m<<",";cout<<endl;exit(0);
}
int main(int argc,char**argv){
 int mode=argc>1?atoi(argv[1]):3,threads=argc>2?atoi(argv[2]):3;
 assert((mode==2||mode==3)&&threads>=1);
 vector<Packed> F(size_t(1)<<n);F[0]={1,0,0,0};
 for(Mask S=1;S<=ALL;S++){int v=__builtin_ctz(S);Mask T=S&(S-1);F[S]=pack(add(unpack(F[T]),x(unpack(F[T&H[v]]))));}
 assert(zero(unpack(F[ALL])));Index idx(F);
 vector<Mask> Ds;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)Ds.push_back((Mask(1)<<i)|(Mask(1)<<j));
 atomic<int> todo(0);atomic<uint64_t> checked(0),hit(0),tested(0);auto begin=chrono::steady_clock::now();
 auto run=[&]{uint64_t total=0,hits=0,tests=0;for(int di;(di=todo.fetch_add(1))<int(Ds.size());){
  Mask D=Ds[di],B=ALL^D;vector<Edge> es;
  for(int u=0;u<n;u++)if(!(D>>u&1))for(int v=u+1;v<n;v++)if(!(D>>v&1))es.push_back({u,v,H[u]>>v&1?-1:1,(Mask(1)<<u)|(Mask(1)<<v),H[u]&H[v]});
  const int m=es.size();assert(m==300);V base=unpack(F[B]);vector<V> dv(m);for(int i=0;i<m;i++)dv[i]=xx(unpack(F[B&es[i].C])),dv[i]=add(V{},dv[i],es[i].s);
  vector<Pair> pv(m*m);
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){
   Mask U=es[i].uv|es[j].uv;bool a=complete_except(U,{es[i],es[j]});Mask c=a?common(U):0;V val=a?mulx(unpack(F[B&c]),__builtin_popcount(U)):V{};val=add(V{},val,es[i].s*es[j].s);pv[i*m+j]={val,U,c,a};
  }
  auto query=[&](V res,int i,int j,int k){
   total++;V T=neg(xinv(res));if(!fits(T))return;auto A=idx.get(key(T));if(A==Index::null)return;hits++;
   for(;A!=Index::null;A=idx.next[A]){tests++;if(A&D)continue;if((A&es[i].uv)==es[i].uv||(A&es[j].uv)==es[j].uv||(k>=0&&(A&es[k].uv)==es[k].uv))continue;
    if(k<0)witness_multi(D,A,{es[i],es[j]});else witness_multi(D,A,{es[i],es[j],es[k]});
   }
  };
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){
   V v=add(add(add(base,dv[i]),dv[j]),pv[i*m+j].val);if(mode==2){query(v,i,j,-1);continue;}
   for(int k=j+1;k<m;k++){
    V res=add(add(add(v,dv[k]),pv[i*m+k].val),pv[j*m+k].val);
    Mask U=pv[i*m+j].uni|es[k].uv;bool ok=true;
    if(!pv[i*m+j].active||!pv[i*m+k].active||!pv[j*m+k].active){
      if((!pv[i*m+j].active&&(es[k].uv&pv[i*m+j].uni)!=es[k].uv)||(!pv[i*m+k].active&&(es[j].uv&pv[i*m+k].uni)!=es[j].uv)||(!pv[j*m+k].active&&(es[i].uv&pv[j*m+k].uni)!=es[i].uv))ok=false;
      if(ok)ok=complete_except(U,{es[i],es[j],es[k]});
    }
    if(ok){Mask c=es[i].C&es[j].C&es[k].C;res=add(res,mulx(unpack(F[B&c]),__builtin_popcount(U)),es[i].s*es[j].s*es[k].s);}
    query(res,i,j,k);
   }
  }
  {lock_guard<mutex> l(mu);cout<<"D "<<di<<" scans="<<total<<" hits="<<hits<<" bucket="<<tests<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}
 }checked+=total;hit+=hits;tested+=tests;};
 vector<thread> ts;for(int i=0;i<threads;i++)ts.emplace_back(run);for(auto&t:ts)t.join();
 uint64_t expected=351ULL*(mode==2?44850ULL:4455100ULL);assert(checked==expected);
 cout<<"EXACT NO WITNESS "<<mode<<" toggles with all endpoints pairs not both in new neighborhood: queries="<<checked<<" hits="<<hit<<" bucket="<<tested<<endl;
}
