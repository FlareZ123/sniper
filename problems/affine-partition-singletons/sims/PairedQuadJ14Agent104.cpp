// A104 incremental J14 census: only pairs of total unordered collision cost 7.
// Exact paired-class quartic certificate over F_17.
// Enumerate trace-zero split quartic profiles with deg E_k <= k and cost <=6.
// Restore trace A +/- s, match all lower power-sum coefficients, reject
// any common affine branch, and check whether surviving profiles are cones.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <unordered_map>
#include <cstdint>
using namespace std;
constexpr int p=17,m=4;
int inv[p],pw[p][17],binom[8][8];
int mod(int a){a%=p;return a<0?a+p:a;}
struct Root {array<int,4> a;int cost,e2,e3,e4;};
vector<Root> roots;
vector<int> e3s[p], rootids[p][p];
int lookup[p][p][p];
using A8=array<int,8>;
using Key=array<unsigned char,27>;
struct Hash {size_t operator()(const Key& k)const {size_t h=0;for(int x:k)h=h*31+x;return h;}};
struct Profile {array<unsigned short,8> ix{};unsigned char cost=0;array<array<unsigned char,8>,8> co{};vector<pair<int,int>> branches;};
struct Class {A8 ts{};int M[6][8][8]{},Li[8][8]{};vector<Profile> prof;uint64_t e2count=0,e3count=0;};
int dot(const int *v,const int *w,int n){int a=0;for(int i=0;i<n;i++)a+=v[i]*w[i];return a%p;}
void prepare(Class& c,int sign){int n=0;for(int s=1;s<p;s++)if(pw[s][8]==sign)c.ts[n++]=s;assert(n==8);
 for(int k=3;k<=5;k++)for(int l=0;l<8;l++)for(int i=0;i<k;i++){int a=1;for(int j=0;j<k;j++)if(i!=j)a=a*mod(c.ts[l]-c.ts[j])*inv[mod(c.ts[i]-c.ts[j])]%p;c.M[k][l][i]=a;}
 for(int i=0;i<8;i++){int a=1,co[8]={1},d=0;for(int j=0;j<8;j++)if(i!=j){for(int k=d+1;k>=0;k--)co[k]=((k?co[k-1]:0)+co[k]*(p-c.ts[j]))%p;d++;a=a*mod(c.ts[i]-c.ts[j])%p;}for(int k=0;k<8;k++)c.Li[k][i]=co[k]*inv[a]%p;}
}
void add(Class& c,A8& ix,int cost){Profile f;f.cost=cost;for(int s=0;s<8;s++)f.ix[s]=ix[s];f.co[0][0]=m;
 for(int j=1;j<=7;j++){int vals[8]{};for(int s=0;s<8;s++)for(int a:roots[ix[s]].a)vals[s]=(vals[s]+pw[a][j])%p;for(int k=0;k<8;k++){f.co[j][k]=dot(vals,c.Li[k],8);assert(k<=j||f.co[j][k]==0);}}
 for(int v:roots[ix[0]].a)for(int w:roots[ix[1]].a){int B=mod(w-v)*inv[mod(c.ts[1]-c.ts[0])]%p,A=mod(v-B*c.ts[0]);bool ok=true;for(int s=0;s<8;s++){int y=(A+B*c.ts[s])%p;auto &a=roots[ix[s]].a;if(find(a.begin(),a.end(),y)==a.end()){ok=false;break;}}if(ok)f.branches.push_back({A,B});}
 sort(f.branches.begin(),f.branches.end());f.branches.erase(unique(f.branches.begin(),f.branches.end()),f.branches.end());c.prof.push_back(move(f));
}
void rec4(Class& c,const A8& e2,const A8& e3,A8& e4,A8& ix,int j,int cost){if(j==5){int nc=cost;for(int s=5;s<8;s++){e4[s]=dot(e4.data(),c.M[5][s],5);int i=lookup[e2[s]][e3[s]][e4[s]];if(i<0)return;ix[s]=i;nc+=roots[i].cost;if(nc>7)return;}add(c,ix,nc);return;}
 for(int i:rootids[e2[j]][e3[j]]){int nc=cost+roots[i].cost;if(nc>7)continue;ix[j]=i;e4[j]=roots[i].e4;rec4(c,e2,e3,e4,ix,j+1,nc);}}
void rec3(Class& c,const A8& e2,A8& e3,int j){if(j==4){for(int s=4;s<8;s++){e3[s]=dot(e3.data(),c.M[4][s],4);if(rootids[e2[s]][e3[s]].empty())return;}c.e3count++;A8 e4{},ix{};rec4(c,e2,e3,e4,ix,0,0);return;}
 for(int e:e3s[e2[j]]){e3[j]=e;rec3(c,e2,e3,j+1);}}
