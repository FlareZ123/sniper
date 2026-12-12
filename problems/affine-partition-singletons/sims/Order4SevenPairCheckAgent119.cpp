#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <cassert>
#include <unordered_map>
#include <unordered_set>
#include <map>
using namespace std;
using Prof=array<unsigned char,7>;
int mu[4]={1,4,16,13},inv[17],idx[17],pw[17][17];
int mod(int x){x%=17;return x<0?x+17:x;}
Prof unpack(uint64_t k){Prof s;for(int i=6;i>=0;--i){s[i]=k&127;k>>=7;}return s;}
uint64_t pack(Prof p){sort(p.begin(),p.end());uint64_t r=0;for(int x:p)r=(r<<7)|x;return r;}
Prof transform(Prof p,int a,int ty,int d){for(auto&id:p){int s=id/4,x,y;if(!ty){x=s==17?0:1;y=s==17?a:a*s%17;}else{x=s==17?1:s;y=s==17?0:a;}int s2=x?y*inv[x]%17:17,sc=pw[x?x:y][4];int c2=mu[id%4]*d%17*sc%17;id=4*s2+idx[c2];}sort(p.begin(),p.end());return p;}
int mask(const Prof&p,int t){int m=0;for(int id:p)if(id/4==t)m|=1<<(id%4);return m;}
int invmask(int m){return (m&5)|((m&2)<<2)|((m&8)>>2);}
int crossing(const Prof&a,const Prof&b,bool transpose){if(!transpose)return mask(a,0)|(mask(a,17)<<4)|(mask(b,0)<<8)|(mask(b,17)<<12);return invmask(mask(a,0))|(invmask(mask(b,0))<<4)|(invmask(mask(a,17))<<8)|(invmask(mask(b,17))<<12);}
uint32_t counts(const Prof&p){uint32_t c=0;for(int id:p){int t=id/4;if(t>0&&t<17)c+=1u<<(2*(t-1));}return c;}
bool cap(uint32_t a,uint32_t b){for(int i=0;i<16;++i)if(((a>>(2*i))&3)+((b>>(2*i))&3)>3)return false;return true;}
int moment(Prof p,int ell,int k){int v=0;for(int id:p){int t=id/4,x=ell?(t==17?1:t):(t==17?0:1);v+=pw[mu[id%4]*pw[x][4]%17][k];}return v%17;}
vector<pair<uint64_t,uint64_t>> pairs;
vector<uint64_t> domains[65536];
int cube[4][17]; uint32_t sq[4][17];
constexpr int N=4913,B=77;
struct PolyData{array<unsigned char,16> values;};
vector<PolyData> polys[17][17];
uint64_t good[17][17][16][4][B];
void init(){for(int a=0;a<17;++a){pw[a][0]=1;for(int j=1;j<=16;++j)pw[a][j]=pw[a][j-1]*a%17;for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;}for(int i=0;i<4;++i)idx[mu[i]]=i;
 for(auto&r:cube)for(int&v:r)v=-1;cube[0][0]=0;sq[0][0]=1;for(int n=1;n<=3;++n)for(int a=0;a<17;++a)if(cube[n-1][a]>=0)for(int c:mu){int b=(a+c)%17,v=(cube[n-1][a]+pw[c][3])%17;assert(cube[n][b]<0||cube[n][b]==v);cube[n][b]=v;for(int z=0;z<17;++z)if(sq[n-1][a]>>z&1)sq[n][b]|=1u<<((z+pw[c][2])%17);}
 for(int a=0;a<17;++a)for(int e=0;e<17;++e){auto &P=polys[a][e];P.reserve(N);for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d){int z=P.size();PolyData p;for(int t=1;t<=16;++t){int v=(a+b*t+c*pw[t][2]+d*pw[t][3]+e*pw[t][4])%17;p.values[t-1]=v;for(int n=0;n<4;++n)if(cube[n][v]>=0)good[a][e][t-1][n][z/64]|=1ULL<<(z%64);}P.push_back(p);}}}
