// Exact packing search using fixed 5+3 split and quotient-coset profile filtering.
#define main census_main
#include "censusD5_58.cpp"
#undef main
#include <immintrin.h>
using U=uint64_t;
struct alignas(64) Mask {__m512i a,b;};
Mask zeroMask(){return {_mm512_setzero_si512(),_mm512_setzero_si512()};}
Mask both(Mask a,Mask b){return {_mm512_and_si512(a.a,b.a),_mm512_and_si512(a.b,b.b)};}
Mask either(Mask a,Mask b){return {_mm512_or_si512(a.a,b.a),_mm512_or_si512(a.b,b.b)};}
bool nonempty(Mask a){return _mm512_test_epi64_mask(a.a,a.a)||_mm512_test_epi64_mask(a.b,a.b);}
bool intersect(Mask&a,Mask b){a=both(a,b);return nonempty(a);}
struct alignas(64) Bits {U w[16];Bits(Mask m){_mm512_store_si512(w,m.a);_mm512_store_si512(w+8,m.b);}bool has(int i)const{return w[i>>6]>>(i&63)&1;}};
template<class F> void each(Mask m,F f){Bits b(m);for(int j=0;j<16;j++)for(U w=b.w[j];w;w&=w-1)f(j*64+__builtin_ctzll(w));}
struct Profile{U one,three;bool operator<(const Profile&o)const{return tie(one,three)<tie(o.one,o.three);}};
vector<Profile> profiles;Mask allow[35],allow3[35],all,oneProfile[1008];
vector<array<int,7>> tops;vector<int> bytop[1008];Mask cooccur[1008];
int carrier[65536],plane[65536];
struct Points{array<U,4> v{};bool disjoint(Points const&o)const{return !((v[0]&o.v[0])|(v[1]&o.v[1])|(v[2]&o.v[2])|(v[3]&o.v[3]));}Points operator|(Points const&o)const{return {{{v[0]|o.v[0],v[1]|o.v[1],v[2]|o.v[2],v[3]|o.v[3]}}};}};
struct Mark{array<int,16>s;Mask mask;};vector<Mark> marks;
vector<Points> cand;vector<int> by[1008],active;
U gpm[8192];int gwt[8192],g1[8192];Mask gm[8192];uint16_t gev[8192];vector<M> gbase,greps;
U pm[256];int wt[256];Mask permitted[256];uint16_t evals[256];
long long marknodes,graphnodes,packnodes,goodsets,leaf,markreject,linechecks;
void prep(){
 set<int>ps;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)ps.insert((1<<a)|(1<<b)|(1<<(a^b)));assert(ps.size()==35);fill(plane,plane+65536,-1);int idx=0;for(int p:ps)plane[p]=idx++;for(int m=0;m<65536;m++)if(rk[m]==2){int im=0;for(int x=0;x<16;x++)if(act[m][x])im|=1<<act[m][x];carrier[m]=plane[im];assert(carrier[m]>=0);}
 vector<M>good;vector<Profile>raw(65536);set<Profile>pp;for(M m:GL)if(rk[m^I]==4){good.push_back(m);int c[35]{};for(int x=1;x<16;x++){int y=act[m][x];c[plane[(1<<x)|(1<<y)|(1<<(x^y))]]++;}Profile p{};for(int j=0;j<35;j++){assert(c[j]==0||c[j]==1||c[j]==3);if(c[j])p.one|=1ULL<<j;if(c[j]==3)p.three|=1ULL<<j;}raw[m]=p;pp.insert(p);}profiles.assign(pp.begin(),pp.end());assert(profiles.size()==1008);
 alignas(64) U masks[35][16]{},masks3[35][16]{};for(int p=0;p<1008;p++){alignas(64) U a[16]{};a[p/64]=1ULL<<(p%64);oneProfile[p]={_mm512_load_si512(a),_mm512_load_si512(a+8)};for(int j=0;j<35;j++){if(profiles[p].one>>j&1)masks[j][p/64]|=1ULL<<(p%64);if(profiles[p].three>>j&1)masks3[j][p/64]|=1ULL<<(p%64);}}for(int j=0;j<35;j++){allow[j]={_mm512_load_si512(masks[j]),_mm512_load_si512(masks[j]+8)};allow3[j]={_mm512_load_si512(masks3[j]),_mm512_load_si512(masks3[j]+8)};}all={_mm512_set1_epi64(-1),_mm512_set_epi64((1ULL<<48)-1,-1,-1,-1,-1,-1,-1,-1)};
 int pid[65536];fill(pid,pid+65536,-1);for(M m:good)pid[m]=lower_bound(profiles.begin(),profiles.end(),raw[m])-profiles.begin();set<array<int,7>>ts;long long np=0;for(M a:good)if(a<(a^I))for(M b:good)if(b>a&&b<(b^I)&&b<(b^a)&&b<(b^a^I)&&rk[b^a]==4&&rk[b^a^I]==4){auto s=span({I,a,b});array<int,7>t{};for(int x=1;x<8;x++){int y=0,z=0;for(int u=1;u<8;u++)if(!__builtin_parity(x&u)){if(!y)y=u;else if(!z)z=u;}t[x-1]=pid[mul(s[z],invs[s[y]])];assert(t[x-1]>=0);}sort(t.begin(),t.end());ts.insert(t);np++;}assert(np==95872&&ts.size()==13696);tops.assign(ts.begin(),ts.end());for(int i=0;i<(int)tops.size();i++){auto t=tops[i];Mask m=zeroMask();for(int p:t)m=either(m,oneProfile[p]);for(int j=0;j<7;j++)if(!j||t[j]!=t[j-1]){bytop[t[j]].push_back(i);cooccur[t[j]]=either(cooccur[t[j]],m);}}
 Space rs;for(M r:R)rs.add(r);for(int i=0;i<16;i++)if(rs.add(1<<i))gbase.push_back(1<<i);assert(gbase.size()==13);greps=span(gbase);for(int z=0;z<8192;z++){U p=0;for(M r:R){M m=greps[z]^r;if(rk[m]==1)g1[z]++;if(rk[m]==2){U bit=1ULL<<carrier[m];assert(!(p&bit));p|=bit;}}gpm[z]=p;gwt[z]=__builtin_popcountll(p);gm[z]=all;for(U w=p;w;w&=w-1)intersect(gm[z],allow[__builtin_ctzll(w)]);for(int q=0;q<15;q++)if(!orth(greps[z],D[q]))gev[z]|=1<<q;}
}
struct State {Mask mask;U one=0,two=0,three=0;int weight=0;};
inline bool add(State&st,int z){U p=pm[z];st.weight+=wt[z];if(st.weight>15||(st.three&p)||!intersect(st.mask,permitted[z]))return false;U news=(st.one&p)&~st.two;while(news){int j=__builtin_ctzll(news);news&=news-1;if(!intersect(st.mask,allow3[j]))return false;}st.three|=st.two&p;st.two|=st.one&p;st.one|=p;return true;}
inline bool combine(State&st,State const&q){st.weight+=q.weight;if(st.weight>15||(st.three&q.one)||(st.two&q.two)||(st.one&q.three)||!intersect(st.mask,q.mask))return false;U news=(st.one&q.one)&~(st.two|q.two);while(news){int j=__builtin_ctzll(news);news&=news-1;if(!intersect(st.mask,allow3[j]))return false;}st.three|=q.three|(st.two&q.one)|(st.one&q.two);st.two|=q.two|(st.one&q.one);st.one|=q.one;return true;}
// All subspaces of the fixed low five-space A, and the high 3-space Q.
struct Sub {vector<int>basis,pts,reps;};vector<Sub> low[5],high[4];
void genSubs(int n,int d,int prev,vector<int>&b,vector<int>&s,vector<Sub>&out){if((int)b.size()==d){Space sp;for(int x:b)sp.add(x);vector<M>comp;for(int j=0;j<n;j++)if(sp.add(1<<j))comp.push_back(1<<j);auto r=span(comp);out.push_back({b,s,vector<int>(r.begin(),r.end())});return;}for(int p=prev+1;p<=n-d+(int)b.size();p++){bool ok=true;for(int v:b)if(v>>p&1){ok=false;break;}if(!ok)continue;for(int t=0;t<(1<<(n-1-p));t++){int v=(1<<p)|(t<<(p+1));int len=s.size();b.push_back(v);for(int i=0;i<len;i++)s.push_back(s[i]^v);genSubs(n,d,p,b,s,out);s.resize(len);b.pop_back();}}}
void prepSplit(){vector<int>b,s{0};for(int d=1;d<=4;d++)genSubs(5,d,-1,b,s,low[d]);for(int d=1;d<=3;d++)genSubs(3,d,-1,b,s,high[d]);assert(low[1].size()==31&&low[2].size()==155&&low[3].size()==155&&low[4].size()==31&&high[1].size()==7&&high[2].size()==7&&high[3].size()==1);}
// For each possible J intersection H with A, the quotient projection U has
// dim 4-dim H. A linear section U -> A/H gives every J exactly once.
State cosetstate[8][16];unsigned validmask[8];Mask unions[8];long long localN,cosN,mergeN,goodN,packN,leafN;
struct Projection {int d, basis[3],pts[8];};
// Permute a 16-bit set by x -> x XOR s.
inline unsigned shiftset(unsigned m,int s){if(s&1)m=((m&0x5555)<<1)|((m&0xaaaa)>>1);if(s&2)m=((m&0x3333)<<2)|((m&0xcccc)>>2);if(s&4)m=((m&0x0f0f)<<4)|((m&0xf0f0)>>4);if(s&8)m=((m&255)<<8)|(m>>8);return m;}
void emitJ(Sub const&H,Projection const&U,array<int,8>const&sh,State const&st){Points c{};for(int i=0;i<(1<<U.d);i++)for(int h:H.pts){int z=h^(U.pts[i]<<5)^H.reps[sh[i]];if(z)c.v[z/64]|=1ULL<<(z%64);}int id=cand.size();cand.push_back(c);each(st.mask,[&](int p){if(by[p].empty())active.push_back(p);by[p].push_back(id);});}
void graph(int d,Sub const&H,Projection const&U,array<int,8>&sh,State const&st){localN++;if(d==U.d){emitJ(H,U,sh,st);return;}int lim=1<<d;int v=U.basis[d];unsigned possible=validmask[v];for(int i=1;i<lim&&possible;i++)possible&=shiftset(validmask[U.pts[i]^v],sh[i]);for(unsigned cs=possible;cs;cs&=cs-1){int c=__builtin_ctz(cs);State q=st;bool ok=true;for(int i=0;i<lim;i++){int w=U.pts[i]^v,r=sh[i]^c;sh[i+lim]=r;mergeN++;if(!combine(q,cosetstate[w][r])){ok=false;break;}}if(ok)graph(d+1,H,U,sh,q);}}
void genSplit(bool unmarked){for(int d=1;d<=4;d++)for(auto const&H:low[d]){if(unmarked&&find(H.pts.begin(),H.pts.end(),1)!=H.pts.end())continue;State st{all};bool ok=true;for(int h:H.pts)if(h&&!add(st,h)){ok=false;break;}if(!ok)continue;if(d==4){Projection z{};array<int,8>sh{};emitJ(H,z,sh,st);continue;}
 for(int u=1;u<8;u++){validmask[u]=0;unions[u]=zeroMask();for(int c=0;c<(int)H.reps.size();c++){State q{all};bool yes=true;for(int h:H.pts){int z=h^H.reps[c]^(u<<5);cosN++;if(!add(q,z)){yes=false;break;}}if(yes){State t=st;yes=combine(t,q);if(yes){q.mask=t.mask;validmask[u]|=1u<<c;unions[u]=either(unions[u],q.mask);cosetstate[u][c]=q;}}}}
 for(auto const&V:high[4-d]){State t=st;bool yes=true;for(int u:V.pts)if(u&&!intersect(t.mask,unions[u])){yes=false;break;}if(!yes)continue;
  // Reorder the basis to use the most restrictive projected directions first.
  Projection U{};U.d=4-d;int have=1;for(int j=0;j<U.d;j++){int best=0,n=17;for(int u:V.pts)if(!(have>>u&1)){int c=__builtin_popcount(validmask[u]);if(c<n){n=c;best=u;}}assert(best);U.basis[j]=best;for(int i=0;i<(1<<j);i++){int v=U.pts[i]^best;U.pts[i+(1<<j)]=v;have|=1<<v;}}
  array<int,8>sh{};graph(0,H,U,sh,t);
 }
 }}
