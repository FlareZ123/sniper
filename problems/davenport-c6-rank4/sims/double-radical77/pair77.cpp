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
using Vec=vector<int>;
struct P{uint64_t a[5]{};};
P operator+(const P& x,const P& y){P z;uint64_t x0=~(x.a[1]|x.a[2]|x.a[3]|x.a[4]),y0=~(y.a[1]|y.a[2]|y.a[3]|y.a[4]);for(int k=1;k<5;++k){z.a[k]=(x0&y.a[k])|(x.a[k]&y0);for(int i=1;i<5;++i){int j=(k+5-i)%5;if(j)z.a[k]|=x.a[i]&y.a[j];}}return z;}
P mul(const P& x,int k){P z;for(int i=1;i<5;++i)if(k)z.a[(i*k)%5]=x.a[i];return z;}
uint64_t bits(const P& x){return x.a[1]|x.a[2]|x.a[3]|x.a[4];}
int coeff(const P& x,int i){for(int k=1;k<5;++k)if((x.a[k]>>i)&1)return k;return 0;}
int inv(int x){return x==1?1:x==2?3:x==3?2:4;}
struct PS{int n,rank=0;array<P,64> p{};uint64_t occupied=0;PS(int n):n(n){};bool add(P x){while(uint64_t b=bits(x)){int i=__builtin_ctzll(b);if(i==n)return false;assert(i<n);int a=coeff(x,i);if(!((occupied>>i)&1)){p[i]=mul(x,inv(a));occupied|=1ULL<<i;++rank;return true;}x=x+mul(p[i],5-a);}return true;}};
int ad[625][625],neg[625],twice[625],half[625];array<int,4> v[625];
int enc(array<int,4> x){return x[0]+5*x[1]+25*x[2]+125*x[3];}
vector<array<int,4>> mon;map<array<int,4>,int> mi;vector<int> quad;int qm[10][4],qc[10][4];P ev[625];int val[625][35];vector<int> masks;
int bxor(int m){int r=0;for(int j=0;j<12;++j)if(m>>j&1)r^=j+4;return r;}
void setup(){for(int x=0;x<625;++x){int z=x;for(int&i:v[x]){i=z%5;z/=5;}auto a=v[x],b=a,c=a;for(int k=0;k<4;++k){a[k]=(5-a[k])%5;b[k]=2*b[k]%5;c[k]=3*c[k]%5;}neg[x]=enc(a);twice[x]=enc(b);half[x]=enc(c);}for(int x=0;x<625;++x)for(int y=0;y<625;++y){auto a=v[x];for(int k=0;k<4;++k)a[k]=(a[k]+v[y][k])%5;ad[x][y]=enc(a);}for(int a=0;a<4;++a)for(int b=0;b<4-a;++b)for(int c=0;c<4-a-b;++c)for(int d=0;d<4-a-b-c;++d){array<int,4> t={a,b,c,d};mi[t]=mon.size();mon.push_back(t);if(a+b+c+d==2)quad.push_back(mon.size()-1);}assert(mon.size()==35&&quad.size()==10);for(int j=0;j<10;++j)for(int k=0;k<4;++k){auto t=mon[quad[j]];++t[k];qm[j][k]=mi.at(t);qc[j][k]=t[k];}for(int x=0;x<625;++x)for(int i=0;i<35;++i){int c=1;for(int k=0;k<4;++k)for(int j=0;j<mon[i][k];++j)c=c*v[x][k]%5;val[x][i]=c;if(c)ev[x].a[c]|=1ULL<<i;}for(int m=0;m<4096;++m)if(!bxor(m))masks.push_back(m);assert(masks.size()==256);}
vector<P> forms(const PS& b){int k=0;vector<int> free(b.n,-1);for(int i=0;i<b.n;++i)if(!((b.occupied>>i)&1))free[i]=k++;vector<P> f(b.n);for(int i=b.n-1;i>=0;--i){if(free[i]>=0){f[i].a[1]=1ULL<<free[i];continue;}P p;int a=coeff(b.p[i],b.n);if(a)p.a[a]=1ULL<<k;for(int j=i+1;j<b.n;++j){int c=coeff(b.p[i],j);if(c)p=p+mul(f[j],5-c);}f[i]=p;}return f;}
PS punct(const Vec& sum,int g){PS s(35);array<int,625> seen{};for(int m:masks)if(!(m>>g&1)){int x=neg[sum[m]],rhs=m==0?1:0;assert(!seen[x]||seen[x]==rhs+1);if(seen[x])continue;seen[x]=rhs+1;P p=ev[x];if(rhs)p.a[rhs]|=1ULL<<35;assert(s.add(p));}return s;}

