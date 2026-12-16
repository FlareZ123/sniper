// Independent enumeration of quotient tilings A\G = (A\M)E; A is a line.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mat=array<int,4>; using Vec=array<int,2>; using Row=array<int,33>; using Count=array<int,24>; using Key=array<int,5>;
const int N=32;
int mod(int x,int p=5){x%=p;return x<0?x+p:x;}
int inv(int x,int p=5){for(int y=1;y<p;y++)if(x*y%p==1)return y;assert(false);return 0;}
Mat mul(Mat a,Mat b){Mat c{};for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)c[2*i+j]=mod(c[2*i+j]+a[2*i+k]*b[2*k+j]);return c;}
Mat neg(Mat a){for(int&x:a)x=mod(-x);return a;}
const Mat I={1,0,0,1},i={0,1,4,0},j={0,2,2,0},s={1,1,2,3};
vector<Mat> H; int mt[24][24],it[24];
void init(){set<Mat> Q={I,i,j,mul(i,j),neg(I),neg(i),neg(j),neg(mul(i,j))},S;for(Mat a:Q)for(Mat b:{I,s,mul(s,s)})S.insert(mul(a,b));assert(S.size()==24);H={I};S.erase(I);H.insert(H.end(),S.begin(),S.end());for(int a=0;a<24;a++)for(int b=0;b<24;b++){auto z=find(H.begin(),H.end(),mul(H[a],H[b]));assert(z!=H.end());mt[a][b]=z-H.begin();if(z==H.begin())it[a]=b;}}
vector<Key> keys(){set<Key> seen;vector<Key> result;for(int a=0;a<24;a++)for(int b=a;b<24;b++)for(int c=b;c<24;c++)for(int d=c;d<24;d++){Key K={0,a,b,c,d};if(seen.count(K))continue;result.push_back(K);for(int l=0;l<24;l++)for(int r=0;r<24;r++){Key B;for(int k=0;k<5;k++)B[k]=mt[mt[l][K[k]]][r];sort(B.begin(),B.end());seen.insert(B);}}return result;}
// All integral solutions of row counts. RREF over F7, free vars range 0..5.
vector<Count> counts(Key K){array<array<int,25>,24> A{};for(int g=0;g<24;g++){for(int k:K)A[g][mt[g][k]]++;A[g][24]=5;}vector<int> piv,free;int r=0;for(int c=0;c<24;c++){int t=r;while(t<24&&!A[t][c])t++;if(t==24){free.push_back(c);continue;}swap(A[r],A[t]);int v=inv(A[r][c],7);for(int h=c;h<=24;h++)A[r][h]=mod(v*A[r][h],7);for(int u=0;u<24;u++)if(u!=r&&A[u][c]){int k=A[u][c];for(int h=c;h<=24;h++)A[u][h]=mod(A[u][h]-k*A[r][h],7);}piv.push_back(c);r++;}vector<Count> R;Count n{};function<void(int,int)> rec=[&](int a,int total){if(a==(int)free.size()){for(int z=0;z<r;z++){int c=A[z][24];for(int k:free)c-=A[z][k]*n[k];n[piv[z]]=mod(c,7);if(n[piv[z]]>5)return;total+=n[piv[z]];}if(total!=24)return;for(int g=0;g<24;g++){int m=0;for(int k:K)m+=n[mt[g][k]];if(m!=5)return;}R.push_back(n);return;}for(int k=0;k<=5&&k+total<=24;k++){n[free[a]]=k;rec(a+1,k+total);}};rec(0,0);return R;}
struct Rref{array<Row,N> b{};array<bool,N> used{};int rank=0;void reduce(Row&r)const{for(int c=0;c<N;c++)if(used[c]&&r[c]){int k=r[c];for(int h=c;h<=N;h++)r[h]=mod(r[h]-k*b[c][h]);}}bool add(Row r){reduce(r);int c=0;while(c<N&&!r[c])c++;if(c==N){assert(!r[N]);return false;}int k=inv(r[c]);for(int h=c;h<=N;h++)r[h]=mod(k*r[h]);b[c]=r;used[c]=1;rank++;return true;}Row complete(Row free={})const{for(int c=N-1;c>=0;c--)if(used[c]){int x=b[c][N];for(int h=c+1;h<N;h++)x-=b[c][h]*free[h];free[c]=mod(x);}return free;}};
struct Stats{long long count=0,nonuniform=0,zero=0,viable=0,solutions=0,unique=0,nodes=0,split2=0,split4=0;array<long long,33> dims{},kernels{};};Stats st;
int fidx[24][5];
// Quotient point code is 5*h+x. Right action of (v,k) on A\G.
int action(int z,int d){int h=z/5,x=z%5,k=d/25,v=d%25;return 5*mt[h][k]+mod(x+H[h][0]*(v/5)+H[h][1]*(v%5));}
int inverse_action[600][120];int act[600][120];
void initact(){for(int d=0;d<600;d++)for(int z=0;z<120;z++){int w=action(z,d);act[d][z]=w;inverse_action[d][w]=z;}}
using Points=array<int,24>;
// Exact right two-set splitting in quotient. No projection-uniformity assumption.
bool split2(const Points&S){array<bool,120> in{};for(int z:S)in[z]=1;for(int d=1;d<600;d++){int good=0;for(int z:S)good+=act[d][z]!=z&&in[act[d][z]];if(good<12)continue;array<bool,120> seen{};bool ok=1;for(int z:S)if(!seen[z]){vector<int> stack={z};seen[z]=1;for(size_t a=0;a<stack.size();a++){int w=stack[a];for(int v:{act[d][w],inverse_action[d][w]})if(in[v]&&!seen[v]){seen[v]=1;stack.push_back(v);}}if(stack.size()%2){ok=0;break;}}if(ok)return true;}return false;}
// Any right four-set split normalizes D to include 1 and to have a tile based
// at designated least quotient point. Enumerate those tiles and every lift.
// A quotient right factorization is necessary and sufficient for some lift M.
bool split4(const Points&S){array<int,120> idx;idx.fill(-1);for(int a=0;a<24;a++)idx[S[a]]=a;int t0=S[0];vector<pair<int,int>> D;array<uint32_t,600> valid{};for(int d=1;d<600;d++)if(act[d][t0]!=t0&&idx[act[d][t0]]>=0){D.push_back({idx[act[d][t0]],d});for(int a=0;a<24;a++)if(act[d][S[a]]!=S[a]&&idx[act[d][S[a]]]>=0)valid[d]|=1u<<a;}
 const uint32_t all=(1u<<24)-1;for(size_t a=0;a<D.size();a++)for(size_t b=a+1;b<D.size();b++)if(D[a].first!=D[b].first){uint32_t common=valid[D[a].second]&valid[D[b].second];if(__builtin_popcount(common)<6)continue;for(size_t c=b+1;c<D.size();c++)if(D[c].first!=D[a].first&&D[c].first!=D[b].first){uint32_t good=common&valid[D[c].second];if(__builtin_popcount(good)<6)continue;array<uint32_t,24> tile{};uint32_t unionmask=0;for(uint32_t q=good;q;q&=q-1){int h=__builtin_ctz(q);uint32_t m=1u<<h;for(int d:{D[a].second,D[b].second,D[c].second})m|=1u<<idx[act[d][S[h]]];if(__builtin_popcount(m)==4){tile[h]=m;unionmask|=m;}}if(unionmask!=all)continue;uint32_t first=tile[0];assert(first&&__builtin_popcount(first)==4);function<bool(uint32_t)> rec=[&](uint32_t mask){if(mask==all)return true;int k=__builtin_ctz(all^mask);for(uint32_t m:tile)if((m>>k&1)&&!(mask&m)&&rec(mask|m))return true;return false;};if(rec(first))return true;}}return false;}
