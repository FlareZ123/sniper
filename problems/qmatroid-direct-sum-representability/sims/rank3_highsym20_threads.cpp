// Exact field specialization of the two order-93 relation-plane types.
// Depends only on the already-published rank3_plane_census20.cpp.
#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;
namespace rel {
#define main census_main_unused
#include "rank3_plane_census20.cpp"
#undef main
}
constexpr int Q=125,Q2=Q*Q,K=Q2*Q,G=(K-1)/4,NORB=16276,AW=64,NA=3875;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],p5e[Q],norme[Q],projE[Q],flog[K],fexp[K-1],orbit[G],r0,r1;
int addE(int a,int b){int z=0,s=1;for(int i=0;i<3;i++,s*=5){z+=((a%5+b%5)%5)*s;a/=5;b/=5;}return z;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int z=0,s=1;for(int i=0;i<3;i++,s*=5)z+=(c[i]%5+5)%5*s;return z;}
int powE(int x,int n){int z=1;for(;n;n>>=1,x=mu[x][x])if(n&1)z=mu[z][x];return z;}
inline int sc(int a,int b){return mu[a%Q][b]+Q*mu[a/Q%Q][b]+Q2*mu[a/Q2][b];}
inline int add(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int sub(int a,int b){return add(a,sc(b,4));}
int slowmul(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=ad[c[i+j]][mu[x[i]][y[j]]];for(int i=4;i>=3;i--){c[i-3]=ad[c[i-3]][mu[c[i]][r0]];c[i-2]=ad[c[i-2]][mu[c[i]][r1]];}return c[0]+Q*c[1]+Q2*c[2];}
int slowpow(int x,int n){int z=1;for(;n;n>>=1,x=slowmul(x,x))if(n&1)z=slowmul(z,x);return z;}
inline int mul(int a,int b){if(!a||!b)return 0;int t=flog[a]+flog[b];return fexp[t>=K-1?t-(K-1):t];}
inline int logp(int a){return a?flog[a]%G:-1;}
inline int orat(int a,int b){int d=a-b;if(d<0)d+=G;return orbit[d];}
vector<int> ep;
void initfield(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}for(int a=0;a<Q;a++){ne[a]=mu[a][4];p5e[a]=powE(a,5);norme[a]=powE(a,31);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);projE[a]=a;for(int k=2;k<5;k++)projE[a]=min(projE[a],mu[a][k]);if(projE[a]==a)ep.push_back(a);}}assert(ep.size()==31);r0=1;r1=7;for(int a=0;a<Q;a++)assert(ad[mu[mu[a][a]][a]][ne[ad[r0][mu[r1][a]]]]);int g=Q;for(;g<K;g++){bool ok=true;for(int p:{2,19,31,829})if(slowpow(g,(K-1)/p)==1)ok=false;if(ok)break;}assert(g<K);fill(flog,flog+K,-1);int x=1;for(int i=0;i<K-1;i++){assert(flog[x]<0);flog[x]=i;fexp[i]=x;x=slowmul(x,g);}assert(x==1);for(int a=1;a<K;a++)assert(flog[a]>=0);for(int a=1;a<5;a++)assert(logp(a)==0);cout<<"FIELD g="<<g<<"\n";}
void initorbits(){vector<array<int,4>> pgl;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if((a*d-b*c)%5){int f=a?a:b?b:c?c:d;if(f==1)pgl.push_back({a,b,c,d});}assert(pgl.size()==120);fill(orbit,orbit+G,-1);int n=0;for(int x=5;x<K;x++)if(orbit[logp(x)]<0){int ct=0;for(auto [a,b,c,d]:pgl){int u=add(sc(x,a),b),v=add(sc(x,c),d);assert(u&&v);int h=logp(u)-logp(v);if(h<0)h+=G;assert(h);if(orbit[h]<0){orbit[h]=n;ct++;}else assert(orbit[h]==n);}assert(ct==30);n++;}assert(n==NORB&&orbit[0]==-1);for(int i=1;i<G;i++)assert(orbit[i]>=0);}
using EMat=array<int,4>;using FMat=rel::B3;
int ediv(int a,int b){assert(b);return mu[a][iv[b]];}
int normrep(int a){for(int s=1;s<5;s++)if(norme[a]==norme[s])return s;assert(false);return 0;}
EMat normalize(EMat m){auto [a,b,c,d]=m;assert(mu[a][d]!=mu[b][c]);if(!b){a=ediv(a,d);c=ediv(c,d);d=1;int z=c?c:a,h=ediv(normrep(z),z);a=mu[a][h];c=mu[c][h];}else if(!c){a=ediv(a,d);b=ediv(b,d);d=1;a=normrep(a);}else{a=ediv(a,b);c=ediv(c,b);d=ediv(d,b);b=1;int h=ediv(normrep(c),c);a=mu[a][h];c=mu[c][h];}return {a,b,c,d};}
EMat efrob(EMat m,EMat g){for(int &x:m)x=p5e[x];return normalize({ad[mu[g[0]][m[0]]][mu[g[1]][m[2]]],ad[mu[g[0]][m[1]]][mu[g[1]][m[3]]],ad[mu[g[2]][m[0]]][mu[g[3]][m[2]]],ad[mu[g[2]][m[1]]][mu[g[3]][m[3]]]});}
vector<EMat> cores(){set<EMat> all;for(int s=1;s<5;s++){all.insert({s,0,0,1});for(int a=1;a<Q;a++)all.insert({a,0,s,1});for(int b=1;b<Q;b++)all.insert({s,b,0,1});for(int a=0;a<Q;a++)for(int d=0;d<Q;d++)if(mu[a][d]!=s)all.insert({a,1,s,d});}assert(all.size()==63000);for(auto m:all)assert(normalize(m)==m);
 int z=slowpow(Q,5),a=ne[ad[z/Q%Q][mu[z/Q2][0]]],b=z/Q2;assert(a||b);int rho=a+Q*b,rz=mul(rho,z);assert(rho<Q2&&rz<Q2);EMat g={rho%Q,rz%Q,rho/Q,rz/Q};assert(mu[g[0]][g[3]]!=mu[g[1]][g[2]]);
 set<EMat> seen;vector<EMat> out;map<int,int> hist;for(auto m:all)if(!seen.count(m)){out.push_back(m);auto y=m;int k=0;do{assert(all.count(y)&&seen.insert(y).second);y=efrob(y,g);k++;assert(k<=9);}while(y!=m);assert(9%k==0);hist[k]++;}assert(seen==all);cout<<"CORE_ORBITS "<<out.size();for(auto [k,v]:hist)cout<<" "<<k<<":"<<v;cout<<"\n";return out;}