unordered_map<uint64_t,bool> cache;
uint64_t tests=0,passed=0,polytests=0;
bool scalar(int a,int e,int f,int g,uint32_t count){uint64_t key=(((uint64_t)a*17+e)*17+f)*17+g;key=(key<<32)|count;auto it=cache.find(key);if(it!=cache.end())return it->second;++tests;
 int n[16];for(int i=0;i<16;++i)n[i]=3-((count>>(2*i))&3);bool ok=false;
 for(int k=0;k<B&&!ok;++k){uint64_t bits=~0ULL;for(int i=0;i<16&&bits;++i)bits&=good[a][e][i][n[i]][k];while(bits){int j=k*64+__builtin_ctzll(bits);bits&=bits-1;assert(j<N);++polytests;auto&p=polys[a][e][j];int c[16],s=f;for(int i=0;i<16;++i){c[i]=cube[n[i]][p.values[i]];assert(c[i]>=0);s+=c[i];}if(s%17)continue;bool fine=true;for(int r=1;r<=4;++r){s=0;for(int i=0;i<16;++i)s+=pw[i+1][r]*c[i];if(s%17!=(r==4?(17-g)%17:0)){fine=false;break;}}if(fine){ok=true;break;}}}
 if(ok)++passed;cache.emplace(key,ok);return ok;}

void stage1(int argc,char**argv){for(int i=1;i<argc;++i){ifstream in(argv[i],ios::binary);assert(in.good());uint64_t a,b;while(in.read((char*)&a,8)){in.read((char*)&b,8);assert(in.good());pairs.emplace_back(a,b);}}sort(pairs.begin(),pairs.end());assert(unique(pairs.begin(),pairs.end())==pairs.end());cout<<"pairs "<<pairs.size()<<endl;
 uint64_t ntrans=0;for(auto [x,y]:pairs){auto p=unpack(x),q=unpack(y);for(int a=1;a<17;++a)for(int ty=0;ty<2;++ty)for(int d:mu)for(int e:mu){auto p1=transform(p,a,ty,d),q1=transform(q,a,ty,d*e%17);uint32_t c=counts(p1),f=counts(q1);if(!cap(c,f))continue;domains[crossing(p1,q1,true)].push_back((uint64_t(c)<<32)|f);++ntrans;}}
 uint64_t nuniq=0,nonempty=0;for(auto&v:domains){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());nuniq+=v.size();nonempty+=!v.empty();}cout<<"transposed orbit members with cap "<<ntrans<<" unique domains "<<nuniq<<" masks "<<nonempty<<endl;
 uint64_t rows=0,compatible=0,combos=0,firstpass=0,bothpass=0;vector<pair<uint64_t,uint64_t>> survivors;
 for(auto [x,y]:pairs){auto p=unpack(x),q0=unpack(y);for(int d:mu){auto q=transform(q0,1,0,d);if(!cap(counts(p),counts(q)))continue;++rows;auto &D=domains[crossing(p,q,false)];if(D.empty())continue;++compatible;int a=moment(p,0,1),e=moment(q,0,1),f=moment(p,0,3),g=moment(q,0,3),a1=moment(p,1,1),e1=moment(q,1,1),f1=moment(p,1,3),g1=moment(q,1,3);bool any=false;for(auto c:D){++combos; // x annihilates W infinity, y annihilates W zero.
 if(!scalar(a,e,f,g,uint32_t(c)))continue;++firstpass;if(!scalar(a1,e1,f1,g1,uint32_t(c>>32)))continue;++bothpass;any=true;cout<<"SURV "<<x<<" "<<pack(q)<<" "<<c<<"\n";}if(any)survivors.emplace_back(x,pack(q));}}
 assert(rows==8412&&compatible==8280&&combos==28940568&&firstpass==368272&&bothpass==17696&&survivors.size()==1344);cout<<"rows "<<rows<<" compatible "<<compatible<<" combos "<<combos<<" scalar tests "<<tests<<" scalar passed "<<passed<<" polytests "<<polytests<<" firstpass "<<firstpass<<" bothpass "<<bothpass<<" row survivors "<<survivors.size()<<endl;
}
uint64_t p2tests=0,p2pass=0;
bool squaremom(int a2,int e2,const int n[16],const PolyData&p){++p2tests;array<int,9> target{};target[0]=-a2;target[8]=-e2;vector<array<int,9>> d;
 for(int i=0;i<16;++i){uint32_t m=sq[n[i]][p.values[i]];assert(m);int a=__builtin_ctz(m);m&=m-1;for(int r=0;r<9;++r)target[r]=mod(target[r]-a*pw[i+1][r]);if(m){int b=__builtin_ctz(m);assert(m==(1u<<b));array<int,9> z{};for(int r=0;r<9;++r)z[r]=mod((b-a)*pw[i+1][r]);d.push_back(z);}}
 int mid=d.size()/2;unordered_set<uint64_t> left;auto key=[](const array<int,9>&z){uint64_t k=0;for(int x:z)k=k*17+x;return k;};
 auto rec=[&](auto&&self,int i,int end,array<int,9> z,bool first)->bool{if(i==end){if(first){left.insert(key(z));return false;}for(int r=0;r<9;++r)z[r]=mod(target[r]-z[r]);return left.count(key(z));}if(self(self,i+1,end,z,first))return true;for(int r=0;r<9;++r)z[r]=(z[r]+d[i][r])%17;return self(self,i+1,end,z,first);};
 rec(rec,0,mid,{},true);bool ok=rec(rec,mid,d.size(),{},false);p2pass+=ok;return ok;}