void setup(Key<5>b,int k,bool mark){Space rows;for(M m:b){M row=0;for(int j=0;j<13;j++)if(!orth(m,gbase[j]))row|=1<<j;rows.add(row);}assert(rows.d==5);vector<M>v;for(int f=0;f<13;f++)if(!rows.b[f]){M x=1<<f;for(int j=0;j<13;j++)if(rows.b[j]&&__builtin_parity(rows.b[j]&x))x|=1<<j;v.push_back(x);}assert(v.size()==8);auto ss=span(v);if(mark){int z0=0;for(int i=1;i<256;i++)if(!gev[ss[i]]){assert(!z0);z0=ss[i];}assert(z0);Space z;z.add(z0);vector<M>base{M(z0)};for(M x:v)if(z.add(x))base.push_back(x);ss=span(base);}
 if(!mark){ // greedy high-weight subspace; change of basis only
  vector<M> coord(8);for(int i=0;i<8;i++)coord[i]=1<<i;
  int score[256];for(int i=0;i<256;i++)score[i]=gwt[ss[i]];
  for(int d=0;d<5;d++){
   int best=0;for(int i=1;i<(1<<(8-d));i++)if(!best||score[i]>score[best])best=i;
   int pivot=__builtin_ctz(unsigned(best));M nv=0;for(int i=0;i<8-d;i++)if(best>>i&1)nv^=coord[d+i];
   vector<M> nc;for(int i=0;i<d;i++)nc.push_back(coord[i]);nc.push_back(nv);for(int i=0;i<8-d;i++)if(i!=pivot)nc.push_back(coord[d+i]);
   int ns[256];for(int i=0;i<(1<<(7-d));i++){int x=(i&((1<<pivot)-1))|((i>>pivot)<<(pivot+1));ns[i]=score[x]+score[x^best];}copy(ns,ns+(1<<(7-d)),score);coord=nc;
  }
  auto w=span(coord);auto old=ss;for(int i=0;i<256;i++)ss[i]=old[w[i]];
 }
 int total=0;for(int i=0;i<256;i++){int g=ss[i];assert(!g1[g]);pm[i]=gpm[g];wt[i]=gwt[g];permitted[i]=gm[g];evals[i]=gev[g];total+=wt[i];}assert(total==245+8*k);}
