#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
#include <omp.h>
using namespace std;
constexpr int P=65521,N=16,T=5;
int pw[6]={1,7,49,343,2401,16807}, inv[P];
using V=array<uint16_t,N>;
struct Mat{array<uint16_t,N> c{};int n=0;bool operator==(const Mat& b)const{return n==b.n&&c==b.c;} bool operator<(const Mat&b)const{return n!=b.n?n<b.n:c<b.c;}};
struct H{size_t operator()(const Mat& a)const{uint64_t h=a.n;for(int i=0;i<a.n;++i)h=h*1000003+a.c[i];return h;}};
struct HV{size_t operator()(const V&a)const{uint64_t h=0;for(int x:a)h=h*1000003+x;return h;}};
vector<int> dirs[6]; vector<vector<uint16_t>> trans[5];
int zc(int r){return (pw[r]-1)/2;}
int coeff(int code,int r,int j){return (code/pw[r-1-j])%7-3;}
int normcol(int c,int r){return c<zc(r)?pw[r]-1-c:c;}
void prepare(){assert(P>4096);for(int d=2;d*d<=P;++d)assert(P%d);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-int(uint64_t(P/i)*inv[P%i]%P);
 for(int r=1;r<=5;++r){dirs[r].resize(pw[r]);for(int c=0;c<pw[r];++c){int g=0;for(int j=0;j<r;++j)g=gcd(g,coeff(c,r,j));if(g==0){dirs[r][c]=zc(r);continue;}int q=0;for(int j=0;j<r;++j)q=7*q+coeff(c,r,j)/g+3;dirs[r][c]=normcol(q,r);}}
 for(int r=1;r<5;++r){vector<int> p(r);iota(p.begin(),p.end(),0);do{for(int signs=0;signs<(1<<(r-1));++signs){vector<uint16_t> tab(pw[r]);for(int c=0;c<pw[r];++c){int q=0;for(int j=0;j<r;++j)q=7*q+3+coeff(c,r,p[j])*((j>0&&(signs>>(j-1)&1))?-1:1);tab[c]=normcol(q,r);}trans[r].push_back(move(tab));}}while(next_permutation(p.begin(),p.end()));}
}
int mod(int64_t x){x%=P;return x<0?x+P:x;}
int mul(int a,int b){return uint32_t(a)*uint32_t(b)%P;}
int minusm(int a,int b){return a>=b?a-b:a+P-b;}
int plusm(int a,int b){int q=a+b;return q>=P?q-P:q;}
void vsign(V &a,int d){for(int i=0;i<d;++i)if(a[i]){if(a[i]>P/2)for(int j=0;j<d;++j)if(a[j])a[j]=P-a[j];return;}}
bool quotient(const Mat&m,int r,vector<V>&q){int a[T][N]{};int piv[T];bool isPivot[N]{};int n=m.n,d=n-r;if(d<=0)return false;
 for(int i=0;i<r;++i)for(int j=0;j<n;++j)a[i][j]=mod(coeff(m.c[j],r,i));
 int rank=0;for(int j=0;j<n&&rank<r;++j){int k=rank;while(k<r&&!a[k][j])++k;if(k==r)continue;for(int l=0;l<n;++l)swap(a[k][l],a[rank][l]);int v=inv[a[rank][j]];for(int l=j;l<n;++l)a[rank][l]=mul(a[rank][l],v);for(int i=0;i<r;++i)if(i!=rank&&a[i][j]){int w=a[i][j];for(int l=j;l<n;++l)a[i][l]=minusm(a[i][l],mul(w,a[rank][l]));}piv[rank]=j;isPivot[j]=true;++rank;}
 if(rank!=r)return false;q.assign(n,V{});int f=0;for(int j=0;j<n;++j)if(!isPivot[j]){q[j][f]=1;for(int i=0;i<r;++i)q[piv[i]][f]=a[i][j]?P-a[i][j]:0;++f;}
 vector<V> v=q;for(auto& u:v){vsign(u,d);if(u==V{})return false;}sort(v.begin(),v.end());return adjacent_find(v.begin(),v.end())==v.end();}