bool scalar2(int a,int e,int f,int g,int a2,int e2,uint32_t count){uint64_t key=((((((uint64_t)a*17+e)*17+f)*17+g)*17+a2)*17+e2)<<32|count;auto it=cache.find(key);if(it!=cache.end())return it->second;++tests;int n[16];for(int i=0;i<16;++i)n[i]=3-((count>>(2*i))&3);bool ok=false;
 for(int k=0;k<B&&!ok;++k){uint64_t bits=~0ULL;for(int i=0;i<16&&bits;++i)bits&=good[a][e][i][n[i]][k];while(bits){int j=k*64+__builtin_ctzll(bits);bits&=bits-1;assert(j<N);++polytests;auto&p=polys[a][e][j];int c[16],s=f;for(int i=0;i<16;++i){c[i]=cube[n[i]][p.values[i]];assert(c[i]>=0);s+=c[i];}if(s%17)continue;bool fine=true;for(int r=1;r<=4;++r){s=0;for(int i=0;i<16;++i)s+=pw[i+1][r]*c[i];if(s%17!=(r==4?(17-g)%17:0)){fine=false;break;}}if(fine&&squaremom(a2,e2,n,p)){ok=true;break;}}}
 if(ok)++passed;cache.emplace(key,ok);return ok;}