void build(Class& c){A8 e2{},e3{};for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int d=0;d<p;d++){e2[0]=a;e2[1]=b;e2[2]=d;for(int s=3;s<8;s++)e2[s]=dot(e2.data(),c.M[3][s],3);c.e2count++;rec3(c,e2,e3,0);} }
Key key(const Profile& f,int a,int b){Key out{};int off=0;for(int j=2;j<=7;j++){int vals[7]{};for(int k=0;k<=j;k++){int n=j-k;for(int ell=0;ell<=n;ell++){int z=binom[j][k]*binom[n][ell]*pw[a][n-ell]*pw[b][ell]%p;if(!z)continue;for(int d=0;d<=k&&d+ell<j;d++)vals[d+ell]=(vals[d+ell]+z*f.co[k][d])%p;}}for(int k=0;k<j;k++)out[off++]=vals[k];}assert(off==27);return out;}
bool common(const Profile& f,const Profile& g,int b){for(auto [A,B]:f.branches)for(auto [E,F]:g.branches)if(A==E&&mod(B+b)==mod(F-b))return true;return false;}
bool cone(const Class& c,const Profile& h,int a,int b){array<int,4> sl{};for(int s=0;s<8;s++){array<int,4> rr{};for(int i=0;i<m;i++)rr[i]=mod(roots[h.ix[s]].a[i]+a+b*c.ts[s])*inv[c.ts[s]]%p;sort(rr.begin(),rr.end());if(s==0)sl=rr;else if(sl!=rr)return false;}return true;}
int main(){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
 for(int i=0;i<p;i++){pw[i][0]=1;for(int j=1;j<=16;j++)pw[i][j]=pw[i][j-1]*i%p;}for(int i=0;i<8;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j-1]+binom[i-1][j];}
 for(auto& a:lookup)for(auto& b:a)for(int& x:b)x=-1;
 for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=b;c<p;c++)for(int d=c;d<p;d++)if((a+b+c+d)%p==0){Root r;r.a={a,b,c,d};r.cost=r.e2=r.e3=0;r.e4=a*b*c*d%p;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){r.cost+=(r.a[i]==r.a[j]);r.e2=(r.e2+r.a[i]*r.a[j])%p;for(int k=j+1;k<4;k++)r.e3=(r.e3+r.a[i]*r.a[j]*r.a[k])%p;}assert(lookup[r.e2][r.e3][r.e4]<0);int i=roots.size();roots.push_back(r);lookup[r.e2][r.e3][r.e4]=i;rootids[r.e2][r.e3].push_back(i);}
 assert(roots.size()==285);for(int a=0;a<p;a++)for(int b=0;b<p;b++)if(!rootids[a][b].empty())e3s[a].push_back(b);
 Class P,M;prepare(P,1);prepare(M,16);build(P);cerr<<"H e2="<<P.e2count<<" e3="<<P.e3count<<" profiles="<<P.prof.size()<<endl;build(M);cerr<<"N e2="<<M.e2count<<" e3="<<M.e3count<<" profiles="<<M.prof.size()<<endl;
 uint64_t allpaired=0,allpass=0,noncone=0;int b=inv[m];
 for(int A=0;A<p;A++){int a=A*inv[m]%p;unordered_map<Key,vector<int>,Hash> index;index.reserve(P.prof.size());for(int i=0;i<(int)P.prof.size();i++)index[key(P.prof[i],a,b)].push_back(i);
 uint64_t paired=0,passed=0,bad=0;for(const auto& g:M.prof){auto it=index.find(key(g,a,mod(-b)));if(it==index.end())continue;for(int i:it->second){const auto& f=P.prof[i];if(f.cost+g.cost!=7)continue;paired++;if(common(f,g,b))continue;passed++;if(!cone(P,f,a,b)||!cone(M,g,a,mod(-b))){bad++;if(noncone+bad<=3){cerr<<"NONCONE A="<<A<<" cost="<<(int)f.cost+(int)g.cost<<"\n";for(int s=0;s<8;s++){cerr<<P.ts[s]<<":";for(int v:roots[f.ix[s]].a)cerr<<mod(v+a+b*P.ts[s])<<",";cerr<<"\n";}for(int s=0;s<8;s++){cerr<<M.ts[s]<<":";for(int v:roots[g.ix[s]].a)cerr<<mod(v+a-b*M.ts[s])<<",";cerr<<"\n";}}}}}
 allpaired+=paired;allpass+=passed;noncone+=bad;cerr<<"A="<<A<<" paired="<<paired<<" cap="<<passed<<" noncone="<<bad<<endl;}
 cout<<"TOTAL paired="<<allpaired<<" cap="<<allpass<<" noncone="<<noncone<<endl;return noncone?1:0;}
