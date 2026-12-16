#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstring>
#include <sstream>
#include <cstdint>
#include <random>
#include <set>
using namespace std;
constexpr int P=11,H=P-1,STATES=P*P*P;
using A=array<int,P>;using Pair=pair<int,int>;using C=array<Pair,P>;
struct Opt{int a,b,k;};
vector<Opt> opts[P+1][P+1];
int ix(int a,int b,int k){return (a*P+b)*P+k;}
void init(){vector<array<int,4>> pool[P+1];for(int s=0;s<=P;s++)for(int a=0;a<=s;a++)if(a!=1)for(int b=0;b<=s-a;b++)if(b!=1)
 for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++)if(ra+rb<=H)pool[s].push_back({min(H,ra*(a-ra)),min(H,rb*(b-rb)),ra+rb,s-a-b});
 for(int s=0;s<=P;s++)for(int d=0;d<=P;d++){
 int best[STATES];fill(best,best+STATES,-1);for(auto a:pool[s])for(auto b:pool[d])if(a[2]+b[2]<=H){int id=ix(min(H,a[0]+b[0]),min(H,a[1]+b[1]),a[2]+b[2]);best[id]=max(best[id],a[3]+b[3]);}
 bool ok[STATES]{};for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)if(best[ix(a,b,k)]>=0)for(int t=0;t<=best[ix(a,b,k)]&&k+t<=H;t++)ok[ix(a,b,k+t)]=1;
 for(int k=0;k<=H;k++)for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)if(ok[ix(a,b,k)]){bool dom=false;for(int x=a;x<=H&&!dom;x++)for(int y=b;y<=H;y++)if((x!=a||y!=b)&&ok[ix(x,y,k)]){dom=true;break;}if(!dom)opts[s][d].push_back({a,b,k});}
 }}
uint16_t rot(uint16_t x,int r){return ((x<<r)|(x>>(P-r)))&((1<<P)-1);}
bool dp(C c,int target){uint16_t old[STATES]{},next[STATES];old[0]=1;for(int j=0;j<P;j++){auto [s,d]=c[j];if(!s&&!d)continue;memset(next,0,sizeof next);for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)if(old[ix(a,b,k)]){auto mask=old[ix(a,b,k)];for(auto o:opts[s][d])if(k+o.k<=H){int id=ix(min(H,a+o.a),min(H,b+o.b),k+o.k);next[id]|=rot(mask,j*o.k%P);}}for(int k=2;k<=H;k++)if(next[ix(H,H,k)]&(1<<target))return true;memcpy(old,next,sizeof old);}return false;}
vector<pair<C,int>> reserves(C c){vector<pair<C,int>> v;for(int j=-1;j<P;j++)for(int l=0;l<2;l++){int r=max(0,j),n=j<0?1:2;C x=c;int &z=l?x[r].second:x[r].first;if(z>=n){z-=n;v.push_back({x,j});}}return v;}
bool test(C c){for(auto [x,j]:reserves(c))if(dp(x,j<0?0:(P-j)%P))return true;return false;}
bool canonical(const C&c){for(int u=2;u<P;u++){for(int j=1;j<P;j++){auto x=c[(j*u)%P];if(x<c[j])return false;if(x>c[j])break;}}return true;}
vector<A> certificates(C c){vector<A> ans;set<A> seen;mt19937 gen(131);
 for(auto [x,r]:reserves(c)){
  bool suff[P+1][STATES]{};for(int k=0;k<=H;k++)suff[P][ix(0,0,k)]=1;
  for(int j=P-1;j>=0;j--)for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)for(auto o:opts[x[j].first][x[j].second])if(o.k<=k&&suff[j+1][ix(max(0,a-o.a),max(0,b-o.b),k-o.k)]){suff[j][ix(a,b,k)]=1;break;}
  if(!suff[0][ix(H,H,H)])continue;
  for(int rep=0;rep<256;rep++){A k{};int a=H,b=H,h=H;for(int j=0;j<P;j++){const Opt* sel=nullptr;unsigned n=0;for(auto &o:opts[x[j].first][x[j].second])if(o.k<=h&&suff[j+1][ix(max(0,a-o.a),max(0,b-o.b),h-o.k)]){++n;if(gen()%n==0)sel=&o;}if(!sel)abort();k[j]=sel->k;a=max(0,a-sel->a);b=max(0,b-sel->b);h-=sel->k;}if(r>=0)k[r]++;if(seen.insert(k).second)ans.push_back(k);}
 }return ans;}
bool quick(const C&c,const vector<A>&v){array<pair<Pair,int>,P-1> p;for(int j=1;j<P;j++)p[j-1]={c[j],j};sort(p.begin(),p.end());A lab{};for(int j=1;j<P;j++)lab[j]=p[j-1].second;for(auto &z:v){int sum=0;for(int j=1;j<P;j++)sum+=lab[j]*z[j];if(sum%P==0)return true;}return false;}
int main(){init();string row;long long n=0,fail=0,slow=0;while(getline(cin,row)){if(row.find(';')==string::npos)continue;for(char&x:row)if(x==','||x==';')x=' ';istringstream ss(row);C a;for(auto&x:a)if(!(ss>>x.first)||x.first<0||x.first>P)return 3;for(auto&x:a)if(!(ss>>x.second)||x.second<0||x.second>P)return 3;sort(a.begin()+1,a.end());auto cert=certificates(a);long long nn=0,ff=0,ns=0;do{if(!canonical(a))continue;++nn;if(quick(a,cert))continue;++ns;if(!test(a)){++ff;for(auto x:a)cout<<x.first<<",";cout<<";";for(auto x:a)cout<<x.second<<",";cout<<"\n";}}while(next_permutation(a.begin()+1,a.end()));n+=nn;fail+=ff;slow+=ns;cerr<<"hist labelings "<<nn<<" fail "<<ff<<" slow "<<ns<<" cert "<<cert.size()<<" total "<<n<<" / "<<fail<<"\n";}cerr<<"FINAL "<<n<<" / "<<fail<<" slow "<<slow<<"\n";}