void stage2(int argc,char**argv){ifstream in(argv[1]);string typ;uint64_t x,y,c,n=0,first=0,both=0;unordered_set<uint64_t> rows;while(in>>typ){if(typ!="SURV"){string line;getline(in,line);continue;}in>>x>>y>>c;++n;auto p=unpack(x),q=unpack(y);auto test=[&](int ell,uint32_t count){return scalar2(moment(p,ell,1),moment(q,ell,1),moment(p,ell,3),moment(q,ell,3),moment(p,ell,2),moment(q,ell,2),count);};if(!test(0,uint32_t(c)))continue;++first;if(!test(1,uint32_t(c>>32)))continue;++both;cout<<"SURV "<<x<<" "<<y<<" "<<c<<"\n";}
 assert(n==17696&&first==32&&both==32);cout<<"combinations "<<n<<" scalar tests "<<tests<<" scalar passed "<<passed<<" polytests "<<polytests<<" p2tests "<<p2tests<<" p2pass "<<p2pass<<" first "<<first<<" both "<<both<<endl;
}
struct Case{uint64_t x,y,c;};
void stage3(int argc,char**argv){vector<Case> cases;map<pair<int,uint64_t>,vector<int>> wants;ifstream f(argv[1]);string typ;while(f>>typ){if(typ!="SURV"){string line;getline(f,line);continue;}uint64_t x,y,c;f>>x>>y>>c;wants[{crossing(unpack(x),unpack(y),false),c}].push_back(cases.size());cases.push_back({x,y,c});}
 vector<array<uint64_t,4>> configurations;for(int i=2;i<argc;++i){ifstream in(argv[i],ios::binary);assert(in.good());uint64_t x,y;while(in.read((char*)&x,8)){in.read((char*)&y,8);assert(in.good());auto p=unpack(x),q=unpack(y);for(int a=1;a<17;++a)for(int ty=0;ty<2;++ty)for(int d:mu)for(int e:mu){auto p1=transform(p,a,ty,d),q1=transform(q,a,ty,d*e%17);uint32_t c=counts(p1),f=counts(q1);if(!cap(c,f))continue;auto it=wants.find({crossing(p1,q1,true),(uint64_t(c)<<32)|f});if(it==wants.end())continue;for(int k:it->second)configurations.push_back({cases[k].x,cases[k].y,pack(p1),pack(q1)});}}}
 sort(configurations.begin(),configurations.end());configurations.erase(unique(configurations.begin(),configurations.end()),configurations.end());for(auto&r:configurations)cout<<"CONF "<<r[0]<<" "<<r[1]<<" "<<r[2]<<" "<<r[3]<<"\n";assert(configurations.size()==32);cout<<"configs "<<configurations.size()<<endl;
}
struct Scalar {array<unsigned char,16> p1,p2,p3;};
vector<Scalar> fullscalar(int a,int e,int f,int g,int a2,int e2,uint32_t count){int n[16];for(int i=0;i<16;++i)n[i]=3-((count>>(2*i))&3);vector<Scalar> out;
 for(int k=0;k<B;++k){uint64_t bits=~0ULL;for(int i=0;i<16&&bits;++i)bits&=good[a][e][i][n[i]][k];while(bits){int j=k*64+__builtin_ctzll(bits);bits&=bits-1;assert(j<N);auto&p=polys[a][e][j];Scalar z;z.p1=p.values;int s=f;for(int i=0;i<16;++i){z.p3[i]=cube[n[i]][p.values[i]];s+=z.p3[i];}if(s%17)continue;bool fine=true;for(int r=1;r<=4;++r){s=0;for(int i=0;i<16;++i)s+=pw[i+1][r]*z.p3[i];if(s%17!=(r==4?(17-g)%17:0)){fine=false;break;}}if(!fine)continue;
 array<int,9> target{};target[0]=-a2;target[8]=-e2;vector<array<int,9>> d;vector<pair<int,int>> changes;
 for(int i=0;i<16;++i){uint32_t m=sq[n[i]][p.values[i]];assert(m);int a=__builtin_ctz(m);m&=m-1;z.p2[i]=a;for(int r=0;r<9;++r)target[r]=mod(target[r]-a*pw[i+1][r]);if(m){int b=__builtin_ctz(m);assert(m==(1u<<b));array<int,9> v{};for(int r=0;r<9;++r)v[r]=mod((b-a)*pw[i+1][r]);d.push_back(v);changes.emplace_back(i,b);}}
 int mid=d.size()/2;unordered_multimap<uint64_t,uint32_t> left;auto key=[](const array<int,9>&v){uint64_t k=0;for(int x:v)k=k*17+x;return k;};
 auto rec=[&](auto&&self,int i,int end,array<int,9> v,uint32_t mask,bool first)->void{if(i==end){if(first){left.emplace(key(v),mask);return;}for(int r=0;r<9;++r)v[r]=mod(target[r]-v[r]);auto [b,e]=left.equal_range(key(v));for(;b!=e;++b){auto zz=z;uint32_t m=mask|b->second;for(int q=0;q<(int)changes.size();++q)if(m>>q&1)zz.p2[changes[q].first]=changes[q].second;out.push_back(zz);}return;}self(self,i+1,end,v,mask,first);for(int r=0;r<9;++r)v[r]=(v[r]+d[i][r])%17;self(self,i+1,end,v,mask|(1u<<i),first);};
 rec(rec,0,mid,{},0,true);rec(rec,mid,d.size(),{},0,false);
 }}return out;}