FMat fmul(FMat a,FMat b){FMat c{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){int z=0;for(int k=0;k<3;k++)z+=a[3*i+k]*b[3*k+j];c[3*i+j]=z%5;}return c;}
FMat fnorm(FMat m){int i=0;while(!m[i])i++;int k=rel::inv(m[i]);for(int &x:m)x=x*k%5;return m;}
int fcode(FMat m){int z=0,p=1;for(int x:m){z+=p*x;p*=5;}return z;}
FMat fdecode(int z){FMat m;for(int &x:m){x=z%5;z/=5;}return m;}
vector<FMat> bases(int code){using namespace rel;auto P=decode(code);vector<Trans> stab;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if(mod(a*d-b*c)){int f=a?a:b?b:c?c:d;if(f!=1)continue;Trans t;assert(canonicalize(rel::comb(X,Y,a,b),rel::comb(X,Y,c,d),t)==4);stab.push_back(t);}assert(stab.size()==120);set<FMat> group;int count=0;
 for(auto l:lines()){auto a=triple(X,Y,P,l.a),b=triple(X,Y,P,l.b),c=triple(X,Y,P,l.c);Trans t;assert(canonicalize(a,b,t)==4);auto cp=transform_matrix(t,c);for(auto g:stab)if(encode(transform_matrix(g,cp))==code){count++;auto u=inverse3(fmul(g.u,t.u));for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)swap(u[3*i+j],u[3*j+i]);group.insert(fnorm(u));}}
 assert(count==93&&group.size()==93);for(auto a:group)for(auto b:group)assert(group.count(fnorm(fmul(a,b))));vector<unsigned char> seen(K);vector<FMat> out;int cov=0;for(int z=1;z<K;z++){auto m=fdecode(z);if(fcode(fnorm(m))!=z||!det3(m))continue;if(seen[z])continue;out.push_back(m);for(auto g:group){int w=fcode(fnorm(fmul(g,m)));assert(!seen[w]);seen[w]=1;cov++;}}assert(cov==372000&&out.size()==4000);cout<<"BASIS_ORBITS code="<<code<<" size="<<out.size()<<"\n";return out;}
vector<pair<int,int>> planes3,outer3,planes4;vector<int> pp4;
int dot3(int a,int b){int z=0;for(int i=0;i<3;i++){z+=(a%5)*(b%5);a/=5;b/=5;}return z%5;}
void initplanes(){for(int normal:ep){vector<int> vs;for(int x:ep)if(!dot3(normal,x))vs.push_back(x);assert(vs.size()==6);planes3.emplace_back(vs[0],vs[1]);}for(int x:ep){int k=1;while(!(x/k%5))k*=5;for(int y=0;y<Q;y++)if(!(y/k%5))outer3.emplace_back(x,y);}assert(planes3.size()==31&&outer3.size()==775);
 for(int x=1;x<625;x++){int k=1;while(!(x/k%5))k*=5;if(x/k%5==1)pp4.push_back(x);}assert(pp4.size()==156);int pow5[]={1,5,25,125};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int a:pp4)if(a%pow5[i]==0&&a/pow5[i]%5==1&&a/pow5[j]%5==0)for(int b:pp4)if(b%pow5[j]==0&&b/pow5[j]%5==1)planes4.emplace_back(a,b);assert(planes4.size()==806);mt19937 gen(20261209);shuffle(planes4.begin(),planes4.end(),gen);}
