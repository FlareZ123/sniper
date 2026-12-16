// Exhaustive classification of normalized third rows above saturated pairs of
// full scattered rank-m F_q-linear graph blocks. Tested q=3,m=4/5; q=4/5,m=4.
// This is an exact search, not a random test. See accompanying proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <functional>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
#ifndef DEGREE
#define DEGREE 4
#endif
#ifndef BASE
#define BASE 3
#endif
constexpr int q=BASE,m=DEGREE;
constexpr int p=q==4?2:q;
constexpr int total=m*(q==4?2:1);
constexpr int ipow(int a,int b){int r=1;while(b--)r*=a;return r;}
constexpr int Q=ipow(q,m);
#if BASE==3 && DEGREE==4
constexpr array<int,total> poly={2,1,0,0};
#elif BASE==3 && DEGREE==5
constexpr array<int,total> poly={1,0,0,0,2};
#elif BASE==4 && DEGREE==4
constexpr array<int,total> poly={1,1,0,1,1,0,0,0};
#elif BASE==5 && DEGREE==4
constexpr array<int,total> poly={1,0,1,1};
#else
#error Supply a monic degree-m modulus.
#endif
using Vec=array<int,Q>;
using Coeff=array<int,m>;
using Pair=array<int,2>;
int add[Q][Q],mul[Q][Q],neg[Q],inv[Q],frobenius[m][Q],representative[Q];
int basis[m],baseElements[q],primeBasis[total];
array<int,m> digits[Q];array<int,total> primeDigits[Q];
vector<int> lines,stage[m];vector<Pair> spaces;
int add0(int a,int b){int r=0;for(int i=0;i<total;i++)r+=primeBasis[i]*((primeDigits[a][i]+primeDigits[b][i])%p);return r;}
int mul0(int a,int b){int c[2*total-1]={};for(int i=0;i<total;i++)for(int j=0;j<total;j++)c[i+j]=(c[i+j]+primeDigits[a][i]*primeDigits[b][j])%p;
 for(int i=2*total-2;i>=total;i--)for(int j=0;j<total;j++)c[i-total+j]=(c[i-total+j]+(p-poly[j])*c[i])%p;
 int r=0;for(int i=0;i<total;i++)r+=primeBasis[i]*c[i];return r;}
