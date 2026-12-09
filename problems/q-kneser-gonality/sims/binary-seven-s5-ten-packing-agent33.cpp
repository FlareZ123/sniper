#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint32_t;using U64=uint64_t;
U shift(U m,int t){for(int i=0;i<5;i++)if(t>>i&1){int s=1<<i;U lo=(i==0?0x55555555u:i==1?0x33333333u:i==2?0x0f0f0f0fu:i==3?0x00ff00ffu:0x0000ffffu);m=((m&lo)<<s)|((m&~lo)>>s);}return m;}
U canon(U m){U b=m;for(U u=m;u;u&=u-1)b=min(b,shift(m,__builtin_ctz(u)));return b;}
uint16_t can16[65536];
int eval(int a,int x){int v=0;for(int i=0;i<3;i++)if(x>>i&1)v^=(a>>(3*i))&7;return v;}
int tr(int a){int r=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(a>>(3*i+j)&1)r|=1<<(3*j+i);return r;}
int A[6]={102,156,250,375,397,491},B[6]={115,142,253,354,415,492}; int t[7],ts[7],nt;U nbr[32];
struct Edge{int l,r,mask,dual;};vector<Edge> edges;
int highbasis[7][2],hcoeff[7][512];
struct Bin{array<array<int,2>,2> h;array<array<int,4>,2> m;};vector<Bin> bins;
vector<U> planes,spaces3;unordered_map<U,int> pid,sid;vector<pair<U,int>> plane_cosets;vector<vector<int>> p_in_l;
struct Shape{U mask,period,span;int sum,dim;array<uint16_t,7> sig;};vector<Shape> heavy,light;
void addshape(U m,bool h){if(canon(m)!=m)return;Shape s{};s.mask=m;s.period=1;s.sum=0;s.span=1;for(U u=m;u;u&=u-1){int a=__builtin_ctz(u);s.sum^=a;if(!(s.span>>a&1))s.span|=shift(s.span,a);if(shift(m,a)==m)s.period|=1u<<a;}
s.dim=__builtin_ctz(__builtin_popcount(s.span));
for(int j=0;j<nt;j++){int t=ts[j],p=__builtin_ctz(t);int low=(1<<p)-1;U pr=0;for(U u=m;u;u&=u-1){int a=__builtin_ctz(u);if(a>>p&1)a^=t;int q=(a&low)|((a>>(p+1))<<p);pr|=1u<<q;}assert(__builtin_popcount(pr)==(h?10:6));s.sig[j]=can16[h?(pr^65535):pr];}
(h?heavy:light).push_back(s);}
void rec(U m,U avail,int need,bool h){if(!need){addshape(m,h);return;}while(__builtin_popcount(avail)>=need){int p=__builtin_ctz(avail);avail&=avail-1;rec(m|(1u<<p),avail&~nbr[p],need-1,h);}}
struct Bits{array<U64,3> a{};void add(int i){a[i/64]|=1ull<<(i%64);}bool has(int i)const{return a[i/64]>>(i%64)&1;}bool any()const{return a[0]||a[1]||a[2];}Bits operator&(const Bits& b)const{return {{a[0]&b.a[0],a[1]&b.a[1],a[2]&b.a[2]}};}Bits& operator&=(const Bits& b){for(int i=0;i<3;i++)a[i]&=b.a[i];return *this;}bool operator==(const Bits&b)const{return a==b.a;}};
struct Key{array<U,4>a;bool operator==(const Key&b)const{return a==b.a;}};
struct KeyHash{size_t operator()(const Key&k)const{size_t h=0;for(U x:k.a)h=h*1000000007+x;return h;}};
unordered_map<U64,vector<int>> hcache;unordered_map<Key,Bits,KeyHash> mcache;
long long h_calls=0,m_calls=0;
const vector<int>& hpair(U a,U b){if(a>b)swap(a,b);U64 key=((U64)a<<32)|b;auto it=hcache.find(key);if(it!=hcache.end())return it->second;h_calls++;
 vector<int> out;
 for(int x=0;x<32;x++){U c=shift(b,x);if(a&c)continue;U missing=~(a|c);
  for(auto [f,p]:plane_cosets)if((f&missing)==f){U rest=missing^f;int y=__builtin_ctz(rest);auto i=sid.find(shift(rest,y));if(i!=sid.end())out.push_back(p*155+i->second);}}
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return hcache.emplace(key,move(out)).first->second;}
Bits mixed(U h,U l1,U l2,U l3){array<U,3> ls{l1,l2,l3};sort(ls.begin(),ls.end());Key k{{h,ls[0],ls[1],ls[2]}};auto it=mcache.find(k);if(it!=mcache.end())return it->second;m_calls++;Bits out;array<vector<U>,3> opts;
 for(int i=0;i<3;i++){for(int x=0;x<32;x++){U c=shift(ls[i],x);if(!(c&h))opts[i].push_back(c);}sort(opts[i].begin(),opts[i].end());opts[i].erase(unique(opts[i].begin(),opts[i].end()),opts[i].end());}
 sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.size()<b.size();});
 for(U x:opts[0])for(U y:opts[1])if(!(x&y))for(U z:opts[2])if(!(z&(x|y))){U missing=~(h|x|y|z);assert(__builtin_popcount(missing)==4);auto i=pid.find(shift(missing,__builtin_ctz(missing)));if(i!=pid.end())out.add(i->second);}
 mcache.emplace(k,out);return out;}
