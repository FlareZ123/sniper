/* Search degree-11 four-height-two representations on pointless genus-two
   hyperelliptic curves y^2=h(x) over an odd prime field.  All arithmetic exact.
   g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=7 genus2_full.cpp -o genus2_full
   ./genus2_full [curve index start] [end exclusive]
*/
#include "flattening_geometry.cpp"
#include <omp.h>
using namespace std;using W=uint64_t;using U=uint64_t;
constexpr int Q=PRIME;static_assert(Q>=3&&Q<=7&&Q%2==1);
constexpr U qp(int i){U v=1;while(i--)v*=Q;return v;}
constexpr W ONES=0x1111111111111111ull,HIGH=0x8888888888888888ull;
W scTab[Q][65536];W packTab[qp(4)];U codeTab[65536];int iv[Q];
inline W add(W a,W b){W x=a+b;W z=(x+(8-Q)*ONES)&HIGH;return x-((z>>3)*Q);}
inline W sc(W a,int c){return scTab[c][a&65535]|(scTab[c][a>>16&65535]<<16)|(scTab[c][a>>32&65535]<<32)|(scTab[c][a>>48]<<48);}
inline W sub(W a,W b){return add(a,sc(b,Q-1));}
inline int at(W a,int i){return (a>>(4*i))&15;}
inline int deg(W a){return a?(63-__builtin_clzll(a))/4:-1;}
inline W mon(int i){assert(0<=i&&i<16);return 1ull<<(4*i);}
W pack(U a){W z=0;for(int i=0;a;i++,a/=qp(4)){assert(i<4);z|=packTab[a%qp(4)]<<(16*i);}return z;}
U code(W a){return codeTab[a&65535]+qp(4)*codeTab[a>>16&65535]+qp(8)*codeTab[a>>32&65535]+qp(12)*codeTab[a>>48];}
void setup(){for(int i=1;i<Q;i++)for(int j=1;j<Q;j++)if(i*j%Q==1)iv[i]=j;for(U i=0;i<qp(4);i++){U j=i;W z=0;for(int k=0;k<4;k++){z|=W(j%Q)<<(4*k);j/=Q;}packTab[i]=z;codeTab[z]=i;for(int s=0;s<Q;s++){W w=0;for(int k=0;k<4;k++)w|=W(at(z,k)*s%Q)<<(4*k);scTab[s][z]=w;}}}
W mul(W a,W b){assert(!a||!b||deg(a)+deg(b)<16);W z=0;while(b){int k=deg(b),c=at(b,k);z=add(z,sc(a,c)<<(4*k));b^=W(c)<<(4*k);}return z;}
pair<W,W> divp(W a,W b){int d=deg(b),c=iv[at(b,d)];assert(b);W q=0;while(a&&deg(a)>=d){int k=deg(a)-d,s=at(a,deg(a))*c%Q;q|=W(s)<<(4*k);a=sub(a,sc(b,s)<<(4*k));}return {q,a};}
W remp(W a,W b){return divp(a,b).second;}
W gcdp(W a,W b){while(b){W t=remp(a,b);a=b;b=t;}return a?sc(a,iv[at(a,deg(a))]):0;}
W powm(W a,U n,W f){W z=1;while(n){if(n&1)z=remp(mul(z,a),f);a=remp(mul(a,a),f);n>>=1;}return z;}
W powp(W a,int n){W z=1;while(n--)z=mul(z,a);return z;}
int eval(W a,int x){int z=0;for(int i=deg(a);i>=0;i--)z=(z*x+at(a,i))%Q;return z;}
vector<W> irrs(int d){vector<W> v;for(U c=0;c<qp(d);c++){W u=mon(d)|pack(c);if(gcdp(u,sub(powm(mon(1),qp(d==4?2:1),u),mon(1)))==1)v.push_back(u);}return v;}
vector<int> nonsq;bool nonsquare(int x){return find(nonsq.begin(),nonsq.end(),x)!=nonsq.end();}
vector<array<int,4>> group;
W transform(W h,array<int,4> g){W a=W(g[0])<<4|g[1],b=W(g[2])<<4|g[3],z=0;for(int i=0;i<=6;i++)if(at(h,i))z=add(z,sc(mul(powp(a,i),powp(b,6-i)),at(h,i)));assert(deg(z)==6&&nonsquare(at(z,6)));return sc(z,nonsq[0]*iv[at(z,6)]%Q);}
vector<W> curves(){for(int i=1;i<Q;i++)if(FG::F.root[1][0][Q-i]==0)nonsq.push_back(i);assert(nonsq.size()==(Q-1)/2);vector<W> lag(Q);for(int i=0;i<Q;i++){W p=1;for(int j=0;j<Q;j++)if(j!=i)p=mul(p,16|(Q-j)%Q);lag[i]=sc(p,iv[eval(p,i)]);}for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=0;c<Q;c++)for(int d=0;d<Q;d++){array<int,4> g={a,b,c,d};if((a*d-b*c)%Q&&*find_if(g.begin(),g.end(),[](int x){return x;})==1)group.push_back(g);}assert(group.size()==Q*(Q*Q-1));
 set<W> all,seen;auto accept=[&](W h){if(deg(h)!=6||!nonsquare(at(h,6)))return;for(int a=0;a<Q;a++)if(!nonsquare(eval(h,a)))return;W der=0;for(int i=1;i<=6;i++)der|=W(i*at(h,i)%Q)<<(4*(i-1));if(gcdp(h,der)!=1)return;all.insert(sc(h,nonsq[0]*iv[at(h,6)]%Q));};
 if(Q==7){int n=1;for(int i=0;i<Q;i++)n*=nonsq.size();for(int k=0;k<n;k++){int c=k;W h=0;for(int i=0;i<Q;i++){h=add(h,sc(lag[i],nonsq[c%nonsq.size()]));c/=nonsq.size();}accept(h);}}
 else for(U c=0;c<qp(6);c++)accept(sc(mon(6),nonsq[0])|pack(c));
 vector<W> out;for(W h:all)if(!seen.count(h)){set<W> o;for(auto g:group)o.insert(transform(h,g));for(W x:o){assert(all.count(x));assert(seen.insert(x).second);}out.push_back(h);cerr<<"CURVE "<<out.size()-1<<" h="<<code(h)<<" orbit="<<o.size()<<"\n";}assert(seen==all);cerr<<"CURVES normalized="<<all.size()<<" orbits="<<out.size()<<"\n";return out;}