bool pack7(array<int,7>const&p,int d,Points used){packN++;if(d==7){leafN++;return true;}for(int j:by[p[d]])if(used.disjoint(cand[j])&&pack7(p,d+1,used|cand[j]))return true;return false;}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);assert(argc>=4&&argc<=9);A=atoi(argv[1]);C=atoi(argv[2]);argc-=2;argv+=2;init();prep();prepSplit();int shard=argc>2?atoi(argv[2]):0,nsh=argc>3?atoi(argv[3]):1,limit=argc>4?atoi(argv[4]):INT_MAX;bool unmarked=argc>5&&atoi(argv[5]);int wanted=argc>6?atoi(argv[6]):-1;assert(nsh>=1&&shard>=0&&shard<nsh);ifstream in(argv[1]);assert(in);int id=0,k,nrun=0;Key<5>b;array<long long,3>counts{};long long tcan=0,tcos=0,tmerge=0,tlocal=0,tpack=0,tgood=0,tleaf=0;while(in>>k>>b[0]>>b[1]>>b[2]>>b[3]>>b[4]){int cur=id++;if(cur%nsh!=shard||(wanted>=0&&k!=wanted))continue;if(nrun>=limit)break;setup(b,k,unmarked);cand.clear();for(int p:active)by[p].clear();active.clear();localN=cosN=mergeN=goodN=packN=leafN=0;genSplit(unmarked);if(unmarked)for(auto const&c:cand)assert(!(c.v[0]&2));
 for(auto t:tops){bool ok=true;for(int p:t)if(by[p].empty()){ok=false;break;}if(!ok)continue;goodN++;sort(t.begin(),t.end(),[](int a,int b){return by[a].size()<by[b].size();});if(pack7(t,0,{}))break;}
 int nc=cand.size();cout<<cur<<" "<<k<<" "<<nc<<" "<<goodN<<" "<<packN<<" "<<leafN<<" "<<localN<<" "<<cosN<<" "<<mergeN<<"\n";if(leafN){cerr<<"SURVIVOR "<<cur;for(M m:b)cerr<<" "<<m;cerr<<"\n";}counts[k]++;tcan+=nc;tcos+=cosN;tmerge+=mergeN;tlocal+=localN;tpack+=packN;tgood+=goodN;tleaf+=leafN;nrun++;if(nrun%10000==0)cerr<<"progress "<<nrun<<" candidates "<<tcan<<" graph nodes "<<tlocal<<" coset adds "<<tcos<<" merges "<<tmerge<<" good "<<tgood<<" pack "<<tpack<<" leaves "<<tleaf<<"\n";
 }cerr<<"FINAL "<<nrun<<" ("<<counts[0]<<","<<counts[1]<<","<<counts[2]<<") candidates "<<tcan<<" graph nodes "<<tlocal<<" coset adds "<<tcos<<" merges "<<tmerge<<" good "<<tgood<<" pack "<<tpack<<" leaves "<<tleaf<<"\n";}