struct Lin {
 array<bitset<126>,125> rows; int rank=0;
 bool add(bitset<126> row){for(int i=124;i>=0;i--)if(row[i]){if(rows[i].any())row^=rows[i];else{rows[i]=row;rank++;return true;}}return !row[125];}
};
// High offsets: independent linear c_x on the two-dimensional type-kernel at each high x.
// This relaxes global realizability of the section, so inconsistency is a valid obstruction.
bool high_offset(const array<U,12>&m, Lin &ls){
 for(auto e:edges){int a=e.l,b=e.r,d=A[a]^B[b-6];for(int x=0;x<7;x++)if(e.mask>>x&1){
   int T=t[x];U ph=m[a]|shift(m[a],T),pl=m[b]|shift(m[b],T),allowed=0;
   for(int r=0;r<32;r++)if(shift(pl,r)==~ph)allowed|=1u<<r;
   assert(allowed);int r0=__builtin_ctz(allowed);U dir=shift(allowed,r0);
   int cf=hcoeff[x][d];assert(cf>0);
   for(int f=1;f<32;f++){bool annih=true;for(U u=dir;u;u&=u-1)if(__builtin_parity(f&__builtin_ctz(u))){annih=false;break;}if(!annih)continue;
    bitset<126> row;for(int j=0;j<5;j++)if(f>>j&1){for(int k:{a,b}){int p=(k/6)*3+k%3;row.flip(25+5*p+j);if(k%6>=3&&p>0)row.flip(5*(p-1)+j);}if(cf&1)row.flip(55+10*x+j);if(cf&2)row.flip(60+10*x+j);}row[125]=__builtin_parity(f&r0);
    if(!ls.add(row))return false;
   }
 }}return true;
}
// All correlated packings of paired bins; the I-lifts use the same reference section vector.
struct HD{int R,L,p,q;};
using HDTable=array<vector<HD>,32>;
unordered_map<U64,HDTable> hdcache;
const HDTable& hdetail(U a,U b){U64 key=((U64)a<<32)|b;auto it=hdcache.find(key);if(it!=hdcache.end())return it->second;HDTable out;
 for(int x=0;x<32;x++){U c=shift(b,x);if(a&c)continue;U missing=~(a|c);
  for(auto [f,p]:plane_cosets)if((f&missing)==f){U rest=missing^f;int y=__builtin_ctz(rest);auto i=sid.find(shift(rest,y));if(i!=sid.end())out[x].push_back({p,i->second,__builtin_ctz(f),y});}}
 return hdcache.emplace(key,move(out)).first->second;}
struct MD{int code,R,p;};
unordered_map<Key,vector<MD>,KeyHash> mdcache;
const vector<MD>& mdetail(U h,U l1,U l2,U l3){Key k{{h,l1,l2,l3}};auto it=mdcache.find(k);if(it!=mdcache.end())return it->second;vector<MD> out;array<vector<pair<int,U>>,3> opts;
 array<U,3> ls{l1,l2,l3};for(int i=0;i<3;i++)for(int x=0;x<32;x++){U c=shift(ls[i],x);if(!(c&h))opts[i].push_back({x,c});}
 for(auto [a,x]:opts[0])for(auto [b,y]:opts[1])if(!(x&y))for(auto [c,z]:opts[2])if(!(z&(x|y))){U missing=~(h|x|y|z);assert(__builtin_popcount(missing)==4);int p=__builtin_ctz(missing);auto i=pid.find(shift(missing,p));if(i!=pid.end())out.push_back({a|(b<<5)|(c<<10),i->second,p});}
 sort(out.begin(),out.end(),[](auto&a,auto&b){return a.code<b.code;});return mdcache.emplace(k,move(out)).first->second;}
