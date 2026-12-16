// Exact size-21 census for graphs with a vertex cover of size at most five.
// This uses column-block recursion and a direct polynomial subset sum.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <gmpxx.h>
using namespace std;
using u64=uint64_t;using i64=int64_t;using i128=__int128_t;
constexpr int N=22,D=24;
struct Poly{array<uint32_t,D> c{};bool operator==(const Poly&)const=default;};
struct Hash{size_t operator()(const Poly&p)const{u64 h=0x9e3779b185ebca87ULL;for(auto x:p.c)h=(h^x)*0x100000001b3ULL;return h;}};
Poly& operator+=(Poly&a,const Poly&b){for(int i=0;i<D;i++)a.c[i]+=b.c[i];return a;}
Poly tab[6][N+1];i64 binom[N+1][N+1],T[N+1][N+1][N+1];
void init(){for(int n=0;n<=N;n++){binom[n][0]=binom[n][n]=1;for(int k=1;k<n;k++)binom[n][k]=binom[n-1][k-1]+binom[n-1][k];}for(int j=0;j<=5;j++)for(int h=0;h+j<=N;h++)for(int k=0;k<=h;k++)tab[j][h].c[j+k]=binom[h][k];for(int d=0;d<=N;d++)for(int i=0;i<=d;i++)for(int j=0;j<=i;j++)for(int k=0;k<=d-i;k++)T[d][i][j+k]+=((i-j)%2?-1:1)*binom[i][j]*binom[d-i][k];}
int deg(const Poly&p){for(int d=N;d>=0;d--)if(p.c[d])return d;abort();}
// Exact cancellation of factors 1+x in the integer polynomial.
vector<i64> strip(const Poly&p){vector<i64> v(p.c.begin(),p.c.begin()+deg(p)+1);while(v.size()>1){vector<i64>w(v.size()-1);w[0]=v[0];for(int i=1;i<(int)w.size();i++)w[i]=v[i]-w[i-1];if(v.back()!=w.back())break;v=move(w);}return v;}
struct I{i64 l,h;};constexpr int RB=56;constexpr i128 S=i128(1)<<RB;
i128 fl(i128 a,i128 b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}i128 ce(i128 a,i128 b){return -fl(-a,b);}
i64 mina(I a){return a.l<=0&&a.h>=0?0:min(llabs(a.l),llabs(a.h));}i64 maxa(I a){return max(llabs(a.l),llabs(a.h));}
I prod(I a,I b){i128 x=i128(a.l)*b.l,y=i128(a.l)*b.h,z=i128(a.h)*b.l,w=i128(a.h)*b.h;return {i64(fl(min(min(x,y),min(z,w)),S)),i64(ce(max(max(x,y),max(z,w)),S))};}
I ratio(I b,I a){if(a.h<0){a={-a.h,-a.l};b={-b.h,-b.l};}assert(a.l>0);i128 l=fl(i128(b.l)*S,b.l>=0?a.h:a.l),h=ce(i128(b.h)*S,b.h<=0?a.h:a.l);assert(-S<=l&&l<=h&&h<=S);return {i64(l),i64(h)};}
void norm(array<I,N+1>&a,int h){i64 m=0;for(int i=0;i<=h;i++)m=max(m,maxa(a[i]));if(m==0)return;while(m>=(1LL<<46)){for(int i=0;i<=h;i++){a[i].l=i64(fl(a[i].l,2));a[i].h=i64(ce(a[i].h,2));}m=(m+1)/2;}int s=0;while(m<(1LL<<45)){m*=2;++s;}assert(m<(1LL<<46));i64 w=1LL<<s;for(int i=0;i<=h;i++){a[i].l*=w;a[i].h*=w;}}
u64 exact=0;
bool schur(const vector<i64>&v){int d=v.size()-1;array<i64,N+1>q{};for(int j=0;j<=d;j++){i128 z=0;for(int i=0;i<=d;i++)z+=i128(v[i])*T[d][i][j];assert(z>-(i128(1)<<62)&&z<(i128(1)<<62));q[j]=z;}array<I,N+1>a{},b{};int k=0;while(k<d&&q[k]==0)++k;for(int i=k;i<=d;i++)a[i-k]={q[i],q[i]};int h=d-k;norm(a,h);bool pass=true;while(h>0){if(!(mina(a[h])>maxa(a[0]))){pass=false;break;}I r=ratio(a[0],a[h]);for(int i=0;i<h;i++){I t=prod(r,a[h-i-1]);b[i]={a[i+1].l-t.h,a[i+1].h-t.l};assert(b[i].l<=b[i].h&&maxa(b[i])<(1LL<<48));}a=b;--h;norm(a,h);}if(pass&&mina(a[0])>0)return true;++exact;vector<mpz_class>z;for(int i=0;i<=d;i++)z.emplace_back((long)q[i]);while(z.size()>1){int h=z.size()-1;auto A=z.back(),B=z.front();if(abs(A)<=abs(B))return false;if(B==0){z.erase(z.begin());continue;}vector<mpz_class>r(h);mpz_class g=0;for(int i=0;i<h;i++){r[i]=A*z[i+1]-B*z[h-i-1];mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),r[i].get_mpz_t());}assert(g>0);for(auto&x:r)x/=g;z=move(r);}return z[0]!=0;}
// Independent exact Bareiss determinant: negative leading Hurwitz minor
// certifies a root of strictly positive real part, not just a boundary root.
mpz_class hurwitz(const Poly&p,int k){int d=deg(p);vector<vector<mpz_class>>a(k,vector<mpz_class>(k));for(int i=0;i<k;i++)for(int j=0;j<k;j++){int t=d-(2*j-i+1);if(t>=0&&t<=d)a[i][j]=p.c[t];}mpz_class prev=1;int sign=1;for(int i=0;i<k-1;i++){int j=i;while(j<k&&a[j][i]==0)++j;if(j==k)return 0;if(j!=i){swap(a[i],a[j]);sign=-sign;}mpz_class piv=a[i][i];for(int j=i+1;j<k;j++){for(int l=i+1;l<k;l++){mpz_class t=piv*a[j][l]-a[j][i]*a[i][l];assert(t%prev==0);a[j][l]=t/prev;}a[j][i]=0;}prev=piv;}return sign*a[k-1][k-1];}
int negativeMinor(const Poly&p){for(int k=1;k<=deg(p);k++)if(hurwitz(p,k)<0)return k;return 0;}
struct Interior{int mask;vector<int> ind;};vector<Interior> graph[11];int edge[5][5],pop[32],pairmask[32];bool connected[1024];
void initGraph(){int z=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)edge[i][j]=edge[j][i]=1<<z++;for(int s=0;s<32;s++){pop[s]=__builtin_popcount(s);for(int i=0;i<5;i++)if(s>>i&1)for(int j=i+1;j<5;j++)if(s>>j&1)pairmask[s]|=edge[i][j];}for(int h=0;h<1024;h++){Interior g{h,{}};for(int s=0;s<32;s++)if(!(h&pairmask[s]))g.ind.push_back(s);graph[__builtin_popcount(h)].push_back(move(g));int s=1;while(true){int t=s;for(int i=0;i<5;i++)if(s>>i&1)for(int j=0;j<5;j++)if((h&edge[i][j])!=0)t|=1<<j;if(t==s)break;s=t;}connected[h]=(s==31);}}
struct Block{int lo,hi;};
struct Census{int n,m,a,e;uint32_t full;array<uint32_t,5> cols{};u64 nodes=0,matrices=0,accepted=0,nonstable=0,uncertain=0,distinctNonstable=0,distinctUncertain=0;unordered_map<Poly,uint8_t,Hash> seen;
Census(int n_,int m_,int e_):n(n_),m(m_),a(n-5),e(e_),full((1u<<a)-1){seen.reserve(100000);}
// Exact row-prefix classes. Each new column chooses an initial segment in
// each class, preserving descending lexicographic row order.
void select(int c,int remaining,int degree,const vector<Block>&blocks,int b,int need,uint32_t mask,vector<Block>&next){if(b==(int)blocks.size()){if(need)return;if(c>0&&degree==__builtin_popcount(cols[c-1])&&mask!=cols[c-1]&&((mask>>__builtin_ctz(mask^cols[c-1]))&1))return;cols[c]=mask;colrec(c+1,remaining-degree,degree,next);return;}int lo=blocks[b].lo,hi=blocks[b].hi,l=hi-lo,tail=a-hi;for(int k=max(0,need-tail);k<=min(l,need);k++){int old=next.size();if(k)next.push_back({lo,lo+k});if(k<l)next.push_back({lo+k,hi});uint32_t v=mask|(((1u<<k)-1)<<lo);select(c,remaining,degree,blocks,b+1,need-k,v,next);next.resize(old);}}
void colrec(int c,int remaining,int maxdeg,const vector<Block>&blocks){++nodes;if(c==5){if(!remaining)leaf();return;}uint32_t used=0;for(int i=0;i<c;i++)used|=cols[i];int uncovered=a-__builtin_popcount(used);if(remaining<uncovered||remaining>(5-c)*maxdeg)return;int lo=(remaining+4-c)/(5-c),hi=min(maxdeg,remaining);for(int d=hi;d>=lo;d--){if(remaining-d>(5-c-1)*d)continue;vector<Block> next;next.reserve(32);select(c,remaining,d,blocks,0,d,0,next);}}
void leaf(){uint32_t used=0;int proj=0;for(int i=0;i<5;i++){used|=cols[i];for(int j=i+1;j<5;j++)if(cols[i]&cols[j])proj|=edge[i][j];}if(used!=full)return;++matrices;array<uint32_t,32> nei{};array<const Poly*,32> f{};for(int s=0;s<32;s++){if(s){int j=__builtin_ctz(s);nei[s]=nei[s^(1<<j)]|cols[j];}f[s]=&tab[pop[s]][a-__builtin_popcount(nei[s])];}for(auto&h:graph[e]){if(!connected[h.mask|proj])continue;++accepted;Poly p;for(int s:h.ind)p+=*f[s];assert(p.c[0]==1&&p.c[1]==(uint32_t)n&&p.c[2]==(uint32_t)(n*(n-1)/2-m));auto [it,newp]=seen.try_emplace(p,0);if(newp){if(!schur(strip(p))){int k=negativeMinor(p);if(k){it->second=1;++distinctNonstable;}else{it->second=2;++distinctUncertain;}cout<<"POLYFAIL n="<<n<<" m="<<m<<" e="<<e<<" minor="<<k<<" c=";for(int j=0;j<=deg(p);j++)cout<<p.c[j]<<",";if(k)cout<<" determinant="<<hurwitz(p,k);cout<<"\n";}}if(it->second){if(it->second==1)++nonstable;else ++uncertain;cout<<"WITNESS n="<<n<<" m="<<m<<" e="<<e<<" type="<<int(it->second)<<" h="<<h.mask<<" rows=";for(int i=0;i<a;i++){int s=0;for(int j=0;j<5;j++)s|=((cols[j]>>i)&1)<<j;cout<<s<<",";}cout<<"\n";}}}
void run(){colrec(0,m-e,a,{{0,a}});cout<<"RESULT n="<<n<<" m="<<m<<" e="<<e<<" nodes="<<nodes<<" matrices="<<matrices<<" accepted="<<accepted<<" distinct="<<seen.size()<<" exact="<<exact<<" nonstable="<<nonstable<<" distinctNonstable="<<distinctNonstable<<" uncertain="<<uncertain<<" distinctUncertain="<<distinctUncertain<<"\n"<<flush;}};
int main(int argc,char**argv){assert(argc==3||argc==4);int n=atoi(argv[1]),m=atoi(argv[2]);assert(5<=n&&n<=N&&n-1<=m&&m<=21);init();initGraph();for(int e=0;e<=10;e++){if(argc==4&&e!=atoi(argv[3]))continue;if(m-e<n-5||m-e>5*(n-5))continue;exact=0;Census c(n,m,e);c.run();}}
