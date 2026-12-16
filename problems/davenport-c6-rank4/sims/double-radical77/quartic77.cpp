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
using namespace std;
using Vec=vector<int>;using U=unsigned __int128;
struct P{U a[5]{};};
P operator+(const P& x,const P& y){P z;U x0=~(x.a[1]|x.a[2]|x.a[3]|x.a[4]),y0=~(y.a[1]|y.a[2]|y.a[3]|y.a[4]);for(int k=1;k<5;++k){z.a[k]=(x0&y.a[k])|(x.a[k]&y0);for(int i=1;i<5;++i){int j=(k+5-i)%5;if(j)z.a[k]|=x.a[i]&y.a[j];}}return z;}
P mul(const P& x,int k){P z;for(int i=1;i<5;++i)if(k)z.a[(i*k)%5]=x.a[i];return z;}
U bits(const P& x){return x.a[1]|x.a[2]|x.a[3]|x.a[4];}
int coeff(const P& x,int i){for(int k=1;k<5;++k)if((x.a[k]>>i)&1)return k;return 0;}
int inv(int x){return x==1?1:x==2?3:x==3?2:4;}
int lowbit(U b){uint64_t x=(uint64_t)b;return x?__builtin_ctzll(x):64+__builtin_ctzll((uint64_t)(b>>64));}
struct PS{int n,rank=0;array<P,80> p{};U occupied=0;PS(int n):n(n){};bool add(P x){while(U b=bits(x)){int i=lowbit(b);if(i==n)return false;assert(i<n);int a=coeff(x,i);if(!((occupied>>i)&1)){p[i]=mul(x,inv(a));occupied|=U(1)<<i;++rank;return true;}x=x+mul(p[i],5-a);}return true;}};
int ad[625][625],neg[625],half[625];array<int,4> v[625];
int enc(array<int,4> x){return x[0]+5*x[1]+25*x[2]+125*x[3];}
vector<array<int,4>> mon;P ev[625];int val[625][70];vector<int> masks,odd;vector<vector<pair<int,int>>> sh[625];vector<Vec> classes;vector<int> avoid[12];
int bxor(int m){int r=0;for(int j=0;j<12;++j)if(m>>j&1)r^=j+4;return r;}int wt(int m){return __builtin_popcount((unsigned)m);}
int binom(int n,int k){if(k>n)return 0;int x=1;for(int i=1;i<=k;++i)x=x*(n-i+1)/i;return x;}
void setup(){for(int x=0;x<625;++x){int z=x;for(int&i:v[x]){i=z%5;z/=5;}auto a=v[x],c=a;for(int k=0;k<4;++k){a[k]=(5-a[k])%5;c[k]=3*c[k]%5;}neg[x]=enc(a);half[x]=enc(c);}for(int x=0;x<625;++x)for(int y=0;y<625;++y){auto a=v[x];for(int k=0;k<4;++k)a[k]=(a[k]+v[y][k])%5;ad[x][y]=enc(a);}for(int a=0;a<5;++a)for(int b=0;b<5-a;++b)for(int c=0;c<5-a-b;++c)for(int d=0;d<5-a-b-c;++d)mon.push_back({a,b,c,d});assert(mon.size()==70);for(int deg:{3,1})for(int i=0;i<70;++i)if(accumulate(mon[i].begin(),mon[i].end(),0)==deg)odd.push_back(i);assert(odd.size()==24);
 for(int x=0;x<625;++x){for(int i=0;i<70;++i){int c=1;for(int k=0;k<4;++k)for(int j=0;j<mon[i][k];++j)c=c*v[x][k]%5;val[x][i]=c;if(c)ev[x].a[c]|=U(1)<<i;}for(int i:odd){vector<pair<int,int>> row;for(int j=0;j<70;++j){int c=1;for(int k=0;k<4;++k){int a=mon[i][k],b=mon[j][k];if(b<a){c=0;break;}c=c*binom(b,a)%5;for(int l=0;l<b-a;++l)c=c*v[x][k]%5;}if(c)row.emplace_back(j,c);}sh[x].push_back(row);}}
 for(int m=0;m<4096;++m)if(!bxor(m))masks.push_back(m);assert(masks.size()==256);vector<int> dual;for(int b=0;b<16;++b){int w=0;for(int j=0;j<12;++j)if(wt(b&(j+4))%2)w|=1<<j;dual.push_back(w);}set<int> seen;for(int m=0;m<4096;++m)if(wt(m)==3&&!seen.count(m)){Vec c;for(int w:dual)if(wt(m^w)==3){c.push_back(m^w);seen.insert(m^w);}classes.push_back(c);}assert(classes.size()==116);for(int g=0;g<12;++g){int unique=0;for(int i=0;i<(int)classes.size();++i){bool ok=true;for(int m:classes[i])if(m>>g&1)ok=false;if(ok){avoid[g].push_back(i);unique+=classes[i].size()==1;}}assert(avoid[g].size()==61&&unique==21);}}
