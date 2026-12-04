#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
using U=__uint128_t;
using Graph=array<array<int8_t,10>,10>;
Graph W{};int degree[10],rem[10],K,P,parity; long long loSeq=0,hiSeq=1000000000;
vector<int> cuts;int idx[1024], nb[10][256][9];
long long nodes=0,degreeSeq=0,raw=0,validU=0,uniqueGraphs=0,positive=0,rooted=0,survivors=0;
map<string,vector<Graph>> cache;
int cost(int u){return 2*u*u-u;}
int canon(int x){return min(x,x^1023);}
int cnt(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(x>>64));}
void prep(){fill(begin(idx),end(idx),-1);for(int x=0;x<512;x++)if(__builtin_popcount((unsigned)x)%2==0){idx[x]=cuts.size();cuts.push_back(x);}assert(cuts.size()==256);for(int d=0;d<10;d++)for(int x=0;x<256;x++){int k=0;for(int j=0;j<10;j++)if(d!=j)nb[d][x][k++]=idx[canon(cuts[x]^(1<<d)^(1<<j))];}}
string prof(const Graph& A,int i){string s(17,'0');for(int j=0;j<10;j++)if(i!=j){int x=A[i][j];assert(x>=-8&&x<=8);s[x+8]++;}return s;}
bool iso(const Graph& A,const Graph& B,int d=-1,int e=-1){array<string,10>a,b;for(int i=0;i<10;i++){a[i]=prof(A,i);b[i]=prof(B,i);}int perm[10];fill(begin(perm),end(perm),-1);int used=0;if(d>=0){if(a[d]!=b[e])return false;perm[d]=e;used=1<<e;}
 auto rec=[&](auto&&self,int used)->bool{if(used==1023)return true;int v=-1,mask=0,best=11;for(int i=0;i<10;i++)if(perm[i]<0){int m=0;for(int j=0;j<10;j++)if(!(used>>j&1)&&a[i]==b[j]){bool ok=true;for(int k=0;k<10;k++)if(perm[k]>=0&&A[i][k]!=B[j][perm[k]]){ok=false;break;}if(ok)m|=1<<j;}int c=__builtin_popcount((unsigned)m);if(c<best){v=i;mask=m;best=c;if(!c)return false;}}assert(v>=0);while(mask){int j=__builtin_ctz((unsigned)mask);mask&=mask-1;perm[v]=j;if(self(self,used|(1<<j)))return true;perm[v]=-1;}return false;};return rec(rec,used);}
bool isnew(){array<string,10>s;for(int i=0;i<10;i++)s[i]=prof(W,i);sort(s.begin(),s.end());string k;for(auto&x:s)k+=x;auto&b=cache[k];for(auto&A:b)if(iso(W,A))return false;b.push_back(W);return true;}
bool clique(U P,int k,const vector<U>& adj){if(k<=0)return true;if(cnt(P)<k)return false;int vs[128],cs[128],m=0,c=0;U todo=P;while(todo){c++;U color=todo;while(color){int v=first(color);U b=U(1)<<v;vs[m]=v;cs[m++]=c;todo&=~b;color&=~(b|adj[v]);}}for(int i=m-1;i>=0;i--){if(cs[i]<k)return false;int v=vs[i];U b=U(1)<<v;if(clique(P&adj[v],k-1,adj))return true;P&=~b;}return false;}
void eval(int sum){raw++;if(sum<5||sum%4!=1)return;validU++;if(!isnew())return;uniqueGraphs++;int t[256];for(int i=0;i<256;i++){int x=cuts[i],k=__builtin_popcount((unsigned)x),cross=0;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)if(((x>>a)^(x>>b))&1)cross+=W[a][b];t[i]=(sum-3)/2+k*(10-k)/4-cross;if(t[i]<1||!(t[i]&1))return;}positive++;
 // p=P fixed. We are deliberately only using parity and spectral constraints, not c or e here.
 vector<int> tested;
 for(int d=0;d<10;d++){bool equiv=false;for(int e:tested)if(iso(W,W,d,e)){equiv=true;break;}if(equiv)continue;tested.push_back(d);rooted++;
  vector<int> full;int capn[4]={};for(int x=0;x<256;x++){int cap=min(3,t[x]/2);for(int j=0;j<9;j++)cap=min(cap,t[nb[d][x][j]]);capn[cap]++;if(cap==3)full.push_back(x);}
  int mink=100;for(int h1=0;h1<=P;h1++){int h2=P-h1,num=75-2*P+h1;if(num<0||num%3)continue;int h3=num/3;if(h1+h3<21||h3>capn[3]||h2+h3>capn[2]+capn[3]||P+h3>256-capn[0])continue;mink=min(mink,h3);}if(mink==100)continue;
  assert(full.size()<=128);int n=full.size();vector<U> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int x=full[i],y=full[j];bool ok=true;for(int a=0;a<9;a++){int z=nb[d][x][a];if(z==y&&(t[x]<9||t[y]<9))ok=false;for(int b=0;b<9;b++)if(z==nb[d][y][b]&&t[z]<6)ok=false;}if(ok){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}}
  U all=n==128?~U(0):((U(1)<<n)-1);if(!clique(all,mink,adj))continue;
  survivors++;cout<<"M "<<d<<" "<<sum;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)cout<<" "<<int(W[a][b]);cout<<"\n";
 }
}
bool sameprefix(int i,int j,int row){if(degree[i]!=degree[j])return false;for(int a=0;a<row;a++)if(W[a][i]!=W[a][j])return false;return true;}
void rows(int i,int sum);
void row(int i,int j,int budget,int sum){nodes++;if(j==10){if(!budget)rows(i+1,sum);return;}int s=0;for(int k=j;k<10;k++)s+=rem[k];if(s<budget)return;int lo=-8;if(j>i+1&&sameprefix(j-1,j,i))lo=W[i][j-1];for(int u=-8;u<=8;u++){int c=cost(u);if(u<lo||c>budget||c>rem[j])continue;W[i][j]=W[j][i]=u;rem[j]-=c;row(i,j+1,budget-c,sum+u);rem[j]+=c;}}
void rows(int i,int sum){if(i==10){eval(sum);return;}int budget=rem[i];if(budget<0)return;int s=0,m=0;for(int j=i;j<10;j++){s+=rem[j];m=max(m,rem[j]);}if(s%2||2*m>s)return;row(i,i+1,budget,sum);}
void degrees(int i,int prev,int budget){if(i==10){if(!budget){long long seq=degreeSeq++;if(seq>=loSeq&&seq<hiSeq){cache.clear();copy(begin(degree),end(degree),begin(rem));rows(0,0);}}return;}for(int d=prev;d<=K&&d*(10-i)<=budget;d+=2){if(budget-d>(9-i)*K)continue;degree[i]=d;degrees(i+1,d,budget-d);}}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):9;P=argc>2?atoi(argv[2]):35;if(argc>3)loSeq=atoll(argv[3]);if(argc>4)hiSeq=atoll(argv[4]);prep();for(parity=0;parity<=1;parity++)degrees(0,parity,2*K);cerr<<"K="<<K<<" p="<<P<<" degreeSeq="<<degreeSeq<<" raw="<<raw<<" validU="<<validU<<" unique="<<uniqueGraphs<<" positive="<<positive<<" rooted="<<rooted<<" survivors="<<survivors<<" nodes="<<nodes<<"\n";}
