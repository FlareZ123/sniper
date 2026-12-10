#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
#include <set>
#include <chrono>
using namespace std;
using R=array<int,4>; using V=array<int,2>; using Q=array<int,4>;using U=array<int,12>;using Eq=array<int,13>;
const V rep[7]={{0,0},{1,0},{1,1},{1,2},{1,3},{1,4},{0,1}};
const Q forms[4]={{0,0,1,0},{0,1,0,1},{0,1,0,2},{1,0,1,1}};
const int ex[4]={1,2,4,3},lg[5]={-1,0,1,3,2},inv[5]={0,1,3,2,4};
vector<vector<array<int,3>>> cls;
int T[7][7][7],cap[7];
int mod(int x){return (x%5+5)%5;}int polar(Q f,V a,V b,V c){return mod(f[0]*a[0]*b[0]*c[0]+2*f[1]*(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0])+2*f[2]*(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0])+f[3]*a[1]*b[1]*c[1]);}
int dot(V a,V b){return mod(a[0]*b[0]+a[1]*b[1]);}V scale(V a,int s){return {mod(a[0]*s),mod(a[1]*s)};}
void setup(){map<int,vector<array<int,3>>> C;int W[16]{};for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),key=m;for(int w:W)key=min(key,m^w);C[key].push_back({i,j,k});}for(auto&c:C)cls.push_back(c.second);assert(cls.size()==116);}
bool rowok(R a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(T[a[i]][a[j]][a[k]])return false;return true;}
bool transmin(R a){for(int t=1;t<4;t++){R b;for(int i=0;i<4;i++)b[i]=a[i^t];if(b<a)return false;}return true;}
bool allclasses(const U&u){for(auto&cl:cls){if(cl.size()==1)continue;int n=0;for(auto tr:cl)n+=T[u[tr[0]]][u[tr[1]]][u[tr[2]]]!=0;if(n==1)return false;}return true;}
bool weight(const U&u){int w[7]{};for(int i=0;i<12;i++)w[u[i]]+=min(3,cap[u[i]]+(i==0));for(int z=0;z<=min(6,w[0]);z++){int s=z;for(int i=1;i<7;i++)s+=min(w[i],9-z);if(s>=13)return true;}return false;}
long long np=0,ns=0,nlin=0,ncent=0,scalarTrials=0;int maxFree=0;
map<int,long long> supportCount,distinctCount;ofstream fout;
void solve(int f,U u){np++;Q F=forms[f];int active=0;for(int i=0;i<12;i++)if(u[i])active|=1<<i;
 vector<Eq> E;Eq fixed{};fixed[0]=1;E.push_back(fixed);vector<vector<pair<array<int,3>,int>>> nonlinear;
 for(auto&cl:cls){vector<pair<array<int,3>,int>> nz;for(auto a:cl){int t=T[u[a[0]]][u[a[1]]][u[a[2]]];if(t)nz.push_back({a,t});}assert(nz.size()!=1);if(nz.size()==2){Eq row{};for(int i:nz[0].first)row[i]=1;for(int i:nz[1].first)row[i]=3;row[12]=lg[mod(-nz[1].second*inv[nz[0].second])];E.push_back(row);}else if(nz.size()==3)nonlinear.push_back(nz);}
 int rank=0;vector<int> piv,free;for(int i=0;i<12;i++)if(active>>i&1){int k=rank;while(k<(int)E.size()&&!(E[k][i]&1))k++;if(k==(int)E.size()){free.push_back(i);continue;}swap(E[k],E[rank]);int a=E[rank][i];for(int j=0;j<13;j++)E[rank][j]=E[rank][j]*a%4;for(int k=0;k<(int)E.size();k++)if(k!=rank){int a=E[k][i];for(int j=0;j<13;j++)E[k][j]=(E[k][j]+4-a*E[rank][j]%4)%4;}piv.push_back(i);rank++;}
 maxFree=max(maxFree,(int)free.size());int n=1<<(2*free.size());scalarTrials+=n;
 for(int k=0;k<n;k++){U log{},s{};for(int i=0;i<(int)free.size();i++)log[free[i]]=(k>>(2*i))&3;for(int i=0;i<rank;i++){int a=E[i][12];for(int j:free)a-=E[i][j]*log[j];log[piv[i]]=(a%4+4)%4;}bool ok=true;for(int i=rank;i<(int)E.size();i++){int a=0;for(int j:free)a+=E[i][j]*log[j];if(a%4!=E[i][12]){ok=false;break;}}if(!ok)continue;for(int i=0;i<12;i++)s[i]=u[i]?ex[log[i]]:0;for(auto&cl:nonlinear){int z=0;for(auto [a,t]:cl)z+=t*s[a[0]]*s[a[1]]*s[a[2]];if(z%5){ok=false;break;}}if(!ok)continue;ns++;
 array<V,12> y;for(int i=0;i<12;i++)y[i]=scale(rep[u[i]],s[i]); // signed labels
 int j=1;while(j<12&&(u[j]==0||u[j]==u[0]))j++;assert(j<12);int det=mod(y[0][0]*y[j][1]-y[0][1]*y[j][0]);assert(det);int a=mod(-polar(F,y[0],y[0],y[0])),b=mod(-polar(F,y[j],y[j],y[j]));V lin{mod(inv[det]*(a*y[j][1]-b*y[0][1])),mod(inv[det]*(y[0][0]*b-y[j][0]*a))};for(int i=0;i<12;i++)if(mod(polar(F,y[i],y[i],y[i])+dot(lin,y[i]))){ok=false;break;}if(!ok)continue;nlin++;
 // Derivative centered polynomial is F(v^3)+ell(v); singleton coeff F(y_i^3)+sum_j F(y_j,y_j,y_i)+ell(y_i)/2=0.
 // Thus ell=2(lin-sum_j F(y_j,y_j,-)).
 V ell=lin;for(int k=0;k<2;k++){for(int i=0;i<12;i++)ell[k]-=polar(F,y[i],y[i],rep[k?6:1]);ell[k]=mod(2*ell[k]);}
 // Literal signed kernel check, sufficient all odd Fourier coefficients; no need to evaluate each for speed, but test all.
 for(int mask=0;mask<4096;mask++){int xb=0;for(int i=0;i<12;i++)if(mask>>i&1)xb^=i+4;if(xb)continue;V v{};for(int i=0;i<12;i++){int sig=(mask>>i&1)?-1:1;for(int k=0;k<2;k++)v[k]+=3*sig*y[i][k];}for(int k=0;k<2;k++)v[k]=mod(v[k]);if(mod(polar(F,v,v,v)+dot(ell,v))){ok=false;break;}}if(!ok)continue;ncent++;
 y[0]=scale(y[0],-1); // restore actual projected majority label
 supportCount[__builtin_popcount(active)]++;set<V> distinct(y.begin(),y.end());distinctCount[distinct.size()]++;
 fout<<f<<' ';for(auto v:y)fout<<v[0]*5+v[1]<<' ';fout<<ell[0]*5+ell[1]<<'\n';
 }
}
int main(int argc,char**argv){setup();int f0=argc>1?atoi(argv[1]):-1;fout.open(argc>2?argv[2]:"projections.txt");for(int f=0;f<4;f++)if(f0<0||f==f0){auto start=chrono::steady_clock::now();np=ns=nlin=ncent=scalarTrials=0;maxFree=0;supportCount.clear();distinctCount.clear();
 for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)T[a][b][c]=polar(forms[f],rep[a],rep[b],rep[c]);
 for(int a=0;a<7;a++){cap[a]=3;if(T[a][a][1]||T[a][a][6])cap[a]=2;if(T[a][a][a])cap[a]=1;}
 vector<R> rows,As,Bs;for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)for(int d=0;d<7;d++){R r{a,b,c,d};if(!rowok(r))continue;rows.push_back(r);if(a&&b<=c&&c<=d)As.push_back(r);if(transmin(r))Bs.push_back(r);}
 for(R a:As)for(R b:Bs){int dom[4];for(int k=0;k<4;k++){int m=0;for(int c=0;c<7;c++){bool ok=true;for(int i=0;i<4;i++)if(T[a[i]][b[i^k]][c])ok=false;if(ok)m|=1<<c;}dom[k]=m;}
  for(R c:rows){if(c<b)continue;bool ok=true;for(int k=0;k<4;k++)if(!(dom[k]>>c[k]&1)){ok=false;break;}if(!ok)continue;U u;copy(a.begin(),a.end(),u.begin());copy(b.begin(),b.end(),u.begin()+4);copy(c.begin(),c.end(),u.begin()+8);int mask=0;for(int x:u)if(x)mask|=1<<x;if(__builtin_popcount(mask)<2)continue;if(!allclasses(u)||!weight(u))continue;solve(f,u);}}
 cerr<<"DONE "<<f<<" proj "<<np<<" scalarTrials "<<scalarTrials<<" scalar "<<ns<<" singleton "<<nlin<<" centered "<<ncent<<" free "<<maxFree<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\nsupport ";for(auto [i,n]:supportCount)cerr<<i<<':'<<n<<' ';cerr<<"\ndistinct ";for(auto [i,n]:distinctCount)cerr<<i<<':'<<n<<' ';cerr<<endl;
}}