using LProf=array<unsigned char,3>;
struct RowData {LProf p; array<unsigned char,5> h4;array<unsigned char,9> h8;array<unsigned char,13> h12;};
unordered_map<uint64_t,vector<RowData>> rowdom;
template<class P> int maskP(const P&p,int t){int m=0;for(int id:p)if(id/4==t)m|=1<<(id%4);return m;}
template<class P> int mom(const P&p,int ell,int k){int v=0;for(int id:p){int t=id/4,x=ell?(t==17?1:t):(t==17?0:1);v+=pw[mu[id%4]*pw[x][4]%17][k];}return v%17;}
template<int D,class P> array<unsigned char,D+1> H(const P&p){array<unsigned char,D+1> h{};for(int id:p){int t=id/4,c=pw[mu[id%4]][D/4];for(int j=0;j<=D;++j)h[j]=(h[j]+c*(t==17?(j==D):pw[t][j]))%17;}return h;}
uint64_t rowkey(int m0,int mi,int a,int b,int c,int d,int e,int f){uint64_t r=m0|(mi<<4);for(int x:{a,b,c,d,e,f})r=r*17+x;return r;}
void initrows(){for(int a=0;a<72;++a)for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c){LProf p{(unsigned char)a,(unsigned char)b,(unsigned char)c};auto k=rowkey(maskP(p,0),maskP(p,17),mom(p,0,1),mom(p,0,2),mom(p,0,3),mom(p,1,1),mom(p,1,2),mom(p,1,3));rowdom[k].push_back({p,H<4>(p),H<8>(p),H<12>(p)});}}
// degree d homogeneous interpolation using 0,infinity and d-1 finite nonzero anchors.
vector<vector<int>> weights(const vector<int>&anchor,int d){assert((int)anchor.size()==d+1);vector<vector<int>> M(d+1,vector<int>(2*(d+1)));for(int i=0;i<=d;++i){for(int j=0;j<=d;++j)M[i][j]=anchor[i]==17?(j==d):pw[anchor[i]][j];M[i][d+1+i]=1;}for(int j=0;j<=d;++j){int k=j;while(k<=d&&!M[k][j])++k;assert(k<=d);swap(M[j],M[k]);int s=inv[M[j][j]];for(int l=0;l<2*(d+1);++l)M[j][l]=M[j][l]*s%17;for(int i=0;i<=d;++i)if(i!=j){int c=M[i][j];for(int l=0;l<2*(d+1);++l)M[i][l]=mod(M[i][l]-c*M[j][l]);}}
 vector<vector<int>> w(18,vector<int>(d+1));for(int t=0;t<18;++t)for(int i=0;i<=d;++i)for(int j=0;j<=d;++j)w[t][i]=(w[t][i]+(t==17?(j==d):pw[t][j])*M[j][d+1+i])%17;return w;}
