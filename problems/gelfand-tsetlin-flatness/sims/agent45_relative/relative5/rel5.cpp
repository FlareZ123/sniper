// Exact F5 relative JM rank; sixteen independent nibbles per machine word.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <random>
#include <string>
#include <vector>
#include <functional>
#include <numeric>
#include <immintrin.h>
#include <omp.h>
using namespace std; using W=uint64_t;
inline W add5(W a,W b){W s=a+b;W h=(s+0x3333333333333333ULL)&0x8888888888888888ULL;return s-((h>>3)*5);}
inline W mul5(W a,int k){switch(k){case 0:return 0;case 1:return a;case 2:return add5(a,a);case 3:return add5(add5(a,a),a);case 4:{W b=add5(a,a);return add5(b,b);}default:abort();}}
inline W sub5(W a,W b){return add5(a,mul5(b,4));}
inline int digit(W a,int i){return (a>>(4*i))&15;}
constexpr int L=16;
int fact[12];constexpr int B=7;
vector<int> maps[B+1][B][B],adj[B+1][B];
struct Tr{int k,i,j;};
Tr splitT(int n,int i,int j,int k){int z=n-1;if(i==j)return{k,0,0};if(k==i||k==j){int kp=k==i?j:i;if(i==z||j==z)return{kp,0,0};return{kp,i,j};}return{k,i==z?k:i,j==z?k:j};}
void prepare(){fact[0]=1;for(int n=1;n<=11;n++)fact[n]=fact[n-1]*n;maps[1][0][0]={0};for(int n=2;n<=B;n++){int m=fact[n-1];for(int i=0;i<n;i++)for(int j=0;j<n;j++){auto&a=maps[n][i][j];a.resize(fact[n]);for(int k=0;k<n;k++){auto[kp,u,v]=splitT(n,i,j,k);auto&b=maps[n-1][u][v];for(int r=0;r<m;r++)a[k*m+r]=kp*m+b[r];}}for(int i=0;i<n;i++){auto&a=adj[n][i];a.resize((n-1)*fact[n]);for(int r=0;r<fact[n];r++)for(int j=0,s=0;j<n;j++)if(i!=j)a[r*(n-1)+s++]=maps[n][i][j][r];}}}
inline void addcopy(const W* __restrict a,W* __restrict b,int n){for(int r=0;r<n;r++)b[r]=add5(b[r],a[r]);}
void addT(int n,int i,int j,const W* __restrict a,W* __restrict b,bool minus=false){if(i==j){if(minus)for(int r=0;r<fact[n];r++)b[r]=sub5(b[r],a[r]);else addcopy(a,b,fact[n]);return;}if(n<=B){auto*p=maps[n][i][j].data();if(minus)for(int r=0;r<fact[n];r++)b[r]=sub5(b[r],a[p[r]]);else for(int r=0;r<fact[n];r++)b[r]=add5(b[r],a[p[r]]);return;}int m=fact[n-1];for(int k=0;k<n;k++){auto[kp,u,v]=splitT(n,i,j,k);addT(n-1,u,v,a+size_t(kp)*m,b+size_t(k)*m,minus);}}
void K(int n,int i,const W* __restrict a,W* __restrict b);
void Kblock(int n,int i,int k,const W* __restrict a,W* __restrict b){int m=fact[n-1],z=n-1;b+=size_t(k)*m;if(k==i){fill(b,b+m,0);for(int j=0;j<n;j++)if(j!=i){if(i==z||j==z)addcopy(a+size_t(j)*m,b,m);else addT(n-1,i,j,a+size_t(j)*m,b);}}else{K(n-1,i==z?k:i,a+size_t(k)*m,b);if(i==z||k==z)addcopy(a+size_t(i)*m,b,m);else addT(n-1,i,k,a+size_t(i)*m,b);}}
void K(int n,int i,const W* __restrict a,W* __restrict b){if(n==1){b[0]=0;return;}if(n<=B){const int*p=adj[n][i].data();if(n==7){for(int r=0;r<fact[n];r++,p+=6)b[r]=add5(add5(add5(a[p[0]],a[p[1]]),add5(a[p[2]],a[p[3]])),add5(a[p[4]],a[p[5]]));}else{for(int r=0;r<fact[n];r++){W s=0;for(int j=0;j<n-1;j++)s=add5(s,a[*p++]);b[r]=s;}}return;}for(int k=0;k<n;k++)Kblock(n,i,k,a,b);}
// Right multiplication by J_j inside S_n. j=n or n-1 (1-based).
void mult(int n,int j,const W*a,W*b){assert(j==n||j==n-1);if(j==n&&n<=B){K(n,n-1,a,b);return;}int m=fact[n-1];
    #pragma omp parallel for schedule(static) if(n>=8)
    for(int k=0;k<n;k++){Kblock(n,j-1,k,a,b);if(j==n-1){auto[kp,u,v]=splitT(n,n-2,n-1,k);addT(n-1,u,v,a+size_t(kp)*m,b+size_t(k)*m,true);}}
}
vector<int> decode(int n,int p){if(n==1)return{0};int k=p/fact[n-1];auto h=decode(n-1,p%fact[n-1]);h.push_back(n-1);swap(h[k],h[n-1]);return h;}
int encode(vector<int> w){int r=0;for(int n=w.size();n>1;n--){int k=find(w.begin(),w.begin()+n,n-1)-w.begin();assert(k<n);r+=k*fact[n-1];swap(w[k],w[n-1]);}return r;}
void selftest(){mt19937_64 g(0x69746c6c);for(int a=0;a<5;a++)for(int b=0;b<5;b++){W x=0x1111111111111111ULL*a,y=0x1111111111111111ULL*b;assert(add5(x,y)==0x1111111111111111ULL*((a+b)%5));assert(mul5(x,b)==0x1111111111111111ULL*(a*b%5));}for(int n=2;n<=7;n++){vector<W>a(fact[n]),b(fact[n]);for(W& x:a)for(int k=0;k<L;k++)x|=(g()%5)<<(4*k);for(int j=max(1,n-1);j<=n;j++){mult(n,j,a.data(),b.data());for(int r=0;r<fact[n];r++){auto w=decode(n,r);assert(encode(w)==r);int e[L]{};for(int i=0;i<j-1;i++){swap(w[i],w[j-1]);W v=a[encode(w)];swap(w[i],w[j-1]);for(int k=0;k<L;k++)e[k]+=digit(v,k);}for(int k=0;k<L;k++)assert(digit(b[r],k)==e[k]%5);}}}cout<<"literal restricted right JM multiplication PASS"<<endl;}
int mod5(int x){x%=5;return x<0?x+5:x;}int inv5(int x){assert(x>0&&x<5);return x==2?3:x==3?2:x;}
struct Rank{vector<vector<W>> rows;int m,cnt=0;Rank(int m):rows(m),m(m){}bool insert(vector<W>&v){int h=(m+L-1)/L-1;while(h>=0){W x=v[h];if(!x){h--;continue;}int k=(63-__builtin_clzll(x))/4,p=L*h+k;assert(p<m);auto&u=rows[p];int a=digit(x,k);if(u.empty()){int inv=inv5(a);for(int j=0;j<=h;j++)v[j]=mul5(v[j],inv);u.assign(v.begin(),v.begin()+h+1);cnt++;return true;}for(int j=0;j<=h;j++)v[j]=sub5(v[j],mul5(u[j],a));}return false;}};
int binom(int n,int k){if(k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
// All ordinary contents are between -(j-1) and j-1. Their full product
// annihilates J_j integrally, hence also after specialization. Use its CRT.
struct CRT{int m[5]{},D;vector<int> coeff[5][8];CRT(int j){for(int c=1-j;c<j;c++)m[mod5(c)]++;D=2*j-1;vector<pair<int,int>> pairs;for(int r=0;r<5;r++)for(int a=0;a<m[r];a++)pairs.emplace_back(r,a);vector<vector<int>> A(D,vector<int>(2*D));for(int i=0;i<D;i++){auto[r,a]=pairs[i];for(int k=a;k<D;k++){int p=1;for(int t=a;t<k;t++)p=p*r%5;A[i][k]=binom(k,a)*p%5;}A[i][D+i]=1;}for(int i=0;i<D;i++){int j=i;while(j<D&&!A[j][i])j++;assert(j<D);swap(A[i],A[j]);int inv=inv5(A[i][i]);for(int&x:A[i])x=x*inv%5;for(int j=0;j<D;j++)if(j!=i){int q=A[j][i];for(int k=0;k<2*D;k++)A[j][k]=mod5(A[j][k]-q*A[i][k]);}}for(int i=0;i<D;i++){auto[r,a]=pairs[i];coeff[r][a].resize(D);for(int k=0;k<D;k++)coeff[r][a][k]=A[k][D+i];while(coeff[r][a].size()>1&&!coeff[r][a].back())coeff[r][a].pop_back();}}};
struct Entry{int parent,r,a,s;};
struct Plan{int nparent,nout,ns;vector<string> word;vector<int> count;vector<Entry> v;vector<int> begin;Plan(string dir,int n){ifstream f(dir+"/plan"+to_string(n)+".dat");f>>nparent>>nout>>ns;assert(f);word.resize(ns);count.resize(ns);for(int i=0;i<ns;i++)f>>word[i]>>count[i];v.resize(nout);for(auto&e:v)f>>e.parent>>e.r>>e.a>>e.s;assert(f);begin.resize((nparent+L-1)/L+1);int k=0;for(int g=0;g<(int)begin.size();g++){begin[g]=k;while(k<nout&&v[k].parent/L==g)k++;}assert(k==nout);}};
using Callback=function<void(int,const W*)>;
struct Pack{int N,used=0,groups=0,total=0;vector<W>buf;Callback flushfn;Pack(int n,Callback f):N(n),buf(n),flushfn(move(f)){}void flush(){flushfn(groups++,buf.data());used=0;fill(buf.begin(),buf.end(),0);}void put(const W*a,W mask){int n=__builtin_popcountll(mask);if(!n)return;W mask4=0;for(int i=0;i<L;i++)if(mask>>i&1)mask4|=15ULL<<(4*i);total+=n;int first=min(n,L-used);W lo=first==L?~W(0):(W(1)<<(4*first))-1;
    #pragma omp parallel for if(N>=100000) schedule(static)
    for(int i=0;i<N;i++)buf[i]|=(_pext_u64(a[i],mask4)&lo)<<(4*used);used+=first;if(used==L)flush();if(first<n){assert(used==0&&first<L);
    #pragma omp parallel for if(N>=100000) schedule(static)
    for(int i=0;i<N;i++)buf[i]=_pext_u64(a[i],mask4)>>(4*first);used=n-first;}}
    void finish(){if(used)flush();}};
struct Stage{int n,j,N;const Plan&p;CRT crt;vector<vector<W>>pw;vector<W>buf;Stage(int n,int j,const Plan&p):n(n),j(j),N(fact[n]),p(p),crt(j),pw(crt.D,vector<W>(N)),buf(N){}
    template<class C>void eval(int g,const W*a,C cb){int start=p.begin[g],end=p.begin[g+1];if(start==end)return;copy(a,a+N,pw[0].begin());int d=0;for(int k=start;k<end;k++){auto&e=p.v[k];assert(e.a<crt.m[e.r]);d=max(d,int(crt.coeff[e.r][e.a].size())-1);}for(int k=1;k<=d;k++)mult(n,j,pw[k-1].data(),pw[k].data());for(int k=start;k<end;){int r=p.v[k].r,a=p.v[k].a,t=k;W mask=0;while(t<end&&p.v[t].r==r&&p.v[t].a==a){W bit=W(1)<<(p.v[t].parent%L);assert(!(mask&bit));mask|=bit;t++;}auto&c=crt.coeff[r][a];vector<pair<const W*,int>>terms;for(int h=0;h<(int)c.size();h++)if(c[h])terms.emplace_back(pw[h].data(),c[h]);assert(!terms.empty());
    #pragma omp parallel for if(N>=100000) schedule(static)
    for(int i=0;i<N;i++){W x=0;for(auto[v,c]:terms)x=add5(x,mul5(v[i],c));buf[i]=x;}cb(k,t,mask,buf.data());k=t;}}
};
string path(string dir,int n){return dir+"/basis"+to_string(n)+".bin";}
void leftbasis(string dir,int n){Plan p(dir,n);int N=fact[n],m=fact[n-1];ifstream f(path(dir,n-1),ios::binary);assert(f);ofstream o(path(dir,n),ios::binary|ios::trunc);assert(o);Pack pack(N,[&](int,const W*a){o.write((const char*)a,size_t(N)*sizeof(W));assert(o);});Stage stage(n,n,p);vector<W>a(N),b(m);int G=(p.nparent+L-1)/L;double begin=omp_get_wtime();for(int g=0;g<G;g++){f.read((char*)b.data(),size_t(m)*sizeof(W));assert(f);copy(b.begin(),b.end(),a.begin()+size_t(n-1)*m);stage.eval(g,a.data(),[&](int,int,W mask,const W*v){pack.put(v,mask);});if(g%10==9||g+1==G)cout<<"LEFT "<<n<<" "<<g+1<<"/"<<G<<" vectors="<<pack.total<<" sec="<<omp_get_wtime()-begin<<endl;}pack.finish();assert(pack.total==p.nout);}
vector<int> probe_map(int n,const vector<int>&g){int N=fact[n];vector<int>ans(N);vector<int>inv(n);for(int i=0;i<n;i++)inv[g[i]]=i;
    #pragma omp parallel for if(N>=100000) schedule(static)
    for(int r=0;r<N;r++){int w[12],v[12],x=r;w[0]=0;for(int j=n;j>1;j--){v[j-1]=x/fact[j-1];x%=fact[j-1];}for(int j=2;j<=n;j++){w[j-1]=j-1;swap(w[v[j-1]],w[j-1]);}for(int i=0;i<n;i++)v[i]=w[inv[i]];int z=0;for(int j=n;j>1;j--){int k=0;while(v[k]!=j-1)k++;z+=k*fact[j-1];swap(v[k],v[j-1]);}ans[r]=z;}return ans;}
uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
void relative(string dir,int n,int seed,int terms,int P){int N=fact[n];Plan p(dir,n+1),q(dir,n+2);assert(p.nout==q.nparent);assert((P&(P-1))==0&&P%L==0);vector<int>buckets(N);for(int i=0;i<N;i++)buckets[i]=mix(uint64_t(i)+uint64_t(seed)*0x100000001b3ULL)&(P-1);mt19937_64 rng(seed);vector<vector<int>>probes;for(int h=0;h<terms;h++){vector<int>g(n);iota(g.begin(),g.end(),0);shuffle(g.begin(),g.end(),rng);probes.push_back(probe_map(n,g));}cout<<"PROBES ready seed="<<seed<<" terms="<<terms<<endl;
    string out=dir+"/proj"+to_string(seed)+".bin";ofstream o(out,ios::binary|ios::trunc);assert(o);int written=0;double begin=omp_get_wtime();Stage s1(n,n,p),s2(n,n-1,q);vector<W>a(N),b(N);int group2=0;
    Pack pack(N,[&](int g,const W*x){assert(g==group2++);s2.eval(g,x,[&](int k,int t,W mask,const W*v){assert(k==written);vector<W>h(P);for(int i=0;i<N;i++)h[buckets[i]]=add5(h[buckets[i]],v[i]);vector<W>line(P/L);for(int z=k;z<t;z++){int lane=q.v[z].parent%L;assert(mask>>lane&1);fill(line.begin(),line.end(),0);for(int i=0;i<P;i++)line[i/L]|=W(digit(h[i],lane))<<(4*(i%L));o.write((const char*)line.data(),size_t(P/L)*sizeof(W));assert(o);written++;}});});
    ifstream f(path(dir,n),ios::binary);assert(f);int G=(p.nparent+L-1)/L;for(int g=0;g<G;g++){f.read((char*)a.data(),size_t(N)*sizeof(W));assert(f);if(p.begin[g]==p.begin[g+1])continue;
    #pragma omp parallel for if(N>=100000) schedule(static)
    for(int i=0;i<N;i++){W x=0;for(auto&v:probes)x=add5(x,a[v[i]]);b[i]=x;}s1.eval(g,b.data(),[&](int,int,W mask,const W*v){pack.put(v,mask);});if(g%2==1||g+1==G){o.flush();cout<<"REL "<<n<<" seed="<<seed<<" "<<g+1<<"/"<<G<<" written="<<written<<"/"<<q.nout<<" sec="<<omp_get_wtime()-begin<<endl;}}pack.finish();assert(pack.total==p.nout&&written==q.nout);cout<<"PROJECTED "<<written<<" sec="<<omp_get_wtime()-begin<<endl;
}
void rankfiles(string dir,int n,int P,vector<int>seeds){Plan q(dir,n+2);int dim=P*seeds.size();vector<Rank>ranks;for(int i=0;i<q.ns;i++)ranks.emplace_back(dim);vector<ifstream>files;for(int z:seeds){files.emplace_back(dir+"/proj"+to_string(z)+".bin",ios::binary);assert(files.back());}vector<W>line(dim/L);for(auto&e:q.v){for(int i=0;i<(int)seeds.size();i++){files[i].read((char*)(line.data()+i*P/L),size_t(P/L)*sizeof(W));assert(files[i]);}ranks[e.s].insert(line);}int rank=0,bad=0;for(int i=0;i<q.ns;i++){rank+=ranks[i].cnt;if(ranks[i].cnt!=q.count[i]){bad++;cout<<"BAD "<<q.word[i]<<" "<<ranks[i].cnt<<"/"<<q.count[i]<<endl;}}cout<<"RANK n="<<n<<" probes="<<seeds.size()<<" rank="<<rank<<"/"<<q.nout<<" bad_sectors="<<bad<<"/"<<q.ns<<endl;}
int main(int argc,char**argv){assert(argc>=4);string cmd=argv[1],dir=argv[3];int n=atoi(argv[2]);prepare();if(cmd=="left"){selftest();int s=argc>=5?atoi(argv[4]):2;if(s==2){ofstream f(path(dir,1),ios::binary|ios::trunc);W x=1;f.write((char*)&x,sizeof(W));}for(int j=s;j<=n;j++)leftbasis(dir,j);}else if(cmd=="rel"){assert(argc==7);relative(dir,n,atoi(argv[4]),atoi(argv[5]),atoi(argv[6]));}else if(cmd=="rank"){assert(argc>=6);int P=atoi(argv[4]);vector<int>seeds;for(int i=5;i<argc;i++)seeds.push_back(atoi(argv[i]));rankfiles(dir,n,P,seeds);}else assert(false);}
