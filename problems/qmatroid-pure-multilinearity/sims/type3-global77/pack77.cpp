#define main census_main
#include "census77.cpp"
#undef main
#include <immintrin.h>
using U=uint64_t;
struct alignas(64) Mask {__m512i a,b;};
Mask zeroMask(){return {_mm512_setzero_si512(),_mm512_setzero_si512()};}
Mask both(Mask a,Mask b){return {_mm512_and_si512(a.a,b.a),_mm512_and_si512(a.b,b.b)};}
bool nonempty(Mask a){return _mm512_test_epi64_mask(a.a,a.a)||_mm512_test_epi64_mask(a.b,a.b);}
bool intersect(Mask&a,Mask b){a=both(a,b);return nonempty(a);}
struct Profile{U one,three;bool operator<(const Profile&o)const{return tie(one,three)<tie(o.one,o.three);}};
vector<Profile> profiles;Mask allow[35],allow3[35],all;
vector<array<int,7>> tops[1008];
int carrier[65536],plane[65536];
struct Points{array<U,4> v{};bool disjoint(Points const&o)const{return !((v[0]&o.v[0])|(v[1]&o.v[1])|(v[2]&o.v[2])|(v[3]&o.v[3]));}Points operator|(Points const&o)const{return {{{v[0]|o.v[0],v[1]|o.v[1],v[2]|o.v[2],v[3]|o.v[3]}}};}};
struct Cand{Points pts;};vector<Cand> cand;vector<int> by[1008];vector<int> active;
U gpm[8192];int gwt[8192],g1[8192];Mask gm[8192];uint16_t gev[8192];vector<M> gbase,greps;
U pm[256];int wt[256];Mask permitted[256];uint16_t evals[256];
long long subnodes,packnodes,goodsets,leaf,khist[4];
void prep(){
 set<int>ps;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)ps.insert((1<<a)|(1<<b)|(1<<(a^b)));assert(ps.size()==35);fill(plane,plane+65536,-1);int idx=0;for(int p:ps)plane[p]=idx++;for(int m=0;m<65536;m++)if(rk[m]==2){int im=0;for(int x=0;x<16;x++)if(act[m][x])im|=1<<act[m][x];carrier[m]=plane[im];assert(carrier[m]>=0);}
 vector<M>good;vector<Profile>raw(65536);set<Profile>pp;for(M m:GL)if(rk[m^I]==4){good.push_back(m);int c[35]{};for(int x=1;x<16;x++){int y=act[m][x];c[plane[(1<<x)|(1<<y)|(1<<(x^y))]]++;}Profile p{};for(int j=0;j<35;j++){assert(c[j]==0||c[j]==1||c[j]==3);if(c[j])p.one|=1ULL<<j;if(c[j]==3)p.three|=1ULL<<j;}raw[m]=p;pp.insert(p);}profiles.assign(pp.begin(),pp.end());assert(profiles.size()==1008);
 alignas(64) U masks[35][16]{},masks3[35][16]{};for(int p=0;p<1008;p++)for(int j=0;j<35;j++){if(profiles[p].one>>j&1)masks[j][p/64]|=1ULL<<(p%64);if(profiles[p].three>>j&1)masks3[j][p/64]|=1ULL<<(p%64);}for(int j=0;j<35;j++){allow[j]={_mm512_load_si512(masks[j]),_mm512_load_si512(masks[j]+8)};allow3[j]={_mm512_load_si512(masks3[j]),_mm512_load_si512(masks3[j]+8)};}all={_mm512_set1_epi64(-1),_mm512_set_epi64((1ULL<<48)-1,-1,-1,-1,-1,-1,-1,-1)};
 int pid[65536];fill(pid,pid+65536,-1);for(M m:good)pid[m]=lower_bound(profiles.begin(),profiles.end(),raw[m])-profiles.begin();set<array<int,7>>ts;long long np=0;for(M a:good)if(a<(a^I))for(M b:good)if(b>a&&b<(b^I)&&b<(b^a)&&b<(b^a^I)&&rk[b^a]==4&&rk[b^a^I]==4){auto s=span({I,a,b});array<int,7>t{};for(int x=1;x<8;x++){int y=0,z=0;for(int u=1;u<8;u++)if(!__builtin_parity(x&u)){if(!y)y=u;else if(!z)z=u;}t[x-1]=pid[mul(s[z],invs[s[y]])];assert(t[x-1]>=0);}sort(t.begin(),t.end());ts.insert(t);np++;}assert(np==95872&&ts.size()==13696);for(auto t:ts)tops[t[0]].push_back(t);
 Space rs;for(M r:R)rs.add(r);for(int i=0;i<16;i++)if(rs.add(1<<i))gbase.push_back(1<<i);assert(gbase.size()==13);greps=span(gbase);for(int z=0;z<8192;z++){U p=0;for(M r:R){M m=greps[z]^r;if(rk[m]==1)g1[z]++;if(rk[m]==2){U bit=1ULL<<carrier[m];assert(!(p&bit));p|=bit;}}gpm[z]=p;gwt[z]=__builtin_popcountll(p);gm[z]=all;for(U w=p;w;w&=w-1)intersect(gm[z],allow[__builtin_ctzll(w)]);for(int q=0;q<15;q++)if(!orth(greps[z],D[q]))gev[z]|=1<<q;}
}
void setup(Key<5>b,int k){
 // Nullspace of the five row constraints on the fixed 13-dimensional quotient.
 Space rows;for(M m:b){M row=0;for(int j=0;j<13;j++)if(!orth(m,gbase[j]))row|=1<<j;rows.add(row);}assert(rows.d==5);vector<M>v;for(int f=0;f<13;f++)if(!rows.b[f]){M x=1<<f;for(int j=0;j<13;j++)if(rows.b[j]&&__builtin_parity(rows.b[j]&x))x|=1<<j;v.push_back(x);}assert(v.size()==8);int s[256]{};for(int z=1;z<256;z++){int i=__builtin_ctz(z);s[z]=s[z^(1<<i)]^v[i];}int total=0;for(int z=0;z<256;z++){int g=s[z];assert(!g1[g]);pm[z]=gpm[g];wt[z]=gwt[g];permitted[z]=gm[g];evals[z]=gev[g];total+=wt[z];}assert(total==245+8*k);
}
void genJ(int d,int prev,array<int,16>&s,Mask mask,U one,U two,U three,int weight,uint16_t ev){
 subnodes++;if(d==4){Cand c{};for(int i=1;i<16;i++){int z=s[i];c.pts.v[z/64]|=1ULL<<(z%64);}int k=15-__builtin_popcount(ev);assert(k>=0&&k<=3);khist[k]++;int id=cand.size();cand.push_back(c);alignas(64) U w[16];_mm512_store_si512(w,mask.a);_mm512_store_si512(w+8,mask.b);for(int j=0;j<16;j++)for(U bits=w[j];bits;bits&=bits-1){int u=j*64+__builtin_ctzll(bits);if(by[u].empty())active.push_back(u);by[u].push_back(id);}return;}
 for(int p=prev+1;p<=4+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(s[i]>>p&1){ok=false;break;}if(!ok)continue;for(int t=0;t<(1<<(7-p));t++){int v=(1<<p)|(t<<(p+1));Mask m=mask;U a=one,b=two,c=three;int w=weight;uint16_t ee=ev;bool yes=true;for(int i=0;i<(1<<d);i++){int z=s[i]^v;s[i+(1<<d)]=z;U pz=pm[z];w+=wt[z];if(w>15||(c&pz)||!intersect(m,permitted[z])){yes=false;break;}U news=(a&pz)&~b;while(news){int j=__builtin_ctzll(news);news&=news-1;if(!intersect(m,allow3[j])){yes=false;break;}}if(!yes)break;c|=b&pz;b|=a&pz;a|=pz;ee|=evals[z];}if(yes)genJ(d+1,p,s,m,a,b,c,w,ee);}}
}
bool pack(array<int,7>const&p,int d,Points used){packnodes++;if(d==7){leaf++;return true;}for(int j:by[p[d]])if(used.disjoint(cand[j].pts)&&pack(p,d+1,used|cand[j].pts))return true;return false;}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);init();prep();assert(argc>=2&&argc<=5);int shard=argc>2?atoi(argv[2]):0,nsh=argc>3?atoi(argv[3]):1;int limit=argc>4?atoi(argv[4]):INT_MAX;assert(nsh>=1&&shard>=0&&shard<nsh);ifstream in(argv[1]);int k,id=0,nrun=0;Key<5>b;long long totcand=0,totnodes=0,totpack=0,totgood=0,totleaf=0;array<long long,3>counts{};while(in>>k>>b[0]>>b[1]>>b[2]>>b[3]>>b[4]){int cur=id++;if(cur%nsh!=shard)continue;if(nrun>=limit)break;setup(b,k);cand.clear();for(int p:active)by[p].clear();active.clear();subnodes=packnodes=goodsets=leaf=0;fill(khist,khist+4,0);array<int,16>s{};genJ(0,-1,s,all,0,0,0,0,0);int nonempty=active.size();for(int p:active){for(auto t:tops[p]){bool good=true;for(int q:t)if(by[q].empty()){good=false;break;}if(!good)continue;goodsets++;sort(t.begin(),t.end(),[](int a,int b){return by[a].size()<by[b].size();});if(pack(t,0,{}))break;}if(leaf)break;}totcand+=cand.size();totnodes+=subnodes;totpack+=packnodes;totgood+=goodsets;totleaf+=leaf;counts[k]++;cout<<cur<<" "<<k<<" "<<cand.size()<<" "<<nonempty<<" "<<subnodes<<" "<<goodsets<<" "<<packnodes<<" "<<leaf;for(auto n:khist)cout<<" "<<n;cout<<"\n";if(leaf){cerr<<"SURVIVOR "<<cur;for(M m:b)cerr<<" "<<m;cerr<<"\n";}nrun++;if(nrun%1000==0)cerr<<"progress "<<nrun<<" cases ("<<counts[0]<<","<<counts[1]<<","<<counts[2]<<") candidates "<<totcand<<" nodes "<<totnodes<<" pack "<<totpack<<" leaves "<<totleaf<<"\n";}cerr<<"FINAL "<<nrun<<" ("<<counts[0]<<","<<counts[1]<<","<<counts[2]<<") candidates "<<totcand<<" nodes "<<totnodes<<" good "<<totgood<<" pack "<<totpack<<" leaves "<<totleaf<<"\n";}