uint64_t scalarComb=0,allDomains=0,h4tests=0,h4pass=0,h8tests=0,h8pass=0,h12tests=0,h12pass=0;
using Domains=array<vector<const RowData*>,16>;
template<int D> auto HH(const RowData*p){if constexpr(D==4)return p->h4;else if constexpr(D==8)return p->h8;else return p->h12;}
template<int D> void interp(const Prof&A,const Prof&B,Domains dom){vector<int> order;for(int t=1;t<=16;++t)order.push_back(t);sort(order.begin(),order.end(),[&](int a,int b){return dom[a-1].size()<dom[b-1].size();});vector<int> anc{0,17};for(int i=0;i<D-1;++i)anc.push_back(order[i]);auto w=weights(anc,D);array<array<unsigned char,D+1>,D+1> v{};v[0]=H<D>(A);v[1]=H<D>(B);array<const RowData*,18> chosen{};
 auto rec=[&](auto&&self,int i)->void{if(i<D+1){int t=anc[i];for(auto p:dom[t-1]){v[i]=HH<D>(p);chosen[t]=p;self(self,i+1);}return;}if constexpr(D==4)++h4tests;else if constexpr(D==8)++h8tests;else ++h12tests;
 Domains next;for(int t=1;t<=16;++t){if(chosen[t]){next[t-1].push_back(chosen[t]);continue;}array<unsigned char,D+1> h{};for(int j=0;j<=D;++j){int z=0;for(int i=0;i<=D;++i)z+=w[t][i]*v[i][j];h[j]=z%17;}for(auto p:dom[t-1])if(HH<D>(p)==h)next[t-1].push_back(p);if(next[t-1].empty())return;}if constexpr(D==4){++h4pass;interp<8>(A,B,next);}else if constexpr(D==8){++h8pass;interp<12>(A,B,next);}else{++h12pass;cout<<"FULLMOMENT SURV\n";}};rec(rec,2);}
void stage4(int argc,char**argv){initrows();ifstream in(argv[1]);string typ;uint64_t a,b,c,d;int n=0;while(in>>typ){if(typ!="CONF"){string line;getline(in,line);continue;}in>>a>>b>>c>>d;++n;auto A=unpack(a),B=unpack(b),C=unpack(c),D=unpack(d);auto scalar=[&](int ell,uint32_t ct){return fullscalar(moment(A,ell,1),moment(B,ell,1),moment(A,ell,3),moment(B,ell,3),moment(A,ell,2),moment(B,ell,2),ct);};auto x=scalar(0,counts(D)),y=scalar(1,counts(C));assert(!x.empty()&&!y.empty());cout<<"case "<<n<<" scalar "<<x.size()<<" "<<y.size()<<"\n";
 for(auto&u:x)for(auto&v:y){++scalarComb;Domains dom;bool ok=true;for(int t=1;t<=16;++t){uint64_t k=rowkey(invmask(mask(C,t)),invmask(mask(D,t)),u.p1[t-1],u.p2[t-1],u.p3[t-1],v.p1[t-1],v.p2[t-1],v.p3[t-1]);auto it=rowdom.find(k);if(it==rowdom.end()){ok=false;break;}for(auto &r:it->second)dom[t-1].push_back(&r);}if(ok){++allDomains;interp<4>(A,B,dom);}}}
 assert(n==32&&scalarComb==32&&allDomains==24&&h4tests==197472&&h4pass==0);cout<<"configs "<<n<<" scalar combinations "<<scalarComb<<" all row domains "<<allDomains<<" h4 tests "<<h4tests<<" pass "<<h4pass<<" h8 tests "<<h8tests<<" pass "<<h8pass<<" h12 tests "<<h12tests<<" pass "<<h12pass<<endl;
}

int main(int argc,char**argv){assert(argc>=3);init();string mode=argv[1];if(mode=="cross")stage1(argc-1,argv+1);else if(mode=="square")stage2(argc-1,argv+1);else if(mode=="configs")stage3(argc-1,argv+1);else if(mode=="full")stage4(argc-1,argv+1);else return 2;}
