// Literal 14-column even-quartic deletion filter for seven large-domain A77 cases.
// Independent application of A12's joint-deletion idea; no global pair search.
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <vector>
using namespace std;using U=uint64_t;using V=array<int,4>;
struct Row{U b[5]{};};U nz(const Row&r){return r.b[1]|r.b[2]|r.b[3]|r.b[4];}int get(const Row&r,int j){for(int c=1;c<5;c++)if(r.b[c]>>j&1)return c;return 0;}
Row scale(const Row&r,int c){Row z;for(int a=1;a<5;a++)if(c)z.b[a*c%5]=r.b[a];return z;}
Row addrow(const Row&r,const Row&s){Row z;U a[5],b[5];a[0]=~nz(r);b[0]=~nz(s);for(int c=1;c<5;c++)a[c]=r.b[c],b[c]=s.b[c];for(int c=1;c<5;c++)for(int d=0;d<5;d++)z.b[c]|=a[d]&b[(c+5-d)%5];return z;}
const int inv[5]={0,1,3,2,4};struct Sys{array<Row,46> p{};bool add(Row r){while(U b=nz(r)){int j=__builtin_ctzll(b);if(j==46)return false;assert(j<46);int a=get(r,j);if(!nz(p[j])){p[j]=scale(r,inv[a]);return true;}r=addrow(r,scale(p[j],5-a));}return true;}};
int ad[625][625],neg[625],half[625];V v[625];int enc(V x){return x[0]+5*x[1]+25*x[2]+125*x[3];}Row ev[625];vector<V> mon;vector<int> masks[16];
void setup(){for(int a=0;a<625;a++){int z=a;for(int&x:v[a])x=z%5,z/=5;V n=v[a],h=n;for(int j=0;j<4;j++)n[j]=(5-n[j])%5,h[j]=3*h[j]%5;neg[a]=enc(n);half[a]=enc(h);}for(int a=0;a<625;a++)for(int b=0;b<625;b++){V c=v[a];for(int j=0;j<4;j++)c[j]=(c[j]+v[b][j])%5;ad[a][b]=enc(c);}for(int i=0;i<5;i++)for(int j=0;j<5-i;j++)for(int k=0;k<5-i-j;k++)for(int l=0;l<5-i-j-k;l++)if((i+j+k+l)%2==0)mon.push_back({i,j,k,l});assert(mon.size()==46);for(int a=0;a<625;a++)for(int j=0;j<46;j++){int c=1;for(int k=0;k<4;k++)for(int n=0;n<mon[j][k];n++)c=c*v[a][k]%5;if(c)ev[a].b[c]|=U(1)<<j;}for(int m=0;m<4096;m++){int t=0;for(int j=0;j<12;j++)if(m>>j&1)t^=j+4;masks[t].push_back(m);}for(auto&c:masks)assert(c.size()==256);}
int main(int argc,char**argv){setup();assert(argc==4);ifstream f(argv[1]),d(argv[2]);ofstream o(argv[3]);assert(f&&d&&o);string a,b;int i=0;set<int> big{1,9,15,31,77,81,131};while(getline(f,a)){assert(getline(d,b));int id=i++;if(!big.count(id)){o<<b<<'\n';continue;}istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&t:y)x>>t;array<set<int>,12>E;for(int g=0;g<12;g++){int n;x>>n;for(int j=0,t;j<n;j++){x>>t;E[g].insert(t);}}int j,S,n;z>>j>>S>>n;assert(j==id);vector<int> F(n);for(int&t:F)z>>t;z>>n;map<int,int> D;for(int k=0;k<n;k++){int t,m;z>>t>>m;D[t]=m;}assert(z);array<int,4096> sum{},vv{};for(int m=1;m<4096;m++){int j=__builtin_ctz((unsigned)m);sum[m]=ad[sum[m&(m-1)]][y[j]];}assert(neg[sum[4095]]==S);for(int m=0;m<4096;m++)vv[m]=ad[half[sum[4095]]][neg[sum[m]]];map<int,int> out;long long splits=0,passed=0;for(auto [a,bits]:D){Sys p;int t=half[a];bool ok=true;for(int m:masks[0]){Row r=ev[ad[vv[m]][t]];if(!m)r.b[1]|=U(1)<<46;if(!p.add(r)){ok=false;break;}}if(!ok)continue;for(int g=0;g<12;g++)if(bits>>g&1)for(int u:E[g]){int w=ad[a][neg[u]];if(w<u||!E[g].count(w))continue;++splits;Sys q=p;bool yes=true;int c=ad[t][neg[u]];for(int m:masks[g+4])if(!q.add(ev[ad[vv[m]][c]])){yes=false;break;}if(yes){++passed;out[a]|=1<<g;}}}o<<id<<' '<<S<<' '<<F.size();for(int x:F)o<<' '<<x;o<<' '<<out.size();for(auto [a,t]:out)o<<' '<<a<<' '<<t;o<<'\n';cerr<<id<<" "<<D.size()<<" -> "<<out.size()<<" splits "<<splits<<" passed "<<passed<<'\n';}assert(i==522&&!getline(d,b));}