set<Points> classes;
Points canonical(Points S){ // translation gauge already imposed; quotient right normalization not needed
 sort(S.begin(),S.end());return S;
}
void report(Key K,Count n,Row x,bool tests){Points S{};int idx=0;for(int h=0;h<24;h++)for(int q=0;q<n[h];q++)S[idx++]=5*h+x[fidx[h][q]];assert(idx==24);sort(S.begin(),S.end());assert(adjacent_find(S.begin(),S.end())==S.end());for(int g=0;g<24;g++){int m=0;for(int a=0;a<5;a++){int h=mt[g][K[a]];for(int q=0;q<n[h];q++){int z=x[fidx[h][q]];if(a)z=mod(z+H[g][0]*x[24+2*(a-1)]+H[g][1]*x[25+2*(a-1)]);assert(!(m>>z&1));m|=1<<z;}}assert(m==31);}st.solutions++;if(!classes.insert(S).second)return;st.unique++;cout<<"CLASS "<<(any_of(n.begin(),n.end(),[](int a){return a!=1;}))<<" K";for(int z:K)cout<<" "<<z;cout<<" S";for(int z:S)cout<<" "<<z;cout<<"\n";if(tests){bool a=split2(S),b=split4(S);st.split2+=a;st.split4+=b;if(a||b){cerr<<"SPLIT "<<a<<b<<" K";for(int k:K)cerr<<" "<<k;cerr<<" S";for(int k:S)cerr<<" "<<k;cerr<<" n";for(int k:n)cerr<<" "<<k;cerr<<"\n";}}}
void solve(Key K,Count n,bool tests){st.count++;bool non=any_of(n.begin(),n.end(),[](int a){return a!=1;});st.nonuniform+=non;int a=0;for(int h=0;h<24;h++)for(int q=0;q<n[h];q++)fidx[h][q]=a++;assert(a==24);Rref eq;
 // Gauge fixing: choose three independent coordinate evaluations on (c,u1,u2).
 Rref gauge;for(int h=0;h<24;h++)for(int q=0;q<n[h];q++){Row r{};r[0]=1;r[1]=H[h][0];r[2]=H[h][1];if(gauge.add(r)){Row e{};e[fidx[h][q]]=1;eq.add(e);}}
 for(int j=1;j<5;j++)for(int v=0;v<2;v++){Row r{};r[1]=mod((v==0)-H[K[j]][2*v]);r[2]=mod((v==1)-H[K[j]][2*v+1]);if(gauge.add(r)){Row e{};e[24+2*(j-1)+v]=1;eq.add(e);}}assert(gauge.rank==3&&eq.rank==3);
 vector<Row> diff;for(int g=0;g<24;g++){array<Row,5> R{};int k=0;for(int j=0;j<5;j++){int h=mt[g][K[j]];for(int q=0;q<n[h];q++){Row &r=R[k++];r[fidx[h][q]]=1;if(j){r[24+2*(j-1)]=H[g][0];r[25+2*(j-1)]=H[g][1];}}}assert(k==5);Row z{};for(auto&r:R)for(int c=0;c<N;c++)z[c]=mod(z[c]+r[c]);eq.add(z);for(int x=0;x<5;x++)for(int y=0;y<x;y++){Row r{};for(int c=0;c<N;c++)r[c]=mod(R[x][c]-R[y][c]);diff.push_back(r);}}
 set<Row> distinct;for(Row r:diff){eq.reduce(r);int k=0;while(k<N&&!r[k])k++;if(k==N){st.zero++;return;}int z=inv(r[k]);for(int c=k;c<N;c++)r[c]=mod(z*r[c]);distinct.insert(r);}st.viable++;
 // Pick a difference basis, map forms to coordinates in it.
 vector<Row> forms(distinct.begin(),distinct.end());sort(forms.begin(),forms.end(),[](auto&a,auto&b){auto nz=[](auto&x){return count_if(x.begin(),x.end(),[](int t){return t!=0;});};if(nz(a)!=nz(b))return nz(a)<nz(b);return a<b;});Rref basis;vector<Row> independent;for(Row r:forms)if(basis.add(r))independent.push_back(r);int dim=independent.size();st.dims[dim]++;st.kernels[N-eq.rank-dim]++;
 array<Row,N> B{},tag{};array<bool,N> U{};for(int k=0;k<dim;k++){Row r=independent[k],t{};t[k]=1;for(int i=0;i<N;i++)if(U[i]&&r[i]){int v=r[i];for(int j=i;j<N;j++)r[j]=mod(r[j]-v*B[i][j]);for(int j=0;j<dim;j++)t[j]=mod(t[j]-v*tag[i][j]);}int i=0;while(i<N&&!r[i])i++;assert(i<N);int v=inv(r[i]);for(int j=i;j<N;j++)r[j]=mod(v*r[j]);for(int j=0;j<dim;j++)t[j]=mod(v*t[j]);B[i]=r;tag[i]=t;U[i]=1;}
 vector<vector<Row>> bucket(dim);for(Row r:forms){Row t{};for(int i=0;i<N;i++)if(r[i]){assert(U[i]);int v=r[i];for(int j=i;j<N;j++)r[j]=mod(r[j]-v*B[i][j]);for(int j=0;j<dim;j++)t[j]=mod(t[j]+v*tag[i][j]);}int j=dim-1;while(j>=0&&!t[j])j--;assert(j>=0);bucket[j].push_back(t);}
 Row vals{};function<void(int)> search=[&](int k){if(k==dim){Rref sys=eq;for(int j=0;j<dim;j++){Row r=independent[j];r[N]=vals[j];assert(sys.add(r));}Row x{};vector<int> free;for(int j=0;j<N;j++)if(!sys.used[j])free.push_back(j);function<void(int)> fill=[&](int a){if(a==(int)free.size()){report(K,n,sys.complete(x),tests);return;}for(int v=0;v<5;v++){x[free[a]]=v;fill(a+1);}};fill(0);return;}st.nodes++;for(int v=1;v<=(k==0?1:4);v++){vals[k]=v;bool ok=1;for(auto&r:bucket[k]){int s=0;for(int j=0;j<=k;j++)s+=r[j]*vals[j];if(s%5==0){ok=0;break;}}if(ok)search(k+1);}};search(0);
}
void stats(){cerr<<" count="<<st.count<<" nonuniform="<<st.nonuniform<<" zero="<<st.zero<<" viable="<<st.viable<<" nodes="<<st.nodes<<" solutions="<<st.solutions<<" unique="<<st.unique<<" split2="<<st.split2<<" split4="<<st.split4<<" dims";for(int k=0;k<33;k++)if(st.dims[k])cerr<<" "<<k<<":"<<st.dims[k];cerr<<" kernels";for(int k=0;k<33;k++)if(st.kernels[k])cerr<<" "<<k<<":"<<st.kernels[k];cerr<<"\n";}
int main(int argc,char**argv){init();initact();auto K=keys();assert(K.size()==413);int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):413;bool test=argc>3?stoi(argv[3]):1;bool onlynon=argc>4?stoi(argv[4]):0;for(int k=lo;k<hi;k++){auto C=counts(K[k]);for(auto n:C)if(!onlynon||any_of(n.begin(),n.end(),[](int a){return a!=1;}))solve(K[k],n,test);if(k%10==0||k==hi-1){cerr<<"K="<<k;stats();}}stats();if(lo==0&&hi==413&&!onlynon){assert(st.count==6685&&st.nonuniform==6272&&st.solutions==1570&&st.unique==67);if(test)assert(st.split2==0&&st.split4==0);}cout<<"END\n";}
