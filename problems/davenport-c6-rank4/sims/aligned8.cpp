// Exact aligned-double-row obstruction, F_5^4. GNU C++17; no external data.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Vec=array<int,4>; using Y=array<int,6>; using Row=array<int,47>;
using Basis=array<Row,46>; using Bits=array<uint64_t,10>;
const int inv[5]={0,1,3,2,4};
int mod(int x){return (x%5+5)%5;}
int id(Vec v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
Vec dec(int n){Vec v{};for(int &x:v){x=n%5;n/=5;}return v;}
uint16_t add[625][625],mul[5][625],line[625];
Row odd[625],even[625];
void init(){for(int n=0;n<625;n++){auto v=dec(n);for(int k=0;k<5;k++){auto w=v;for(int &x:w)x=x*k%5;mul[k][n]=id(w);}for(int x:v)if(x){line[n]=mul[inv[x]][n];break;}
 for(int m=0;m<625;m++){auto w=dec(m);for(int j=0;j<4;j++)w[j]=(w[j]+v[j])%5;add[n][m]=id(w);}int a=0,b=0;even[n][b++]=1;
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)even[n][b++]=v[i]*v[j]%5;
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++)odd[n][a++]=v[i]*v[j]*v[k]%5;
 for(int i=0;i<4;i++)odd[n][a++]=v[i];
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++)for(int l=k;l<4;l++)even[n][b++]=v[i]*v[j]*v[k]*v[l]%5;
 assert(a==24&&b==46);}}
// Row-echelon equations over F_5, last coordinate the right-hand side.
bool insert(Basis&B,Row r,int n){for(int i=0;i<n;i++)if(r[i]){if(!B[i][i]){int k=inv[r[i]];for(int j=i;j<=n;j++)r[j]=r[j]*k%5;B[i]=r;return true;}int k=5-r[i];r[i]=0;for(int j=i+1;j<=n;j++)r[j]=(r[j]+k*B[i][j])%5;}return r[n]==0;}
vector<pair<Y,int>> profiles(bool isOdd){map<Y,int>M;int cnt=0;for(int mask=0;mask<4096;mask++){int t=0;for(int i=0;i<12;i++)if(mask>>i&1)t^=4+i;if(t)continue;cnt++;Y c{};for(int i=0;i<6;i++)c[i]=1-(mask>>(2*i)&1)-(mask>>(2*i+1)&1);int rhs=mask==0?1:isOdd&&mask==4095?4:0;
 if(isOdd)for(int x:c)if(x){if(x<0){for(int &z:c)z=-z;rhs=mod(-rhs);}break;}
 auto [it,fresh]=M.emplace(c,rhs);assert(fresh||it->second==rhs);}
 assert(cnt==256);vector<pair<Y,int>>r(M.begin(),M.end());stable_sort(r.begin(),r.end(),[](auto a,auto b){return count(a.first.begin(),a.first.end(),0)>count(b.first.begin(),b.first.end(),0);});assert(r.size()==(isOdd?38:76));return r;}
int point(const Y&y,const Y&c){int v=0;for(int i=0;i<6;i++)v=add[v][mul[mod(c[i])][y[i]]];return v;}
bool cubic(const Y&y,const vector<pair<Y,int>>&P){Basis B{};for(auto [c,t]:P){Row r=odd[point(y,c)];r[24]=t;if(!insert(B,r,24))return false;}return true;}
// Change coordinates so the selected ordered four vectors become the standard basis.
bool normalize(const Y&y,array<int,4>I,Y&out){int m[4][8]{};for(int i=0;i<4;i++){auto v=dec(y[I[i]]);for(int j=0;j<4;j++)m[i][j]=v[j];m[i][4+i]=1;}
 for(int j=0;j<4;j++){int k=j;while(k<4&&!m[k][j])k++;if(k==4)return false;for(int t=0;t<8;t++)swap(m[j][t],m[k][t]);int s=inv[m[j][j]];for(int &x:m[j])x=x*s%5;for(int i=0;i<4;i++)if(i!=j){int k=5-m[i][j];for(int t=0;t<8;t++)m[i][t]=(m[i][t]+k*m[j][t])%5;}}
 for(int i=0;i<6;i++){Vec v=dec(y[i]),w{};for(int j=0;j<4;j++)for(int k=0;k<4;k++)w[j]=(w[j]+v[k]*m[k][j+4])%5;out[i]=id(w);}return true;}
Y canonical(const Y&y){Y best;best.fill(625);array<int,3>order{0,1,2};do{for(int flip:{0,3,5,6}){Y z{},w;for(int r=0;r<3;r++)for(int s=0;s<2;s++)z[2*r+s]=y[2*order[r]+(s^(flip>>r&1))];bool found=false;for(int a=0;a<6&&!found;a++)for(int b=a+1;b<6&&!found;b++)for(int c=b+1;c<6&&!found;c++)for(int d=c+1;d<6&&!found;d++)if(normalize(z,{a,b,c,d},w)){best=min(best,w);found=true;}assert(found);}}while(next_permutation(order.begin(),order.end()));return best;}
set<Y> census(){auto P=profiles(true);set<Y>O;for(int type=0;type<2;type++){long long tested=0,passed=0;for(int u=1;u<625;u++)for(int v=1;v<625;v++){Y y=type==0?Y{1,5,25,125,u,v}:Y{1,5,25,u,125,v};bool ok=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(y[i]==mul[4][y[j]]||(i/2==j/2&&line[y[i]]==line[y[j]]))ok=false;if(!ok)continue;tested++;if(cubic(y,P)){passed++;O.insert(canonical(y));}}
 cout<<"basis "<<type<<": tested "<<tested<<", passed "<<passed<<'\n';assert(tested==(type?380077:381932));assert(passed==(type?499:484));}assert(O.size()==31);return O;}
