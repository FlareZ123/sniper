#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;
#ifndef MASK_WIDTH
#define MASK_WIDTH 1024
#endif
constexpr int WIDTH=MASK_WIDTH, W=WIDTH/512;
struct alignas(64) Mask {
 __m512i v[W];
 Mask(){for(auto &z:v)z=_mm512_setzero_si512();} Mask(int a):Mask(){v[0]=_mm512_set_epi64(0,0,0,0,0,0,0,a);}
 explicit operator bool() const{__m512i z=v[0];for(int i=1;i<W;i++)z=_mm512_or_si512(z,v[i]);return _mm512_test_epi64_mask(z,z)!=0;}
 Mask operator&(const Mask&b)const{Mask z;for(int i=0;i<W;i++)z.v[i]=_mm512_and_si512(v[i],b.v[i]);return z;} Mask operator~()const{Mask z;for(int i=0;i<W;i++)z.v[i]=_mm512_xor_si512(v[i],_mm512_set1_epi64(-1));return z;}
 Mask&operator&=(const Mask&b){for(int i=0;i<W;i++)v[i]=_mm512_and_si512(v[i],b.v[i]);return *this;}
 Mask operator<<(int j)const{Mask z;alignas(64) uint64_t a[8]{};a[(j%512)/64]=1ull<<(j%64);z.v[j/512]=_mm512_load_si512(a);return z;}
 static Mask full(int count){Mask z;for(int i=0;i<W;i++){alignas(64) uint64_t a[8]{};for(int j=0;j<512;j++)if(i*512+j>=1&&i*512+j<=count)a[j/64]|=1ull<<(j%64);z.v[i]=_mm512_load_si512(a);}return z;}
 int first()const{for(int i=0;i<W;i++){alignas(64) uint64_t a[8];_mm512_store_si512(a,v[i]);for(int j=0;j<8;j++)if(a[j])return 512*i+64*j+__builtin_ctzll(a[j]);}return -1;}
}; using I=uint16_t;
constexpr int M=13,Q=8192,N=8191,R=1367;
int p=8219; vector<int> lg,ex,rep,gen; vector<I> rat; vector<Mask> allow;
uint64_t c2=0,c3=0,c4=0,c5=0,probes=0; int which=-1; vector<int> solution;
int deg(int x){return x?31-__builtin_clz(x):-1;}
int rem(int a,int b){while(a&&deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
int gcd(int a,int b){while(b){int c=rem(a,b);a=b;b=c;}return a;}
int mm(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&Q)a^=p;}return c;}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}int inv(int a){return ex[N-lg[a]];}
int orbit(int a){return min({a,a^1,inv(a),inv(a^1),mul(a,inv(a^1)),mul(a^1,inv(a))});}
void init(){int x=2;for(int j=1;j<=M/2;j++){x=mm(x,x);assert(gcd(x^2,p)==1);}lg.assign(Q,-1);ex.resize(2*N+1);x=1;for(int j=0;j<N;j++){assert(x&&lg[x]<0);lg[x]=j;ex[j]=ex[j+N]=x;x=mm(x,2);}assert(x==1);ex[2*N]=1;rep={0,1};vector<I>id(Q);for(int a=2;a<Q;a++)if(orbit(a)==a){id[a]=rep.size();rep.push_back(a);}assert(rep.size()==R);for(int a=2;a<Q;a++)id[a]=id[orbit(a)];vector<I>diff(2*N+1);for(int i=0;i<2*N+1;i++)diff[i]=id[ex[i]];rat.resize(size_t(Q)*Q);for(int b=1;b<Q;b++)for(int a=1;a<Q;a++)rat[size_t(b)*Q+a]=diff[lg[a]-lg[b]+N];allow.resize(R);for(int t=2;t<Q;t++){if(orbit(t)!=t)continue;int z=t;bool ok=true;for(int i=1;i<M;i++){z=mul(z,z);if(orbit(z)<t){ok=false;break;}}if(ok)gen.push_back(t);}assert(gen.size()==105);}
vector<int> span(const vector<int>&basis){vector<int>S{0};for(int b:basis){if(find(S.begin(),S.end(),b)!=S.end())return{};int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
struct Candidate{int u; vector<int>A;};
// For equal chain lengths, replacing u by a fractional-linear transform
// gives the same scalar class. For unequal lengths, u modulo P_(a-b)(t)
// gives identical A. The lowest integer in each additive coset is unique.
vector<Candidate> family(int t,int a,int b){assert(a>=b&&a+b==5);vector<int>P(8,1);for(int i=1;i<8;i++)P[i]=mul(P[i-1],t);vector<int>off=span(vector<int>(P.begin(),P.begin()+a-b+1));vector<Candidate>C;for(int u=1;u<Q;u++){if(a==b){if(u==1||orbit(u)!=u)continue;}else{bool min=true;for(int v:off)if((v^u)<u){min=false;break;}if(!min)continue;}vector<int>basis(P.begin(),P.begin()+a);for(int j=0;j<b;j++)basis.push_back(mul(u,P[j]));auto A=span(basis);if(A.empty())continue;assert(A.size()==32);C.push_back({u,move(A)});}return C;}
// Skip only a provably previously excluded subfamily: u=f/g, with
// deg(f)<=6-b and deg(g)<=6-a, puts g A in P5(t).
vector<uint8_t> known(int t,int a,int b){vector<int>P(8,1);for(int i=1;i<8;i++)P[i]=mul(P[i-1],t);auto F=span(vector<int>(P.begin(),P.begin()+7-b));auto G=span(vector<int>(P.begin(),P.begin()+7-a));vector<uint8_t>k(Q);for(int f:F)if(f)for(int g:G)if(g)k[mul(f,inv(g))]=1;return k;}
void masks(const vector<Candidate>&C,int start,int end){int count=end-start;assert(count>0&&count<=WIDTH-1);Mask full=Mask::full(count);fill(allow.begin(),allow.end(),full);allow[0]=allow[1]=0;for(int z=0;z<count;z++){const auto&A=C[start+z].A;Mask clear=~(Mask(1)<<(z+1));for(int i=1;i<32;i++)for(int j=1;j<i;j++)allow[rat[size_t(A[i])*Q+A[j]]]&=clear;}}
struct Cand{int x;Mask h;};
// V contains every element of the current span. C contains every canonical
// nonzero coset representative that extends V, with the compatible A mask.
// A normalized partner has its least slope orbit represented by span(1,b).
bool dfs(const vector<int>&V,const vector<Cand>&C,int d,int threshold){assert(!C.empty());if(d==2)c2++;else if(d==3)c3++;else if(d==4)c4++;else if(d==5){which=C[0].h.first();solution=V;for(int v:V)solution.push_back(v^C[0].x);c5++;return true;}static int lookup[6][Q]{};for(int i=0;i<(int)C.size();i++)lookup[d][C[i].x]=i+1;for(const auto&a:C){int x=a.x,px=deg(x);vector<Cand>D;D.reserve(C.size()/4);const I*rows[32];for(int i=0;i<(int)V.size();i++)rows[i]=&rat[size_t(x^V[i])*Q];for(auto it=lower_bound(C.begin(),C.end(),1<<(px+1),[](const Cand&c,int v){return c.x<v;});it!=C.end();++it){const auto&b=*it;int y=b.x;if((y>>px)&1)continue;int k=lookup[d][y^x];if(!k)continue;Mask h=a.h&b.h&C[k-1].h;if(!h)continue;probes++;for(int i=0;i<(int)V.size()&&h;i++)for(int z:V){int j=rows[i][y^z];if(j<threshold){h=0;break;}h&=allow[j];if(!h)break;}if(h)D.push_back({y,h});}if(D.empty())continue;vector<int>W=V;for(int v:V)W.push_back(v^x);if(dfs(W,D,d+1,threshold))return true;}for(const auto&a:C)lookup[d][a.x]=0;return false;}
bool search(){for(int r=2;r<R;r++){Mask H=allow[r];if(!H)continue;int b=rep[r],pb=deg(b);vector<int>V{0,1,b,b^1};vector<Cand>C;C.reserve(Q/4);const I*rows[4]={nullptr,&rat[Q],&rat[size_t(b)*Q],&rat[size_t(b^1)*Q]};for(int x=2;x<Q;x+=2){if((x>>pb)&1)continue;Mask h=H;for(int i=1;i<4&&h;i++){int a=V[i];for(int z:V)if(z<(z^a)){int j=rows[i][x^z];if(j<r){h=0;break;}h&=allow[j];if(!h)break;}}if(h)C.push_back({x,h});}if(!C.empty()&&dfs(V,C,2,r))return true;}return false;}
int main(int argc,char**argv){init();int g0=argc>1?atoi(argv[1]):0,g1=argc>2?atoi(argv[2]):105,a=argc>3?atoi(argv[3]):3,b=5-a,skip=argc>4?atoi(argv[4]):1;assert((a==3||a==4)&&g0>=0&&g0<g1&&g1<=105);uint64_t cases=0,skipped=0,batches=0;for(int j=g0;j<g1;j++){auto st=chrono::steady_clock::now();int t=gen[j];auto C=family(t,a,b);int total=C.size();if(skip){auto k=known(t,a,b);C.erase(remove_if(C.begin(),C.end(),[&](const Candidate&c){return k[c.u];}),C.end());}skipped+=total-C.size();cases+=C.size();uint64_t a2=c2,a3=c3,ap=probes;for(int i=0;i<(int)C.size();i+=WIDTH-1){batches++;masks(C,i,min(i+WIDTH-1,(int)C.size()));if(search()){cout<<"FOUND family="<<a<<","<<b<<" index="<<j<<" t="<<t<<" u="<<C[i+which-1].u<<" B=";for(int v:solution)cout<<v<<",";cout<<endl;return 1;}}cout<<"NO family="<<a<<","<<b<<" index="<<j<<" t="<<t<<" total="<<total<<" skipped="<<total-C.size()<<" tested="<<C.size()<<" c2="<<c2-a2<<" c3="<<c3-a3<<" probes="<<probes-ap<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;}cout<<"DONE family="<<a<<","<<b<<" start="<<g0<<" end="<<g1<<" cases="<<cases<<" skipped="<<skipped<<" batches="<<batches<<" c2="<<c2<<" c3="<<c3<<" c4="<<c4<<" c5="<<c5<<" probes="<<probes<<endl;}
