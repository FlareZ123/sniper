// Exact verifier for packing number 7; C++17, no external data.
#include <bits/stdc++.h>
#include <boost/rational.hpp>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=long long; using W=__int128_t; using Rat=boost::rational<boost::multiprecision::cpp_int>;
const int P=7,M=6;
int Q[P][P];
vector<vector<int>> faces;
unordered_map<uint64_t,bool> sc[8],bc[8];
long long systems=0,bsystems=0,rrefsystems=0,initial=0;
long long nodes=0,closed=0,open=0; unordered_set<string> seen;
Z narrow(W v){if(v<LLONG_MIN||v>LLONG_MAX)abort();return (Z)v;}
// Bareiss with integer numerator/positive denominator solutions; singular => false.
bool solve(int n,Z A[8][9],Z x[8],Z &den){
 Z prev=1;
 for(int k=0;k<n-1;k++){
  int i=k;while(i<n&&!A[i][k])i++;if(i==n)return false;
  if(i!=k)for(int j=k;j<=n;j++)swap(A[k][j],A[i][j]);
  Z p=A[k][k];
  for(i=k+1;i<n;i++){for(int j=k+1;j<=n;j++){
    W v=W(A[i][j])*p-W(A[i][k])*A[k][j];assert(v%prev==0);A[i][j]=narrow(v/prev);
  }A[i][k]=0;}prev=p;
 }
 if(!A[n-1][n-1])return false;
 den=abs(A[n-1][n-1]);
 for(int i=n-1;i>=0;i--){W v=W(den)*A[i][n];for(int j=i+1;j<n;j++)v-=W(A[i][j])*x[j];assert(v%A[i][i]==0);x[i]=narrow(v/A[i][i]);}return true;
}
uint64_t keyface(const vector<int>&I){uint64_t k=0;for(int i=0;i<(int)I.size();i++)for(int j=i+1;j<(int)I.size();j++)k=(k<<3)|Q[I[i]][I[j]];return k;}
bool simplexface(const vector<int>&I){int h=I.size();auto key=keyface(I);auto it=sc[h].find(key);if(it!=sc[h].end())return it->second;
 Z A[8][9]={},x[8],den;for(int i=0;i<h;i++){for(int j=0;j<h;j++)A[i][j]=3-Q[I[i]][I[j]];A[i][h]=-1;A[h][i]=1;}A[h][h+1]=1;
 systems++;if(!solve(h+1,A,x,den))return sc[h][key]=true;for(int i=0;i<h;i++)if(x[i]<=0)return sc[h][key]=true;return sc[h][key]=(x[h]>=0);
}
// Returns true only if the augmented stationary system has no positive integer solution.
bool excludes_one(int C[7][7],int c[7],int f,const vector<int>&I){
 int n=I.size();if(n==0)return f!=1;
 vector<vector<Rat>> a(n+1,vector<Rat>(n+1));
 for(int i=0;i<n;i++){for(int j=0;j<n;j++)a[i][j]=C[I[i]][I[j]];a[i][n]=-c[I[i]];a[n][i]=c[I[i]];}a[n][n]=1-f;
 rrefsystems++;int r=0;
 for(int j=0;j<n&&r<=n;j++){int p=r;while(p<=n&&a[p][j]==0)p++;if(p>n)continue;swap(a[p],a[r]);Rat v=a[r][j];for(int k=j;k<=n;k++)a[r][k]/=v;for(int i=0;i<=n;i++)if(i!=r&&a[i][j]!=0){v=a[i][j];for(int k=j;k<=n;k++)a[i][k]-=v*a[r][k];}r++;}
 for(auto &row:a){int nz=0;bool integral=true;for(int j=0;j<n;j++){if(row[j]!=0)nz++;if(row[j].denominator()!=1)integral=false;}
  if(nz==0&&row[n]!=0)return true;
  if(integral&&row[n].denominator()!=1)return true;
  // A one-variable nonzero RREF row has coefficient 1.
  if(nz==1&&(row[n]<=0||row[n].denominator()!=1))return true;
 }
 return false;
}
bool boxface(const vector<int>& I){int h=I.size();auto key=keyface(I);auto it=bc[h].find(key);if(it!=bc[h].end())return it->second;
 int C[7][7],c[7]={},f=0;bool pos=true;for(int i=0;i<h;i++){for(int j=0;j<h;j++){C[i][j]=3-Q[I[i]][I[j]];c[i]+=C[i][j];}f+=c[i];if(c[i]<0)pos=false;}
 if(f<1)return bc[h][key]=false;
 if(pos&&f>1)return bc[h][key]=true; // copositive C
 if(f==1)return bc[h][key]=false;
 bool touches=false;
 for(int mask=1;mask<(1<<h);mask++){
  vector<int> J;for(int j=0;j<h;j++)if(mask>>j&1)J.push_back(j);int n=J.size();Z A[8][9]={},x[8],den;
  for(int i=0;i<n;i++){for(int j=0;j<n;j++)A[i][j]=C[J[i]][J[j]];A[i][n]=-c[J[i]];}
  bsystems++;if(!solve(n,A,x,den))continue;bool good=true;for(int j=0;j<n;j++)if(x[j]<=0)good=false;if(!good)continue;
  W val=W(f)*den;for(int j=0;j<n;j++)val+=W(c[J[j]])*x[j];
  if(val<den)return bc[h][key]=false;if(val==den)touches=true;
 }
 if(!touches)return bc[h][key]=true;
 // Minimum is 1. Every integer vector of value 1 is stationary on its positive-increment face.
 for(int mask=1;mask<(1<<h);mask++){vector<int>J;for(int j=0;j<h;j++)if(mask>>j&1)J.push_back(j);if(!excludes_one(C,c,f,J))return bc[h][key]=false;}
 return bc[h][key]=true;
}
bool passes(){for(auto&I:faces)if(!simplexface(I))return false;for(auto&I:faces)if(!boxface(I))return false;return true;}
string keyq(){string s;for(int i=0;i<P;i++)for(int j=i+1;j<P;j++)s+=char('0'+Q[i][j]);return s;}
void recurse(){string key=keyq();if(!seen.insert(key).second)return;nodes++;if(passes()){closed++;return;}
 // ROOT
 for(int sm=1;sm<(1<<P);sm++){int h=__builtin_popcount((unsigned)sm),need=8-h;if(need>h||need<=0)continue;vector<int>T,R;for(int i=0;i<P;i++)if(sm>>i&1){T.push_back(i);bool ok=true;for(int j=0;j<P;j++)if(j!=i&&(sm>>j&1)&&Q[i][j]<2)ok=false;if(ok)R.push_back(i);}if((int)R.size()<need)continue;for(int rm=1;rm<(1<<R.size());rm++)if(__builtin_popcount((unsigned)rm)==need){vector<int> roots;for(int i=0;i<(int)R.size();i++)if(rm>>i&1)roots.push_back(R[i]);bool ok=true;for(int i:roots)for(int j:roots)if(i!=j&&Q[i][j]<3)ok=false;if(!ok)continue;map<pair<int,int>,int> br;for(int i:roots)for(int j:T)if(i!=j)br[minmax(i,j)]=2;for(int i:roots)for(int j:roots)if(i!=j)br[minmax(i,j)]=3;for(auto [e,k]:br){auto[i,j]=e;int old=Q[i][j];Q[i][j]=Q[j][i]=k-1;recurse();Q[i][j]=Q[j][i]=old;}return;}}
 // FIVE-TERMINAL PATTERNS
 const int pat[3][10]={{1,4,5,5,4,5,5,3,3,2},{1,3,4,4,3,4,4,4,4,2},{1,5,5,5,5,5,5,2,2,2}};
 for(int sm=0;sm<(1<<P);sm++)if(__builtin_popcount((unsigned)sm)==5){vector<int>I;for(int i=0;i<P;i++)if(sm>>i&1)I.push_back(i);do{for(int k=0;k<3;k++){int z=0;bool ok=true;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(Q[I[i]][I[j]]<pat[k][z++])ok=false;if(!ok)continue;z=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){int q=pat[k][z++];if(q<=1)continue;int a=I[i],b=I[j],old=Q[a][b];Q[a][b]=Q[b][a]=q-1;recurse();Q[a][b]=Q[b][a]=old;}return;}}while(next_permutation(I.begin(),I.end()));}
 // OFF-GEODESIC
 vector<pair<int,int>> branches,bestbr;for(int a=0;a<P;a++)for(int b=a+1;b<P;b++){int j=Q[a][b];vector<int> V;for(int v=0;v<P;v++)if(v!=a&&v!=b&&Q[a][v]+Q[b][v]>=j+3)V.push_back(v);if((int)V.size()<=M-j)continue;branches.clear();if(j>1)branches.push_back({a,b});for(int h=0;h<=M-j;h++){int v=V[h];if(Q[a][v]>1)branches.push_back({a,v});if(Q[b][v]>1)branches.push_back({b,v});}if(bestbr.empty()||branches.size()<bestbr.size())bestbr=branches;}
 // RECTANGLE BRIDGE
 for(int a=0;a<P;a++)for(int b=0;b<P;b++)if(b!=a&&Q[a][b]>=2)for(int c=0;c<P;c++)if(c!=a&&c!=b&&Q[a][c]>=5&&Q[b][c]>=5)for(int d=0;d<P;d++)if(d!=a&&d!=b&&d!=c&&Q[c][d]>=2&&Q[a][d]>=5&&Q[b][d]>=5)for(int v=0;v<P;v++)if(v!=a&&v!=b&&v!=c&&v!=d&&Q[a][v]>=4&&Q[c][v]>=2){
   vector<tuple<int,int,int>> br={{a,b,1},{c,d,1},{a,c,4},{a,d,4},{b,c,4},{b,d,4},{a,v,3},{c,v,1}};
   for(auto [i,j,q]:br){int old=Q[i][j];Q[i][j]=Q[j][i]=q;recurse();Q[i][j]=Q[j][i]=old;}return;
 }
 if(bestbr.empty()){open++;cerr<<"OPEN "<<key<<'\n';return;}
 for(auto[a,b]:bestbr){Q[a][b]--;Q[b][a]--;recurse();Q[a][b]++;Q[b][a]++;}}