struct P{W a=0,b=0;bool nz()const{return a||b;}int degp()const{return b?16+deg(b):deg(a);}int atp(int k)const{return k>=16?at(b,k-16):at(a,k);}P operator+(P v)const{return {add(a,v.a),add(b,v.b)};}P operator-(P v)const{return {sub(a,v.a),sub(b,v.b)};}P scale(int s)const{return {sc(a,s),sc(b,s)};}};
P mulp(P a,P b,W h){return {add(mul(a.a,b.a),mul(mul(a.b,b.b),h)),add(mul(a.a,b.b),mul(a.b,b.a))};}
using Pair=array<P,2>;
struct Fn{W u,v;Pair pencil()const{return {P{u,0},P{v,1}};};bool operator<(const Fn&b)const{return tie(u,v)<tie(b.u,b.v);}bool operator==(const Fn&b)const{return u==b.u&&v==b.v;}};
vector<Fn> funcs(W h,const vector<W>&us){set<Fn> all,seen;int d=deg(us[0]);for(W u:us){W z=remp(h,u);if(z&&powm(z,(qp(d)-1)/2,u)!=1)continue;W v=0;if(z){if(qp(d)%4==3)v=powm(z,(qp(d)+1)/4,u);else for(U k=1;k<qp(d);k++){W w=pack(k);if(remp(mul(w,w),u)==z){v=w;break;}}assert(v&&remp(mul(v,v),u)==z);}all.insert({u,v});if(v)all.insert({u,sc(v,Q-1)});}
 vector<Fn> out;for(Fn f:all)if(!seen.count(f)){set<Fn> o{f};for(int a=0;a<Q;a++){W w=sub(f.v,sc(f.u,a));auto [t,r]=divp(sub(h,mul(w,w)),f.u);assert(!r&&t);if(deg(t)!=d)continue;t=sc(t,iv[at(t,d)]);Fn g{t,remp(sc(w,Q-1),t)};if(all.count(g))o.insert(g);}for(Fn g:o)assert(seen.insert(g).second);out.push_back(f);}assert(seen==all);cerr<<"PENCILS d="<<d<<" literal="<<all.size()<<" classes="<<out.size()<<"\n";return out;}
