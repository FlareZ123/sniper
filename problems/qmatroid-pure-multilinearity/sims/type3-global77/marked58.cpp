// Marked zero-weight branch, independent complement-graph search.
#define main census_main
#include "census77.cpp"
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
void setup(Key<5>b,int k){
 Space rows;for(M m:b){M row=0;for(int j=0;j<13;j++)if(!orth(m,gbase[j]))row|=1<<j;rows.add(row);}assert(rows.d==5);vector<M>v;for(int f=0;f<13;f++)if(!rows.b[f]){M x=1<<f;for(int j=0;j<13;j++)if(rows.b[j]&&__builtin_parity(rows.b[j]&x))x|=1<<j;v.push_back(x);}assert(v.size()==8);auto ss=span(v);int z0=0;for(int i=1;i<256;i++)if(!gev[ss[i]]){assert(!z0);z0=ss[i];}assert(z0);Space z;z.add(z0);vector<M>base{M(z0)};for(M x:v)if(z.add(x))base.push_back(x);assert(base.size()==8);auto s=span(base);int total=0;for(int i=0;i<256;i++){int g=s[i];assert(!g1[g]);pm[i]=gpm[g];wt[i]=gwt[g];permitted[i]=gm[g];evals[i]=gev[g];total+=wt[i];}assert(total==245+8*k&&wt[1]==5&&evals[1]==0);
}
struct State {Mask mask;U one=0,two=0,three=0;int weight=0;};
inline bool add(State&st,int z){U p=pm[z];st.weight+=wt[z];if(st.weight>15||(st.three&p)||!intersect(st.mask,permitted[z]))return false;U news=(st.one&p)&~st.two;while(news){int j=__builtin_ctzll(news);news&=news-1;if(!intersect(st.mask,allow3[j]))return false;}st.three|=st.two&p;st.two|=st.one&p;st.one|=p;return true;}
void genMark(int d,int prev,array<int,16>&s,State st){marknodes++;if(d==4){marks.push_back({s,st.mask});return;}for(int p=prev+1;p<=4+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(s[i]>>p&1){ok=false;break;}if(!ok)continue;for(int t=0;t<(1<<(7-p));t++){int v=(1<<p)|(t<<(p+1));State q=st;bool yes=true;for(int i=0;i<(1<<d);i++){int z=s[i]^v;s[i+(1<<d)]=z;if(!add(q,z)){yes=false;break;}}if(yes)genMark(d+1,p,s,q);}}}
void genGraph(int d,array<int,16>&s,const array<int,16>&m,const array<int,4>&com,State st){graphnodes++;if(d==4){Points c{};for(int i=1;i<16;i++){int z=s[i];c.v[z/64]|=1ULL<<(z%64);}int id=cand.size();cand.push_back(c);each(st.mask,[&](int p){if(by[p].empty())active.push_back(p);by[p].push_back(id);});return;}for(int u:m){int v=com[d]^u;State q=st;bool ok=true;for(int i=0;i<(1<<d);i++){int z=s[i]^v;s[i+(1<<d)]=z;if(!add(q,z)){ok=false;break;}}if(ok)genGraph(d+1,s,m,com,q);}}
bool pack(array<int,6>const&p,int d,Points used){packnodes++;if(d==6){leaf++;return true;}for(int j:by[p[d]])if(used.disjoint(cand[j])&&pack(p,d+1,used|cand[j]))return true;return false;}
struct Choice{int marked;array<int,6>p;};
vector<Choice> choices;
Mask pruneChoices(Mask m){Bits b(m);Mask q=zeroMask();int n=0;for(auto t:choices){bool ok=true;for(int p:t.p)if(!b.has(p)){ok=false;break;}if(ok){choices[n++]=t;for(int p:t.p)q=either(q,oneProfile[p]);}}choices.resize(n);return q;}
bool marked(Mark const&m){
 choices.clear();Mask allowed=zeroMask();each(m.mask,[&](int p){allowed=either(allowed,cooccur[p]);for(int i:bytop[p]){Choice t{};t.marked=p;int n=0;bool rm=false;for(int q:tops[i])if(q==p&&!rm)rm=true;else t.p[n++]=q;assert(rm&&n==6);choices.push_back(t);}});
 Space sp;for(int i=1;i<16;i*=2)sp.add(m.s[i]);assert(sp.d==4);array<int,4>com{};int n=0;for(int i=0;i<8;i++)if(sp.add(1<<i))com[n++]=1<<i;assert(n==4);
 // Each complement must supply one point in each nonzero quotient coset.
 auto c=span({M(com[0]),M(com[1]),M(com[2]),M(com[3])});for(int i=1;i<16;i++){Mask a=zeroMask();for(int u:m.s)a=either(a,permitted[c[i]^u]);if(!intersect(allowed,a)){markreject++;return false;}}
 allowed=pruneChoices(allowed);if(choices.empty()){markreject++;return false;}
 // Every complement restricts to a two-space above each of these six coordinate lines.
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){Mask a=zeroMask();for(int u:m.s)for(int v:m.s){State st{allowed};int x=com[i]^u,y=com[j]^v;linechecks++;if(add(st,x)&&add(st,y)&&add(st,x^y))a=either(a,st.mask);}allowed=pruneChoices(a);if(choices.empty()){markreject++;return false;}}
 cand.clear();for(int p:active)by[p].clear();active.clear();array<int,16>s{};genGraph(0,s,m.s,com,{allowed});
 for(auto t:choices){bool ok=true;for(int p:t.p)if(by[p].empty()){ok=false;break;}if(!ok)continue;goodsets++;sort(t.p.begin(),t.p.end(),[](int a,int b){return by[a].size()<by[b].size();});if(pack(t.p,0,{}))return true;}return false;
}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);init();prep();assert(argc>=2&&argc<=5);int shard=argc>2?atoi(argv[2]):0,nsh=argc>3?atoi(argv[3]):1;int limit=argc>4?atoi(argv[4]):INT_MAX;assert(nsh>=1&&shard>=0&&shard<nsh);ifstream in(argv[1]);assert(in);int k,id=0,nrun=0;Key<5>b;long long totmark=0,totmn=0,totgn=0,totpn=0,totgood=0,totleaf=0,totrej=0,totline=0,nmarked=0;array<long long,3>counts{};while(in>>k>>b[0]>>b[1]>>b[2]>>b[3]>>b[4]){int cur=id++;if(cur%nsh!=shard)continue;if(nrun>=limit)break;setup(b,k);marks.clear();marknodes=graphnodes=packnodes=goodsets=leaf=markreject=linechecks=0;array<int,16>s{};s[1]=1;State st{all};bool ok=add(st,1);assert(ok);genMark(1,0,s,st);for(auto const&m:marks)if(marked(m))break;totmark+=marks.size();nmarked+=!marks.empty();totmn+=marknodes;totgn+=graphnodes;totpn+=packnodes;totgood+=goodsets;totleaf+=leaf;totrej+=markreject;totline+=linechecks;counts[k]++;cout<<cur<<" "<<k<<" "<<marks.size()<<" "<<marknodes<<" "<<graphnodes<<" "<<goodsets<<" "<<packnodes<<" "<<leaf<<" "<<markreject<<" "<<linechecks<<"\n";if(leaf){cerr<<"SURVIVOR "<<cur;for(M m:b)cerr<<" "<<m;cerr<<"\n";}nrun++;if(nrun%10000==0)cerr<<"progress "<<nrun<<" cases ("<<counts[0]<<","<<counts[1]<<","<<counts[2]<<") marked "<<nmarked<<" marks "<<totmark<<" marknodes "<<totmn<<" graphnodes "<<totgn<<" pack "<<totpn<<" leaves "<<totleaf<<"\n";}cerr<<"FINAL "<<nrun<<" ("<<counts[0]<<","<<counts[1]<<","<<counts[2]<<") marked "<<nmarked<<" marks "<<totmark<<" marknodes "<<totmn<<" graphnodes "<<totgn<<" good "<<totgood<<" pack "<<totpn<<" leaves "<<totleaf<<" pre-reject "<<totrej<<" linechecks "<<totline<<"\n";}