int pairidx(int k){return k/6*3+k%3;}
int partner(int k){return k/6*6+(k%6+3)%6;}
int rep(U S,int x){return __builtin_ctz(shift(S,x));}
// intersection of vertical R,L and whether they admit a common I-lift
bool lift_ok(int R,int L,int kr,int kl){U r=planes[R],l=spaces3[L];int in=__builtin_popcount(r&l);if(in==1)return false;U sum=l;for(U u=r;u;u&=u-1)sum|=shift(l,__builtin_ctz(u));bool common=sum>>(kr^kl)&1;return (in==2&&common)||(in==4&&!common);}
// Returns possible mixed I-lifts (R,k mod R) for both I-separated mixed bins.
array<U,155> paired_mixed(const array<U,12>&m,const array<int,4>&a,const array<int,6>&delta){array<U,155> out{};
 auto &x=mdetail(m[a[0]],m[a[1]],m[a[2]],m[a[3]]);if(x.empty())return out;
 auto &y=mdetail(m[partner(a[0])],m[partner(a[1])],m[partner(a[2])],m[partner(a[3])]);if(y.empty())return out;
 int d0=delta[pairidx(a[0])],dc=0;for(int j=1;j<=3;j++)dc|=(d0^delta[pairidx(a[j])])<<(5*(j-1));
 for(auto z:x){int c=z.code^dc;auto it=lower_bound(y.begin(),y.end(),c,[](const MD&a,int b){return a.code<b;});if(it!=y.end()&&it->code==c&&it->R==z.R)out[z.R]|=1u<<rep(planes[z.R],z.p^it->p^d0);}
 return out;}
// For fixed delta and any low U, collect the common planes present in at least one of the true constituent directions.
bool correlated(const array<U,12>&m,const array<int,6>&delta){
 // A common period of type I is present iff the I-paired shapes agree after one fixed shift.
 U iper=~0u;for(int a=0;a<12;a++)if(a%6<3){U ok=0;for(int w=0;w<32;w++)if(shift(m[a],w^delta[pairidx(a)])==m[partner(a)])ok|=1u<<w;iper&=ok;}
 U commonline=~1u;Bits common;for(int i=0;i<155;i++)common.add(i);bool possible=false;
 for(auto &b:bins){auto a=b.h[0];auto c=b.m[0];int a0=a[0],a1=a[1],b0=partner(a0),b1=partner(a1);int d0=delta[pairidx(a0)],d1=delta[pairidx(a1)];
  auto &X=hdetail(m[a0],m[a1]), &Y=hdetail(m[b0],m[b1]);auto M=paired_mixed(m,c,delta);
  for(int r=0;r<32;r++)for(auto x:X[r])if(M[x.R])for(auto y:Y[r^d0^d1])if(x.R==y.R&&x.L==y.L){int kr=rep(planes[x.R],x.p^y.p^d0);if(!(M[x.R]>>kr&1))continue;int kl=rep(spaces3[x.L],x.q^y.q^d0);if(!lift_ok(x.R,x.L,kr,kl))continue;
   possible=true;Bits candidates;candidates.add(x.R);for(int p:p_in_l[x.L])candidates.add(p);common&=candidates;commonline&=planes[x.R]|spaces3[x.L];if(!common.any()&&(!iper||!commonline))return true;}
 }return false;}
vector<array<int,6>> deltas(const Lin&ls){vector<int> free;for(int i=0;i<25;i++)if(!ls.rows[i].any())free.push_back(i);assert(free.size()<=20);vector<array<int,6>> out;
 for(int mask=0;mask<(1<<free.size());mask++){bitset<126> x;x.set(125);for(int j=0;j<(int)free.size();j++)if(mask>>j&1)x.set(free[j]);for(int i=0;i<25;i++)if(ls.rows[i].any()&&(ls.rows[i]&x).count()%2)x.set(i);array<int,6> ds{};for(int i=0;i<25;i++)if(x[i])ds[1+i/5]|=1<<(i%5);out.push_back(ds);}return out;}