struct Map{P p[32];W lift[32]={};vector<W> ker;int rank=0;void insert(P v,W t){while(v.nz()){int k=v.degp(),a=v.atp(k);if(!p[k].nz()){p[k]=v.scale(iv[a]);lift[k]=sc(t,iv[a]);rank++;return;}v=v-p[k].scale(a);t=sub(t,sc(lift[k],a));}assert(t);ker.push_back(t);}};
vector<W> span(const vector<W>&K){vector<W> S{0};for(W x:K){int n=S.size();S.resize(n*Q);for(int a=1;a<Q;a++){W t=sc(x,a);for(int j=0;j<n;j++)S[a*n+j]=add(S[j],t);}}return S;}
bool anis3(W t){int a=FG::F.det(at(t,0),at(t,1),at(t,2),at(t,3)),d=FG::F.det(at(t,4),at(t,5),at(t,6),at(t,7));if(!a||!d)return false;int b=(at(t,0)*at(t,7)+at(t,4)*at(t,3)+2*Q*Q-at(t,1)*at(t,6)-at(t,5)*at(t,2))%Q;return FG::F.root[d][b][a]==0;}
bool good3(const Map&m){for(W t:span(m.ker))if(t&&!anis3(t))return false;return true;}
inline bool real(W t){FG::Mat T{};for(int j=0;j<4;j++)for(int i=0;i<4;i++)T[i][j]=at(t,4*j+i);return FG::real(T);}
bool addgood(vector<W>&S,W x){int n=S.size();for(W z:S)if(real(add(z,x)))return false;S.resize(Q*n);for(int a=1;a<Q;a++){W t=sc(x,a);for(int j=0;j<n;j++)S[a*n+j]=add(S[j],t);}return true;}
struct Pencil4{Pair p;W u,v;int id;};
vector<Pencil4> all4(W h,const vector<W>&u2){vector<Pencil4> out;int classes=0;auto addClass=[&](array<P,3>B,W u,W v){classes++;int id=0;for(int j=1;j<3;j++)for(int i=0;i<j;i++)for(U a=0;a<qp(i);a++)for(U b=0;b<qp(j-1);b++){P x=B[i],y=B[j];U t=a;for(int k=0;k<i;k++){x=x+B[k].scale(t%Q);t/=Q;}t=b;for(int k=0;k<j;k++)if(k!=i){y=y+B[k].scale(t%Q);t/=Q;}out.push_back({{x,y},u,v,id++});}assert(id==Q*Q+Q+1);};
 addClass({P{1,0},P{16,0},P{256,0}},0,0);
 for(W u:u2){W z=remp(h,u);if(z&&powm(z,(qp(2)-1)/2,u)!=1)continue;W v=0;if(z){for(U k=1;k<qp(2);k++){W w=pack(k);if(remp(mul(w,w),u)==z){v=w;break;}}assert(v);}addClass({P{u,0},P{u<<4,0},P{sc(v,Q-1),1}},u,v);if(v)addClass({P{u,0},P{u<<4,0},P{v,1}},u,sc(v,Q-1));}
 cerr<<"PENCILS complete degree<=4 classes="<<classes<<" spaces="<<out.size()<<"\n";return out;}
int main(int argc,char**argv){setup();auto H=curves(),u3=irrs(3),u2=irrs(2);assert(u3.size()==(qp(3)-Q)/3&&u2.size()==(qp(2)-Q)/2);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):H.size();assert(0<=lo&&lo<=hi&&hi<=(int)H.size());for(int k=lo;k<hi;k++){W h=H[k];auto C=funcs(h,u3);auto D=all4(h,u2);atomic<U> triples(0),goodt(0),quad(0),win(0);double st=omp_get_wtime();
#pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)C.size();i++)for(int j=i+1;j<(int)C.size();j++){triples++;auto a=C[i].pencil(),b=C[j].pencil();array<P,8> col;Map M;for(int t=0;t<8;t++){col[t]=mulp(P{t&1?16ull:1ull,0},mulp(a[t>>1&1],b[t>>2&1],h),h);M.insert(col[t],mon(t));}assert(M.rank<=7);if(!good3(M))continue;goodt++;auto S=span(M.ker);for(Pencil4 f:D){quad++;auto c=f.p;Map m;vector<W> V{0};bool ok=true;for(int t=0;t<16;t++){size_t n=m.ker.size();m.insert(mulp(col[t&7],c[t>>3],h),mon(t));if(m.ker.size()>n&&!addgood(V,m.ker.back())){ok=false;break;}}if(!ok)continue;assert(m.rank<=11);win++;
#pragma omp critical
 {cout<<"WIN curve="<<k<<" h="<<code(h)<<" B="<<code(C[i].u)<<","<<code(C[i].v)<<" C="<<code(C[j].u)<<","<<code(C[j].v)<<" D="<<code(f.u)<<","<<code(f.v)<<","<<f.id<<" tripleRank="<<M.rank<<" rank="<<m.rank<<" kernel=";for(W z:m.ker)cout<<code(z)<<",";cout<<endl;}}}
 cerr<<"DONE curve="<<k<<" h="<<code(h)<<" triples="<<triples<<" goodt="<<goodt<<" quad="<<quad<<" win="<<win<<" seconds="<<omp_get_wtime()-st<<"\n";}}