Vec solve_one(const PS& s,int code){Vec x(s.n);for(int i=0;i<s.n;++i)if(!((s.occupied>>i)&1)){x[i]=code%5;code/=5;}assert(!code);for(int i=s.n-1;i>=0;--i)if((s.occupied>>i)&1){int a=coeff(s.p[i],s.n);for(int j=i+1;j<s.n;++j)a-=coeff(s.p[i],j)*x[j];x[i]=(a%5+5)%5;}return x;}
int power5(int d){int q=1;while(d--)q*=5;return q;}
set<int> polynomial_first(const PS& s,int U){set<int> D;for(int z=0;z<power5(35-s.rank);++z){Vec q=solve_one(s,z);PS center(4);bool ok=true;for(int j=0;j<10&&ok;++j){P p;int a=(5-q[quad[j]])%5;if(a)p.a[a]|=1ULL<<4;for(int k=0;k<4;++k){a=qc[j][k]*q[qm[j][k]]%5;if(a)p.a[a]|=1ULL<<k;}ok=center.add(p);}if(!ok)continue;for(int u=0;u<power5(4-center.rank);++u){Vec x=solve_one(center,u);int c=x[0]+5*x[1]+25*x[2]+125*x[3],w=0;for(int i=0;i<35;++i)w+=q[i]*val[c][i];if(w%5==0)D.insert(neg[ad[U][twice[c]]]);}}return D;}
set<int> center_first(const PS& s,int U){set<int>D;auto f=forms(s);for(int c=0;c<625;++c){PS sys(35-s.rank);bool ok=true;for(int j=0;j<10&&ok;++j){P p=f[quad[j]];for(int k=0;k<4;++k){int a=qc[j][k]*v[c][k]%5;if(a)p=p+mul(f[qm[j][k]],a);}ok=sys.add(p);}if(!ok)continue;P p;for(int i=0;i<35;++i)if(val[c][i])p=p+mul(f[i],val[c][i]);if(sys.add(p))D.insert(neg[ad[U][twice[c]]]);}return D;}
int main(int argc,char**argv){setup();map<int,int> ranks,sizes,dsizes;int n=0;for(int i=1;i<argc;++i){ifstream in(argv[i]);assert(in);string line;while(getline(in,line)){istringstream s(line);string h;s>>h;assert(h=="Y");Vec y(12);for(int& x:y)s>>x;assert(s);Vec sum(4096);for(int m=1;m<4096;++m){int j=__builtin_ctz((unsigned)m);sum[m]=ad[sum[m&(m-1)]][y[j]];}int S=neg[sum[4095]];set<int> F;for(int m:masks)if(m&&m!=4095)F.insert(neg[sum[m]]);assert(S&&!F.count(S)&&!F.count(0));map<int,int> D;cout<<"Y";for(int x:y)cout<<" "<<x;for(int g=0;g<12;++g){PS s=punct(sum,g);++ranks[s.rank];int U=ad[sum[4095]][neg[y[g]]];set<int> E;if(s.rank>=32){E=polynomial_first(s,U);auto E2=center_first(s,U);assert(E==E2);}else E=center_first(s,U);assert(E.count(y[g]));++sizes[E.size()];cout<<" "<<E.size();for(int x:E)cout<<" "<<x;for(int x:E)for(int z:E){int a=ad[x][z];if(a&&a!=S&&!F.count(a)&&!F.count(ad[S][neg[a]]))D[a]|=1<<g;}}cout<<"\n";cerr.flush();++dsizes[D.size()];++n;ofstream out("/tmp/a77/pair-domains77.txt",n==1?ios::trunc:ios::app);out<<n-1<<" "<<S<<" "<<F.size();for(int x:F)out<<" "<<x;out<<" "<<D.size();for(auto [x,t]:D)out<<" "<<x<<" "<<t;out<<"\n";}}
 cerr<<"tuples "<<n<<" ranks ";for(auto [k,v]:ranks)cerr<<k<<":"<<v<<",";cerr<<"\nendpoint sizes ";for(auto [k,v]:sizes)cerr<<k<<":"<<v<<",";cerr<<"\npair sizes ";for(auto [k,v]:dsizes)cerr<<k<<":"<<v<<",";cerr<<"\n";
}