struct Solver{vector<array<int,3>> eg;long long nodes=0,leaves=0,common_hull=0,low_fail=0,fixed=0,offsetfail=0,correlatedfail=0,survive=0,dsurvive=0;map<pair<int,int>,long long> summary;map<int,long long> dd;int patid;
 const Shape& get(int v,int i){return (v<6?heavy:light)[i];}
 bool compat(int v,int i,int w,int j,int mask){auto&a=get(v,i);auto&b=get(w,j);for(int k=0;k<nt;k++)if((mask>>k&1)&&a.sig[k]!=b.sig[k])return false;return true;}
 bool filter(array<vector<int>,12>&D){bool changed=true;while(changed){changed=false;for(auto e:eg){int u=e[0],v=e[1],mask=e[2];auto signature=[&](int vert,int i){U64 z=0;for(int k=0;k<nt;k++)if(mask>>k&1)z=z*1000003+get(vert,i).sig[k];return z;};for(int rev=0;rev<2;rev++){unordered_map<U64,vector<int>> mp;for(int j:D[v])mp[signature(v,j)].push_back(j);size_t before=D[u].size();D[u].erase(remove_if(D[u].begin(),D[u].end(),[&](int i){auto it=mp.find(signature(u,i));if(it==mp.end())return true;for(int j:it->second)if(compat(u,i,v,j,mask))return false;return true;}),D[u].end());if(D[u].empty())return false;if(D[u].size()!=before)changed=true;swap(u,v);}}}return true;}
 void leaf(const array<vector<int>,12>&D){leaves++;array<U,12> m;U sp=1,period=~0u;for(int j=0;j<12;j++){auto&s=get(j,D[j][0]);m[j]=s.mask;sp|=s.span;period&=s.period;}
 for(int i=1;i<32;i++)if(sp>>i&1)sp|=shift(sp,i);if(__builtin_popcount(sp)<=16){common_hull++;return;}
 // For every possible low U and bin packing, record the vertical direction pair (R,L).
 // Fixed two-plane may lie either in the small or large constituent.
 Bits common; for(int p=0;p<155;p++)common.add(p);bool possible=false;int count=0;
 for(auto&b:bins){auto &a=b.h[0],&c=b.h[1];auto &r=hpair(m[a[0]],m[a[1]]);if(r.empty())continue;auto &s=hpair(m[c[0]],m[c[1]]);if(s.empty())continue;vector<int> both;set_intersection(r.begin(),r.end(),s.begin(),s.end(),back_inserter(both));if(both.empty())continue;
  auto &i=b.m[0],&j=b.m[1];Bits bs=mixed(m[i[0]],m[i[1]],m[i[2]],m[i[3]]);if(!bs.any())continue;bs&=mixed(m[j[0]],m[j[1]],m[j[2]],m[j[3]]);if(!bs.any())continue;
  for(int z:both){int R=z/155,L=z%155;if(!bs.has(R))continue;possible=true;count++;Bits candidates;candidates.add(R);for(int p:p_in_l[L])candidates.add(p);common&=candidates;}}
 if(!possible){low_fail++;return;}if(common.any()){fixed++;return;}
 Lin ls;if(!high_offset(m,ls)){offsetfail++;return;}
 int dr=0;for(int i=0;i<25;i++)if(ls.rows[i].any())dr++;dd[25-dr]++;
 int good=0;for(auto ds:deltas(ls))if(correlated(m,ds))good++;if(!good){correlatedfail++;return;}dsurvive+=good;
 survive++;int v=get(0,D[0][0]).sum;summary[{v,!!(period&~1u)}]++;
 if(survive<=5){cerr<<"SURVIVE "<<patid<<" v="<<v<<" choices="<<count<<" gooddelta="<<good<<" highrank="<<ls.rank<<" deltadim="<<25-dr<<" masks=";for(U x:m)cerr<<hex<<x<<" ";cerr<<dec<<"\n";}
 }
 void search(array<vector<int>,12> D){nodes++;if(!filter(D))return;int v=-1;for(int j=0;j<12;j++)if(D[j].size()>1&&(v<0||D[j].size()<D[v].size()))v=j;if(v>=0){auto opts=D[v];for(int i:opts){D[v]={i};search(D);}return;}leaf(D);}
};
void init(){for(int m=0;m<65536;m++){int b=m;for(int t=1;t<16;t++)b=min(b,(int)(shift(m,t)&65535));can16[m]=b;}for(int i=0;i<6;i++)for(int j=0;j<6;j++){int d=A[i]^B[j],m=0,n=0;for(int x=1;x<8;x++){if(!eval(d,x))m|=1<<(x-1);if(!eval(tr(d),x))n|=1<<(x-1);}if(m)edges.push_back({i,j+6,m,n});}
 for(int x=0;x<7;x++){set<int> ds;for(auto e:edges)if(e.mask>>x&1)ds.insert(A[e.l]^B[e.r-6]);assert(ds.size()==3);auto i=ds.begin();int a=*i++,b=*i++;assert(*i==(a^b));highbasis[x][0]=a;highbasis[x][1]=b;hcoeff[x][a]=1;hcoeff[x][b]=2;hcoeff[x][a^b]=3;}
 set<U> ps,ss;for(int a=1;a<32;a++)for(int b=a+1;b<32;b++){U R=1u|(1u<<a)|(1u<<b)|(1u<<(a^b));ps.insert(R);for(int c=1;c<32;c++)if(!(R>>c&1))ss.insert(R|shift(R,c));}planes.assign(ps.begin(),ps.end());spaces3.assign(ss.begin(),ss.end());assert(planes.size()==155&&spaces3.size()==155);for(int i=0;i<155;i++){pid[planes[i]]=i;sid[spaces3[i]]=i;set<U> cs;for(int x=0;x<32;x++)cs.insert(shift(planes[i],x));for(U c:cs)plane_cosets.push_back({c,i});vector<int> p;for(int j=0;j<155;j++)if((spaces3[i]&planes[j])==planes[j])p.push_back(j);assert(p.size()==7);p_in_l.push_back(p);}
 // enumerate candidate U: span of one heavy type and a light good plane not containing I.
 set<vector<int>> us;for(int a:A)for(int b:B)for(int c:B)if(b!=c&&(b^c)!=273){vector<int> v={0,a,b,c,a^b,a^c,b^c,a^b^c};sort(v.begin(),v.end());us.insert(v);}assert(us.size()==24);
 for(auto&u:us){vector<vector<int>> bb;bool used[12]={};for(int i=0;i<12;i++)if(!used[i]){int ti=i<6?A[i]:B[i-6];vector<int> v;for(int j=0;j<12;j++){int tj=j<6?A[j]:B[j-6];if(binary_search(u.begin(),u.end(),ti^tj)){used[j]=true;v.push_back(j);}}bb.push_back(v);}Bin out;int h=0,m=0;for(auto&v:bb)if(v.size()==2){assert(v[0]<6&&v[1]<6);copy(v.begin(),v.end(),out.h[h++].begin());}else{assert(v.size()==4&&v[0]<6&&v[1]>=6);copy(v.begin(),v.end(),out.m[m++].begin());}assert(h==2&&m==2);bins.push_back(out);}assert(bins.size()==24);
}
int main(int argc,char**argv){init();ifstream in(argv[1]);int r,n,pat=0;int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):247;while(in>>t[0]){for(int i=1;i<7;i++)in>>t[i];in>>r>>n;int id=pat++;if(id<start||id>=end)continue;nt=0;for(int x:t)if(find(ts,ts+nt,x)==ts+nt)ts[nt++]=x;fill(nbr,nbr+32,0);for(int i=0;i<32;i++)for(int j=0;j<nt;j++)nbr[i]|=1u<<(i^ts[j]);heavy.clear();light.clear();hcache.clear();mcache.clear();hdcache.clear();mdcache.clear();h_calls=m_calls=0;
 rec(1,~(1u|nbr[0]),9,true);rec(1,~(1u|nbr[0]),5,false);Solver s;s.patid=id;for(auto e:edges){int mask=0;for(int i=0;i<7;i++)if(e.mask>>i&1)mask|=1<<(find(ts,ts+nt,t[i])-ts);s.eg.push_back({e.l,e.r,mask});}
 for(int sum=1;sum<32;sum++){array<vector<int>,12>D;for(int i=0;i<(int)heavy.size();i++)if(heavy[i].sum==sum)D[0].push_back(i);for(int i=1;i<6;i++)D[i]=D[0];for(int i=0;i<(int)light.size();i++)if(light[i].sum==sum)D[6].push_back(i);for(int i=7;i<12;i++)D[i]=D[6];if(D[0].empty()||D[6].empty())continue;s.search(D);}
 cout<<id<<" "<<r<<" "<<n<<" shapes "<<heavy.size()<<" "<<light.size()<<" leaves "<<s.leaves<<" common "<<s.common_hull<<" lowfail "<<s.low_fail<<" fixed "<<s.fixed<<" offsetfail "<<s.offsetfail<<" correlatedfail "<<s.correlatedfail<<" survive "<<s.survive<<" dsurvive "<<s.dsurvive<<" calls "<<h_calls<<" "<<m_calls<<"\n"<<flush;
 for(auto &[d,c]:s.dd)cout<<"  deltadim "<<d<<" count "<<c<<"\n";
 for(auto &[key,c]:s.summary)cout<<"  v "<<key.first<<" period "<<key.second<<" count "<<c<<"\n"<<flush;
 }}
