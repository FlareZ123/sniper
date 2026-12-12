// Common 12-factor + shared covariance, tested using three centered cubics only.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <vector>
using namespace std; using U=uint64_t; using V=array<int,4>;
struct Row{U b[5]{};};
U nz(const Row&r){return r.b[1]|r.b[2]|r.b[3]|r.b[4];}
int coeff(const Row&r,int j){for(int c=1;c<5;c++)if(r.b[c]>>j&1)return c;return 0;}
void put(Row&r,int j,int c){assert(c>=0&&c<5);if(c)r.b[c]|=U(1)<<j;}
Row scale(const Row&r,int c){Row z;for(int a=1;a<5;a++)if(c)z.b[a*c%5]=r.b[a];return z;}
Row addrow(const Row&r,const Row&s){Row z;U a[5],b[5];a[0]=~nz(r);b[0]=~nz(s);for(int c=1;c<5;c++)a[c]=r.b[c],b[c]=s.b[c];for(int c=1;c<5;c++)for(int d=0;d<5;d++)z.b[c]|=a[d]&b[(c+5-d)%5];return z;}
const int inv[5]={0,1,3,2,4};const int fac[5]={1,1,2,1,4};
template<int N>struct Sys{array<Row,N> p{};bool add(Row r){while(U b=nz(r)){int j=__builtin_ctzll(b);if(j==N)return false;assert(j<N);int a=coeff(r,j);if(!nz(p[j])){p[j]=scale(r,inv[a]);return true;}r=addrow(r,scale(p[j],5-a));}return true;}vector<Row> rows()const{vector<Row> s;for(auto&r:p)if(nz(r))s.push_back(r);return s;}};
int ad[625][625],neg[625],half[625],deg[625],idx[625];V v[625];vector<int> mons[17],masks;
int enc(V x){return x[0]+5*x[1]+25*x[2]+125*x[3];}Row evals[625];array<array<Row,24>,625> map24;
int diff(int a,int b){V x=v[a];for(int j=0;j<4;j++){x[j]-=v[b][j];if(x[j]<0)return -1;}return enc(x);}
int pow5(int a,int k){int n=1;for(int j=0;j<k;j++)n=n*a%5;return n;}
void setup(){
 for(int a=0;a<625;a++){int z=a;for(int&x:v[a])x=z%5,z/=5;deg[a]=accumulate(v[a].begin(),v[a].end(),0);idx[a]=mons[deg[a]].size();mons[deg[a]].push_back(a);V n=v[a],h=n;for(int j=0;j<4;j++)n[j]=(5-n[j])%5,h[j]=3*h[j]%5;neg[a]=enc(n);half[a]=enc(h);}
 assert(mons[12].size()==35&&mons[13].size()==20&&mons[14].size()==10);const int p[]={1,5,25,125};
 for(int a=0;a<625;a++)for(int b=0;b<625;b++){V c=v[a];for(int j=0;j<4;j++)c[j]=(c[j]+v[b][j])%5;ad[a][b]=enc(c);}
 for(int a=0;a<625;a++){
  // Coefficient P_m contributes to Q3 at the complementary cubic monomial.
  for(int j=0;j<20;j++){int b=624-mons[13][j],c=1;for(int k=0;k<4;k++)c=c*pow5(v[a][k],v[b][k])*inv[fac[v[b][k]]]%5;put(evals[a],j,c);}
  for(int j=0;j<4;j++)put(evals[a],20+j,v[a][j]);
  // Q3 top product P=F*L_a.
  for(int j=0;j<20;j++){int m=mons[13][j];for(int k=0;k<4;k++)if(v[m][k])put(map24[a][j],idx[m-p[k]],v[a][k]);}
  // Q1=4 times the coefficient of G*L_a+F*L_a^3, G=F*sum other L_b^2.
  for(int j=0;j<4;j++){int m=624-p[j];for(int k=0;k<4;k++)if(v[m][k])put(map24[a][20+j],35+idx[m-p[k]],4*v[a][k]%5);
   for(int h=0;h<35;h++){int b=diff(m,mons[12][h]);if(b<0)continue;assert(deg[b]==3);int c=4;for(int k=0;k<4;k++)c=c*pow5(v[a][k],v[b][k])*inv[fac[v[b][k]]]%5;put(map24[a][20+j],h,c);}}
 }
 for(int m=0;m<4096;m++){int t=0;for(int j=0;j<12;j++)if(m>>j&1)t^=j+4;if(!t)masks.push_back(m);}assert(masks.size()==256);
}
vector<Row> moments(array<int,12> y,int g){
 array<int,4096> sum{};for(int m=1;m<4096;m++){int j=__builtin_ctz((unsigned)m);sum[m]=ad[sum[m&(m-1)]][y[j]];}
 Sys<24> s;int n=0;for(int m:masks){if(g>=0&&(m>>g&1))continue;n++;Row r=evals[ad[half[sum[4095]]][neg[sum[m]]]];if(!m)put(r,24,1);if(m==4095)put(r,24,4);assert(s.add(r));}assert(n==(g<0?256:128));return s.rows();
}
Row transform(const Row&r,int a){Row x;put(x,45,coeff(r,24));for(int c=1;c<5;c++){U b=r.b[c]&((U(1)<<24)-1);while(b){int j=__builtin_ctzll(b);b&=b-1;x=addrow(x,scale(map24[a][j],c));}}return x;}
bool impose(Sys<45>&s,const vector<Row>&r,int a){if(!a)return false;for(auto&x:r)if(!s.add(transform(x,a)))return false;return true;}
int main(int argc,char**argv){setup();assert(argc==6);ifstream f(argv[1]),d(argv[2]),ids(argv[4]);ofstream o(argv[3]),od(argv[5]);assert(f&&d&&ids&&o&&od);set<int> R;for(int i;ids>>i;)R.insert(i);string a,b;int i=0;
 while(getline(f,a)){assert(getline(d,b));int id=i++;if(!R.count(id)){o<<b<<'\n';od<<a<<'\n';continue;}istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&t:y)x>>t;array<set<int>,12>E,ER;for(int g=0;g<12;g++){int n;x>>n;for(int j=0,t;j<n;j++){x>>t;E[g].insert(t);}ER[g].insert(y[g]);}int j,S,n;z>>j>>S>>n;assert(j==id);vector<int> F(n);for(int&t:F)z>>t;z>>n;map<int,int>D;for(int k=0;k<n;k++){int t,m;z>>t>>m;D[t]=m;}assert(z);
  auto initial=moments(y,-1);vector<Sys<45>> base(625);array<bool,625> baseok{};for(auto [t,bits]:D)baseok[t]=impose(base[t],initial,t);
  map<int,int> out;long long splits=0,passed=0,basefail=0;
  for(int g=0;g<12;g++){map<int,vector<Row>> mm;for(int t:E[g]){auto yy=y;yy[g]=t;mm[t]=moments(yy,g);}long long sp=0,pa=0;
   for(auto [t,bits]:D)if(bits>>g&1){if(!baseok[t]){basefail++;continue;}for(int u:E[g]){int w=ad[t][neg[u]];if(w<u||!E[g].count(w))continue;++splits;++sp;Sys<45> q=base[t];if(!impose(q,mm[u],ad[y[g]][w]))continue;if(!impose(q,mm[w],ad[y[g]][u]))continue;++passed;++pa;out[t]|=1<<g;ER[g].insert(u);ER[g].insert(w);}}
   cerr<<id<<" g "<<g<<" endpoints "<<E[g].size()<<" -> "<<ER[g].size()<<" splits "<<sp<<" pass "<<pa<<'\n';
  }
  o<<id<<' '<<S<<' '<<F.size();for(int x:F)o<<' '<<x;o<<' '<<out.size();for(auto [t,bits]:out)o<<' '<<t<<' '<<bits;o<<'\n';od<<"Y";for(int t:y)od<<' '<<t;for(auto&dd:ER){od<<' '<<dd.size();for(int t:dd)od<<' '<<t;}od<<'\n';cerr<<"CASE "<<id<<" "<<D.size()<<" -> "<<out.size()<<" splits "<<splits<<" pass "<<passed<<" basefail "<<basefail<<'\n';
 }
 assert(i==522&&!getline(d,b));
}