alignas(64) uint64_t mask[NORB][AW];
int av[NA],ap[125],al[125];thread_local long long tested=0,invalid=0,witness=0,visits=0,words=0;
void make_mask(EMat m){auto [a,b,c,d]=m;for(int x=0;x<Q;x++){ap[x]=ad[mu[a][p5e[x]]][mu[b][x]]+Q*ad[mu[c][p5e[x]]][mu[d][x]];al[x]=logp(ap[x]);if(x)assert(al[x]>=0);}memset(mask,0,sizeof(mask));for(auto [x,y]:planes3){int o=orat(al[x],al[y]);assert(o>=0);fill(mask[o],mask[o]+AW,~uint64_t(0));}
 int i=0;for(int e:ep)for(int k=0;k<Q;k++){int v=mu[a][k]+Q*mu[c][k]+Q2*e;av[i]=v;int out[Q];for(int y=0;y<Q;y++)out[y]=logp(add(v,ap[y]));uint64_t bit=uint64_t(1)<<(i%64);int w=i/64;for(auto [x,y]:outer3){int o=orat(al[x],out[y]);assert(o>=0);mask[o][w]|=bit;}i++;}assert(i==NA);}
int det3K(const array<int,9>&a){return add(sub(mul(a[0],sub(mul(a[4],a[8]),mul(a[5],a[7]))),mul(a[1],sub(mul(a[3],a[8]),mul(a[5],a[6])))),mul(a[2],sub(mul(a[3],a[7]),mul(a[4],a[6]))));}
array<int,4> bfrom(FMat f,rel::M p){
 int s[3];for(int i=0;i<3;i++)s[i]=ap[f[3*i]+5*f[3*i+1]+25*f[3*i+2]];
 int v[4];for(int j=0;j<4;j++){v[j]=0;for(int k=0;k<3;k++)v[j]=add(v[j],sc(s[k],p[4*k+j]));}
 int d01=mul(s[0],s[0]),d02=mul(s[0],s[1]),d03=mul(s[0],s[2]),d12=sub(mul(s[1],s[1]),d03),d13=mul(s[1],s[2]),d23=mul(s[2],s[2]);
 return {add(sub(mul(d12,v[3]),mul(d13,v[2])),mul(d23,v[1])),sub(mul(d03,v[2]),add(mul(d02,v[3]),mul(d23,v[0]))),add(sub(mul(d01,v[3]),mul(d03,v[1])),mul(d13,v[0])),sub(mul(d02,v[1]),add(mul(d01,v[2]),mul(d12,v[0])))};
}
inline int blog(int x,int pre[4][5],int *cache){int &r=cache[x];if(r==-2){int z=add(add(pre[0][x%5],pre[1][x/5%5]),add(pre[2][x/25%5],pre[3][x/125]));r=logp(z);}return r;}
inline int blogfast(int x,int pre01[25],int pre23[25],int *cache){int &r=cache[x];if(r==-2)r=logp(add(pre01[x%25],pre23[x/25]));return r;}
void test(FMat f,rel::M p,int code,int coreid){
 auto b=bfrom(f,p);tested++;if(!b[0]&&!b[1]&&!b[2]&&!b[3]){invalid++;return;}
 int pre[4][5];for(int j=0;j<4;j++)for(int k=0;k<5;k++)pre[j][k]=sc(b[j],k);
 int pre01[25],pre23[25];for(int i=0;i<25;i++){pre01[i]=add(pre[0][i%5],pre[1][i/5]);pre23[i]=add(pre[2][i%5],pre[3][i/5]);}
 int cache[625];fill(cache,cache+625,-2);
 __m512i l0=_mm512_set1_epi64(-1),l1=l0,l2=l0,l3=l0,l4=l0,l5=l0,l6=l0,l7=_mm512_set_epi64(0,0,(uint64_t(1)<<(NA%64))-1,-1,-1,-1,-1,-1);
 // 3875 = 60*64+35. In the last 512-bit block words 56..59 are full,
 // word 60 has 35 bits, and words 61..63 are zero.
 l7=_mm512_set_epi64(0,0,0,(uint64_t(1)<<(NA%64))-1,-1,-1,-1,-1);
 unsigned active=255;
 for(auto [x,y]:planes4){int a=blogfast(x,pre01,pre23,cache),b=blogfast(y,pre01,pre23,cache);if(a<0||b<0||a==b){invalid++;return;}int o=orat(a,b);assert(o>=0);visits++;
 #define STEP(i) if(active&(1u<<i)){l##i=_mm512_andnot_si512(_mm512_load_si512((const void*)(mask[o]+8*i)),l##i); if(!_mm512_test_epi64_mask(l##i,l##i))active^=1u<<i;}
 STEP(0);STEP(1);STEP(2);STEP(3);STEP(4);STEP(5);STEP(6);STEP(7);
 #undef STEP
 if(!active)return;}
 alignas(64) uint64_t live[AW];_mm512_store_si512(live+0,l0);_mm512_store_si512(live+8,l1);_mm512_store_si512(live+16,l2);_mm512_store_si512(live+24,l3);_mm512_store_si512(live+32,l4);_mm512_store_si512(live+40,l5);_mm512_store_si512(live+48,l6);_mm512_store_si512(live+56,l7);
 vector<int> bp;for(int x:pp4){int z=blogfast(x,pre01,pre23,cache);if(z<0){invalid++;return;}bp.push_back(z);}sort(bp.begin(),bp.end());if(adjacent_find(bp.begin(),bp.end())!=bp.end()){invalid++;return;}
 for(int i=0;i<NA;i++)if(live[i/64]>>(i%64)&1){vector<int> aa,prod;for(int x:ep)aa.push_back(al[x]);for(int x=0;x<Q;x++)aa.push_back(logp(add(av[i],ap[x])));for(int x:aa)for(int y:bp){int z=x+y;prod.push_back(z>=G?z-G:z);}sort(prod.begin(),prod.end());assert(prod.size()==24336&&adjacent_find(prod.begin(),prod.end())==prod.end());witness++;cout<<"WITNESS core="<<coreid<<" code="<<code<<" basis="<<fcode(f)<<" outer="<<i<<" b=";for(int z:b)cout<<z<<",";cout<<endl;}}