vector<P> forms(const PS& b){int k=0;vector<int> free(b.n,-1);for(int i=0;i<b.n;++i)if(!((b.occupied>>i)&1))free[i]=k++;vector<P> f(b.n);for(int i=b.n-1;i>=0;--i){if(free[i]>=0){f[i].a[1]=U(1)<<free[i];continue;}P p;int a=coeff(b.p[i],b.n);if(a)p.a[a]=U(1)<<k;for(int j=i+1;j<b.n;++j){int c=coeff(b.p[i],j);if(c)p=p+mul(f[j],5-c);}f[i]=p;}return f;}
PS base(const Vec& sum){PS s(70);array<int,625> seen{};for(int m:masks){int x=neg[sum[m]],rhs=m==0?1:0;assert(!seen[x]||seen[x]==rhs+1);if(seen[x])continue;seen[x]=rhs+1;P p=ev[x];if(rhs)p.a[rhs]|=U(1)<<70;assert(s.add(p));}return s;}
bool even_center(const vector<P>& f,int nf,int c){PS sys(nf);for(const auto& row:sh[c]){P p;for(auto [i,k]:row)p=p+mul(f[i],k);if(!sys.add(p))return false;}return true;}
int main(int argc,char**argv){setup();assert(argc>=3);ifstream in(argv[1]);assert(in);ofstream out(argv[2]);assert(out);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):9999;string line;int n=0;long long origCount[3]{},origTypes[3]{},newCount[3]{};map<int,int> newHist;while(getline(in,line)){int id=n++;if(id<start||id>=end)continue;istringstream s(line);string h;s>>h;assert(h=="Y");Vec y(12);for(int& x:y)s>>x;assert(s);Vec sum(4096);for(int m=1;m<4096;++m){int j=__builtin_ctz((unsigned)m);sum[m]=ad[sum[m&(m-1)]][y[j]];}int S=neg[sum[4095]];set<int> F;for(int m:masks)if(m&&m!=4095)F.insert(neg[sum[m]]);assert(S&&!F.count(S)&&!F.count(0));map<int,int> endpoints;for(int g=0;g<12;++g){int k;s>>k;Vec E(k);for(int& x:E)s>>x;for(int x:E)for(int z:E){int a=ad[x][z];if(a&&a!=S&&!F.count(a)&&!F.count(ad[S][neg[a]]))endpoints[a]|=1<<g;}}assert(s);
 auto b=base(sum);vector<P> diff(4096);for(int m=0;m<4096;++m)if(wt(m)==4){P p;for(int a=m;;a=(a-1)&m){p=p+mul(ev[sum[a]],wt(a)%2?4:1);if(!a)break;}diff[m]=p;}
 map<int,int> orig,now;long long nt=0;int mode=id<31?0:id<165?1:2;for(int g=0;g<12;++g){PS q=b;bool ok=true;for(int j:avoid[g]){if(mode==0&&classes[j].size()!=1)continue;P p;for(int t:classes[j])p=p+diff[t|(1<<g)];p.a[3]|=U(1)<<70;if(!q.add(p)){ok=false;break;}}if(!ok)continue;auto f=forms(q);for(int a=1;a<625;++a){bool eligible=a!=S&&!F.count(a)&&!F.count(ad[S][neg[a]]);if(mode&&!eligible)continue;if(even_center(f,70-q.rank,half[ad[S][neg[a]]])){orig[a]|=1<<g;++nt;if(eligible&&(endpoints[a]>>g&1))now[a]|=1<<g;}}if(mode==0){for(int j:avoid[g])if(classes[j].size()!=1){P p;for(int t:classes[j])p=p+diff[t|(1<<g)];p.a[3]|=U(1)<<70;if(!q.add(p)){ok=false;break;}}if(!ok){for(auto it=now.begin();it!=now.end();){it->second&=~(1<<g);if(!it->second)it=now.erase(it);else ++it;}continue;}auto f2=forms(q);for(auto it=now.begin();it!=now.end();){if((it->second>>g&1)&&!even_center(f2,70-q.rank,half[ad[S][neg[it->first]]]))it->second&=~(1<<g);if(!it->second)it=now.erase(it);else ++it;}}}
 origCount[mode]+=orig.size();origTypes[mode]+=nt;newCount[mode]+=now.size();++newHist[now.size()];out<<id<<" "<<S<<" "<<F.size();for(int x:F)out<<" "<<x;out<<" "<<now.size();for(auto [x,t]:now)out<<" "<<x<<" "<<t;out<<"\n";cerr<<"case "<<id<<" old "<<orig.size()<<" types "<<nt<<" combined "<<now.size()<<"\n";}
 cerr<<"old ";for(int i=0;i<3;++i)cerr<<origCount[i]<<","<<origTypes[i]<<";";cerr<<" new ";for(auto x:newCount)cerr<<x<<",";cerr<<" hist ";for(auto [k,v]:newHist)cerr<<k<<":"<<v<<",";cerr<<"\n";
}