int pw(int a,int n){int r=1;for(;n;n/=2,a=mul[a][a])if(n%2)r=mul[r][a];return r;}
int sub(int a,int b){return add[a][neg[b]];}
int divide(int a,int b){assert(b);return mul[a][inv[b]];}
void setup(){for(int i=0;i<total;i++)primeBasis[i]=ipow(p,i);for(int a=0;a<Q;a++){int w=a;for(int i=0;i<total;i++,w/=p)primeDigits[a][i]=w%p;}
for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){add[a][b]=add0(a,b);mul[a][b]=mul0(a,b);}
int nb=0;
for(int a=0;a<Q;a++){neg[a]=mul[a][p-1];if(a){inv[a]=pw(a,Q-2);assert(mul[a][inv[a]]==1);}frobenius[0][a]=a;for(int i=1;i<m;i++)frobenius[i][a]=pw(frobenius[i-1][a],q);assert(pw(frobenius[m-1][a],q)==a);if(pw(a,q)==a){assert(nb<q);baseElements[nb++]=a;}}assert(nb==q&&baseElements[0]==0&&baseElements[1]==1);
// Construct a basis of K over its unique order-q subfield and store all
// base-field coordinates. The field representation itself is over F_p.
vector<int> span={0};bool inSpan[Q]={};inSpan[0]=true;
for(int j=0;j<m;j++){int b=1;while(b<Q&&inSpan[b])b++;assert(b<Q);basis[j]=b;auto old=span;for(int c=1;c<q;c++)for(int x:old){int y=add[x][mul[baseElements[c]][b]];assert(!inSpan[y]);inSpan[y]=true;digits[y]=digits[x];digits[y][j]=c;span.push_back(y);}}assert(span.size()==Q);
for(int a=1;a<Q;a++){int j=0;while(!digits[a][j])j++;representative[a]=mul[a][inv[baseElements[digits[a][j]]]];if(representative[a]==a){lines.push_back(a);int k=m-1;while(!digits[a][k])k--;stage[k].push_back(a);}}
set<vector<int>> seen;for(int x:lines)for(int y:lines)if(x<y){vector<int> s={y};for(int c=0;c<q;c++)s.push_back(representative[add[x][mul[baseElements[c]][y]]]);sort(s.begin(),s.end());if(seen.insert(s).second)spaces.push_back({x,y});}assert(lines.size()==size_t((Q-1)/(q-1)));assert(spaces.size()==size_t((uint64_t(Q-1)*(Q-q))/((q*q-1)*(q*q-q))));}
// For each base-field 2-space, store one basis (x,y) and the coefficients
// recovering its K-plane z=A*X+B*Y from z(x),z(y).
struct PlaneSolver{int x,y,a1,a2,b1,b2;};
vector<PlaneSolver> solvers(const Vec&second){vector<PlaneSolver> out;for(auto p:spaces){int x=p[0],y=p[1],d=sub(mul[x][second[y]],mul[y][second[x]]);assert(d);out.push_back({x,y,divide(second[y],d),neg[divide(second[x],d)],neg[divide(y,d)],divide(x,d)});}return out;}
// Every two F_q-independent parameters give independent first-two coordinates.
// A duplicate plane for distinct 2-spaces is exactly a forbidden 3-space.
vector<unsigned> seenPlane(Q*Q);unsigned timestamp=0;
bool getplanes(const vector<PlaneSolver>&sol,const Vec&third,vector<Pair>&ps){ps.clear();++timestamp;assert(timestamp);for(auto p:sol){int u=third[p.x],v=third[p.y];int a=add[mul[p.a1][u]][mul[p.a2][v]],b=add[mul[p.b1][u]][mul[p.b2][v]];if(seenPlane[Q*a+b]==timestamp)return false;seenPlane[Q*a+b]=timestamp;ps.push_back({a,b});}return true;}
int evalplane(Pair p,int x,int y){return add[mul[p[0]][x]][mul[p[1]][y]];}
int eval(Coeff c,int x){int a=0;for(int i=0;i<m;i++)a=add[a][mul[c[i]][frobenius[i][x]]];return a;}
struct Row{Vec f,g;Coeff fc,gb;};
// f normalized by subtracting common first/second rows and scaling the third.
// Enumerate all points of PG(m-3,K), with first nonzero remaining coefficient 1.
vector<Coeff> normalized(int s){vector<int> rest;for(int i=1;i<m;i++)if(i!=s)rest.push_back(i);vector<Coeff> out;for(int j=0;j<int(rest.size());j++){int n=ipow(Q,int(rest.size())-1-j);for(int x=0;x<n;x++){Coeff c{};c[rest[j]]=1;int w=x;for(int k=j+1;k<int(rest.size());k++,w/=Q)c[rest[k]]=w%Q;out.push_back(c);}}return out;}
vector<Row> findrows(int s,int t,int b){Vec su{},sv{};for(int x=0;x<Q;x++){su[x]=frobenius[s][x];sv[x]=mul[b][frobenius[t][x]];}auto us=solvers(su),vs=solvers(sv);vector<Row> rows;uint64_t uvalid=0,nonempty=0,totalcalls[m+1]={},candidates=0,validv=0;auto fc=normalized(s);for(auto c:fc){Row r{};r.fc=c;for(int x:lines)r.f[x]=eval(c,x);vector<Pair> up,vp;if(!getplanes(us,r.f,up))continue;uvalid++;bool allowed[Q][Q];vector<int> vals[Q];bool okay=true;for(int x:lines){fill(allowed[x],allowed[x]+Q,true);for(auto h:up)allowed[x][evalplane(h,x,sv[x])]=false;for(int v=0;v<Q;v++)if(allowed[x][v])vals[x].push_back(v);if(vals[x].empty()){okay=false;break;}}if(!okay)continue;nonempty++;
// Choose images of the standard F_q-basis, rejecting every forbidden line as
// soon as its highest nonzero basis coordinate has been assigned.
function<void(int)> search=[&](int k){totalcalls[k]++;if(k==m){candidates++;if(!getplanes(vs,r.g,vp))return;validv++;for(auto h:vp)for(int x:lines)if(r.f[x]==evalplane(h,x,su[x]))return;rows.push_back(r);return;}int x=basis[k];for(int v:vals[x]){r.gb[k]=v;bool ok=true;for(int z:stage[k]){int h=0;for(int j=0;j<=k;j++)h=add[h][mul[baseElements[digits[z][j]]][r.gb[j]]];if(!allowed[z][h]){ok=false;break;}r.g[z]=h;}if(ok)search(k+1);}};search(0);
}
cout<<"s="<<s<<" t="<<t<<" b="<<b<<" norm="<<pw(b,(Q-1)/(q-1))<<" f="<<fc.size()<<" U-valid="<<uvalid<<" nonempty="<<nonempty<<" calls=";for(auto v:totalcalls)cout<<v<<",";cout<<" candidates="<<candidates<<" V-valid="<<validv<<" rows="<<rows.size()<<endl;return rows;}
int main(){
 setup();
 int H=(Q-1)/(q-1);vector<int> bs(q);
 for(int x=1;x<Q;x++){
  int n=pw(x,H);int j=find(baseElements,baseElements+q,n)-baseElements;
  assert(1<=j&&j<q);if(!bs[j])bs[j]=x;
 }
 for(int s=1;s*2<=m;s++)if(gcd(s,m)==1){
  set<Coeff> common;
  bool first=true;
  for(int n=2;n<q;n++){
   assert(bs[n]);set<Coeff> supported;
   for(int t=1;t<m;t++)if(gcd(t,m)==1){
    auto rows=findrows(s,t,bs[n]);
    if(t!=s)assert(rows.empty()); // stronger observed rigidity, not required
    for(auto &r:rows)supported.insert(r.fc);
    cout<<"  distinct f="<<supported.size()<<" (running union over t for this norm)\n";
   }
   if(first){common=supported;first=false;}
   else{set<Coeff> inter;set_intersection(common.begin(),common.end(),supported.begin(),supported.end(),inserter(inter,inter.end()));common.swap(inter);}
  }
  Coeff plus{},minus{};plus[2*s%m]=1;minus[m-s]=1;
  set<Coeff> expected={plus,minus};assert(common==expected);
  cout<<"s="<<s<<" all norm classes: common normalized f count="<<common.size()<<"; exponent supports="<<2*s%m<<","<<m-s<<" PASS\n";
 }
 cout<<"PASS q="<<q<<" m="<<m<<": no saturated mixed boundary S=m-1\n";
}
