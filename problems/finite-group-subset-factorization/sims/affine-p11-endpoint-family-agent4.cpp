#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <iostream>
#include <vector>
#include <set>
#include <random>
#include <string>
using namespace std;const int p=11,N=264;using M=array<int,4>;using V=array<int,2>;using BS=bitset<N>;const M I{1,0,0,1};vector<M> H;set<M> Q;int mt[24][24];
M mul(M a,M b){return {(a[0]*b[0]+a[1]*b[2])%p,(a[0]*b[1]+a[1]*b[3])%p,(a[2]*b[0]+a[3]*b[2])%p,(a[2]*b[1]+a[3]*b[3])%p};}
M inv(M a){return {a[3],(p-a[1])%p,(p-a[2])%p,a[0]};}
int hx(M a){int h=find(H.begin(),H.end(),a)-H.begin();assert(h<24);return h;}
int ax(int h,int x,int y){return (H[h][0]*x+H[h][1]*y)%p;}
BS B[24][11];bool good[24][11];
int wx=8,wy=5,uid; M U;void init(){Q={I};for(int i=0;i<8;i++){auto S=Q;for(auto a:S){Q.insert(mul(a,M{0,1,10,0}));Q.insert(mul(a,M{1,3,3,10}));}}assert(Q.size()==8);H={I};for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){M h{a,b,c,d};if((a*d-b*c+p*p)%p!=1||h==I)continue;bool ok=true;for(auto q:Q)if(!Q.count(mul(mul(h,q),inv(h))))ok=false;if(ok)H.push_back(h);}assert(H.size()==24);for(int a=0;a<24;a++)for(int b=0;b<24;b++)mt[a][b]=hx(mul(H[a],H[b]));vector<M> us; for(auto h:H)if(h!=I&&mul(mul(h,h),h)==I&&h<mul(h,h))us.push_back(h); assert(us.size()==4); U=us.at(uid);vector<array<int,3>> C;for(auto u:{I,U,mul(U,U)})C.push_back({hx(u),0,0});for(auto q:Q)C.push_back({hx(q),wx,wy});for(int h=0;h<24;h++)for(int t=0;t<p;t++){for(auto c:C)B[h][t].set(p*mt[h][c[0]]+(t+ax(h,c[1],c[2]))%p);good[h][t]=B[h][t].count()==11;}}
int qcos[24],ucos[24],NU,NQ;
void cosets(){fill(qcos,qcos+24,-1);fill(ucos,ucos+24,-1);vector<int>q;for(auto a:Q)q.push_back(hx(a));vector<int>u{0,hx(U),hx(mul(U,U))};for(int h=0;h<24;h++){if(qcos[h]<0){for(int k:q)qcos[mt[h][k]]=NQ;NQ++;}if(ucos[h]<0){for(int k:u)ucos[mt[h][k]]=NU;NU++;}}assert(NQ==3&&NU==8);}
using QVec=array<int,11>;
struct Project{vector<int>P;vector<QVec>C;vector<int>K,ch;QVec rem;set<vector<int>>solutions;long long nodes=0;bool stop=false;int cap=1000;Project(vector<int>p):P(p){for(int k=0;k<24;k++){QVec c{};bool ok=true;for(int h:P){int g=mt[h][k];if(!good[g][0])ok=false;c[ucos[g]]++;c[8+qcos[g]]++;}for(int i=0;i<8;i++)if(c[i]>3)ok=false;if(ok){K.push_back(k);C.push_back(c);}}for(int i=0;i<11;i++)rem[i]=i<8?3:8;}
 bool fits(int k){for(int i=0;i<11;i++)if(C[k][i]>rem[i])return false;return true;}
 void dfs(){if(stop)return;nodes++;bool zero=true;for(int a:rem)if(a)zero=false;if(zero){auto s=ch;sort(s.begin(),s.end());solutions.insert(s);if((int)solutions.size()>=cap)stop=true;return;}vector<int>best;int mind=1000;for(int i=0;i<11;i++)if(rem[i]){vector<int>v;for(int j=0;j<(int)K.size();j++)if(C[j][i]&&fits(j))v.push_back(j);if((int)v.size()<mind){mind=v.size();best=move(v);if(mind<=1)break;}}for(int j:best){for(int i=0;i<11;i++)rem[i]-=C[j][i];ch.push_back(K[j]);dfs();ch.pop_back();for(int i=0;i<11;i++)rem[i]+=C[j][i];if(stop)return;}}
};
#include <map>
const int NV=15;using Form=array<int,NV+1>;using Row=array<Form,11>;
int m11(int a){return (a%11+11)%11;}
int inv11(int a){for(int i=1;i<11;i++)if(i*a%11==1)return i;assert(false);return 0;}
struct Sol{vector<Form>eq;vector<int>piv,free;vector<pair<vector<int>,int>> diffs;vector<vector<pair<vector<int>,int>>> buckets;vector<int>x;long long nodes=0;bool capped=false;long long cap=9223372036854775807LL;
 bool solve(Row R[24]){for(int g=0;g<24;g++){Form t{};for(auto r:R[g])for(int j=0;j<=NV;j++)t[j]=(t[j]+r[j])%11;eq.push_back(t);}int k=0;for(int j=0;j<NV;j++){int r=k;while(r<24&&eq[r][j]==0)r++;if(r==24){free.push_back(j);continue;}swap(eq[k],eq[r]);int u=inv11(eq[k][j]);for(auto&v:eq[k])v=v*u%11;for(int i=0;i<24;i++)if(i!=k&&eq[i][j]){int t=eq[i][j];for(int c=j;c<=NV;c++)eq[i][c]=m11(eq[i][c]-t*eq[k][c]);}piv.push_back(j);k++;}for(int i=k;i<24;i++)if(eq[i][NV])return false;
 int n=free.size();map<vector<int>,int> forbidden;
 for(int g=0;g<24;g++)for(int i=0;i<11;i++)for(int j=0;j<i;j++){Form r;for(int t=0;t<=NV;t++)r[t]=m11(R[g][i][t]-R[g][j][t]);for(int i=0;i<k;i++){int q=r[piv[i]];if(q)for(int t=0;t<=NV;t++)r[t]=m11(r[t]-q*eq[i][t]);}vector<int>v;for(int t:free)v.push_back(r[t]);int p=0;while(p<n&&!v[p])p++;if(p==n){if(!r[NV])return false;continue;}int u=inv11(v[p]);for(auto&t:v)t=t*u%11;int z=m11(-u*r[NV]);int&mask=forbidden[v];mask|=1<<z;if(mask==2047)return false;}
 // Choose a basis of forms prioritizing those with most forbidden values.
 vector<pair<vector<int>,int>> D(forbidden.begin(),forbidden.end());sort(D.begin(),D.end(),[](auto&a,auto&b){return __builtin_popcount((unsigned)a.second)>__builtin_popcount((unsigned)b.second);});
 vector<vector<int>> B,E;vector<int> bp;for(auto&[v,mask]:D){vector<int>r=v;for(int i=0;i<(int)B.size();i++){int t=r[bp[i]];for(int j=0;j<n;j++)r[j]=m11(r[j]-t*B[i][j]);}int p=0;while(p<n&&!r[p])p++;if(p==n)continue;int u=inv11(r[p]);for(auto&t:r)t=t*u%11;B.push_back(r);bp.push_back(p);E.push_back(v);}
 // B rows may be echelon in arbitrary pivot order. Coordinates via a separate augmented reduction.
 int d=B.size();vector<vector<int>> B2;vector<int>p2;for(int i=0;i<d;i++){vector<int>r=E[i];r.resize(n+d);r[n+i]=1;for(int j=0;j<(int)B2.size();j++){int q=r[p2[j]];for(int t=0;t<n+d;t++)r[t]=m11(r[t]-q*B2[j][t]);}int p=0;while(p<n&&!r[p])p++;assert(p<n);int u=inv11(r[p]);for(auto&t:r)t=t*u%11;B2.push_back(r);p2.push_back(p);}
 buckets.resize(d);for(auto&[v,mask]:D){vector<int>r=v;r.resize(n+d);for(int i=0;i<d;i++){int q=r[p2[i]];for(int t=0;t<n+d;t++)r[t]=m11(r[t]-q*B2[i][t]);}for(int i=0;i<n;i++)assert(!r[i]);vector<int>c(d);for(int i=0;i<d;i++)c[i]=m11(-r[n+i]);int j=d-1;while(j>=0&&!c[j])j--;assert(j>=0);buckets[j].push_back({c,mask});}
 x.resize(d);if(!dfs(0,d))return false;
 // Solve E z=x using forward elimination and set unconstrained variables to 0.
 vector<int> rhs(d);for(int i=0;i<d;i++)for(int j=0;j<d;j++)rhs[i]=(rhs[i]+B2[i][n+j]*x[j])%11;vector<int>z(n);for(int i=d-1;i>=0;i--){int v=rhs[i];for(int j=0;j<n;j++)if(j!=p2[i])v-=B2[i][j]*z[j];z[p2[i]]=m11(v);}vector<int>v(NV);for(int j=0;j<n;j++)v[free[j]]=z[j];for(int i=0;i<k;i++){int q=-eq[i][NV];for(int j=0;j<n;j++)q-=eq[i][free[j]]*z[j];v[piv[i]]=m11(q);}x=v;
 for(int g=0;g<24;g++){int mask=0;for(auto r:R[g]){int z=r[NV];for(int j=0;j<NV;j++)z+=r[j]*x[j];mask|=1<<(z%11);}assert(mask==2047);}return true;
 }
 bool dfs(int i,int d){if(++nodes>cap){capped=true;return false;}if(i==d)return true;for(int v=0;v<11;v++){x[i]=v;bool ok=true;for(auto&[c,mask]:buckets[i]){int s=0;for(int j=0;j<=i;j++)s+=c[j]*x[j];if(mask>>(s%11)&1){ok=false;break;}}if(ok&&dfs(i+1,d))return true;if(capped)return false;}return false;}
};
int main(int argc,char**argv){assert(argc==4); uid=atoi(argv[1]);wx=atoi(argv[2]);wy=atoi(argv[3]);init();cosets();vector<array<int,3>> C;for(auto u:{I,U,mul(U,U)})C.push_back({hx(u),0,0});for(auto q:Q)C.push_back({hx(q),wx,wy});long long valid=0,nodes=0,caps=0;for(int a=0;a<24;a++)for(int b=0;b<24;b++){vector<int>P{0,a,b,mt[a][b]};Project T(P);T.cap=2147483647;T.dfs();assert(!T.stop);for(auto &R:T.solutions){assert(R.size()==6);Row rows[24];int cnt[24]={};for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int l=0;l<6;l++){int h=i?a:0,k=j?b:0,pk=mt[h][k],g=mt[pk][R[l]];Form v{};if(i)v[0]=1;if(j){v[1]=H[h][0];v[2]=H[h][1];}v[3+2*l]=H[pk][0];v[4+2*l]=H[pk][1];for(auto c:C){int t=mt[g][c[0]];v[NV]=ax(g,c[1],c[2]);rows[t][cnt[t]++]=v;}}for(int c:cnt)assert(c==11);Sol S;valid++;if(S.solve(rows)){cout<<"FOUND "<<a<<' '<<b<<" Eproj";for(int x:R)cout<<' '<<x;cout<<" vars";for(int x:S.x)cout<<' '<<x;cout<<" cases "<<valid<<" nodes "<<S.nodes<<'\n';return 0;}nodes+=S.nodes;caps+=S.capped;if(valid%1000==0)cerr<<"valid "<<valid<<" nodes "<<nodes<<" caps "<<caps<<'\n'<<flush;}}cerr<<"DONE "<<valid<<" nodes "<<nodes<<" caps "<<caps<<'\n';}
