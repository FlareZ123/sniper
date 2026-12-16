// g++ -O3 -std=c++17 leaf-shadow-core-agent4.cpp -o leafcore
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <fstream>
using namespace std;
using U=uint32_t;using W=uint64_t;
const int MAX=12;
struct Graph{int n=0;array<U,MAX> g{};};
int pc(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
struct Part{int k=0;array<U,MAX> cell{};};
Part refine(const Graph& g,Part p){
 while(1){Part q;
  for(int j=0;j<p.k;j++){
   U C=p.cell[j];if(pc(C)==1){q.cell[q.k++]=C;continue;}
   array<pair<W,U>,MAX>s{};int m=0;
   for(U z=C;z;z&=z-1){U b=z&-z;int v=first(b);W a=0;
    for(int i=0;i<p.k;i++)a=(a<<4)|pc(g.g[v]&p.cell[i]);s[m++]={a,b};}
   sort(s.begin(),s.begin()+m);
   for(int i=0;i<m;i++){if(i&&s[i].first==s[i-1].first)q.cell[q.k-1]|=s[i].second;else q.cell[q.k++]=s[i].second;}
  }
  if(q.k==p.k)return q;p=q;
 }
}
W canonical_rec(const Graph& g,Part p){
 p=refine(g,p);int i=0;while(i<p.k&&pc(p.cell[i])==1)i++;
 if(i==p.k){W x=0;for(int u=0;u<g.n;u++)for(int v=0;v<u;v++)x=(x<<1)|bool(g.g[first(p.cell[u])]&p.cell[v]);return x;}
 W best=UINT64_MAX;U used=0;
 for(U z=p.cell[i];z;z&=z-1){U b=z&-z;int u=first(b);bool twin=false;
  for(U zz=used;zz;zz&=zz-1){U a=zz&-zz;int v=first(a);if(!((g.g[u]^g.g[v])&~(a|b))){twin=true;break;}}
  if(twin)continue;used|=b;Part q=p;for(int j=q.k;j>i+1;j--)q.cell[j]=q.cell[j-1];q.k++;q.cell[i+1]=p.cell[i]^b;q.cell[i]=b;best=min(best,canonical_rec(g,q));}
 return best;
}
W canonical(const Graph& g){array<U,MAX> by{};for(int i=0;i<g.n;i++)by[pc(g.g[i])]|=1u<<i;Part p;for(U z:by)if(z)p.cell[p.k++]=z;return canonical_rec(g,p);}
Graph decode(W x,int n){Graph g;g.n=n;for(int u=n-1;u>=0;u--)for(int v=u-1;v>=0;v--){if(x&1){g.g[u]|=1u<<v;g.g[v]|=1u<<u;}x>>=1;}return g;}
Graph add(Graph g,U mask){int n=g.n;g.n++;g.g[n]=mask;for(U z=mask;z;z&=z-1)g.g[first(z)]|=1u<<n;return g;}
vector<W> gen(int nmax){
 vector<W> gs{0};const uint64_t counts[]={0,1,2,4,11,34,156,1044,12346,274668,12005168};
 for(int n=2;n<=nmax;n++){unordered_set<W> nxt;nxt.reserve(counts[n]*1.3);uint64_t tested=0;
  for(W x:gs){auto g=decode(x,n-1);int d=MAX;for(int i=0;i<n-1;i++)d=min(d,pc(g.g[i]));
   for(U mask=0;mask<(1u<<(n-1));mask++){int k=pc(mask);if(k>d+1)continue;bool ok=true;
    for(int i=0;i<n-1;i++)if(pc(g.g[i])+bool(mask>>i&1)<k){ok=false;break;}
    if(!ok)continue;tested++;nxt.insert(canonical(add(g,mask)));}}
  assert(nxt.size()==counts[n]);gs.assign(nxt.begin(),nxt.end());sort(gs.begin(),gs.end());
  cerr<<"order="<<n<<" graphs="<<gs.size()<<" tested="<<tested<<endl;
 }return gs;
}
template<int r> struct Checker{
 static constexpr int full=(1<<r)-1;
 using Vec=array<int,r+1>;
 struct Target{Vec A,B;};vector<Target>wants;
 vector<int> idx[4][100][56];bool idx2[4][100]{};
 int binom(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
 int C[r+1][r+1]{};
 uint64_t total=0,passed_2=0,passed_3=0,passed_low=0,passed_B=0,witnesses=0;
 void check(const Graph& g){
  total++;array<U,r>N{};U leafmask=0;int minDegree=r;
  for(int i=0;i<r;i++){int d=pc(g.g[i]);if(!d)return;minDegree=min(minDegree,d);if(d==1)leafmask|=1u<<i;N[i]=g.g[i]|1u<<i;}
  if(minDegree>2)return;
  int missing2=0;for(U z=leafmask;z;z&=z-1){U b=z&-z;int i=first(b);if((g.g[i]&leafmask)&&g.g[i]<b)continue;missing2++;}
  if(missing2>=4)return;
  bool possible=false;for(int j=0;j<100;j++)if(idx2[missing2][j]){possible=true;break;}if(!possible)return;passed_2++;
  array<U,r>E{};int k=0;for(int i=0;i<r;i++){bool minimal=true;for(int j=0;j<r;j++)if(i!=j&&(N[j]&N[i])==N[j]&&(N[j]!=N[i]||j<i)){minimal=false;break;}if(minimal)E[k++]=N[i];}
  int missing3=0;for(int i=0;i<k;i++)if(pc(E[i])==2)missing3+=r-2;else if(pc(E[i])==3)missing3++;
  for(int i=0;i<k;i++)for(int j=0;j<i;j++)if(pc(E[i]|E[j])==3)missing3--;
  if(missing3<0||missing3>=100||!idx2[missing2][missing3])return;passed_3++;
  int b2=0;for(int i=0;i<r;i++)for(int j=0;j<i;j++)if((N[i]|N[j])==full)b2++;
  auto& I=idx[missing2][missing3][b2];if(I.empty())return;passed_low++;
  Vec P{},B{};U un[1<<r];un[0]=0;P[r]=1;
  for(int s=1;s<(1<<k);s++){U b=s&-s;un[s]=un[s^b]|E[first(b)];P[r-pc(un[s])]+=(pc(s)&1)?-1:1;}
  for(int i=0;i<=r;i++)for(int j=i;j<=r;j++)B[i]+=P[j]*C[j][i];
  int ti=-1;for(int j:I)if(B==wants[j].B){ti=j;break;}if(ti<0)return;passed_B++;
  auto& A=wants[ti].A;
  int zeta[1<<r][r+1]{};U cov[1<<r];cov[0]=0;
  for(int S=0;S<(1<<r);S++){if(S){U b=S&-S;cov[S]=cov[S^b]|N[first(b)];}zeta[full^cov[S]][pc(S)]++;}
  for(int i=0;i<r;i++)for(int Y=0;Y<(1<<r);Y++)if(Y>>i&1)for(int j=0;j<=r;j++)zeta[Y][j]+=zeta[Y^(1<<i)][j];
  for(U Y=1;Y<full;Y++)if((Y&leafmask)==leafmask&&equal(A.begin(),A.end(),zeta[Y])){
   U reach=Y;for(;;){U prev=reach;for(U z=reach;z;z&=z-1)reach|=g.g[first(z)];if(reach==prev)break;}if(reach!=full)continue;
   witnesses++;cout<<"WITNESS R=";for(int i=0;i<r;i++)cout<<g.g[i]<<",";cout<<" Y="<<Y<<endl;
  }
 }
 void run(const string& targetfile,const string& graphfile,uint64_t start,uint64_t end){
  for(int i=0;i<=r;i++)for(int j=0;j<=i;j++)C[i][j]=binom(i,j);
  ifstream t(targetfile);int z;t>>z;assert(t&&z>0);wants.resize(z);
  for(int i=0;i<z;i++){auto& w=wants[i];for(int& x:w.A)t>>x;for(int& x:w.B)t>>x;
   int l=C[r][2]-w.B[r-2],h=C[r][3]-w.B[r-3];assert(l>=0&&l<4&&h>=0&&h<100&&w.B[2]>=0&&w.B[2]<=55);
   idx[l][h][w.B[2]].push_back(i);idx2[l][h]=1;}assert(t);
  ifstream f(graphfile,ios::binary);assert(f);f.seekg(start*sizeof(W));
  for(uint64_t a=start;a<end;a++){W x;f.read((char*)&x,sizeof(x));assert(f);auto g=decode(x,r-1);U iso=0,one=0;
   for(int i=0;i<r-1;i++){int d=pc(g.g[i]);if(!d)iso|=1u<<i;else if(d==1)one|=1u<<i;}
   for(int i=0;i<r-1;i++){U mask=1u<<i;if(iso&~mask)continue;check(add(g,mask));}
   if(iso)continue;
   for(int i=0;i<r-1;i++)for(int j=0;j<i;j++){U mask=(1u<<i)|(1u<<j);if(one&~mask)continue;check(add(g,mask));}
  }
  cout<<"range="<<start<<":"<<end<<" tested="<<total<<" pass2="<<passed_2<<" pass3="<<passed_3<<" passlow="<<passed_low<<" passB="<<passed_B<<" witnesses="<<witnesses<<endl;
 }
};
int main(int argc,char**argv){
 assert(argc>=2);
 if(string(argv[1])=="generate"){assert(argc==4);int n=atoi(argv[2]);assert(n==9||n==10);auto gs=gen(n);ofstream f(argv[3],ios::binary);f.write((const char*)gs.data(),gs.size()*sizeof(W));assert(f);return 0;}
 assert(argc==6);int r=atoi(argv[1]);auto lo=stoull(argv[4]),hi=stoull(argv[5]);if(r==10){Checker<10> c;c.run(argv[2],argv[3],lo,hi);}else{assert(r==11);Checker<11> c;c.run(argv[2],argv[3],lo,hi);}
}
