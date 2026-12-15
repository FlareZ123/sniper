#include <cstdint>
#include <array>
#include <algorithm>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
using namespace std;
using A8=array<int,8>;
int add3[27][27],mul3[3][27],neg3[27],coords[27][3];
int v3(int a,int b,int c){return a+3*b+9*c;}
int sum(int a,int b){return add3[a][b];}
int det(int a,int b,int c){int *x=coords[a],*y=coords[b],*z=coords[c];return ((x[0]*(y[1]*z[2]-y[2]*z[1])-x[1]*(y[0]*z[2]-y[2]*z[0])+x[2]*(y[0]*z[1]-y[1]*z[0]))%3+3)%3;}
void init(){for(int a=0;a<27;a++){coords[a][0]=a%3;coords[a][1]=a/3%3;coords[a][2]=a/9;for(int k=0;k<3;k++)mul3[k][a]=v3(k*coords[a][0]%3,k*coords[a][1]%3,k*coords[a][2]%3);neg3[a]=mul3[2][a];}for(int a=0;a<27;a++)for(int b=0;b<27;b++)add3[a][b]=v3((coords[a][0]+coords[b][0])%3,(coords[a][1]+coords[b][1])%3,(coords[a][2]+coords[b][2])%3);}
A8 canon(A8 Z){A8 best;best.fill(27);int done[27];for(int i=0;i<8;i++)for(int j=0;j<8;j++)for(int k=0;k<8;k++){if(!det(Z[i],Z[j],Z[k]))continue;for(int x=0;x<27;x++)done[sum(sum(mul3[x%3][Z[i]],mul3[x/3%3][Z[j]]),mul3[x/9][Z[k]])]=x;A8 R;for(int h=0;h<8;h++)R[h]=done[Z[h]];sort(R.begin(),R.end());best=min(best,R);}return best;}
map<array<int,6>,int> pcache;
int phi(array<int,6> v){sort(v.begin(),v.end());auto p=pcache.find(v);if(p!=pcache.end())return p->second;int x[27]={1},y[27];for(int z:v){fill(y,y+27,0);for(int a=0;a<27;a++)if(x[a])for(int j=0;j<3;j++)if(coords[a][j]<2){int b=a+(j==0?1:j==1?3:9);y[b]=(y[b]+x[a]*coords[z][j])%3;}copy(y,y+27,x);}return pcache[v]=x[26];}
int cofactor(A8 Z,int P[8][8],int &rank){int M[8][9]={};for(int i=0;i<8;i++){M[i][8]=1;for(int j=i+1;j<8;j++){array<int,6>v;int h=0;for(int k=0;k<8;k++)if(k!=i&&k!=j)v[h++]=Z[k];M[i][j]=M[j][i]=P[i][j]=P[j][i]=phi(v);}}
 int piv[8];rank=0;for(int j=0;j<8;j++){int k=rank;while(k<8&&!M[k][j])k++;if(k==8)continue;for(int l=0;l<9;l++)swap(M[rank][l],M[k][l]);int inv=M[rank][j];for(int l=0;l<9;l++)M[rank][l]=M[rank][l]*inv%3;for(k=0;k<8;k++)if(k!=rank&&M[k][j]){int t=M[k][j];for(int l=0;l<9;l++)M[k][l]=(M[k][l]+6-t*M[rank][l])%3;}piv[rank++]=j;}for(int k=rank;k<8;k++)if(M[k][8])return -1;int s=0;for(int k=0;k<rank;k++)s+=M[k][8];return s%3;}
vector<int> zmask(A8 Z){int Zs[256]={};vector<int>R;for(int m=1;m<255;m++){int j=__builtin_ctz((unsigned)m);Zs[m]=sum(Zs[m^(1<<j)],Z[j]);if(!Zs[m])R.push_back(m);}return R;}
vector<A8> lifts(A8 z,int P[8][8],bool scalar){int p[3];bool done=false;for(int i=0;i<8&&!done;i++)for(int j=i+1;j<8&&!done;j++)for(int k=j+1;k<8&&!done;k++)if(det(z[i],z[j],z[k])){p[0]=i;p[1]=j;p[2]=k;done=true;}assert(done);vector<int>free;for(int i=0;i<8;i++)if(i!=p[0]&&i!=p[1]&&i!=p[2])free.push_back(i);vector<A8>R;for(int n=0;n<243;n++){int h=n;A8 a{};for(int i:free){a[i]=h%3;h/=3;}if(scalar){bool ok=true;for(int i=0;i<8;i++){int v=0;for(int j=0;j<8;j++)v+=P[i][j]*a[j];if(v%3!=2){ok=false;break;}}if(!ok)continue;}R.push_back(a);}return R;}
void pairings(A8 z,int mask,vector<pair<int,int>>&p,vector<vector<pair<int,int>>>&out){int i=0;while(i<8&&!(mask>>i&1))i++;if(i==8){out.push_back(p);return;}int m=mask^(1<<i);pairings(z,m,p,out);for(int j=i+1;j<8;j++)if((m>>j&1)&&sum(z[i],z[j])==0){p.push_back({i,j});pairings(z,m^(1<<j),p,out);p.pop_back();}}
int main(){init();set<A8>orbits;for(int a=1;a<27;a++)for(int b=a;b<27;b++)for(int c=b;c<27;c++)for(int d=c;d<27;d++)for(int e=d;e<27;e++){A8 z{1,3,9,a,b,c,d,e};int t=0;for(int x:z)t=sum(t,x);if(t)continue;int P[8][8]={},r;int s=cofactor(z,P,r);if(s>=0)orbits.insert(canon(z));}assert(orbits.size()==48);map<vector<int>,int> counts;for(auto z:orbits){int P[8][8]={},r;int s=cofactor(z,P,r);auto as=lifts(z,P,true);vector<pair<int,int>>p;vector<vector<pair<int,int>>>out;pairings(z,255,p,out);int mx=0;for(auto q:out)mx=max(mx,(int)q.size());set<vector<int>>pr;for(auto q:out)if(q.size()==(size_t)mx){for(auto a:as){vector<int>v;int sumA=0;for(auto [i,j]:q){int x=(a[i]+a[j])%3;assert(x);v.push_back(x);sumA+=x;}sort(v.begin(),v.end());if(mx<4)v.push_back((2*s+12-sumA)%3);pr.insert(v);}}assert(pr.size()==1);cout<<"s="<<s<<" k="<<mx<<" profiles=";for(auto v:pr){counts[v]++;for(int x:v)cout<<x;cout<<":";}cout<<" z=";for(int j:z)cout<<j<<":";cout<<"\n";}map<vector<int>,int> want{{{0},2},{{1},24},{{1,1,1},4},{{1,2},2},{{1,2,1},1},{{2,0},1},{{2,2},12},{{2,2,1},1},{{2,2,2,2},1}};assert(counts==want);for(auto [p,n]:counts){for(int x:p)cerr<<x;cerr<<" "<<n<<"\n";}}