void crosscheck(rel::M p,FMat f){ // Independent literal pair masks and signed-minor identities.
 for(int i:{0,1,63,64,124,125,1023,2048,3874}){vector<int> a;for(int x:ep)a.push_back(al[x]);for(int x=0;x<Q;x++)a.push_back(logp(add(av[i],ap[x])));set<int> ids;for(int x:a)for(int y:a)if(x!=y)ids.insert(orat(x,y));assert(set<int>(a.begin(),a.end()).size()==156);for(int o=0;o<NORB;o++)assert(bool(mask[o][i/64]>>(i%64)&1)==bool(ids.count(o)));}
 auto b=bfrom(f,p);int s[3];for(int i=0;i<3;i++)s[i]=ap[f[3*i]+5*f[3*i+1]+25*f[3*i+2]];for(auto a:{rel::X,rel::Y,p}){int z=0;for(int i=0;i<3;i++)for(int j=0;j<4;j++)z=add(z,sc(mul(s[i],b[j]),a[4*i+j]));assert(z==0);}int pre[4][5];for(int j=0;j<4;j++)for(int k=0;k<5;k++)pre[j][k]=sc(b[j],k);int cache[625];fill(cache,cache+625,-2);set<int> pts;for(int x:pp4)pts.insert(blog(x,pre,cache));if(pts.size()==156&&!pts.count(-1)){set<int> a,c;for(auto [x,y]:planes4)a.insert(orat(cache[x],cache[y]));for(int x:pts)for(int y:pts)if(x!=y)c.insert(orat(x,y));assert(a==c);}cout<<"LITERAL_PAIR_CROSSCHECK PASS\n";}
#ifndef RANK3_HIGH_SYM_LIBRARY
int main(int argc,char**argv){initfield();initorbits();initplanes();rel::prepare();auto cs=cores();auto u=bases(412805),v=bases(460656);auto p=rel::decode(412805),r=rel::decode(460656);int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):1;assert(lo>=0&&hi>lo&&hi<=(int)cs.size());for(int i=lo;i<hi;i++){make_mask(cs[i]);if(i==lo)crosscheck(p,u.front());for(auto f:u)test(f,p,412805,i);for(auto f:v)test(f,r,460656,i);if(i==lo||(i-lo+1)%10==0||i+1==hi)cout<<"PROGRESS "<<i<<" tested="<<tested<<" visits="<<visits<<" invalid="<<invalid<<" witness="<<witness<<endl;}assert(tested==8000LL*(hi-lo));cout<<"TOTAL "<<lo<<" "<<hi<<" tested="<<tested<<" visits="<<visits<<" invalid="<<invalid<<" witness="<<witness<<endl;}

#endif