int exactdef(const vector<V>&q,int d){int n=q.size();unordered_set<V,HV> s;s.reserve(n*(n+1)*2);for(int i=0;i<n;++i){V u=q[i];vsign(u,d);s.insert(u);u=q[i];for(int k=0;k<d;++k)u[k]=plusm(u[k],u[k]);vsign(u,d);s.insert(u);for(int j=0;j<i;++j)for(int sg:{1,-1}){u=q[i];for(int k=0;k<d;++k)u[k]=sg>0?plusm(u[k],q[j][k]):minusm(u[k],q[j][k]);vsign(u,d);s.insert(u);}}return n*(n+1)-s.size();}
struct Pat{array<int,4> a{};int k;};
vector<Pat> patterns(){vector<Pat> out;for(vector<int> a:vector<vector<int>>{{3,1},{2,1,1},{1,1,1,1},{2,1},{1,1,1}}){sort(a.begin(),a.end());do{int k=a.size();for(int mask=0;mask<(1<<(k-1));++mask){Pat p;p.k=k;for(int j=0;j<k;++j)p.a[j]=a[j]*((j&&(mask>>(j-1)&1))?-1:1);out.push_back(p);}}while(next_permutation(a.begin(),a.end()));}return out;}
using Support=array<int,4>;
void supports(const vector<int>& group,int k,int from,int got,Support& a,vector<Support>& out){if(got==k){out.push_back(a);return;}int n=group.size();for(int i=from;i+k-got<=n;++i){if(i>0&&group[i]==group[i-1]&&(got==0||a[got-1]!=i-1))continue;a[got]=i;supports(group,k,i+1,got+1,a,out);}}
Mat extend(const Mat&old,int r,const Support&s,const Pat&p){Mat x;int a[N+4];int n=old.n;assert(n+4<=N+4);for(int i=0;i<n+4;++i)a[i]=(i<n?old.c[i]:zc(r-1))*7+3;for(int j=0;j<p.k;++j)a[s[j]]+=p.a[j];for(int i=0;i<n+4;++i)if(a[i]!=zc(r)){assert(x.n<N);x.c[x.n++]=normcol(a[i],r);}sort(x.c.begin(),x.c.begin()+x.n);return x;}
vector<Mat> orbitReduce(unordered_set<Mat,H>& raw,int r){vector<Mat> out;while(!raw.empty()){Mat x=*raw.begin(),best=x;for(auto& tab:trans[r]){Mat y;y.n=x.n;for(int i=0;i<x.n;++i)y.c[i]=tab[x.c[i]];sort(y.c.begin(),y.c.begin()+y.n);if(y<best)best=y;raw.erase(y);}out.push_back(best);}sort(out.begin(),out.end());return out;}
void printmat(const Mat&x,int r){for(int j=0;j<r;++j){cout<<" [";for(int i=0;i<x.n;++i)cout<<coeff(x.c[i],r,j)<<",";cout<<"]";}}
bool noSeries(const Mat&x,int r){for(int i=0;i<x.n;++i)for(int j=0;j<i;++j)if(dirs[r][x.c[i]]==dirs[r][x.c[j]])return false;return true;}
bool supportPossible(const Mat&old,const Support&s,int k){int n=old.n;if(s[k-1]>=n&&k>=2&&s[k-2]>=n)return false;unsigned mask=0;for(int i=0;i<k;++i)mask|=1u<<s[i];for(int i=0;i<n;++i)if(!(mask>>i&1))for(int j=0;j<i;++j)if(!(mask>>j&1)&&dirs[4][old.c[i]]==dirs[4][old.c[j]])return false;return true;}
struct ScalarCounter {array<uint32_t,P/2+1> stamp{};uint32_t epoch=0;int count(int n,const int*h){++epoch;if(!epoch){stamp.fill(0);++epoch;}int q=0;auto add=[&](int a){int v=min(a,P-a);if(stamp[v]!=epoch){stamp[v]=epoch;++q;}};for(int i=0;i<n;++i){add(h[i]);add(plusm(h[i],h[i]));for(int j=0;j<i;++j){add(plusm(h[i],h[j]));add(minusm(h[i],h[j]));}}return n*(n+1)-q;}};
struct Stats {uint64_t supports=0,skipSupport=0,tried=0,skipSeries=0,scalarSkip=0,exact=0,valid=0;array<int,N+1> best;array<Mat,N+1> wit;Stats(){best.fill(-1);}};
int main(){prepare();auto pats=patterns();vector<Mat> prev={Mat{}};for(int r=1;r<=4;++r){unordered_set<Mat,H> raw;uint64_t tried=0,valid=0;array<int,N+1> best;best.fill(-1);array<Mat,N+1>wit;int done=0;for(auto&old:prev){vector<int> group(old.n+4);for(int j=1;j<old.n+4;++j)group[j]=group[j-1]+((j<old.n&&old.c[j]!=old.c[j-1])||j==old.n);array<vector<Support>,5> allsu;for(int k=2;k<=4;++k){Support s{};supports(group,k,0,0,s,allsu[k]);}unordered_set<Mat,H> seen;for(auto&pat:pats)for(auto&s:allsu[pat.k]){if(r>1&&s[0]>=old.n)continue;Mat x=extend(old,r,s,pat);if(!seen.insert(x).second)continue;++tried;vector<V> q;if(!quotient(x,r,q))continue;++valid;raw.insert(x);int v=exactdef(q,x.n-r);if(v>best[x.n]){best[x.n]=v;wit[x.n]=x;}}
 if(++done%1000==0)cerr<<"prefix rank "<<r<<" "<<done<<"/"<<prev.size()<<"\n";}
 size_t rawCount=raw.size();auto next=orbitReduce(raw,r);const uint64_t et[4]={5,207,13948,1447092},ev[4]={5,152,9727,992292},eo[4]={5,73,2906,231588};assert(tried==et[r-1]&&valid==ev[r-1]&&next.size()==eo[r-1]);cout<<"rank="<<r<<" prefixes="<<prev.size()<<" tested="<<tried<<" valid="<<valid<<" raw="<<rawCount<<" orbits="<<next.size()<<endl;for(int n=r+1;n<=3*r+1;++n){cout<<"support="<<n<<" deficit="<<best[n];if(best[n]>=0)printmat(wit[n],r);cout<<endl;}prev=move(next);}
 const int nt=omp_get_max_threads();vector<Stats> stats(nt);vector<ScalarCounter> counters(nt);cerr<<"rank5 prefixes="<<prev.size()<<" threads="<<nt<<endl;
 #pragma omp parallel for schedule(dynamic,32)
 for(int ii=0;ii<(int)prev.size();++ii){int tid=omp_get_thread_num();auto&st=stats[tid];auto&sc=counters[tid];auto&old=prev[ii];vector<V> q;assert(quotient(old,4,q));int n=old.n,d=n-4;int f[N+4]{},g[N+4]{};int weights1[N],weights2[N];for(int k=0;k<d+4;++k){weights1[k]=mod(1847LL*(k+1)*(k+3)*(k+17)+19);weights2[k]=mod(5399LL*(k+2)*(k+5)*(k+11)+97);}
 for(int i=0;i<n;++i)for(int k=0;k<d;++k){f[i]=plusm(f[i],mul(q[i][k],weights1[k]));g[i]=plusm(g[i],mul(q[i][k],weights2[k]));}for(int j=0;j<4;++j){f[n+j]=weights1[d+j];g[n+j]=weights2[d+j];}
 vector<int> group(n+4);for(int j=1;j<n+4;++j)group[j]=group[j-1]+((j<n&&old.c[j]!=old.c[j-1])||j==n);array<vector<Support>,5> allsu;for(int k=2;k<=4;++k){Support s{};vector<Support> a;supports(group,k,0,0,s,a);for(auto&v:a){if(v[0]>=n)continue;++st.supports;if(!supportPossible(old,v,k)){++st.skipSupport;continue;}allsu[k].push_back(v);}}
 unordered_set<Mat,H> seen;for(auto&pat:pats)for(auto&s:allsu[pat.k]){Mat x=extend(old,5,s,pat);if(!seen.insert(x).second)continue;++st.tried;if(!noSeries(x,5)){++st.skipSeries;continue;}int nn=x.n;assert(nn<=12);if(nn<=5)continue;
 int F=0,G=0;unsigned fresh=0;for(int j=0;j<pat.k;++j){int i=s[j];F=mod(F+pat.a[j]*f[i]);G=mod(G+pat.a[j]*g[i]);if(i>=n)fresh|=1u<<(i-n);}int h[N];int hn=0;for(int i=0;i<n+4;++i)if(i<n||(fresh>>(i-n)&1))h[hn++]=minusm(mul(f[i],G),mul(g[i],F));assert(hn==nn);
 int bound=sc.count(nn,h);if(bound<=st.best[nn]){++st.scalarSkip;continue;}++st.exact;vector<V> qq;if(!quotient(x,5,qq))continue;++st.valid;int v=exactdef(qq,nn-5);assert(v<=bound);if(v>st.best[nn]){st.best[nn]=v;st.wit[nn]=x;}}
 if(ii%10000==0)cerr<<"rank5 prefix "<<ii<<"/"<<prev.size()<<endl;
 }
 Stats S;for(auto&st:stats){S.supports+=st.supports;S.skipSupport+=st.skipSupport;S.tried+=st.tried;S.skipSeries+=st.skipSeries;S.scalarSkip+=st.scalarSkip;S.exact+=st.exact;S.valid+=st.valid;for(int n=0;n<=N;++n)if(st.best[n]>S.best[n]){S.best[n]=st.best[n];S.wit[n]=st.wit[n];}}
 cout<<"rank5 supports="<<S.supports<<" support-pruned="<<S.skipSupport<<" tested="<<S.tried<<" series-pruned="<<S.skipSeries<<" scalar-pruned="<<S.scalarSkip<<" exact="<<S.exact<<" valid-exact="<<S.valid<<endl;
 assert(S.supports==32908170&&S.skipSupport==14298325&&S.tried==160436561&&S.skipSeries==6418106);const int expected[7]={30,34,35,34,30,25,19};for(int n=6;n<=12;++n){assert(S.best[n]==expected[n-6]);cout<<"nonseries support="<<n<<" max deficit="<<S.best[n];if(S.best[n]>=0)printmat(S.wit[n],5);cout<<endl;assert(S.best[n]<=35);}cout<<"PASS centered corank-five universal upper bound with series-pair pruning"<<endl;
}