Row quartic(array<int,4> y){Row r{};for(int mask=0;mask<16;mask++){int v=0;for(int j=0;j<4;j++)if(mask>>j&1)v=add[v][y[j]];int k=__builtin_popcount((unsigned)mask)%2?4:1;for(int j=0;j<46;j++)r[j]=(r[j]+k*even[v][j])%5;}r[46]=3;return r;}
vector<int> pair_domain(const Y&y){auto P=profiles(false);vector<pair<int,int>>pts;for(auto [c,t]:P)pts.push_back({point(y,c),t});array<vector<Row>,12>extra;for(int g=4;g<16;g++)for(int i=4;i<16;i++)for(int j=i+1;j<16;j++)for(int k=j+1;k<16;k++)if(i!=g&&j!=g&&k!=g&&((i/4==j/4&&j/4==k/4)||((i^j^k)==0)))extra[g-4].push_back(quartic({y[(g-4)/2],y[(i-4)/2],y[(j-4)/2],y[(k-4)/2]}));for(auto&v:extra)assert(v.size()==21);
 vector<int>A;for(int a=1;a<625;a++){Basis B{};bool ok=true;int h=mul[3][a];for(auto [v,t]:pts){Row r=even[add[v][h]];r[46]=t;if(!insert(B,r,46)){ok=false;break;}}if(!ok)continue;for(auto &eqs:extra){Basis C=B;bool good=true;for(auto r:eqs)if(!insert(C,r,46)){good=false;break;}if(good){A.push_back(a);break;}}}return A;}
void setbit(Bits&b,int x){b[x/64]|=1ull<<(x%64);}bool testbit(const Bits&b,int x){return (b[x/64]>>(x%64))&1;}
bool intersects(const Bits&a,const Bits&b){for(int i=0;i<10;i++)if(a[i]&b[i])return true;return false;}
Bits shift(const Bits&a,int v){Bits b{};for(int i=0;i<10;i++){uint64_t w=a[i];while(w){int x=i*64+__builtin_ctzll(w);setbit(b,add[x][v]);w&=w-1;}}return b;}
Bits merge(Bits a,const Bits&b){for(int i=0;i<10;i++)a[i]|=b[i];return a;}
struct Search{
 vector<int>A;int S=0;Bits forbidden{};vector<Bits> ban,banEarly;vector<uint64_t> adj;array<int,625>cnt{};vector<int>chosen;array<long long,14>visit{};long long passed=0;vector<array<Bits,14>>reach;
 void run(){int n=A.size();assert(n<64);ban.resize(n);banEarly.resize(n);adj.resize(n);reach.resize(n+1);setbit(reach[n][0],0);for(int i=n-1;i>=0;i--){reach[i]=reach[i+1];for(int d=1;d<=13;d++)reach[i][d]=merge(reach[i][d],shift(reach[i][d-1],A[i]));}
 for(int i=0;i<n;i++){int a=A[i],na=mul[4][a];ban[i]=shift(forbidden,na);setbit(ban[i],na);banEarly[i]=ban[i];setbit(banEarly[i],add[S][na]);for(int j=0;j<n;j++){int t=add[a][A[j]];if(t&&!testbit(forbidden,t)&&t!=S)adj[i]|=1ull<<j;}}
 Bits b{};setbit(b,0);dfs(0,b,0,(1ull<<n)-1);}
 void dfs(int depth,const Bits&b,int sum,uint64_t m){visit[depth]++;int left=13-depth;if(left==0){if(sum==S)passed++;return;}if(!m)return;int first=__builtin_ctzll(m);if(!testbit(reach[first][left],add[S][mul[4][sum]]))return;
 uint64_t mm=m,good=0;int capacity=0;array<bool,625>seen{};while(mm){int i=__builtin_ctzll(mm);mm&=mm-1;int a=A[i],l=line[a];if(cnt[l]==4||intersects(b,left==1?ban[i]:banEarly[i]))continue;good|=1ull<<i;if(!seen[l]){seen[l]=true;capacity+=4-cnt[l];}}
 if(capacity<left)return;
 if(left==1){int a=add[S][mul[4][sum]];auto it=lower_bound(A.begin(),A.end(),a);if(it!=A.end()&&*it==a&&(good>>(it-A.begin())&1))dfs(13,b,S,0);return;}
 while(good){int i=__builtin_ctzll(good),a=A[i],l=line[a];if(!testbit(reach[i][left],add[S][mul[4][sum]]))break;uint64_t rem=good&adj[i];good&=good-1;cnt[l]++;Bits bb=merge(b,shift(b,a));dfs(depth+1,bb,add[sum][a],rem);cnt[l]--;}
 }
};
int main(int argc,char**argv){init();auto O=census();int start=argc>1?atoi(argv[1]):0,stop=argc>2?atoi(argv[2]):31,o=0;for(auto y:O){int idx=o++;if(idx<start||idx>=stop)continue;Search s;s.A=pair_domain(y);for(int x:y)s.S=add[s.S][mul[3][x]];for(int mask=1;mask<4095;mask++){int b=0,v=0;for(int i=0;i<12;i++)if(mask>>i&1){b^=4+i;v=add[v][mul[4][y[i/2]]];}if(!b)setbit(s.forbidden,v);}assert(!testbit(s.forbidden,0)&&!testbit(s.forbidden,s.S));s.run();cout<<idx<<" labels";for(int x:y)cout<<' '<<x;cout<<" domain "<<s.A.size()<<" visits";for(auto n:s.visit)cout<<' '<<n;cout<<" survivors "<<s.passed<<endl;assert(!s.passed);}cout<<"PASS selected orbit interval ["<<start<<','<<stop<<")\n";}