using Tree=vector<pair<int,int>>;
string rooted(const Tree&t,int i,int p){vector<string>s;for(auto[a,b]:t){if(b==i)swap(a,b);if(a==i&&b!=p)s.push_back(rooted(t,b,i));}sort(s.begin(),s.end());string r="(";for(auto&a:s)r+=a;return r+")";}
string canon(const Tree&t,int n){string s=rooted(t,0,-1);for(int i=1;i<n;i++)s=min(s,rooted(t,i,-1));return s;}
vector<Tree> trees(){vector<Tree> ts(1);for(int n=2;n<=7;n++){map<string,Tree>m;for(auto t:ts)for(int i=0;i<n-1;i++){t.push_back({i,n-1});m.emplace(canon(t,n),t);t.pop_back();}ts.clear();for(auto&[c,t]:m)ts.push_back(t);}assert(ts.size()==11);return ts;}
int main(){for(int m=1;m<(1<<P);m++)if(__builtin_popcount((unsigned)m)>=5){vector<int>I;for(int i=0;i<P;i++)if(m>>i&1)I.push_back(i);faces.push_back(I);}
 vector<Tree> ts={{{1,0},{1,2},{0,4},{2,3},{4,5},{5,6}},{{1,0},{1,2},{0,4},{2,3},{4,5},{4,6}},{{1,0},{1,2},{0,4},{0,6},{2,3},{4,5}},{{1,0},{1,2},{1,3},{1,4},{0,5},{5,6}},{{1,0},{1,2},{1,3},{0,4},{4,5},{4,6}},{{1,0},{1,2},{1,3},{0,4},{0,6},{4,5}},{{1,0},{1,2},{1,3},{0,4},{0,5},{0,6}},{{1,0},{1,2},{0,3},{0,5},{3,4},{5,6}},{{1,0},{1,2},{0,3},{0,5},{0,6},{3,4}},{{1,0},{1,2},{0,3},{0,4},{0,5},{0,6}},{{1,0},{0,2},{0,3},{0,4},{0,5},{0,6}}};
 set<string>a,b;for(auto&t:ts)a.insert(canon(t,7));for(auto&t:trees())b.insert(canon(t,7));assert(a==b);
 int tid=0;for(auto&t:ts){int d[P][P];for(int i=0;i<P;i++)for(int j=0;j<P;j++)d[i][j]=i==j?0:100;for(auto[i,j]:t)d[i][j]=d[j][i]=1;for(int k=0;k<P;k++)for(int i=0;i<P;i++)for(int j=0;j<P;j++)d[i][j]=min(d[i][j],d[i][k]+d[k][j]);
 vector<pair<int,int>> E;for(int i=0;i<P;i++)for(int j=i+1;j<P;j++)if(d[i][j]>=3)E.push_back({i,j});int count=1;for(auto e:E)count*=3;long long nvalid=0;
 for(int code=0;code<count;code++){for(int i=0;i<P;i++)for(int j=0;j<P;j++)Q[i][j]=i==j?0:d[i][j]==1?1:3;int z=code;for(auto[i,j]:E){Q[i][j]=Q[j][i]=3+z%3;z/=3;}
 bool ok=true;for(int i=0;i<P&&ok;i++)for(int j=i+1;j<P&&ok;j++)for(int k=j+1;k<P;k++)if(Q[i][j]+Q[i][k]+Q[j][k]>12){vector<tuple<int,int,int>> ed={{Q[i][j],i,j},{Q[i][k],i,k},{Q[j][k],j,k}};sort(ed.begin(),ed.end());if(get<0>(ed[0])==3&&get<0>(ed[1])==5&&get<0>(ed[2])==5){auto[q,u,v]=ed[0];Q[u][v]=Q[v][u]=2;}else{ok=false;break;}}
 if(!ok)continue;nvalid++;initial++;recurse();}
 cout<<"tree "<<tid++<<" initial "<<nvalid<<" nodes "<<nodes<<" open "<<open<<endl;}
 cout<<"initial "<<initial<<" nodes "<<nodes<<" closed "<<closed<<" open "<<open<<" simplex systems "<<systems<<" box systems "<<bsystems<<" augmented RREF "<<rrefsystems<<endl;return open?1:0;
}
